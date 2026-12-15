/* Gian Carlos ADSO */
// Administrador del Validador: abrir y cerrar inventarios, y reactivar zonas validadas.
// Nada se borra: cada cambio queda en invprod_cambio y en la auditoría.
import poolBetrost from "../config/mysql.db.js";
import { success } from "../messages/browser.js";
import { registrarAuditoria } from "../utils/auditoria.js";
import { ErrorDatos, ruta, transaccion, zonaBloqueada, MENSAJE_CERRADO } from "../invprod/comun.js";
import { ESTADOS } from "../invprod/reglas.js";

const NOTA_MAXIMA = 500;

/** Una zona está VALIDADA cuando ya se compararon sus conteos. */
export const zonaValidada = (estado) => estado !== ESTADOS.CONTEOS && estado !== ESTADOS.VALIDACION;

function textoNota(valor, obligatoria) {
  const nota = typeof valor === "string" ? valor.trim() : "";
  if (obligatoria && nota.length < 5) {
    throw new ErrorDatos(400, "Escribe el motivo del cierre (mínimo 5 letras).");
  }
  if (nota.length > NOTA_MAXIMA) throw new ErrorDatos(400, `La nota admite máximo ${NOTA_MAXIMA} letras.`);
  return nota || null;
}

async function guardarCambio(con, req, cambio) {
  await con.query(
    `INSERT INTO invprod_cambio (id_inventario, id_zona, accion, estado_antes, estado_despues, nota, id_usuario)
     VALUES (?, ?, ?, ?, ?, ?, ?)`,
    [cambio.id_inventario, cambio.id_zona ?? null, cambio.accion, cambio.antes, cambio.despues,
      cambio.nota, req.user.id_usuario]);
  await registrarAuditoria(con, req, {
    tabla: cambio.id_zona ? "invprod_zona" : "invprod_inventario",
    accion: cambio.accion,
    id_registro: cambio.id_zona ?? cambio.id_inventario,
    datos_antes: { estado: cambio.antes },
    datos_despues: { estado: cambio.despues, nota: cambio.nota, ...cambio.extra },
  });
}

// Inventarios con el conteo de zonas validadas y pendientes.
export const listarInventarios = ruta(async (req, res) => {
  const [inventarios] = await poolBetrost.query(
    `SELECT i.id, i.nombre, i.tipo, i.estado, i.nota, i.fecha, u.nombre AS creado_por
     FROM invprod_inventario i LEFT JOIN usuarios u ON u.id_usuario = i.id_usuario
     ORDER BY i.id DESC`);
  const [zonas] = await poolBetrost.query("SELECT id_inventario, estado FROM invprod_zona");
  const resumen = new Map(inventarios.map((i) => [i.id, { zonas: 0, validadas: 0 }]));
  for (const z of zonas) {
    const r = resumen.get(z.id_inventario);
    if (!r) continue;
    r.zonas++;
    if (zonaValidada(z.estado)) r.validadas++;
  }
  success(req, res, 200, inventarios.map((i) => {
    const r = resumen.get(i.id);
    return { ...i, zonas: r.zonas, validadas: r.validadas, pendientes: r.zonas - r.validadas };
  }));
});

// Zonas del inventario con su estado general (PENDIENTE / VALIDADA) y el detalle del validador.
export const listarZonas = ruta(async (req, res) => {
  const [[inv]] = await poolBetrost.query(
    "SELECT id, nombre, tipo, estado, nota FROM invprod_inventario WHERE id = ?", [req.params.id]);
  if (!inv) throw new ErrorDatos(404, "El inventario no existe.");
  const [zonas] = await poolBetrost.query(
    `SELECT z.id, z.nombre, z.tipo, z.estado AS detalle, z.ronda,
            (SELECT COUNT(*) FROM invprod_cambio c WHERE c.id_zona = z.id AND c.accion = 'REACTIVAR_ZONA') AS reactivaciones
     FROM invprod_zona z WHERE z.id_inventario = ? ORDER BY z.tipo DESC, z.nombre`, [inv.id]);
  success(req, res, 200, {
    inventario: inv,
    zonas: zonas.map((z) => ({
      ...z, reactivaciones: Number(z.reactivaciones), estado: zonaValidada(z.detalle) ? "VALIDADA" : "PENDIENTE",
    })),
  });
});

// Historial de cambios del inventario: cierres, reaperturas y zonas reactivadas.
export const historial = ruta(async (req, res) => {
  const [filas] = await poolBetrost.query(
    `SELECT c.id, c.accion, c.estado_antes, c.estado_despues, c.nota, c.fecha,
            z.nombre AS zona, u.nombre AS usuario
     FROM invprod_cambio c
     LEFT JOIN invprod_zona z ON z.id = c.id_zona
     LEFT JOIN usuarios u ON u.id_usuario = c.id_usuario
     WHERE c.id_inventario = ? ORDER BY c.id DESC`, [req.params.id]);
  success(req, res, 200, filas);
});

// ABIERTO <-> CERRADO. Cerrar pide nota; reabrir conserva la nota del último cierre.
export const cambiarEstadoInventario = ruta(async (req, res) => {
  const estado = req.body.estado;
  if (estado !== "ABIERTO" && estado !== "CERRADO") throw new ErrorDatos(400, "El estado debe ser ABIERTO o CERRADO.");
  const nota = textoNota(req.body.nota, estado === "CERRADO");
  const r = await transaccion(poolBetrost, async (con) => {
    const [[inv]] = await con.query("SELECT * FROM invprod_inventario WHERE id = ? FOR UPDATE", [req.params.id]);
    if (!inv) throw new ErrorDatos(404, "El inventario no existe.");
    if (inv.estado === estado) {
      throw new ErrorDatos(409, `El inventario ya está ${estado === "ABIERTO" ? "abierto" : "cerrado"}.`);
    }
    if (estado === "CERRADO") {
      await con.query("UPDATE invprod_inventario SET estado = 'CERRADO', nota = ? WHERE id = ?", [nota, inv.id]);
    } else {
      await con.query("UPDATE invprod_inventario SET estado = 'ABIERTO' WHERE id = ?", [inv.id]);
    }
    await guardarCambio(con, req, {
      id_inventario: inv.id, accion: estado === "CERRADO" ? "CERRAR" : "ABRIR",
      antes: inv.estado, despues: estado, nota,
    });
    return { id: inv.id, estado, nota: estado === "CERRADO" ? nota : inv.nota };
  });
  success(req, res, 200, r);
});

// Vuelve una zona validada a "Pendiente de conteos" en una ronda nueva.
// No toca lecturas, archivos ni resultados anteriores, ni las demás zonas.
export const reactivarZona = ruta(async (req, res) => {
  const nota = textoNota(req.body?.nota, false);
  const r = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaBloqueada(con, req.params.id);
    const [[inv]] = await con.query(
      "SELECT estado FROM invprod_inventario WHERE id = ? LOCK IN SHARE MODE", [zona.id_inventario]);
    if (inv.estado !== "ABIERTO") throw new ErrorDatos(409, MENSAJE_CERRADO);
    if (!zonaValidada(zona.estado)) {
      throw new ErrorDatos(409, `La zona ${zona.nombre} está pendiente: no hay validación que reactivar.`);
    }
    const ronda = zona.ronda + 1;
    await con.query(
      "UPDATE invprod_zona SET estado = ?, ronda = ?, ronda_base = ? WHERE id = ?",
      [ESTADOS.CONTEOS, ronda, ronda, zona.id]);
    await guardarCambio(con, req, {
      id_inventario: zona.id_inventario, id_zona: zona.id, accion: "REACTIVAR_ZONA",
      antes: zona.estado, despues: ESTADOS.CONTEOS, nota, extra: { ronda_anterior: zona.ronda, ronda },
    });
    return { id: zona.id, estado: ESTADOS.CONTEOS, ronda };
  });
  success(req, res, 200, r);
});
