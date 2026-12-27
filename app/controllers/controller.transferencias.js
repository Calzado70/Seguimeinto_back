/* Gian Carlos ADSO */
// Movimientos entre bodegas. Qué puede hacer cada una está en bodegas/reglas.js;
// aquí se comprueba eso, la bodega del usuario y su permiso antes de mover stock.
import poolBetrost from "../config/mysql.db";
import { success, error } from "../messages/browser";
import { conIdentidad } from "../utils/identidad";
import { texto, enteroPositivo } from "../utils/validar";
import { construirObservacionFinal } from "./controller.producto";
import {
  CORTE_GUARNECIDO, EMPAQUE, GUARNECIDA_INTERNA, TERMINADA, TIPO_DEVOLUCION, errorMotivo, flujoDe,
} from "../bodegas/reglas";

const falla = (estado, mensaje) => Object.assign(new Error(mensaje), { estado });

// Se cuentan medias unidades (0.5 = una lengua; dos = 1 par): un decimal.
function leerCantidad(valor) {
  const n = Math.round(Number(valor) * 10) / 10;
  if (!Number.isFinite(n) || n <= 0) throw falla(400, "La cantidad debe ser mayor a 0");
  return n;
}

function leerCodigo(valor) {
  const codigo = texto(valor);
  if (!codigo) throw falla(400, "El código del producto es obligatorio");
  return codigo;
}

async function usuarioDe(con, req) {
  const [[usuario]] = await con.query(
    "SELECT id_usuario, id_bodega, rol FROM usuarios WHERE id_usuario = ? LIMIT 1", [req.user.id_usuario]);
  if (!usuario) throw falla(404, "Usuario no existe");
  return usuario;
}

/**
 * Comprueba que `propia` pueda moverse con `otra`. El administrador no
 * necesita estar en la bodega ni tener el permiso, pero sí cumplir la tabla.
 */
async function autorizar(con, req, { propia, otra, tipo, devolucion = false }) {
  if (!propia || !otra) throw falla(400, "Selecciona la bodega del movimiento");
  if (propia === otra) throw falla(400, "Las dos bodegas no pueden ser iguales");
  const usuario = await usuarioDe(con, req);
  const [filas] = await con.query("SELECT id_bodega, nombre FROM bodegas WHERE id_bodega IN (?)", [[propia, otra]]);
  const nombre = (id) => filas.find((b) => b.id_bodega === id)?.nombre;
  if (!nombre(propia) || !nombre(otra)) throw falla(404, "La bodega seleccionada no existe");

  const admin = usuario.rol === "ADMINISTRADOR";
  if (!admin && usuario.id_bodega !== propia) throw falla(403, `Tu usuario no pertenece a la bodega ${nombre(propia)}`);

  const flujo = flujoDe(propia);
  if (!flujo) throw falla(400, `${nombre(propia)} no tiene movimientos configurados`);
  if (devolucion && !flujo.devuelve) throw falla(400, `${nombre(propia)} no puede devolver producto`);
  if (!flujo.bodegas.includes(otra)) {
    const verbo = devolucion ? "devolver a" : flujo.accion === "CONSUME" ? "consumir de" : "transferir a";
    throw falla(400, `${nombre(propia)} no puede ${verbo} ${nombre(otra)}`);
  }
  const correcto = devolucion ? TIPO_DEVOLUCION : flujo.tipo;
  if (tipo && tipo !== correcto) {
    throw falla(400, `${nombre(propia)} solo puede usar ${correcto}${devolucion ? " para devolver" : ""}`);
  }
  if (!admin) {
    const [[permiso]] = await con.query(
      "SELECT 1 AS si FROM permisos_bodegas WHERE id_usuario = ? AND id_bodega = ? LIMIT 1", [usuario.id_usuario, otra]);
    if (!permiso) throw falla(403, `No tienes permiso sobre la bodega ${nombre(otra)}`);
  }
  const consume = flujo.accion === "CONSUME" && !devolucion;
  return { usuario, tipo: correcto, sale: nombre(consume ? otra : propia) };
}

async function productoActivo(con, codigo) {
  const [[p]] = await con.query(
    `SELECT id_producto, codigo, IFNULL(caracteristica, '') AS caracteristica
     FROM productos WHERE codigo = ? AND estado = 'ACTIVO' LIMIT 1`, [codigo]);
  return p || null;
}

/** Ejecuta el procedimiento y convierte su mensaje en error si no movió nada. */
async function llamar(con, sp, datos, sale) {
  await con.query(`CALL ${sp}(${datos.map(() => "?").join(", ")}, @mensaje);`, datos);
  const [[{ mensaje }]] = await con.query("SELECT @mensaje AS mensaje;");
  if (/correctamente|^OK\b/i.test(mensaje || "")) return mensaje;
  if (/insuficiente/i.test(mensaje || "")) throw falla(400, `Stock insuficiente en ${sale}`);
  throw falla(400, mensaje || "No se pudo mover el producto");
}

/**
 * El código de la caja (catálogo) trae la característica: CI0720010110P38. En
 * Corte Guarnecido el producto aún no la tiene: CI072001038. Devuelve ambas
 * partes, o null si el código no lleva una característica conocida.
 */
async function separarCaracteristica(con, codigo) {
  if (codigo.length < 7) return null;
  const caracteristica = codigo.slice(-6, -2);
  const [[existe]] = await con.query(
    "SELECT 1 AS si FROM caracteristicas WHERE LPAD(valor, GREATEST(4, CHAR_LENGTH(valor)), '0') = ? LIMIT 1", [caracteristica]);
  return existe ? { base: codigo.slice(0, -6) + codigo.slice(-2), caracteristica } : null;
}

async function consumirEnEmpaque(con, { otra, codigo, cantidad, usuario, observaciones, sale }) {
  if (otra === CORTE_GUARNECIDO) {
    const partes = await separarCaracteristica(con, codigo);
    const base = partes && (await productoActivo(con, partes.base));
    if (base) {
      return llamar(con, "sp_finalizar_producto_terminada", [
        base.id_producto, codigo, partes.caracteristica, cantidad, otra, EMPAQUE,
        usuario.id_usuario, "COMPLETO", `${observaciones} ${codigo}`.trim(), 1,
      ], sale);
    }
  }
  if (!(await productoActivo(con, codigo))) throw falla(404, "Producto no encontrado");
  return llamar(con, "sp_consumo_terminada_proceso",
    [otra, EMPAQUE, codigo, cantidad, usuario.id_usuario, observaciones], sale);
}

/** Abre la conexión con identidad, responde y traduce los errores. */
const atender = (accion, titulo) => async (req, res) => {
  let con;
  try {
    con = await conIdentidad(poolBetrost, req);
    return success(req, res, 200, await accion(con, req), titulo);
  } catch (e) {
    if (e.estado) return error(req, res, e.estado, e.message);
    console.error("Error en movimiento de bodegas:", e);
    return error(req, res, 500, "Error interno del servidor al mover el producto");
  } finally {
    con?.release();
  }
};

/** GET /product/flujo: qué puede hacer el usuario desde su bodega. */
export const consultarFlujo = atender(async (con, req) => {
  const usuario = await usuarioDe(con, req);
  const [[bodega]] = await con.query("SELECT nombre FROM bodegas WHERE id_bodega = ?", [usuario.id_bodega]);
  const flujo = flujoDe(usuario.id_bodega);
  const base = { id_bodega: usuario.id_bodega, nombre_bodega: bodega?.nombre || "" };
  if (!flujo) return { ...base, accion: null, tipo: null, devuelve: false, bodegas: [] };
  const [bodegas] = await con.query(
    `SELECT b.id_bodega, b.nombre FROM bodegas b
     INNER JOIN permisos_bodegas p ON p.id_bodega = b.id_bodega
     WHERE p.id_usuario = ? AND b.id_bodega IN (?) ORDER BY b.nombre`, [usuario.id_usuario, flujo.bodegas]);
  return { ...base, accion: flujo.accion, tipo: flujo.tipo, devuelve: Boolean(flujo.devuelve), bodegas };
});

/**
 * PUT /product/transferencia. id_bodega_origen es la bodega del usuario e
 * id_bodega_destino la otra, tanto si envía como si consume.
 */
export const transferirProducto = atender(async (con, req) => {
  const { devolucion, observaciones, tipo_movimiento } = req.body;
  const propia = enteroPositivo(req.body.id_bodega_origen);
  const otra = enteroPositivo(req.body.id_bodega_destino);
  const codigo = leerCodigo(req.body.codigo_producto);
  const cantidad = leerCantidad(req.body.cantidad);
  const esDevolucion = devolucion === true;
  const { usuario, tipo, sale } = await autorizar(con, req,
    { propia, otra, tipo: texto(tipo_movimiento).toUpperCase(), devolucion: esDevolucion });
  if (propia === TERMINADA) throw falla(400, "En esta bodega la característica es obligatoria");

  let nota = texto(observaciones);
  if (esDevolucion) {
    const mal = errorMotivo(nota);
    if (mal) throw falla(400, mal);
    nota = `DEVOLUCIÓN POR DEFECTO: ${nota}`;
  }
  if (propia === EMPAQUE) {
    return { mensaje: await consumirEnEmpaque(con, { otra, codigo, cantidad, usuario, observaciones: nota, sale }) };
  }

  const producto = await productoActivo(con, codigo);
  if (!producto) throw falla(404, "Producto no encontrado");
  const observacion = construirObservacionFinal({
    observaciones: nota, idBodegaOrigen: propia, codigoProducto: codigo, caracteristica: producto.caracteristica,
  });
  // sp_transferir_productos solo sabe consumir desde 23, 2, 21, 6 y 25. Para
  // Guarnecida Interna se le pide el mismo movimiento por el lado físico.
  const [a, b] = propia === GUARNECIDA_INTERNA ? [otra, propia] : [propia, otra];
  return { mensaje: await llamar(con, "sp_transferir_productos",
    [a, b, codigo, cantidad, usuario.id_usuario, observacion, tipo], sale) };
}, "PRODUCTO TRANSFERIDO EXITOSAMENTE");

/** PUT /product/finalizar-terminada: Terminada consume y agrega la característica. */
export const finalizarProductoTerminada = atender(async (con, req) => {
  const cantidad = leerCantidad(req.body.cantidad);
  const codigo = leerCodigo(req.body.codigo_producto).replace(/^PP[CGMIVT]/, "");
  const caracteristica = texto(req.body.caracteristica).padStart(4, "0");
  if (!texto(req.body.caracteristica)) throw falla(400, "La característica es obligatoria");
  if (codigo.length < 3) throw falla(400, "Código demasiado corto");
  const propia = enteroPositivo(req.body.id_bodega_origen);
  if (propia !== TERMINADA) throw falla(400, "Solo la bodega de Terminada agrega la característica");
  const otra = enteroPositivo(req.body.id_bodega_destino);
  const { usuario, tipo, sale } = await autorizar(con, req,
    { propia, otra, tipo: texto(req.body.tipo_movimiento).toUpperCase() });

  const producto = await productoActivo(con, codigo);
  if (!producto) throw falla(404, "Producto no encontrado");
  const codigoFinal = codigo.slice(0, -2) + caracteristica + codigo.slice(-2);
  const mensaje = await llamar(con, "sp_finalizar_producto_terminada", [
    producto.id_producto, codigoFinal, caracteristica, cantidad, otra, propia,
    usuario.id_usuario, tipo, codigoFinal, 1,
  ], sale);
  return { mensaje, codigo: codigoFinal };
}, "PRODUCTO FINALIZADO EN TERMINADA EXITOSAMENTE");

/** GET /product/consumo-terminada-proceso: código de barras → producto y stock. */
export const consultarConsumoTerminadaProceso = atender(async (con, req) => {
  const barras = texto(req.query.codigo_barras);
  if (!barras) throw falla(400, "El código de barras es obligatorio");
  const consumo = enteroPositivo(req.query.id_bodega_consumo) || TERMINADA;
  if (!flujoDe(EMPAQUE).bodegas.includes(consumo)) throw falla(400, "Empaque no consume de esa bodega");
  const [[catalogo]] = await con.query(
    "SELECT referencia, sku FROM catalogo_productos WHERE codigo_barras = ? AND estado = 1 LIMIT 1", [barras]);
  if (!catalogo) throw falla(404, "Código de barras no registrado en el catálogo");

  const talla = barras.slice(-2);
  const codigo = `${catalogo.referencia}${talla}`;
  const partes = consumo === CORTE_GUARNECIDO ? await separarCaracteristica(con, codigo) : null;
  const producto = (partes && (await productoActivo(con, partes.base))) || (await productoActivo(con, codigo));
  const [[stock]] = producto ? await con.query(
    "SELECT cantidad_disponible AS n FROM inventario WHERE id_producto = ? AND id_bodega = ?", [producto.id_producto, consumo]) : [[]];
  return {
    codigo_barras: barras, referencia: catalogo.referencia, sku: catalogo.sku, talla, codigo_producto: codigo,
    id_producto: producto?.id_producto ?? null, caracteristica: producto?.caracteristica ?? "",
    stock_disponible: stock?.n ?? 0,
    bodega_terminada_proceso: consumo, bodega_terminada_completo: EMPAQUE,
  };
});

/** PUT /product/consumo-terminada-proceso: vista de consumo Terminada → Empaque. */
export const ejecutarConsumoTerminadaProceso = atender(async (con, req) => {
  const codigo = leerCodigo(req.body.codigo_producto);
  const cantidad = leerCantidad(req.body.cantidad);
  const { usuario, sale } = await autorizar(con, req, { propia: EMPAQUE, otra: TERMINADA });
  const mensaje = await consumirEnEmpaque(con,
    { otra: TERMINADA, codigo, cantidad, usuario, observaciones: texto(req.body.observaciones), sale });
  return { mensaje, codigo_producto: codigo, cantidad };
}, "CONSUMO A EMPAQUE EXITOSO");
