/* Gian Carlos ADSO */
import { randomUUID, createHash } from "node:crypto";
import poolBetrost from "../config/mysql.db.js";
import { success } from "../messages/browser.js";
import { registrarAuditoria } from "../utils/auditoria.js";
import {
  ErrorDatos, ruta, transaccion, zonaBloqueada, zonaAbierta, filasConteo, esMateriaPrima,
} from "../invprod/comun.js";
import {
  ESTADOS, sumar, restar, normalizarCantidad, normalizarCodigo, tallaValida, tallaMinima, mensajeTalla,
  SKU_TALLA_LIBRE, TALLA_LIBRE_MIN, TALLA_LIBRE_MAX,
} from "../invprod/reglas.js";
import { crearConteo } from "../invprod/excel.js";
import {
  lecturasPendientes, buscarPendiente, yaAsignada, cantidadPendiente, asignarSku,
} from "../invprod/pendientes.js";
import { NA, infoMateria, guardarProductoManual, lecturasMateria, filasConteoMateria } from "../invprod/materia.js";

// Zonas fijas: no se renombran ni se borran. Se reconocen por la columna
// `tipo`, no por el nombre, para que una zona creada con un nombre parecido
// no cambie de comportamiento.
export const ZONAS_TERMINADAS = ["TERMINADA 1", "TERMINADA 2", "TERMINADA 3", "TERMINADA 4"];
const ZONAS_MATERIA = ["A1", "A2", "A3", "A4"]; // iniciales: el administrador puede cambiarlas
const PAREJAS = Array.from({ length: 12 }, (_, i) => `Pareja ${i + 1}`);
const TABLAS = { zonas: "invprod_zona", parejas: "invprod_pareja" };
const UUID = /^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i;

export const MIME_XLSX = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";

function nombreValido(valor) {
  const nombre = typeof valor === "string" ? valor.trim() : "";
  if (!nombre || nombre.length > 100) {
    throw new ErrorDatos(400, "El nombre es obligatorio (máximo 100 letras).");
  }
  return nombre;
}

async function existeInventario(id) {
  const [[inv]] = await poolBetrost.query("SELECT id FROM invprod_inventario WHERE id = ?", [id]);
  if (!inv) throw new ErrorDatos(404, "El inventario no existe.");
}

const TIPOS_INVENTARIO = ["PRODUCCION", "MATERIA_PRIMA"];

// ?tipo=PRODUCCION o MATERIA_PRIMA filtra; sin tipo, todos (el validador).
export const listarInventarios = ruta(async (req, res) => {
  const tipo = req.query.tipo;
  if (tipo !== undefined && !TIPOS_INVENTARIO.includes(tipo)) throw new ErrorDatos(400, "Tipo de inventario no válido.");
  const [filas] = await poolBetrost.query(
    `SELECT * FROM invprod_inventario ${tipo ? "WHERE tipo = ?" : ""} ORDER BY id DESC`, tipo ? [tipo] : []);
  success(req, res, 200, filas);
});

export const crearInventario = ruta(async (req, res) => {
  const nombre = nombreValido(req.body.nombre);
  const tipo = req.body.tipo ?? "PRODUCCION";
  if (!TIPOS_INVENTARIO.includes(tipo)) throw new ErrorDatos(400, "Tipo de inventario no válido.");
  const id = await transaccion(poolBetrost, async (con) => {
    const [r] = await con.query(
      "INSERT INTO invprod_inventario (nombre, tipo, id_usuario) VALUES (?, ?, ?)", [nombre, tipo, req.user.id_usuario]);
    // Las zonas TERMINADA son de Producción.
    const zonas = tipo === "PRODUCCION"
      ? ZONAS_TERMINADAS.map((z) => [r.insertId, z, "TERMINADA"])
      : ZONAS_MATERIA.map((z) => [r.insertId, z, "NORMAL"]);
    await con.query("INSERT INTO invprod_zona (id_inventario, nombre, tipo) VALUES ?", [zonas]);
    await con.query("INSERT INTO invprod_pareja (id_inventario, nombre) VALUES ?",
      [PAREJAS.map((p) => [r.insertId, p])]);
    await registrarAuditoria(con, req, {
      tabla: "invprod_inventario", accion: "CREAR", id_registro: r.insertId, datos_despues: { nombre, tipo },
    });
    return r.insertId;
  });
  success(req, res, 201, { id, nombre, tipo });
});

// Zonas y parejas se administran igual.
export const listar = (tipo) => ruta(async (req, res) => {
  await existeInventario(req.params.id);
  // Las zonas fijas van primero.
  const orden = tipo === "zonas" ? "tipo <> 'TERMINADA', id" : "id";
  const [filas] = await poolBetrost.query(
    `SELECT * FROM ${TABLAS[tipo]} WHERE id_inventario = ? ORDER BY ${orden}`, [req.params.id]);
  success(req, res, 200, filas);
});

async function noEsFija(tipo, req) {
  if (tipo !== "zonas") return;
  const [[zona]] = await poolBetrost.query(
    "SELECT tipo FROM invprod_zona WHERE id = ? AND id_inventario = ?", [req.params.idItem, req.params.id]);
  if (zona?.tipo === "TERMINADA") {
    throw new ErrorDatos(409, "Las zonas TERMINADA son fijas: no se pueden renombrar ni eliminar.");
  }
}

export const crear = (tipo) => ruta(async (req, res) => {
  await existeInventario(req.params.id);
  const nombre = nombreValido(req.body.nombre);
  const [r] = await poolBetrost.query(
    `INSERT INTO ${TABLAS[tipo]} (id_inventario, nombre) VALUES (?, ?)`, [req.params.id, nombre]);
  await registrarAuditoria(poolBetrost, req, {
    tabla: TABLAS[tipo], accion: "CREAR", id_registro: r.insertId, datos_despues: { nombre },
  });
  success(req, res, 201, { id: r.insertId, nombre });
});

export const renombrar = (tipo) => ruta(async (req, res) => {
  const nombre = nombreValido(req.body.nombre);
  await noEsFija(tipo, req);
  const [r] = await poolBetrost.query(
    `UPDATE ${TABLAS[tipo]} SET nombre = ? WHERE id = ? AND id_inventario = ?`,
    [nombre, req.params.idItem, req.params.id]);
  if (!r.affectedRows) throw new ErrorDatos(404, "No existe en este inventario.");
  await registrarAuditoria(poolBetrost, req, {
    tabla: TABLAS[tipo], accion: "MODIFICAR", id_registro: Number(req.params.idItem), datos_despues: { nombre },
  });
  success(req, res, 200, { nombre });
});

// Las llaves foráneas impiden borrar si hay lecturas o archivos.
export const borrar = (tipo) => ruta(async (req, res) => {
  await noEsFija(tipo, req);
  const [r] = await poolBetrost.query(
    `DELETE FROM ${TABLAS[tipo]} WHERE id = ? AND id_inventario = ?`, [req.params.idItem, req.params.id]);
  if (!r.affectedRows) throw new ErrorDatos(404, "No existe en este inventario.");
  await registrarAuditoria(poolBetrost, req, {
    tabla: TABLAS[tipo], accion: "ELIMINAR", id_registro: Number(req.params.idItem),
  });
  success(req, res, 200, {});
});

function conteoValido(valor) {
  const n = Number(valor);
  if (n !== 1 && n !== 2) throw new ErrorDatos(400, "El conteo debe ser 1 o 2.");
  return n;
}

export const listarLecturas = ruta(async (req, res) => {
  const conteo = conteoValido(req.query.conteo);
  if (await esMateriaPrima(poolBetrost, req.params.id)) {
    const [[zona]] = await poolBetrost.query(
      "SELECT id, id_inventario FROM invprod_zona WHERE id = ?", [req.params.id]);
    return success(req, res, 200,
      await lecturasMateria(poolBetrost, zona, conteo, Number(req.query.id_pareja) || 0));
  }
  const pareja = Number(req.query.id_pareja) || 0;
  const [[zona]] = await poolBetrost.query("SELECT tipo FROM invprod_zona WHERE id = ?", [req.params.id]);
  const terminada = zona?.tipo === "TERMINADA";
  // Las dos consultas ven la misma foto de la base: si alguien asigna un SKU
  // entre una y otra, la lectura no sale repetida ni se pierde.
  const filas = await transaccion(poolBetrost, async (con) => {
    const [conSku] = await con.query(
      `SELECT codigo, sku, MAX(referencia) AS referencia, MAX(talla) AS talla,
              SUM(cantidad) AS cantidad, MAX(fecha) AS fecha, MAX(id) AS ultima
       FROM invprod_lectura WHERE id_zona = ? AND conteo = ? AND id_pareja = ?${terminada ? " AND sku <> ''" : ""}
       GROUP BY codigo, sku HAVING SUM(cantidad) > 0 ORDER BY MAX(id) DESC`,
      [req.params.id, conteo, pareja]);
    if (!terminada) return conSku.map(({ ultima, ...f }) => f);
    // En TERMINADA cada lectura sin SKU es una fila, con su `id` para poder cambiarla.
    const sinSku = await lecturasPendientes(con, req.params.id, conteo, pareja);
    return [...conSku, ...sinSku.map(({ guardada, ...f }) => ({ ...f, ultima: f.id }))]
      .sort((a, b) => b.ultima - a.ultima).map(({ ultima, ...f }) => f);
  });
  success(req, res, 200, filas);
});

function skuValido(valor) {
  const sku = String(valor ?? "").trim().toUpperCase();
  if (!sku) throw new ErrorDatos(400, "Escribe el SKU.");
  if (sku.length > 100 || !/^[A-Z0-9._\/-]+$/.test(sku)) throw new ErrorDatos(400, "El SKU no es válido.");
  return sku;
}

/** Referencias del catálogo para un SKU. El catálogo tiene espacios al final. */
async function buscarEnCatalogo(con, sku) {
  const [filas] = await con.query(
    `SELECT DISTINCT TRIM(sku) AS sku, TRIM(referencia) AS referencia FROM catalogo_productos
     WHERE TRIM(sku) = ? AND estado = 'ACTIVO' AND TRIM(referencia) <> ''
     ORDER BY referencia`, [sku]);
  if (!filas.length) throw new ErrorDatos(404, `No se encontró el producto con SKU ${sku}.`);
  return { sku: filas[0].sku, referencias: filas.map((f) => f.referencia) };
}

export const MENSAJE_SKU_AJENO =
  "El SKU ingresado no está asociado al código de barras escaneado. Verifica el SKU e intenta nuevamente.";

/**
 * SKU del catálogo asociados a un código de barras, sin importar la talla.
 * Código base = el código sin los dos últimos dígitos (la talla). Un SKU está
 * asociado si su referencia empieza por el código base (CI0720010 → 701 con
 * CI0720010069P), o si el catálogo o sku_productos lo tienen con ese código
 * base en otra talla. Devuelve Map(SKU en mayúsculas → Set de referencias).
 */
async function skusDelCodigo(con, codigo) {
  const base = codigo.slice(0, -2);
  const mapa = new Map();
  const agregar = (sku, referencia) => {
    const clave = String(sku ?? "").trim().toUpperCase();
    if (!clave || clave === "NA" || clave === "N/A") return;
    if (!mapa.has(clave)) mapa.set(clave, new Set());
    if (referencia) mapa.get(clave).add(String(referencia).trim().toUpperCase());
  };
  // `base` solo tiene letras y números: no trae comodines de LIKE.
  const [catalogo] = await con.query(
    `SELECT DISTINCT TRIM(sku) AS sku, TRIM(referencia) AS referencia FROM catalogo_productos
     WHERE estado = 'ACTIVO' AND (TRIM(referencia) LIKE CONCAT(?, '%') OR TRIM(codigo_barras) LIKE CONCAT(?, '__'))`,
    [base, base]);
  catalogo.forEach((f) => agregar(f.sku, f.referencia));
  const [extra] = await con.query(
    "SELECT DISTINCT TRIM(sku) AS sku FROM sku_productos WHERE codigo LIKE CONCAT(?, '__')", [base]);
  extra.forEach((f) => agregar(f.sku));
  return mapa;
}

/**
 * Referencias que se pueden usar con ese SKU en ese código. Lanza si el SKU
 * no está asociado al código escaneado.
 */
async function referenciasPermitidas(con, codigo, cat) {
  const asociados = await skusDelCodigo(con, codigo);
  if (!asociados.size) {
    throw new ErrorDatos(400,
      `El código ${codigo} no tiene SKU asociados en el catálogo. No se puede validar el SKU.`);
  }
  const propias = asociados.get(cat.sku.toUpperCase());
  if (!propias) throw new ErrorDatos(400, MENSAJE_SKU_AJENO);
  // Si el SKU tiene varias referencias, se dejan las de este producto.
  const filtradas = cat.referencias.filter((r) => propias.has(r.toUpperCase()));
  return filtradas.length ? filtradas : cat.referencias;
}

// Con ?codigo= se valida que el SKU sea de ese producto y se filtran las referencias.
export const consultarSku = ruta(async (req, res) => {
  const cat = await buscarEnCatalogo(poolBetrost, skuValido(req.params.sku));
  const codigo = normalizarCodigo(req.query.codigo);
  if (codigo) cat.referencias = await referenciasPermitidas(poolBetrost, codigo, cat);
  success(req, res, 200, cat);
});

/** Zona TERMINADA: el SKU se digita y la referencia sale del catálogo. */
async function productoPorSku(con, codigo, sku, referenciaElegida) {
  const cat = await buscarEnCatalogo(con, sku);
  const referencias = await referenciasPermitidas(con, codigo, cat);
  let referencia = referencias.length === 1 ? referencias[0] : null;
  if (referenciaElegida !== undefined && referenciaElegida !== null && referenciaElegida !== "") {
    const elegida = String(referenciaElegida).trim();
    referencia = referencias.find((r) => r.toUpperCase() === elegida.toUpperCase());
    if (!referencia) throw new ErrorDatos(400, `La referencia ${elegida} no pertenece al SKU ${cat.sku}.`);
  }
  if (!referencia) {
    throw new ErrorDatos(400, `El SKU ${cat.sku} tiene varias referencias: escoge una.`);
  }
  return { sku: cat.sku, referencia, talla: codigo.slice(-2), advertencias: [] };
}

async function datosProducto(con, codigo) {
  const [[cat]] = await con.query(
    "SELECT sku, referencia FROM catalogo_productos WHERE codigo_barras = ? AND estado = 'ACTIVO' LIMIT 1", [codigo]);
  const [[extra]] = cat ? [[null]] : await con.query(
    "SELECT sku FROM sku_productos WHERE codigo = ? LIMIT 1", [codigo]);
  // El catálogo tiene valores con espacios al final.
  const encontrado = String(cat?.sku || extra?.sku || "").trim();
  const sku = encontrado && encontrado !== "NA" ? encontrado : "N/A";
  const talla = codigo.slice(-2);
  const advertencias = [];
  if (sku === "N/A") advertencias.push("El código no tiene SKU registrado.");
  return { sku, referencia: String(cat?.referencia || "").trim() || "N/A", talla, advertencias };
}

/**
 * `calcular(actual)` devuelve cuánto sumar a la cantidad que ya hay.
 * Materia Prima (`mp`): el producto es el código; referencia, descripción, talla
 * y UM salen del catálogo (o N/A) y no hay regla de talla de 33 a 48.
 */
async function guardarLectura(req, calcular, accion, mp = false) {
  const { uuid, id_pareja } = req.body;
  const conteo = conteoValido(req.body.conteo);
  const codigo = normalizarCodigo(req.body.codigo);
  if (!UUID.test(uuid || "")) throw new ErrorDatos(400, "Falta el identificador de la lectura.");
  if (codigo.length < 3 || codigo.length > 50) throw new ErrorDatos(400, "El código no es válido.");

  return transaccion(poolBetrost, async (con) => {
    const zona = await zonaAbierta(con, req.params.id);
    const terminada = zona.tipo === "TERMINADA";
    // Solo al registrar: editar o borrar un registro que ya existe sigue permitido.
    const minima = tallaMinima(zona);
    if (!mp && !accion && !tallaValida(codigo, minima)) throw new ErrorDatos(400, mensajeTalla(minima));
    // Un reenvío por mala red no suma dos veces.
    const [[previa]] = await con.query("SELECT sku, referencia, talla FROM invprod_lectura WHERE uuid = ?", [uuid]);
    if (previa) return { codigo, advertencias: [], ...previa };

    if (zona.estado !== ESTADOS.CONTEOS && zona.estado !== ESTADOS.VALIDACION) {
      throw new ErrorDatos(409, "La zona ya fue comparada. No admite más lecturas.");
    }
    const [[pareja]] = await con.query(
      "SELECT id FROM invprod_pareja WHERE id = ? AND id_inventario = ?", [id_pareja, zona.id_inventario]);
    if (!pareja) throw new ErrorDatos(404, "La pareja no pertenece a este inventario.");

    // Zona normal: el producto es el código. Zona TERMINADA: código + SKU digitado.
    // Sin SKU, cada escaneo es una fila nueva pendiente ("").
    let sku = null;
    if (terminada) sku = String(req.body.sku ?? "").trim() ? skuValido(req.body.sku) : "";
    if (sku === "" && accion) {
      // Editar o borrar una fila pendiente: solo esa lectura.
      const contexto = { zona, conteo, pareja };
      const { pendiente, asignada } = await buscarPendiente(con, { ...contexto, id: req.body.id_lectura, codigo });
      if (asignada) throw yaAsignada(asignada.sku);
      await cantidadPendiente(con, req, pendiente, contexto,
        sumar(pendiente.cantidad, calcular(pendiente.cantidad)));
      return { codigo, sku: "", referencia: "", talla: pendiente.talla, advertencias: [] };
    }
    const filtro = terminada ? " AND sku = ?" : "";
    const clave = [zona.id, conteo, pareja.id, codigo, ...(terminada ? [sku] : [])];
    const [[{ total }]] = await con.query(
      `SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura
       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ?${filtro}`, clave);
    // Lo que ya se registró en la zona manda: conserva SKU, referencia y talla.
    // Primero lo del mismo conteo: con el SKU 444 cada conteo escoge su talla.
    const [[anterior]] = await con.query(
      `SELECT sku, referencia, talla FROM invprod_lectura
       WHERE id_zona = ? AND codigo = ?${filtro} ORDER BY conteo = ? DESC, id LIMIT 1`,
      [zona.id, codigo, ...(terminada ? [sku] : []), conteo]);

    let producto;
    if (mp) {
      const leer = async () => (await infoMateria(con, zona.id_inventario, zona.id, [codigo])).get(codigo);
      producto = await leer();
      // Lo escrito a mano al registrar solo llena lo que falta: no cambia un dato del catálogo.
      const escrito = Object.fromEntries((accion ? [] : producto.editables)
        .filter((c) => String(req.body[c] ?? "").trim()).map((c) => [c, req.body[c]]));
      if (Object.keys(escrito).length) {
        await guardarProductoManual(con, req, zona.id_inventario, codigo, escrito);
        producto = await leer();
      }
      const incompleto = producto.editables.some((c) => producto[c] === NA);
      producto.advertencias = !accion && !producto.enCatalogo && incompleto
        ? ["No está en el catálogo. Puedes escribir la referencia y la descripción en la tabla."] : [];
    } else if (!terminada) {
      producto = await datosProducto(con, codigo);
      Object.assign(producto, anterior || {});
    } else if (sku === "") {
      // Sin SKU todavía: la fila queda pendiente y se completa en la tabla.
      producto = { sku: "", referencia: "", talla: codigo.slice(-2), advertencias: [] };
    } else if (anterior) {
      const elegida = String(req.body.referencia ?? "").trim();
      if (elegida && elegida.toUpperCase() !== anterior.referencia.toUpperCase()) {
        throw new ErrorDatos(409,
          `El código ${codigo} con SKU ${anterior.sku} ya se registró con la referencia ${anterior.referencia}.`);
      }
      producto = { ...anterior, advertencias: [] };
    } else {
      producto = await productoPorSku(con, codigo, sku, req.body.referencia);
    }

    const cambio = calcular(Number(total));
    if (cambio !== 0) {
      // Lo escrito a mano vive en invprod_producto_mp: así se puede corregir después.
      const guardado = (campo) => (producto.editables?.includes(campo) ? NA : producto[campo] ?? null);
      await con.query(
        `INSERT INTO invprod_lectura
           (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, descripcion, talla, cantidad, id_usuario)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [uuid, zona.id, conteo, pareja.id, codigo, producto.sku, guardado("referencia"), guardado("descripcion"),
          producto.talla, cambio, req.user?.id_usuario ?? null]);
      if (accion) {
        await registrarAuditoria(con, req, {
          tabla: "invprod_lectura", accion, id_registro: zona.id,
          datos_antes: { codigo, sku: producto.sku, conteo, id_pareja, cantidad: Number(total) },
          datos_despues: { cantidad: sumar(total, cambio) },
        });
      }
    }
    return { codigo, ...producto };
  });
}

function cantidadPositiva(valor, mp) {
  let n;
  try {
    n = normalizarCantidad(valor, mp);
  } catch (e) {
    throw new ErrorDatos(400, e.message);
  }
  if (!n) throw new ErrorDatos(400, "La cantidad debe ser mayor a 0.");
  return n;
}

export const agregarLectura = ruta(async (req, res) => {
  const mp = await esMateriaPrima(poolBetrost, req.params.id);
  const cantidad = cantidadPositiva(req.body.cantidad, mp);
  success(req, res, 200, await guardarLectura(req, () => cantidad, null, mp));
});

export const editarLectura = ruta(async (req, res) => {
  const mp = await esMateriaPrima(poolBetrost, req.params.id);
  const meta = cantidadPositiva(req.body.cantidad_total, mp);
  success(req, res, 200, await guardarLectura(req, (actual) => restar(meta, actual), "MODIFICAR", mp));
});

export const borrarLectura = ruta(async (req, res) => {
  const mp = await esMateriaPrima(poolBetrost, req.params.id);
  success(req, res, 200, await guardarLectura(req, (actual) => restar(0, actual), "ELIMINAR", mp));
});

/**
 * Zona TERMINADA: escribe o cambia el SKU de una fila de la tabla.
 * - Fila pendiente (sin SKU): se le pone a esa lectura, que se suma con las del
 *   mismo código y SKU.
 * - Fila que ya tenía SKU: se resta la cantidad del SKU anterior y se suma al nuevo.
 */
export const cambiarSku = ruta(async (req, res) => {
  const { uuid, id_pareja } = req.body;
  const conteo = conteoValido(req.body.conteo);
  const codigo = normalizarCodigo(req.body.codigo);
  if (!UUID.test(uuid || "")) throw new ErrorDatos(400, "Falta el identificador de la lectura.");
  const antes = String(req.body.sku_anterior ?? "").trim();
  const nuevo = skuValido(req.body.sku);

  const r = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaAbierta(con, req.params.id);
    if (zona.tipo !== "TERMINADA") throw new ErrorDatos(409, "El SKU solo se escribe en las zonas TERMINADA.");
    const [[previa]] = await con.query("SELECT sku, referencia, talla FROM invprod_lectura WHERE uuid = ?", [uuid]);
    if (previa) return { codigo, ...previa };
    if (zona.estado !== ESTADOS.CONTEOS && zona.estado !== ESTADOS.VALIDACION) {
      throw new ErrorDatos(409, "La zona ya fue comparada. No admite cambios.");
    }
    const [[pareja]] = await con.query(
      "SELECT id FROM invprod_pareja WHERE id = ? AND id_inventario = ?", [id_pareja, zona.id_inventario]);
    if (!pareja) throw new ErrorDatos(404, "La pareja no pertenece a este inventario.");

    const fila = [zona.id, conteo, pareja.id, codigo];
    const contexto = { zona, conteo, pareja };
    let pendiente = null;
    let total = 0;
    if (!antes) {
      const r = await buscarPendiente(con, { ...contexto, id: req.body.id_lectura, codigo });
      // Doble clic o reenvío por mala red: ya quedó con ese SKU.
      if (r.asignada?.sku.toUpperCase() === nuevo) return { codigo, ...r.asignada };
      if (r.asignada) throw yaAsignada(r.asignada.sku);
      pendiente = r.pendiente;
    } else {
      [[{ total }]] = await con.query(
        `SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura
         WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku = ?`, [...fila, antes]);
    }
    if (!pendiente && Number(total) <= 0) throw new ErrorDatos(404, "Ese registro ya no está en la tabla. Recarga.");

    // Si el código ya tiene ese SKU en la zona, se conserva su referencia.
    const [[existente]] = await con.query(
      `SELECT sku, referencia, talla FROM invprod_lectura
       WHERE id_zona = ? AND codigo = ? AND sku = ? AND sku <> ''
       ORDER BY conteo = ? DESC, id LIMIT 1`, [zona.id, codigo, nuevo, conteo]);
    let producto;
    if (existente) {
      await referenciasPermitidas(con, codigo, await buscarEnCatalogo(con, nuevo));
      const elegida = String(req.body.referencia ?? "").trim();
      if (elegida && elegida.toUpperCase() !== existente.referencia.toUpperCase()) {
        throw new ErrorDatos(409,
          `El código ${codigo} con SKU ${existente.sku} ya se registró con la referencia ${existente.referencia}.`);
      }
      producto = existente;
    } else {
      const { advertencias, ...datos } = await productoPorSku(con, codigo, nuevo, req.body.referencia);
      producto = datos;
    }
    if (pendiente) {
      await asignarSku(con, req, pendiente, contexto, producto);
      return { codigo, ...producto };
    }
    if (producto.sku.toUpperCase() === antes.toUpperCase()) return { codigo, ...producto };

    const quien = req.user?.id_usuario ?? null;
    const insertar = (id, p, cantidad) => con.query(
      `INSERT INTO invprod_lectura
         (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad, id_usuario)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [id, ...fila, p.sku, p.referencia, p.talla, cantidad, quien]);
    const [[viejo]] = await con.query(
      `SELECT referencia, talla FROM invprod_lectura
       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku = ? ORDER BY id LIMIT 1`,
      [...fila, antes]);
    await insertar(uuid, { sku: antes, ...viejo }, -Number(total));
    await insertar(randomUUID(), producto, Number(total));
    await registrarAuditoria(con, req, {
      tabla: "invprod_lectura", accion: "MODIFICAR", id_registro: zona.id,
      datos_antes: { codigo, conteo, id_pareja, sku: antes, cantidad: Number(total) },
      datos_despues: { sku: producto.sku, referencia: producto.referencia },
    });
    return { codigo, ...producto };
  });
  success(req, res, 200, r);
});

/**
 * Zona TERMINADA con SKU 444: escoge la talla sin cambiar el código. Vale para
 * todas las lecturas de ese código en el conteo, también las de otras parejas:
 * el validador no admite dos tallas para el mismo producto.
 */
export const cambiarTalla = ruta(async (req, res) => {
  const { id_pareja } = req.body;
  const conteo = conteoValido(req.body.conteo);
  const codigo = normalizarCodigo(req.body.codigo);
  const talla = typeof req.body.talla === "number" ? String(req.body.talla) : req.body.talla;
  if (typeof talla !== "string" || !/^\d{2}$/.test(talla)
    || Number(talla) < TALLA_LIBRE_MIN || Number(talla) > TALLA_LIBRE_MAX) {
    throw new ErrorDatos(400, `La talla debe estar entre ${TALLA_LIBRE_MIN} y ${TALLA_LIBRE_MAX}.`);
  }

  await transaccion(poolBetrost, async (con) => {
    const zona = await zonaAbierta(con, req.params.id);
    if (zona.tipo !== "TERMINADA" || String(req.body.sku ?? "").trim() !== SKU_TALLA_LIBRE) {
      throw new ErrorDatos(409, `La talla solo se puede cambiar en las zonas TERMINADA con el SKU ${SKU_TALLA_LIBRE}.`);
    }
    if (zona.estado !== ESTADOS.CONTEOS && zona.estado !== ESTADOS.VALIDACION) {
      throw new ErrorDatos(409, "La zona ya fue comparada. No admite cambios.");
    }
    const [[fila]] = await con.query(
      `SELECT MAX(talla) AS talla, COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura
       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku = ?`,
      [zona.id, conteo, Number(id_pareja) || 0, codigo, SKU_TALLA_LIBRE]);
    if (Number(fila.total) <= 0) throw new ErrorDatos(404, "Ese registro ya no está en la tabla. Recarga.");
    if (fila.talla === talla) return;
    // `fecha = fecha`: cambiar la talla no cambia cuándo se contó.
    await con.query(
      `UPDATE invprod_lectura SET talla = ?, fecha = fecha
       WHERE id_zona = ? AND conteo = ? AND codigo = ? AND sku = ?`,
      [talla, zona.id, conteo, codigo, SKU_TALLA_LIBRE]);
    await registrarAuditoria(con, req, {
      tabla: "invprod_lectura", accion: "MODIFICAR", id_registro: zona.id,
      datos_antes: { codigo, sku: SKU_TALLA_LIBRE, conteo, talla: fila.talla }, datos_despues: { talla },
    });
  });
  success(req, res, 200, { codigo, sku: SKU_TALLA_LIBRE, talla });
});

export const exportarConteo = ruta(async (req, res) => {
  const conteo = conteoValido(req.query.conteo);
  const buffer = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    const mp = await esMateriaPrima(con, zona.id);
    const filas = mp ? await filasConteoMateria(con, zona, conteo) : await filasConteo(con, zona.id, conteo);
    const sinSku = filas.filter((f) => !f.sku);
    if (sinSku.length) {
      throw new ErrorDatos(409, `Hay ${sinSku.length} código(s) sin SKU en el Conteo ${conteo}: `
        + `${sinSku.map((f) => f.codigo).join(", ")}. Escribe el SKU en la tabla antes de exportar.`);
    }
    // Vacío es válido: la pareja contó y no encontró nada.
    const token = randomUUID();
    const archivo = await crearConteo({ token, filas, materia: mp });
    await con.query(
      `INSERT INTO invprod_archivo (token, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)
       VALUES (?, ?, ?, ?, 'EXPORTADO', ?, ?, ?, ?)`,
      [token, zona.id, `CONTEO_${conteo}`, zona.ronda_base, createHash("sha256").update(archivo).digest("hex"),
        `Conteo_${conteo}.xlsx`, JSON.stringify(filas), req.user?.id_usuario ?? null]);
    return archivo;
  });
  res.type(MIME_XLSX).send(buffer);
});
