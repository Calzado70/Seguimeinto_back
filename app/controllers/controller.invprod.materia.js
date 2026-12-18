/* Gian Carlos ADSO */
// Materia Prima: catálogo cargado desde Excel y corrección de la UM Compra.
import poolBetrost from "../config/mysql.db.js";
import { success } from "../messages/browser.js";
import { registrarAuditoria } from "../utils/auditoria.js";
import { ErrorDatos, ruta, transaccion, zonaAbierta, esMateriaPrima } from "../invprod/comun.js";
import { ESTADOS, UNIDADES, normalizarCodigo } from "../invprod/reglas.js";
import { NA, MAXIMOS, infoMateria, guardarProductoManual } from "../invprod/materia.js";
import { leerCatalogo } from "../invprod/catalogo.excel.js";

const CAMPOS = ["referencia", "descripcion", "talla", "um"];
const LOTE = 500;

function codigoValido(valor) {
  const codigo = normalizarCodigo(valor);
  if (codigo.length < 3 || codigo.length > 50) throw new ErrorDatos(400, "El código no es válido.");
  return codigo;
}

/** Unidades que se pueden escoger: las del catálogo y las de uso común. */
async function unidades(con) {
  const [filas] = await con.query("SELECT DISTINCT um FROM invprod_catalogo_mp");
  return [...new Set([...UNIDADES, ...filas.map((f) => f.um)])].filter((u) => u !== NA).sort().concat(NA);
}

export const listarUnidades = ruta(async (req, res) => success(req, res, 200, await unidades(poolBetrost)));

export const resumenCatalogo = ruta(async (req, res) => {
  const [[r]] = await poolBetrost.query(
    "SELECT COUNT(*) AS productos, MAX(fecha) AS actualizado FROM invprod_catalogo_mp");
  success(req, res, 200, r);
});

/** Vista previa al escanear: lo mismo que quedaría al registrar en esa zona. */
export const consultarCodigo = ruta(async (req, res) => {
  const codigo = codigoValido(req.params.codigo);
  const [[zona]] = await poolBetrost.query(
    "SELECT id, id_inventario FROM invprod_zona WHERE id = ?", [Number(req.query.zona) || 0]);
  const info = await infoMateria(poolBetrost, zona?.id_inventario ?? 0, zona?.id ?? 0, [codigo]);
  success(req, res, 200, { codigo, ...info.get(codigo) });
});

/**
 * Importa el catálogo. Los códigos que ya existen se actualizan, los nuevos se
 * agregan y los que no vienen en el archivo se conservan.
 */
export const importarCatalogo = ruta(async (req, res) => {
  if (!Buffer.isBuffer(req.body) || !req.body.length) {
    throw new ErrorDatos(400, "Selecciona un archivo Excel (.xlsx).");
  }
  let leido;
  try {
    leido = await leerCatalogo(req.body);
  } catch (e) {
    throw new ErrorDatos(400, e.message);
  }
  const r = await transaccion(poolBetrost, async (con) => {
    const [actuales] = await con.query(
      "SELECT codigo, referencia, descripcion, talla, um FROM invprod_catalogo_mp FOR UPDATE");
    const antes = new Map(actuales.map((f) => [f.codigo, f]));
    const nuevos = leido.filas.filter((f) => !antes.has(f.codigo));
    const cambiados = leido.filas.filter((f) =>
      antes.has(f.codigo) && CAMPOS.some((c) => antes.get(f.codigo)[c] !== f[c]));
    const guardar = [...nuevos, ...cambiados];
    for (let i = 0; i < guardar.length; i += LOTE) {
      await con.query(
        `INSERT INTO invprod_catalogo_mp (codigo, referencia, descripcion, talla, um, id_usuario) VALUES ?
         ON DUPLICATE KEY UPDATE referencia = VALUES(referencia), descripcion = VALUES(descripcion),
           talla = VALUES(talla), um = VALUES(um), id_usuario = VALUES(id_usuario)`,
        [guardar.slice(i, i + LOTE).map((f) => [f.codigo, ...CAMPOS.map((c) => f[c]), req.user.id_usuario])]);
    }
    const resumen = {
      productos: leido.filas.length, nuevos: nuevos.length, actualizados: cambiados.length,
      sinCambios: leido.filas.length - guardar.length,
      conservados: antes.size - (leido.filas.length - nuevos.length),
      numericos: leido.numericos,
    };
    await registrarAuditoria(con, req, {
      tabla: "invprod_catalogo_mp", accion: "IMPORTAR", datos_despues: resumen,
    });
    return resumen;
  });
  success(req, res, 200, r);
});

/** Zona donde se puede corregir ese registro de Materia Prima, ya bloqueada. */
async function zonaEditable(con, idZona, codigo) {
  const zona = await zonaAbierta(con, idZona);
  if (!(await esMateriaPrima(con, zona.id))) {
    throw new ErrorDatos(409, "Estos datos solo se editan en inventarios de Materia Prima.");
  }
  if (zona.estado !== ESTADOS.CONTEOS && zona.estado !== ESTADOS.VALIDACION) {
    throw new ErrorDatos(409, "La zona ya fue comparada. No admite cambios.");
  }
  const [[{ total }]] = await con.query(
    "SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura WHERE id_zona = ? AND codigo = ?",
    [zona.id, codigo]);
  if (Number(total) <= 0) throw new ErrorDatos(404, "Ese registro ya no está en la tabla. Recarga.");
  return zona;
}

/** Escribe la referencia o la descripción que el producto no tiene. El catálogo no cambia. */
export const cambiarProducto = ruta(async (req, res) => {
  const codigo = codigoValido(req.body.codigo);
  const campos = Object.keys(MAXIMOS).filter((c) => req.body[c] !== undefined);
  if (!campos.length) throw new ErrorDatos(400, "Escribe la referencia o la descripción.");
  const r = await transaccion(poolBetrost, async (con) => {
    const zona = await zonaEditable(con, req.params.id, codigo);
    const leer = async () => (await infoMateria(con, zona.id_inventario, zona.id, [codigo])).get(codigo);
    const { editables } = await leer();
    if (campos.some((c) => !editables.includes(c))) {
      throw new ErrorDatos(409, "Ese dato ya viene del catálogo y no se edita aquí. Recarga la tabla.");
    }
    await guardarProductoManual(con, req, zona.id_inventario, codigo,
      Object.fromEntries(campos.map((c) => [c, req.body[c]])));
    return leer();
  });
  success(req, res, 200, { codigo, ...r });
});

/** Corrige la UM de un código en este inventario. El catálogo no cambia. */
export const cambiarUnidad = ruta(async (req, res) => {
  const codigo = codigoValido(req.body.codigo);
  const um = String(req.body.unidad ?? "").trim().toUpperCase();
  if (!um) throw new ErrorDatos(400, "Selecciona la UM Compra.");
  if (!(await unidades(poolBetrost)).includes(um)) throw new ErrorDatos(400, `La unidad ${um} no es válida.`);
  await transaccion(poolBetrost, async (con) => {
    const zona = await zonaEditable(con, req.params.id, codigo);
    const antes = (await infoMateria(con, zona.id_inventario, zona.id, [codigo])).get(codigo).sku;
    if (antes === um) return;
    await con.query(
      `INSERT INTO invprod_um (id_inventario, codigo, um, id_usuario) VALUES (?, ?, ?, ?)
       ON DUPLICATE KEY UPDATE um = VALUES(um), id_usuario = VALUES(id_usuario)`,
      [zona.id_inventario, codigo, um, req.user?.id_usuario ?? null]);
    await registrarAuditoria(con, req, {
      tabla: "invprod_um", accion: "MODIFICAR", id_registro: zona.id_inventario,
      datos_antes: { codigo, um: antes }, datos_despues: { codigo, um },
    });
  });
  success(req, res, 200, { codigo, sku: um });
});
