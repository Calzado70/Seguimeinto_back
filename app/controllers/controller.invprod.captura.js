/* Gian Carlos ADSO */
import { randomUUID, createHash } from "node:crypto";
import poolBetrost from "../config/mysql.db.js";
import { success } from "../messages/browser.js";
import { registrarAuditoria } from "../utils/auditoria.js";
import { ErrorDatos, ruta, transaccion, zonaBloqueada, filasConteo } from "../invprod/comun.js";
import { ESTADOS, decimas, normalizarCantidad, normalizarCodigo } from "../invprod/reglas.js";
import { crearConteo } from "../invprod/excel.js";

// Mismas listas con las que arranca Inventario Inicial. Aquí sí se pueden editar.
const ZONAS = ["Terceros", "Oficina", "Mezanini", "Pecera", "Prendas",
  "Estanteria_lado_A", "Estanteria_lado_B", "Estanteria_lado_C"];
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

export const listarInventarios = ruta(async (req, res) => {
  const [filas] = await poolBetrost.query("SELECT * FROM invprod_inventario ORDER BY id DESC");
  success(req, res, 200, filas);
});

export const crearInventario = ruta(async (req, res) => {
  const nombre = nombreValido(req.body.nombre);
  const id = await transaccion(poolBetrost, async (con) => {
    const [r] = await con.query(
      "INSERT INTO invprod_inventario (nombre, id_usuario) VALUES (?, ?)", [nombre, req.user.id_usuario]);
    await con.query("INSERT INTO invprod_zona (id_inventario, nombre) VALUES ?",
      [ZONAS.map((z) => [r.insertId, z])]);
    await con.query("INSERT INTO invprod_pareja (id_inventario, nombre) VALUES ?",
      [PAREJAS.map((p) => [r.insertId, p])]);
    await registrarAuditoria(con, req, {
      tabla: "invprod_inventario", accion: "CREAR", id_registro: r.insertId, datos_despues: { nombre },
    });
    return r.insertId;
  });
  success(req, res, 201, { id, nombre });
});

// Zonas y parejas se administran igual.
export const listar = (tipo) => ruta(async (req, res) => {
  await existeInventario(req.params.id);
  const [filas] = await poolBetrost.query(
    `SELECT * FROM ${TABLAS[tipo]} WHERE id_inventario = ? ORDER BY id`, [req.params.id]);
  success(req, res, 200, filas);
});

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
  const [filas] = await poolBetrost.query(
    `SELECT codigo, MAX(sku) AS sku, MAX(referencia) AS referencia, MAX(talla) AS talla,
            SUM(cantidad) AS cantidad, MAX(fecha) AS fecha
     FROM invprod_lectura WHERE id_zona = ? AND conteo = ? AND id_pareja = ?
     GROUP BY codigo HAVING SUM(cantidad) > 0 ORDER BY MAX(id) DESC`,
    [req.params.id, conteo, Number(req.query.id_pareja) || 0]);
  success(req, res, 200, filas);
});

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
  if (!/^\d{2}$/.test(talla)) advertencias.push(`La talla "${talla}" no es un número.`);
  return { sku, referencia: String(cat?.referencia || "").trim() || "N/A", talla, advertencias };
}

/** `calcular(actual)` devuelve cuánto sumar a la cantidad que ya hay. */
async function guardarLectura(req, calcular, accion) {
  const { uuid, id_pareja } = req.body;
  const conteo = conteoValido(req.body.conteo);
  const codigo = normalizarCodigo(req.body.codigo);
  if (!UUID.test(uuid || "")) throw new ErrorDatos(400, "Falta el identificador de la lectura.");
  if (codigo.length < 3 || codigo.length > 50) throw new ErrorDatos(400, "El código no es válido.");

  return transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    const producto = await datosProducto(con, codigo);
    // Un reenvío por mala red no suma dos veces.
    const [[previa]] = await con.query("SELECT sku, referencia, talla FROM invprod_lectura WHERE uuid = ?", [uuid]);
    if (previa) return { codigo, ...producto, ...previa };

    if (zona.estado !== ESTADOS.CONTEOS && zona.estado !== ESTADOS.VALIDACION) {
      throw new ErrorDatos(409, "La zona ya fue comparada. No admite más lecturas.");
    }
    const [[pareja]] = await con.query(
      "SELECT id FROM invprod_pareja WHERE id = ? AND id_inventario = ?", [id_pareja, zona.id_inventario]);
    if (!pareja) throw new ErrorDatos(404, "La pareja no pertenece a este inventario.");

    const clave = [zona.id, conteo, pareja.id, codigo];
    const [[{ total }]] = await con.query(
      `SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura
       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ?`, clave);
    const cambio = calcular(Number(total));
    if (cambio !== 0) {
      // Si la pareja ya tenía el código, conserva su SKU y talla.
      const [[anterior]] = await con.query(
        `SELECT sku, referencia, talla FROM invprod_lectura
         WHERE id_zona = ? AND codigo = ? ORDER BY id LIMIT 1`, [zona.id, codigo]);
      Object.assign(producto, anterior || {});
      await con.query(
        `INSERT INTO invprod_lectura
           (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad, id_usuario)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [uuid, ...clave, producto.sku, producto.referencia, producto.talla, cambio, req.user?.id_usuario ?? null]);
      if (accion) {
        await registrarAuditoria(con, req, {
          tabla: "invprod_lectura", accion, id_registro: zona.id,
          datos_antes: { codigo, conteo, id_pareja, cantidad: Number(total) },
          datos_despues: { cantidad: (decimas(total) + decimas(cambio)) / 10 },
        });
      }
    }
    return { codigo, ...producto };
  });
}

function cantidadPositiva(valor) {
  let n;
  try {
    n = normalizarCantidad(valor);
  } catch (e) {
    throw new ErrorDatos(400, e.message);
  }
  if (!n) throw new ErrorDatos(400, "La cantidad debe ser mayor a 0.");
  return n;
}

export const agregarLectura = ruta(async (req, res) => {
  const cantidad = cantidadPositiva(req.body.cantidad);
  success(req, res, 200, await guardarLectura(req, () => cantidad, null));
});

export const editarLectura = ruta(async (req, res) => {
  const meta = cantidadPositiva(req.body.cantidad_total);
  success(req, res, 200, await guardarLectura(
    req, (actual) => (decimas(meta) - decimas(actual)) / 10, "MODIFICAR"));
});

export const borrarLectura = ruta(async (req, res) => {
  success(req, res, 200, await guardarLectura(req, (actual) => -actual, "ELIMINAR"));
});

export const exportarConteo = ruta(async (req, res) => {
  const conteo = conteoValido(req.query.conteo);
  const buffer = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    const filas = await filasConteo(con, zona.id, conteo);
    // Vacío es válido: la pareja contó y no encontró nada.
    const token = randomUUID();
    const archivo = await crearConteo({ token, filas });
    await con.query(
      `INSERT INTO invprod_archivo (token, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)
       VALUES (?, ?, ?, 0, 'EXPORTADO', ?, ?, ?, ?)`,
      [token, zona.id, `CONTEO_${conteo}`, createHash("sha256").update(archivo).digest("hex"),
        `Conteo_${conteo}.xlsx`, JSON.stringify(filas), req.user?.id_usuario ?? null]);
    return archivo;
  });
  res.type(MIME_XLSX).send(buffer);
});
