/* Gian Carlos ADSO */
import { randomUUID, createHash } from "node:crypto";
import poolBetrost from "../config/mysql.db.js";
import { success } from "../messages/browser.js";
import { registrarAuditoria } from "../utils/auditoria.js";
import { ErrorDatos, ruta, transaccion, zonaBloqueada, filasConteo } from "../invprod/comun.js";
import { ESTADOS, comparar, resolver } from "../invprod/reglas.js";
import { crearDiferencias, crearFinal, leer } from "../invprod/excel.js";
import { MIME_XLSX } from "./controller.invprod.captura.js";

const sha = (b) => createHash("sha256").update(b).digest("hex");

// El orden de las filas no importa; el contenido sí.
const huella = (filas, campos) =>
  JSON.stringify(filas.map((f) => campos.map((c) => (typeof f[c] === "string" ? f[c].trim() : f[c]))).map((f) => JSON.stringify(f)).sort());
const CAMPOS_CONTEO = ["pareja", "conteo", "zona", "sku", "referencia", "codigo", "talla", "cantidad", "fecha"];
const CAMPOS_DIF = ["codigo", "sku", "talla", "diferencia"];

async function leerSubida(req, tipo) {
  if (!Buffer.isBuffer(req.body) || !req.body.length) {
    throw new ErrorDatos(400, "Selecciona un archivo Excel (.xlsx).");
  }
  try {
    return { ...(await leer(req.body, tipo)), hash: sha(req.body) };
  } catch (e) {
    throw new ErrorDatos(400, e.message);
  }
}

async function ultimoCargado(con, idZona, tipo, ronda) {
  const [[a]] = await con.query(
    `SELECT * FROM invprod_archivo WHERE id_zona = ? AND tipo = ? AND ronda = ? AND sentido = 'CARGADO'
     ORDER BY id DESC LIMIT 1`, [idZona, tipo, ronda]);
  return a ? { ...a, filas: JSON.parse(a.filas) } : null;
}

async function detalleActual(con, zona) {
  const [[r]] = await con.query(
    "SELECT detalle FROM invprod_resultado WHERE id_zona = ? AND ronda = ?", [zona.id, zona.ronda]);
  return r ? JSON.parse(r.detalle) : null;
}

/** Comprueba que el archivo lo generó el sistema para esta zona y paso. */
async function origenValido(con, zona, token, tipo) {
  const [[o]] = await con.query("SELECT * FROM invprod_archivo WHERE token = ?", [token]);
  if (!o) throw new ErrorDatos(400, "El archivo no fue generado por Inventario Producción.");
  if (o.id_zona !== zona.id) throw new ErrorDatos(400, "El archivo pertenece a otra zona o inventario.");
  if (o.tipo !== tipo) throw new ErrorDatos(400, "El archivo no corresponde a este conteo o paso.");
  if (o.ronda !== zona.ronda) throw new ErrorDatos(400, "El archivo es de una ronda anterior. Descarga el actual.");
  return { ...o, filas: JSON.parse(o.filas) };
}

async function sinRepetir(con, zona, hash, idOrigen) {
  const [[r]] = await con.query(
    `SELECT id FROM invprod_archivo WHERE id_zona = ? AND sentido = 'CARGADO'
     AND (sha256 = ? OR id_origen = ?) LIMIT 1`, [zona.id, hash, idOrigen]);
  if (r) throw new ErrorDatos(409, "Este archivo ya fue cargado.");
}

async function guardarCarga(con, req, zona, { origen, tipo, hash, filas }) {
  const [r] = await con.query(
    `INSERT INTO invprod_archivo (id_origen, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)
     VALUES (?, ?, ?, ?, 'CARGADO', ?, ?, ?, ?)`,
    [origen.id, zona.id, tipo, zona.ronda, hash, `${tipo}.xlsx`, JSON.stringify(filas), req.user.id_usuario]);
  await registrarAuditoria(con, req, {
    tabla: "invprod_archivo", accion: "CARGAR", id_registro: r.insertId,
    datos_despues: { zona: zona.id, tipo, ronda: zona.ronda, productos: filas.length },
  });
}

const cambiarEstado = (con, zona, estado, ronda = zona.ronda) =>
  con.query("UPDATE invprod_zona SET estado = ?, ronda = ? WHERE id = ?", [estado, ronda, zona.id]);

async function guardarResultado(con, req, zona, ronda, productos) {
  const pendientes = productos.filter((p) => p.final === null).length;
  await con.query(
    "INSERT INTO invprod_resultado (id_zona, ronda, detalle, id_usuario) VALUES (?, ?, ?, ?)",
    [zona.id, ronda, JSON.stringify(productos), req.user.id_usuario]);
  const estado = pendientes ? ESTADOS.DIFERENCIAS : ESTADOS.VALIDADO;
  await cambiarEstado(con, zona, estado, ronda);
  await registrarAuditoria(con, req, {
    tabla: "invprod_resultado", accion: ronda === 0 ? "COMPARAR" : "VALIDAR_RECONTEO",
    id_registro: zona.id, datos_despues: { ronda, productos: productos.length, pendientes },
  });
  return { estado, ronda, pendientes };
}

export const verValidacion = ruta(async (req, res) => {
  const [[zona]] = await poolBetrost.query("SELECT * FROM invprod_zona WHERE id = ?", [req.params.id]);
  if (!zona) throw new ErrorDatos(404, "La zona no existe.");
  const productos = (await detalleActual(poolBetrost, zona)) || [];
  const diferencias = productos.filter((p) => p.final === null);
  const [archivos] = await poolBetrost.query(
    `SELECT a.tipo, a.ronda, a.sentido, a.fecha, u.nombre AS usuario
     FROM invprod_archivo a LEFT JOIN usuarios u ON u.id_usuario = a.id_usuario
     WHERE a.id_zona = ? ORDER BY a.id DESC`, [zona.id]);
  const advertencias = productos.flatMap((p) => [
    ...(p.sku === "N/A" ? [`${p.codigo}: no tiene SKU registrado.`] : []),
    ...(/^\d{2}$/.test(p.talla) ? [] : [`${p.codigo}: la talla "${p.talla}" no es un número.`]),
  ]);
  const cargado = (tipo, ronda) =>
    archivos.some((a) => a.tipo === tipo && a.ronda === ronda && a.sentido === "CARGADO");
  success(req, res, 200, {
    estado: zona.estado, ronda: zona.ronda, archivos, diferencias, advertencias,
    cargados: {
      conteo1: cargado("CONTEO_1", 0), conteo2: cargado("CONTEO_2", 0),
      reconteo: cargado("RECONTEO", zona.ronda),
    },
    resumen: {
      total: productos.length,
      sinDiferencia: productos.length - diferencias.length,
      conDiferencia: diferencias.length,
    },
  });
});

export const cargarConteo = ruta(async (req, res) => {
  const { n } = req.params;
  if (n !== "1" && n !== "2") throw new ErrorDatos(400, "El conteo debe ser 1 o 2.");
  const tipo = `CONTEO_${n}`;
  const { token, filas, hash } = await leerSubida(req, "CONTEO");
  await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    if (zona.estado !== ESTADOS.CONTEOS && zona.estado !== ESTADOS.VALIDACION) {
      throw new ErrorDatos(409, "La zona ya fue comparada. Los conteos no se pueden cambiar.");
    }
    const origen = await origenValido(con, zona, token, tipo);
    if (huella(filas, CAMPOS_CONTEO) !== huella(origen.filas, CAMPOS_CONTEO)) {
      throw new ErrorDatos(400, "El archivo fue modificado después de exportarlo.");
    }
    await sinRepetir(con, zona, hash, origen.id);
    await guardarCarga(con, req, zona, { origen, tipo, hash, filas });
    const otro = await ultimoCargado(con, zona.id, n === "1" ? "CONTEO_2" : "CONTEO_1", 0);
    await cambiarEstado(con, zona, otro ? ESTADOS.VALIDACION : ESTADOS.CONTEOS);
  });
  success(req, res, 200, { productos: filas.length });
});

export const compararConteos = ruta(async (req, res) => {
  const r = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    if (zona.estado === ESTADOS.CONTEOS) throw new ErrorDatos(409, "Carga primero los dos conteos.");
    if (zona.estado !== ESTADOS.VALIDACION) throw new ErrorDatos(409, "La zona ya fue comparada.");
    const cargas = [];
    for (const n of [1, 2]) {
      const carga = await ultimoCargado(con, zona.id, `CONTEO_${n}`, 0);
      // Si alguien escaneó después de exportar, el archivo ya no está completo.
      const actuales = await filasConteo(con, zona.id, n);
      const campos = ["pareja", "codigo", "cantidad"];
      if (huella(actuales, campos) !== huella(carga.filas, campos)) {
        throw new ErrorDatos(409, `Hay lecturas nuevas en el Conteo ${n}. Expórtalo y cárgalo otra vez.`);
      }
      cargas.push(carga.filas);
    }
    const { iguales, diferencias, errores } = comparar(...cargas);
    if (errores.length) throw new ErrorDatos(400, errores.join(" "));
    return guardarResultado(con, req, zona, 0, [
      ...iguales.map((p) => ({ ...p, reconteos: [], final: p.c1 })),
      ...diferencias.map((p) => ({ ...p, reconteos: [], final: null })),
    ]);
  });
  success(req, res, 200, r);
});

export const descargarDiferencias = ruta(async (req, res) => {
  const buffer = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    if (zona.estado !== ESTADOS.DIFERENCIAS && zona.estado !== ESTADOS.RECONTEO) {
      throw new ErrorDatos(409, "La zona no tiene diferencias para descargar.");
    }
    const filas = (await detalleActual(con, zona)).filter((p) => p.final === null)
      .map(({ codigo, sku, talla, diferencia }) => ({ codigo, sku, talla, diferencia }));
    const token = randomUUID();
    const archivo = await crearDiferencias({ token, filas });
    await con.query(
      `INSERT INTO invprod_archivo (token, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)
       VALUES (?, ?, 'DIFERENCIAS', ?, 'EXPORTADO', ?, 'Diferencias.xlsx', ?, ?)`,
      [token, zona.id, zona.ronda, sha(archivo), JSON.stringify(filas), req.user.id_usuario]);
    await cambiarEstado(con, zona, ESTADOS.RECONTEO);
    return archivo;
  });
  res.type(MIME_XLSX).send(buffer);
});

export const cargarReconteo = ruta(async (req, res) => {
  const { token, filas, hash } = await leerSubida(req, "RECONTEO");
  await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    const origen = await origenValido(con, zona, token, "DIFERENCIAS");
    if (zona.estado !== ESTADOS.RECONTEO) throw new ErrorDatos(409, "La zona no espera un reconteo.");
    if (huella(filas, CAMPOS_DIF) !== huella(origen.filas, CAMPOS_DIF)) {
      throw new ErrorDatos(400, "El archivo fue modificado. Solo se puede escribir en Cantidad.");
    }
    // Se puede corregir y volver a cargar; lo que no se admite es el mismo archivo.
    await sinRepetir(con, zona, hash, 0);
    if (req.query.reemplazar !== "1" && (await ultimoCargado(con, zona.id, "RECONTEO", zona.ronda))) {
      throw new ErrorDatos(409, "Ya hay un reconteo cargado en esta ronda.");
    }
    await guardarCarga(con, req, zona, { origen, tipo: "RECONTEO", hash, filas });
  });
  success(req, res, 200, { productos: filas.length });
});

export const validarReconteo = ruta(async (req, res) => {
  const r = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    if (zona.estado !== ESTADOS.RECONTEO) throw new ErrorDatos(409, "La zona no espera un reconteo.");
    const carga = await ultimoCargado(con, zona.id, "RECONTEO", zona.ronda);
    if (!carga) throw new ErrorDatos(409, "Carga primero el archivo de reconteo.");
    const productos = await detalleActual(con, zona);
    const pendientes = productos.filter((p) => p.final === null);
    const actual = new Map(carga.filas.map((f) => [f.codigo, f.cantidad]));
    const anterior = new Map(pendientes.map((p) => [
      p.codigo, p.reconteos.filter((x) => x !== null).at(-1) ?? null]));
    const finales = new Map(
      resolver(pendientes, actual, anterior).resueltas.map((p) => [p.codigo, p.final]));
    return guardarResultado(con, req, zona, zona.ronda + 1, productos.map((p) =>
      p.final !== null ? p : {
        ...p,
        reconteos: [...p.reconteos, actual.get(p.codigo) ?? null],
        final: finales.get(p.codigo) ?? null,
      }));
  });
  success(req, res, 200, r);
});

export const descargarFinal = ruta(async (req, res) => {
  const buffer = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    if (zona.estado !== ESTADOS.VALIDADO) {
      throw new ErrorDatos(409, "La zona todavía no está validada.");
    }
    const filas = await detalleActual(con, zona);
    const archivo = await crearFinal(filas);
    await con.query(
      `INSERT INTO invprod_archivo (id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)
       VALUES (?, 'FINAL', ?, 'EXPORTADO', ?, 'Inventario_OK.xlsx', ?, ?)`,
      [zona.id, zona.ronda, sha(archivo), JSON.stringify(filas), req.user.id_usuario]);
    return archivo;
  });
  res.type(MIME_XLSX).send(buffer);
});
