/* Gian Carlos ADSO */
// Materia Prima: datos del producto a partir del código de barras.
import { milesimas } from "./reglas.js";
import { ErrorDatos } from "./comun.js";
import { registrarAuditoria } from "../utils/auditoria.js";

export const NA = "N/A";
const real = (v) => {
  const t = String(v ?? "").trim();
  return t && t !== NA ? t : null;
};

// Campos que se pueden escribir a mano y su largo en la base.
export const MAXIMOS = { referencia: 150, descripcion: 200 };
const NOMBRES = { referencia: "referencia", descripcion: "descripción" };

/** Texto escrito a mano: en mayúsculas, sin espacios repetidos. Vacío o N/A es null. */
function textoManual(campo, valor) {
  const t = String(valor ?? "").replace(/[\s\u0000-\u001f]+/g, " ").trim().toUpperCase();
  if (t.length > MAXIMOS[campo]) {
    throw new ErrorDatos(400, `La ${NOMBRES[campo]} admite máximo ${MAXIMOS[campo]} letras.`);
  }
  return real(t);
}

/**
 * Guarda la referencia o la descripción escritas a mano, para ese código en todo
 * el inventario. `datos` trae solo los campos que cambian.
 */
export async function guardarProductoManual(con, req, idInventario, codigo, datos) {
  const campos = Object.keys(MAXIMOS).filter((c) => datos[c] !== undefined);
  if (!campos.length) return;
  const nuevo = Object.fromEntries(campos.map((c) => [c, textoManual(c, datos[c])]));
  const [[antes]] = await con.query(
    "SELECT referencia, descripcion FROM invprod_producto_mp WHERE id_inventario = ? AND codigo = ? FOR UPDATE",
    [idInventario, codigo]);
  if (campos.every((c) => (antes?.[c] ?? null) === nuevo[c])) return;
  await con.query(
    `INSERT INTO invprod_producto_mp (id_inventario, codigo, ${campos.join(", ")}, id_usuario)
     VALUES (?, ?, ${campos.map(() => "?").join(", ")}, ?)
     ON DUPLICATE KEY UPDATE ${campos.map((c) => `${c} = VALUES(${c})`).join(", ")}, id_usuario = VALUES(id_usuario)`,
    [idInventario, codigo, ...campos.map((c) => nuevo[c]), req.user?.id_usuario ?? null]);
  await registrarAuditoria(con, req, {
    tabla: "invprod_producto_mp", accion: "MODIFICAR", id_registro: idInventario,
    datos_antes: { codigo, ...antes }, datos_despues: { codigo, ...nuevo },
  });
}

/**
 * Datos de cada código para una zona. Devuelve Map(código → { sku, referencia,
 * descripcion, talla, enCatalogo, editables }); la UM va en `sku`, como en las
 * lecturas. `editables`: los campos (referencia, descripcion) que no tienen dato
 * oficial y se pueden escribir a mano. Si el dato llega al catálogo, ese manda.
 * Orden: UM corregida en el inventario, lo ya registrado, el catálogo y N/A.
 * La UM es una sola por código en todo el inventario: así los dos conteos
 * coinciden en el validador. Lo que se registró como N/A se completa solo
 * cuando el código llega al catálogo.
 */
export async function infoMateria(con, idInventario, idZona, codigos) {
  const info = new Map();
  if (!codigos.length) return info;
  const [corregidas] = await con.query(
    "SELECT codigo, um FROM invprod_um WHERE id_inventario = ? AND codigo IN (?)", [idInventario, codigos]);
  const [catalogo] = await con.query(
    "SELECT codigo, referencia, descripcion, talla, um FROM invprod_catalogo_mp WHERE codigo IN (?)", [codigos]);
  const [escritos] = await con.query(
    "SELECT codigo, referencia, descripcion FROM invprod_producto_mp WHERE id_inventario = ? AND codigo IN (?)",
    [idInventario, codigos]);
  const [registros] = await con.query(
    `SELECT l.codigo, l.id_zona, l.sku, l.referencia, l.descripcion, l.talla, SUM(l.cantidad) AS cantidad
     FROM invprod_lectura l JOIN invprod_zona z ON z.id = l.id_zona
     WHERE z.id_inventario = ? AND l.codigo IN (?)
     GROUP BY l.codigo, l.id_zona, l.sku, l.referencia, l.descripcion, l.talla
     ORDER BY MIN(l.id)`, [idInventario, codigos]);

  const porCodigo = (filas) => new Map(filas.map((f) => [f.codigo, f]));
  const um = porCodigo(corregidas), cat = porCodigo(catalogo), manual = porCodigo(escritos);
  const previos = new Map();
  for (const r of registros) previos.set(r.codigo, [...(previos.get(r.codigo) || []), r]);

  for (const codigo of codigos) {
    const c = cat.get(codigo);
    const antes = previos.get(codigo) || [];
    // Una unidad cuenta si todavía tiene cantidad: lo eliminado no la deja fija.
    const unidades = new Map();
    for (const r of antes) {
      if (real(r.sku)) unidades.set(r.sku, (unidades.get(r.sku) || 0) + milesimas(r.cantidad));
    }
    const usada = [...unidades].find(([, total]) => total > 0)?.[0];
    const oficial = (campo) => real(antes.find((r) => real(r[campo]))?.[campo]) || real(c?.[campo]);
    const dato = (campo) => oficial(campo) || real(manual.get(codigo)?.[campo]) || NA;
    info.set(codigo, {
      sku: um.get(codigo)?.um || usada || real(c?.um) || NA,
      referencia: dato("referencia"),
      descripcion: dato("descripcion"),
      talla: real(antes.find((r) => r.id_zona === Number(idZona) && real(r.talla))?.talla) || real(c?.talla) || NA,
      enCatalogo: Boolean(c),
      editables: Object.keys(MAXIMOS).filter((campo) => !oficial(campo)),
    });
  }
  return info;
}

/** Agrega los datos del producto a filas que ya vienen agrupadas por código. */
async function completar(con, zona, filas) {
  const info = await infoMateria(con, zona.id_inventario, zona.id, [...new Set(filas.map((f) => f.codigo))]);
  return filas.map((f) => {
    const { enCatalogo, ...producto } = info.get(f.codigo);
    return { ...f, ...producto, cantidad: Number(f.cantidad) };
  });
}

/** Tabla de registros de una pareja. */
export async function lecturasMateria(con, zona, conteo, idPareja) {
  const [filas] = await con.query(
    `SELECT codigo, SUM(cantidad) AS cantidad, MAX(fecha) AS fecha
     FROM invprod_lectura WHERE id_zona = ? AND conteo = ? AND id_pareja = ?
     GROUP BY codigo HAVING SUM(cantidad) > 0 ORDER BY MAX(id) DESC`, [zona.id, conteo, idPareja]);
  return completar(con, zona, filas);
}

/** Igual que filasConteo, pero el producto es solo el código. */
export async function filasConteoMateria(con, zona, conteo) {
  const [filas] = await con.query(
    `SELECT p.nombre AS pareja, z.nombre AS zona, l.conteo, l.codigo,
            SUM(l.cantidad) AS cantidad, DATE_FORMAT(MAX(l.fecha), '%Y-%m-%d') AS fecha
     FROM invprod_lectura l
     JOIN invprod_pareja p ON p.id = l.id_pareja
     JOIN invprod_zona z ON z.id = l.id_zona
     WHERE l.id_zona = ? AND l.conteo = ?
     GROUP BY l.id_pareja, p.nombre, z.nombre, l.conteo, l.codigo
     HAVING SUM(l.cantidad) > 0
     ORDER BY p.nombre, l.codigo`, [zona.id, conteo]);
  return (await completar(con, zona, filas)).map(({ editables, ...f }) => f);
}
