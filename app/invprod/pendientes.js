/* Gian Carlos ADSO */
// Zonas TERMINADA: cada escaneo es una fila aparte hasta que se le escribe el SKU.
// La fila pendiente es la misma lectura guardada (sku = ''), identificada por su id.
// Al asignarle el SKU se actualiza esa lectura y se suma sola con las demás del
// mismo código y SKU, porque la tabla y la exportación agrupan por los dos.
import { randomUUID } from "node:crypto";
import { registrarAuditoria } from "../utils/auditoria.js";
import { ErrorDatos } from "./comun.js";
import { sumar, restar } from "./reglas.js";

const YA_NO_ESTA = "Ese registro ya no está en la tabla. Recarga.";

/**
 * Lecturas sin SKU con lo que queda de cada una. La versión anterior no cambiaba
 * la lectura: restaba con otra negativa del mismo código. Esas restas se aplican
 * a las lecturas más viejas, para que lo ya asignado o borrado no reaparezca.
 */
export async function lecturasPendientes(con, idZona, conteo, idPareja, codigo) {
  const [filas] = await con.query(
    `SELECT id, codigo, sku, referencia, talla, cantidad, fecha FROM invprod_lectura
     WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND sku = ''${codigo ? " AND codigo = ?" : ""}
     ORDER BY id`, [idZona, conteo, idPareja, ...(codigo ? [codigo] : [])]);
  const restas = new Map();
  for (const f of filas) {
    if (Number(f.cantidad) < 0) restas.set(f.codigo, restar(restas.get(f.codigo) || 0, f.cantidad));
  }
  const pendientes = [];
  for (const f of filas) {
    const guardada = Number(f.cantidad);
    if (guardada <= 0) continue;
    const resta = Math.min(guardada, restas.get(f.codigo) || 0);
    restas.set(f.codigo, restar(restas.get(f.codigo) || 0, resta));
    if (guardada > resta) pendientes.push({ ...f, guardada, cantidad: restar(guardada, resta) });
  }
  return pendientes;
}

/**
 * La fila pendiente que se quiere cambiar. Lanza 409 si otra persona ya le puso SKU.
 * Sin `id` (página sin recargar) solo se acepta si no hay duda de cuál es.
 * La zona ya debe estar bloqueada: así dos cambios a la vez no se cruzan.
 */
export async function buscarPendiente(con, { id, zona, conteo, pareja, codigo }) {
  const pendientes = await lecturasPendientes(con, zona.id, conteo, pareja.id, codigo);
  if (id === undefined || id === null || id === "") {
    if (pendientes.length > 1) {
      throw new ErrorDatos(409, `Hay ${pendientes.length} lecturas de ${codigo} sin SKU. Recarga la página y escoge la fila.`);
    }
    if (!pendientes.length) throw new ErrorDatos(404, YA_NO_ESTA);
    return { pendiente: pendientes[0] };
  }
  const pendiente = pendientes.find((f) => f.id === Number(id));
  if (pendiente) return { pendiente };
  const [[asignada]] = await con.query(
    `SELECT sku, referencia, talla FROM invprod_lectura
     WHERE id = ? AND id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku <> ''`,
    [Number(id) || 0, zona.id, conteo, pareja.id, codigo]);
  if (!asignada) throw new ErrorDatos(404, YA_NO_ESTA);
  return { asignada };
}

export const yaAsignada = (sku) => new ErrorDatos(409, `Esa lectura ya tiene el SKU ${sku}. Recarga la tabla.`);

const auditar = (con, req, f, accion, { conteo, pareja, zona }, despues) =>
  registrarAuditoria(con, req, {
    tabla: "invprod_lectura", accion, id_registro: zona.id,
    datos_antes: { id_lectura: f.id, codigo: f.codigo, sku: "", conteo, id_pareja: pareja.id, cantidad: f.cantidad },
    datos_despues: despues,
  });

/** Corrige la cantidad de una fila pendiente. Con 0 desaparece de la tabla, pero la lectura queda guardada. */
export async function cantidadPendiente(con, req, f, contexto, cantidad) {
  // `fecha = fecha`: corregir no cambia cuándo se leyó.
  await con.query("UPDATE invprod_lectura SET cantidad = ?, fecha = fecha WHERE id = ?",
    [sumar(f.guardada, restar(cantidad, f.cantidad)), f.id]);
  await auditar(con, req, f, cantidad ? "MODIFICAR" : "ELIMINAR", contexto, { cantidad });
}

/** Le pone el SKU a una fila pendiente. */
export async function asignarSku(con, req, f, contexto, producto) {
  const { sku, referencia, talla } = producto;
  if (f.guardada === f.cantidad) {
    await con.query(
      "UPDATE invprod_lectura SET sku = ?, referencia = ?, talla = ?, fecha = fecha WHERE id = ?",
      [sku, referencia, talla, f.id]);
  } else {
    // Lectura de la versión anterior gastada a medias: pasa solo lo que queda.
    await con.query("UPDATE invprod_lectura SET cantidad = ?, fecha = fecha WHERE id = ?",
      [restar(f.guardada, f.cantidad), f.id]);
    await con.query(
      `INSERT INTO invprod_lectura
         (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad, id_usuario, fecha)
       SELECT ?, id_zona, conteo, id_pareja, codigo, ?, ?, ?, ?, id_usuario, fecha
       FROM invprod_lectura WHERE id = ?`, [randomUUID(), sku, referencia, talla, f.cantidad, f.id]);
  }
  await auditar(con, req, f, "MODIFICAR", contexto, { sku, referencia });
}
