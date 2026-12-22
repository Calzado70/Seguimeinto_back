/* Gian Carlos ADSO */
import { randomUUID, createHash } from "node:crypto";
import poolBetrost from "../config/mysql.db.js";
import { success } from "../messages/browser.js";
import { registrarAuditoria } from "../utils/auditoria.js";
import {
  ErrorDatos, ruta, transaccion, zonaBloqueada, zonaAbierta, filasConteo, esMateriaPrima,
} from "../invprod/comun.js";
import { ESTADOS, clave, comparar, resolver, normalizarCodigo } from "../invprod/reglas.js";
import { filasConteoMateria, infoMateria } from "../invprod/materia.js";
import { crearDiferencias, crearFinal, leer } from "../invprod/excel.js";
import { MIME_XLSX } from "./controller.invprod.captura.js";

const sha = (b) => createHash("sha256").update(b).digest("hex");

// El orden de las filas no importa; el contenido sí.
const huella = (filas, campos) =>
  JSON.stringify(filas.map((f) => campos.map((c) => (typeof f[c] === "string" ? f[c].trim() : f[c]))).map((f) => JSON.stringify(f)).sort());
const CAMPOS_CONTEO = ["pareja", "conteo", "zona", "sku", "referencia", "codigo", "talla", "cantidad", "fecha"];
// Materia Prima: la unidad va en `sku`. Referencia y descripción son informativas.
const CAMPOS_CONTEO_MP = CAMPOS_CONTEO.filter((c) => c !== "referencia");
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

const sinTildes = (t) => String(t ?? "").normalize("NFD").replace(/[̀-ͯ]/g, "").trim().toUpperCase();

/**
 * Excel de Inventario Inicial: no trae marca, así que no se puede comparar con
 * lo exportado. Se toman solo las filas de esta zona y del conteo indicado.
 */
function filasExternas(filas, zona, n) {
  const deZona = filas.filter((f) => sinTildes(f.zona) === sinTildes(zona.nombre));
  if (!deZona.length) {
    const zonas = [...new Set(filas.map((f) => f.zona).filter(Boolean))].join(", ") || "ninguna";
    throw new ErrorDatos(400, `El archivo no tiene filas de la zona ${zona.nombre}. Zonas en el archivo: ${zonas}.`);
  }
  const otroConteo = deZona.find((f) => f.conteo !== Number(n));
  if (otroConteo) {
    throw new ErrorDatos(400,
      `El archivo tiene filas del Conteo ${otroConteo.conteo} en ${zona.nombre}. Cárgalo en el Conteo que corresponde.`);
  }
  const limpias = deZona.map((f, i) => {
    const codigo = normalizarCodigo(f.codigo);
    if (!codigo) throw new ErrorDatos(400, `Fila ${i + 1} de ${zona.nombre}: falta el código.`);
    if (!f.pareja) throw new ErrorDatos(400, `Código ${codigo}: falta la pareja.`);
    if (f.cantidad === null) throw new ErrorDatos(400, `Código ${codigo}: falta la cantidad.`);
    return { ...f, codigo, sku: f.sku || "N/A", referencia: f.referencia || "N/A" };
  });
  return { filas: limpias, ignoradas: filas.length - deZona.length };
}

async function sinRepetir(con, zona, hash, idOrigen) {
  const [[r]] = await con.query(
    `SELECT id FROM invprod_archivo WHERE id_zona = ? AND sentido = 'CARGADO'
     AND ronda = ? AND (sha256 = ? OR id_origen = ?) LIMIT 1`, [zona.id, zona.ronda, hash, idOrigen]);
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
    tabla: "invprod_resultado", accion: ronda === zona.ronda_base ? "COMPARAR" : "VALIDAR_RECONTEO",
    id_registro: zona.id, datos_despues: { ronda, productos: productos.length, pendientes },
  });
  return { estado, ronda, pendientes };
}

export const verValidacion = ruta(async (req, res) => {
  const [[zona]] = await poolBetrost.query("SELECT * FROM invprod_zona WHERE id = ?", [req.params.id]);
  if (!zona) throw new ErrorDatos(404, "La zona no existe.");
  const mp = await esMateriaPrima(poolBetrost, zona.id);
  const productos = (await detalleActual(poolBetrost, zona)) || [];
  const diferencias = productos.filter((p) => p.final === null);
  const [archivos] = await poolBetrost.query(
    `SELECT a.tipo, a.ronda, a.sentido, a.fecha, u.nombre AS usuario,
            (a.sentido = 'CARGADO' AND a.id_origen IS NULL AND a.tipo IN ('CONTEO_1','CONTEO_2')) AS externo
     FROM invprod_archivo a LEFT JOIN usuarios u ON u.id_usuario = a.id_usuario
     WHERE a.id_zona = ? ORDER BY a.id DESC`, [zona.id]);
  // En Materia Prima la talla es libre y no hay SKU: no se avisa.
  const advertencias = mp ? [] : productos.flatMap((p) => [
    ...(p.sku === "N/A" ? [`${p.codigo}: no tiene SKU registrado.`] : []),
    ...(/^\d{2}$/.test(p.talla) ? [] : [`${p.codigo}: la talla "${p.talla}" no es un número.`]),
  ]);
  const cargado = (tipo, ronda) =>
    archivos.some((a) => a.tipo === tipo && a.ronda === ronda && a.sentido === "CARGADO");
  success(req, res, 200, {
    estado: zona.estado, ronda: zona.ronda, materia: mp, archivos, diferencias, advertencias,
    cargados: {
      // Una zona reactivada empieza en ronda_base: los conteos de antes quedan en el historial.
      conteo1: cargado("CONTEO_1", zona.ronda_base), conteo2: cargado("CONTEO_2", zona.ronda_base),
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
  // Materia Prima solo acepta su propio Excel, siempre con la marca del sistema.
  const mp = await esMateriaPrima(poolBetrost, req.params.id);
  const subida = await leerSubida(req, mp ? "CONTEO_MP" : "CONTEO");
  const campos = mp ? CAMPOS_CONTEO_MP : CAMPOS_CONTEO;
  const r = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaAbierta(con, req.params.id);
    if (zona.estado !== ESTADOS.CONTEOS && zona.estado !== ESTADOS.VALIDACION) {
      throw new ErrorDatos(409, "La zona ya fue comparada. Los conteos no se pueden cambiar.");
    }
    let origen, filas, ignoradas = 0;
    if (subida.token) {
      origen = await origenValido(con, zona, subida.token, tipo);
      if (huella(subida.filas, campos) !== huella(origen.filas, campos)) {
        throw new ErrorDatos(400, "El archivo fue modificado después de exportarlo.");
      }
      filas = mp ? origen.filas : subida.filas;
    } else {
      // Inventario Inicial: sin origen. Queda en el historial como externo.
      origen = { id: null };
      ({ filas, ignoradas } = filasExternas(subida.filas, zona, n));
    }
    await sinRepetir(con, zona, subida.hash, origen.id ?? 0);
    await guardarCarga(con, req, zona, { origen, tipo, hash: subida.hash, filas });
    const otro = await ultimoCargado(con, zona.id, n === "1" ? "CONTEO_2" : "CONTEO_1", zona.ronda_base);
    await cambiarEstado(con, zona, otro ? ESTADOS.VALIDACION : ESTADOS.CONTEOS);
    return { productos: filas.length, ignoradas, externo: !subida.token };
  });
  success(req, res, 200, r);
});

export const compararConteos = ruta(async (req, res) => {
  const r = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaAbierta(con, req.params.id);
    if (zona.estado === ESTADOS.CONTEOS) throw new ErrorDatos(409, "Carga primero los dos conteos.");
    if (zona.estado !== ESTADOS.VALIDACION) throw new ErrorDatos(409, "La zona ya fue comparada.");
    const mp = await esMateriaPrima(con, zona.id);
    const cargas = [];
    for (const n of [1, 2]) {
      const carga = await ultimoCargado(con, zona.id, `CONTEO_${n}`, zona.ronda_base);
      cargas.push(carga.filas);
      // Inventario Inicial no guarda lecturas aquí: no hay con qué compararlo.
      if (carga.id_origen === null) continue;
      // Si alguien escaneó después de exportar, el archivo ya no está completo.
      // También cuenta un cambio de talla (SKU 444 en TERMINADA) y, en Materia Prima, de UM.
      const actuales = mp ? await filasConteoMateria(con, zona, n) : await filasConteo(con, zona.id, n);
      const campos = ["pareja", "codigo", "sku", "cantidad", "talla"];
      if (huella(actuales, campos) !== huella(carga.filas, campos)) {
        const cambios = mp ? " o cambios de UM" : zona.tipo === "TERMINADA" ? " o cambios de talla" : "";
        throw new ErrorDatos(409, `Hay lecturas nuevas${cambios} en el Conteo ${n}. Expórtalo y cárgalo otra vez.`);
      }
    }
    const { iguales, diferencias, errores } = comparar(...cargas);
    if (errores.length) throw new ErrorDatos(400, errores.join(" "));
    return guardarResultado(con, req, zona, zona.ronda_base, [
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
    const archivo = await crearDiferencias({ token, filas, materia: await esMateriaPrima(con, zona.id) });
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
  const mp = await esMateriaPrima(poolBetrost, req.params.id);
  const { token, filas, hash } = await leerSubida(req, mp ? "RECONTEO_MP" : "RECONTEO");
  await transaccion(poolBetrost, async (con) => {
    const zona = await zonaAbierta(con, req.params.id);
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
    const zona = await zonaAbierta(con, req.params.id);
    if (zona.estado !== ESTADOS.RECONTEO) throw new ErrorDatos(409, "La zona no espera un reconteo.");
    const carga = await ultimoCargado(con, zona.id, "RECONTEO", zona.ronda);
    if (!carga) throw new ErrorDatos(409, "Carga primero el archivo de reconteo.");
    const productos = await detalleActual(con, zona);
    const pendientes = productos.filter((p) => p.final === null);
    const actual = new Map(carga.filas.map((f) => [clave(f), f.cantidad]));
    const anterior = new Map(pendientes.map((p) => [
      clave(p), p.reconteos.filter((x) => x !== null).at(-1) ?? null]));
    const finales = new Map(
      resolver(pendientes, actual, anterior).resueltas.map((p) => [clave(p), p.final]));
    return guardarResultado(con, req, zona, zona.ronda + 1, productos.map((p) =>
      p.final !== null ? p : {
        ...p,
        reconteos: [...p.reconteos, actual.get(clave(p)) ?? null],
        final: finales.get(clave(p)) ?? null,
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
    const mp = await esMateriaPrima(con, zona.id);
    let filas = await detalleActual(con, zona);
    if (mp) {
      // La UM y la talla son las validadas; solo se agregan referencia y descripción.
      const info = await infoMateria(con, zona.id_inventario, zona.id, filas.map((f) => f.codigo));
      filas = filas.map((f) => {
        const { referencia, descripcion } = info.get(f.codigo);
        return { ...f, referencia, descripcion };
      });
    }
    const archivo = await crearFinal(filas, mp);
    await con.query(
      `INSERT INTO invprod_archivo (id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)
       VALUES (?, 'FINAL', ?, 'EXPORTADO', ?, 'Inventario_OK.xlsx', ?, ?)`,
      [zona.id, zona.ronda, sha(archivo), JSON.stringify(filas), req.user.id_usuario]);
    return archivo;
  });
  res.type(MIME_XLSX).send(buffer);
});
