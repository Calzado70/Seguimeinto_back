/* Gian Carlos ADSO */
import { error } from "../messages/browser.js";

export class ErrorDatos extends Error {
  constructor(status, mensaje) {
    super(mensaje);
    this.status = status;
  }
}

/** Envuelve un controlador: los errores previstos llevan su código HTTP. */
export const ruta = (fn) => async (req, res) => {
  try {
    await fn(req, res);
  } catch (e) {
    if (e instanceof ErrorDatos) return error(req, res, e.status, e.message);
    if (e.code === "ER_DUP_ENTRY") return error(req, res, 409, "Ya existe un registro con ese nombre.");
    if (e.code === "ER_ROW_IS_REFERENCED_2") return error(req, res, 409, "Tiene conteos registrados; no se puede borrar.");
    console.error("invprod:", e);
    return error(req, res, 500, "Error interno del servidor.");
  }
};

export async function transaccion(pool, fn) {
  const con = await pool.getConnection();
  try {
    await con.beginTransaction();
    const r = await fn(con);
    await con.commit();
    return r;
  } catch (e) {
    await con.rollback().catch(() => {});
    throw e;
  } finally {
    con.release();
  }
}

/** Lee la zona y la bloquea hasta terminar la transacción. */
export async function zonaBloqueada(con, id) {
  const [[zona]] = await con.query("SELECT * FROM invprod_zona WHERE id = ? FOR UPDATE", [id]);
  if (!zona) throw new ErrorDatos(404, "La zona no existe.");
  return zona;
}

/** Totales actuales por pareja, código y SKU de un conteo. */
export async function filasConteo(con, idZona, conteo) {
  const [filas] = await con.query(
    `SELECT p.nombre AS pareja, z.nombre AS zona, l.conteo, l.sku,
            MAX(l.referencia) AS referencia, l.codigo, MAX(l.talla) AS talla,
            SUM(l.cantidad) AS cantidad, DATE_FORMAT(MAX(l.fecha), '%Y-%m-%d') AS fecha
     FROM invprod_lectura l
     JOIN invprod_pareja p ON p.id = l.id_pareja
     JOIN invprod_zona z ON z.id = l.id_zona
     WHERE l.id_zona = ? AND l.conteo = ?
     GROUP BY l.id_pareja, p.nombre, z.nombre, l.conteo, l.codigo, l.sku
     HAVING SUM(l.cantidad) > 0
     ORDER BY p.nombre, l.codigo, l.sku`,
    [idZona, conteo],
  );
  return filas.map((f) => ({ ...f, cantidad: Number(f.cantidad) }));
}
