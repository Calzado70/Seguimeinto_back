/* Gian ADSO */
import poolBetrost from "../config/mysql.db";
import { success, error } from "../messages/browser";
import {
  contarFilas,
  enviarTotalCount,
  normalizarPaginacion,
} from "../utils/paginacion";
import { conIdentidad } from "../utils/identidad";
import {
  recortarFila,
  registrarAuditoria,
} from "../utils/auditoria";
import { config } from "dotenv";
import { texto, enteroPositivo, largo } from "../utils/validar";
config();

const consultar_inventario = async (req, res) => {
  const { nombre_bodega } = req.query;

  try {
    let query = `
      SELECT *
      FROM vista_inventario_con_observacion
    `;

    const params = [];

    // ðŸ” filtro opcional por bodega
    if (nombre_bodega) {
      query += ` WHERE bodega = ?`;
      params.push(nombre_bodega.trim());
    }

    const [rows] = await poolBetrost.query(query, params);

    if (rows.length > 0) {
      return success(req, res, 200, rows);
    } else {
      return error(
        req,
        res,
        404,
        "No se encontraron productos en el inventario",
      );
    }
  } catch (err) {
    console.error("Error al consultar inventario:", err);

    return error(req, res, 500, "Error interno del servidor");
  }
};

const consultar_stock = async (req, res) => {
  const { codigo_producto } = req.query;

  // Validar que codigo_producto estÃ© presente y sea vÃ¡lido
  if (
    !codigo_producto ||
    typeof codigo_producto !== "string" ||
    codigo_producto.trim() === ""
  ) {
    return error(
      req,
      res,
      400,
      "El cÃ³digo del producto debe ser una cadena no vacÃ­a",
    );
  }

  try {
    const [respuesta] = await poolBetrost.query(
      `CALL sp_consultar_stock_producto(?);`,
      [codigo_producto.trim()],
    );
    if (respuesta[0] && respuesta[0].length > 0) {
      success(req, res, 200, respuesta[0]);
    } else {
      error(
        req,
        res,
        404,
        "No se encontrÃ³ stock disponible para el producto especificado",
      );
    }
  } catch (err) {
    console.error("Error al consultar el stock del producto:", err);
    error(
      req,
      res,
      500,
      "Error interno del servidor al consultar el stock del producto",
    );
  }
};

const consultar_movimientos = async (req, res) => {
  const { id_bodega, fecha_inicio, fecha_fin, codigo_inteligente } = req.query;

  try {
    const [respuesta] = await poolBetrost.query(
      `CALL sp_consultar_movimientos(?, ?, ?, ?);`,
      [
        id_bodega ? parseInt(id_bodega) : null,
        fecha_inicio || null,
        fecha_fin || null,
        codigo_inteligente || null,
      ],
    );

    if (respuesta[0] && respuesta[0].length > 0) {
      return success(req, res, 200, respuesta[0]);
    } else {
      return error(req, res, 404, "No se encontraron movimientos");
    }
  } catch (err) {
    console.error("Error al consultar los movimientos:", err);
    return res.status(500).json({
      ok: false,
      message: "Error interno del servidor al consultar los movimientos",
    });
  }
};

const isValidDate = (dateString) => {
  const regex = /^\d{4}-\d{2}-\d{2}$/;
  if (!regex.test(dateString)) return false;

  const date = new Date(dateString);
  const timestamp = date.getTime();

  if (typeof timestamp !== "number" || Number.isNaN(timestamp)) return false;

  return dateString === date.toISOString().split("T")[0];
};

const iniciar_sesion_escaneo = async (req, res) => {
  const { id_bodega, nombre_usuario, observaciones } = req.body;

  if (!id_bodega || isNaN(id_bodega) || id_bodega <= 0) {
    return error(
      req,
      res,
      400,
      "El ID de la bodega debe ser un nÃºmero entero positivo",
    );
  }

  if (parseInt(id_bodega) !== 1) {
    return error(
      req,
      res,
      403,
      "Solo se permite iniciar sesiÃ³n de escaneo en la bodega principal",
    );
  }

  if (!nombre_usuario || typeof nombre_usuario !== "string") {
    return error(
      req,
      res,
      400,
      "El nombre del usuario es requerido y debe ser texto",
    );
  }

  try {
    // 1. Buscar el ID del usuario por nombre
    const [usuarios] = await poolBetrost.query(
      `SELECT id_usuario FROM usuarios WHERE nombre = ? LIMIT 1`,
      [nombre_usuario.trim()],
    );

    if (usuarios.length === 0) {
      return error(req, res, 404, "Usuario no encontrado con ese nombre");
    }

    const id_usuario = usuarios[0].id_usuario;

    // 2. Llamar al procedimiento almacenado con el ID encontrado
    await poolBetrost.query(
      `CALL sp_iniciar_sesion_escaneo(?, ?, ?, @p_id_sesion, @p_mensaje);`,
      [parseInt(id_bodega), id_usuario, observaciones || null],
    );

    const [output] = await poolBetrost.query(
      `SELECT @p_id_sesion AS id_sesion, @p_mensaje AS mensaje`,
    );

    const { id_sesion, mensaje } = output[0];

    if (id_sesion > 0) {
      return success(req, res, 200, { id_sesion, mensaje });
    } else {
      return error(req, res, 400, mensaje);
    }
  } catch (err) {
    console.error("Error al iniciar sesiÃ³n de escaneo:", err);
    return error(
      req,
      res,
      500,
      "Error interno del servidor al iniciar sesiÃ³n de escaneo",
    );
  }
};

const agregar_producto_sesion = async (req, res) => {
  console.log("ðŸ“¦ Body recibido en /product/agregar:", req.body);
  const { id_sesion, codigo_producto, cantidad } = req.body;

  // Validate input parameters
  if (!id_sesion || isNaN(id_sesion) || id_sesion <= 0) {
    return error(
      req,
      res,
      400,
      "El ID de la sesiÃ³n debe ser un nÃºmero entero positivo",
    );
  }
  if (
    !codigo_producto ||
    typeof codigo_producto !== "string" ||
    codigo_producto.trim() === ""
  ) {
    return error(
      req,
      res,
      400,
      "El cÃ³digo del producto debe ser una cadena no vacÃ­a",
    );
  }
  // Antes "2.7" se guardaba como 2: ahora se rechaza.
  if (!enteroPositivo(cantidad)) {
    return error(
      req,
      res,
      400,
      "La cantidad debe ser un nÃºmero entero positivo",
    );
  }

  try {
    const [result] = await poolBetrost.query(
      `CALL sp_agregar_producto_sesion(?, ?, ?, @p_mensaje);`,
      [parseInt(id_sesion), codigo_producto.trim(), parseInt(cantidad)],
    );

    // Retrieve the output parameter
    const [output] = await poolBetrost.query(`SELECT @p_mensaje AS mensaje`);

    const { mensaje } = output[0];

    if (mensaje === "Producto agregado correctamente") {
      success(req, res, 200, { mensaje });
    } else {
      error(req, res, 400, mensaje);
    }
  } catch (err) {
    // Antes el catch se llamaba `error` y tapaba la función: la petición se quedaba sin respuesta.
    console.error("Error al agregar producto a la sesiÃ³n:", err);
    error(
      req,
      res,
      500,
      "Error interno del servidor al agregar producto a la sesiÃ³n",
    );
  }
};

const obtener_detalle_sesion = async (req, res) => {
  const { id_sesion } = req.query;

  // Validate input parameter
  if (!id_sesion || isNaN(id_sesion) || id_sesion <= 0) {
    return error(
      req,
      res,
      400,
      "El ID de la sesiÃ³n debe ser un nÃºmero entero positivo",
    );
  }

  try {
    const [results] = await poolBetrost.query(
      `CALL sp_obtener_detalle_sesion(?);`,
      [parseInt(id_sesion)],
    );

    // Extract the two result sets
    const sesion = results[0] && results[0].length > 0 ? results[0][0] : null;
    const detalles = results[1] || [];

    if (!sesion) {
      return error(req, res, 404, "No se encontrÃ³ la sesiÃ³n especificada");
    }

    // Return both the session summary and product details
    success(req, res, 200, {
      sesion,
      detalles,
    });
  } catch (err) {
    console.error("Error al obtener detalle de la sesiÃ³n:", err);
    error(
      req,
      res,
      500,
      "Error interno del servidor al obtener detalle de la sesiÃ³n",
    );
  }
};

const cancelar_sesion_escaneo = async (req, res) => {
  const { id_sesion } = req.body;

  // Validate input parameter
  if (!id_sesion || isNaN(id_sesion) || id_sesion <= 0) {
    return error(
      req,
      res,
      400,
      "El ID de la sesiÃ³n debe ser un nÃºmero entero positivo",
    );
  }

  try {
    const [result] = await poolBetrost.query(
      `CALL sp_cancelar_sesion_escaneo(?, @p_mensaje);`,
      [parseInt(id_sesion)],
    );

    // Retrieve the output parameter
    const [output] = await poolBetrost.query(`SELECT @p_mensaje AS mensaje`);

    const { mensaje } = output[0];

    if (mensaje === "SesiÃ³n cancelada correctamente") {
      success(req, res, 200, { mensaje });
    } else {
      error(req, res, 400, mensaje);
    }
  } catch (err) {
    console.error("Error al cancelar sesiÃ³n de escaneo:", err);
    error(
      req,
      res,
      500,
      "Error interno del servidor al cancelar sesiÃ³n de escaneo",
    );
  }
};

const finalizarSesionEscaneo = async (req, res) => {
  const { id_sesion } = req.body;

  if (!id_sesion) {
    return res.status(400).json({ error: "El id_sesion es requerido" });
  }

  try {
    const connection = await conIdentidad(poolBetrost, req);

    try {
      await connection.query(`CALL sp_finalizar_sesion_escaneo(?, @mensaje);`, [
        id_sesion,
      ]);

      const [[{ mensaje }]] = await connection.query(
        `SELECT @mensaje AS mensaje;`,
      );

      console.log("ðŸ“¦ MENSAJE DEL SP:", mensaje);

      if (mensaje.toLowerCase().includes("error")) {
        return res.status(400).json({ mensaje });
      }

      res.status(200).json({ mensaje });
    } finally {
      connection.release();
    }
  } catch (error) {
    console.error("Error al finalizar sesiÃ³n:", error);
    res.status(500).json({ error: "Error al finalizar la sesiÃ³n de escaneo" });
  }
};

const PREFIJOS_BODEGA = {
  1: "PPC",
  2: "PPM",
  3: "PPI",
  4: "PPV",
  5: "PPG",
  6: "",
  7: "PPG",
  8: "PPG",
  9: "PPG",
  10: "PPG",
  11: "PPG",
  12: "PPG",
  13: "PPG",
  14: "PPG",
  15: "PPG",
  16: "PPG",
  17: "PPG",
  18: "PPG",
  19: "PPG",
  20: "PPM",
  21: "PPM",
  22: "PPV",
  23: "PPG",
  25: "",
};

const obtenerPrefijoBodega = (idBodegaOrigen) => {
  const clave = Number(idBodegaOrigen);
  return Object.prototype.hasOwnProperty.call(PREFIJOS_BODEGA, clave)
    ? PREFIJOS_BODEGA[clave]
    : "PPG";
};

const construirCodigoModificado = (codigoProducto, caracteristica = "") => {
  if (!caracteristica) return codigoProducto;

  return `${codigoProducto.slice(0, -2)}${caracteristica}${codigoProducto.slice(-2)}`;
};

const construirObservacionFinal = ({
  observaciones,
  idBodegaOrigen,
  codigoProducto,
  caracteristica,
}) => {
  const prefijo = obtenerPrefijoBodega(idBodegaOrigen);
  const codigoModificado = construirCodigoModificado(
    codigoProducto,
    caracteristica,
  );

  return `${observaciones || ""} ${prefijo}${codigoModificado}`.trim();
};

const transferirProducto = async (req, res) => {
  let connection;

  try {
    let {
      id_bodega_origen,
      id_bodega_destino,
      codigo_producto,
      cantidad,
      observaciones,
      tipo_movimiento,
    } = req.body;

    id_bodega_origen = Number.parseInt(id_bodega_origen, 10);
    id_bodega_destino = Number.parseInt(id_bodega_destino, 10);
    // La vista de transferencias cuenta medias unidades (0.5 = una lengua de
    // zapato; dos lenguas = 1 par), por eso se acepta un decimal.
    cantidad = Math.round(Number(cantidad) * 10) / 10;
    const id_usuario = Number.parseInt(req.user.id_usuario, 10);
    codigo_producto = codigo_producto?.trim();
    observaciones = observaciones?.trim() || "";
    tipo_movimiento = tipo_movimiento?.trim()?.toUpperCase();

    if (
      Number.isNaN(id_bodega_origen) ||
      Number.isNaN(id_bodega_destino) ||
      Number.isNaN(cantidad) ||
      Number.isNaN(id_usuario) ||
      !codigo_producto ||
      !tipo_movimiento
    ) {
      return error(
        req,
        res,
        400,
        "Faltan campos requeridos para la transferencia",
      );
    }

    if (cantidad <= 0) {
      return error(req, res, 400, "La cantidad debe ser mayor a 0");
    }

    if (id_bodega_origen === id_bodega_destino) {
      return error(
        req,
        res,
        400,
        "La bodega origen y destino no pueden ser iguales",
      );
    }

    const tiposValidos = ["ENTRADA", "PROCESO", "COMPLETO"];
    if (!tiposValidos.includes(tipo_movimiento)) {
      return error(req, res, 400, "Tipo de movimiento invalido");
    }

    connection = await conIdentidad(poolBetrost, req);

    const [[usuario]] = await connection.query(
      `SELECT id_usuario FROM usuarios WHERE id_usuario = ? LIMIT 1`,
      [id_usuario],
    );

    if (!usuario) {
      return error(req, res, 404, "Usuario no existe");
    }

    const [[producto]] = await connection.query(
      `
    SELECT 
      id_producto,
      codigo,
      estado,
      IFNULL(caracteristica, '') AS caracteristica
    FROM productos
    WHERE TRIM(codigo) = TRIM(?)
      AND UPPER(TRIM(estado)) = 'ACTIVO'
    LIMIT 1
  `,
      [codigo_producto],
    );

    if (!producto) {
      return error(req, res, 404, "Producto no encontrado");
    }

    const observacionFinal = construirObservacionFinal({
      observaciones,
      idBodegaOrigen: id_bodega_origen,
      codigoProducto: codigo_producto,
      caracteristica: producto.caracteristica,
    });

    await connection.query(
      `CALL sp_transferir_productos(?, ?, ?, ?, ?, ?, ?, @mensaje);`,
      [
        id_bodega_origen,
        id_bodega_destino,
        codigo_producto,
        cantidad,
        id_usuario,
        observacionFinal,
        tipo_movimiento,
      ],
    );

    const [[mensajeResult]] = await connection.query(
      `SELECT @mensaje AS mensaje;`,
    );
    const mensaje = mensajeResult?.mensaje || "Respuesta desconocida";

    const esError = [
      "stock insuficiente",
      "error",
      "no existe",
      "no encontrado",
    ].some((texto) => mensaje.toLowerCase().includes(texto));

    if (esError) {
      return error(req, res, 400, mensaje);
    }

    return success(
      req,
      res,
      200,
      { mensaje },
      "PRODUCTO TRANSFERIDO EXITOSAMENTE",
    );
  } catch (err) {
    console.error("Error transferencia:", {
      error: err.message,
      body: req.body,
    });

    return error(
      req,
      res,
      500,
      "Error interno del servidor al transferir producto",
    );
  } finally {
    if (connection) connection.release();
  }
};

const finalizarProductoTerminada = async (req, res) => {
  let {
    codigo_producto,
    caracteristica,
    cantidad,
    id_bodega_origen,
    id_bodega_destino,
    tipo_movimiento,
  } = req.body;

  id_bodega_origen = Number.parseInt(id_bodega_origen, 10);
  id_bodega_destino = Number.parseInt(id_bodega_destino, 10) || id_bodega_origen;
  cantidad = Number.parseInt(cantidad, 10);
  const id_usuario = Number.parseInt(req.user.id_usuario, 10);
  codigo_producto = codigo_producto?.trim();
  caracteristica = caracteristica?.trim() || "";
  tipo_movimiento = tipo_movimiento?.trim()?.toUpperCase() || "COMPLETO";

  if (
    Number.isNaN(id_bodega_origen) ||
    Number.isNaN(cantidad) ||
    Number.isNaN(id_usuario) ||
    !codigo_producto
  ) {
    return error(
      req,
      res,
      400,
      "Faltan campos requeridos para finalizar el producto",
    );
  }

  if (cantidad <= 0) {
    return error(req, res, 400, "La cantidad debe ser mayor a 0");
  }

  if (!caracteristica) {
    return error(req, res, 400, "La caracterÃ­stica es obligatoria");
  }

  // Agregar cero adelante si la caracterÃ­stica tiene menos de 4 caracteres (ej: 30P â†’ 030P)
  if (caracteristica.length < 4) {
    caracteristica = caracteristica.padStart(4, "0");
  }

  const tiposValidos = ["ENTRADA", "PROCESO", "COMPLETO"];
  if (!tiposValidos.includes(tipo_movimiento)) {
    return error(req, res, 400, "Tipo de movimiento invÃ¡lido");
  }

  let connection;

  try {
    connection = await conIdentidad(poolBetrost, req);

    // 1. Validar usuario
    const [[usuario]] = await connection.query(
      `SELECT id_usuario FROM usuarios WHERE id_usuario = ? LIMIT 1`,
      [id_usuario],
    );
    if (!usuario) {
      return error(req, res, 404, "Usuario no existe");
    }

    // 2. Quitar prefijo si viene con el (PPC/PPG/PPM/PPI/PPV/PPT)
    let baseCodigo = codigo_producto;
    if (/^(PPC|PPG|PPM|PPI|PPV|PPT)/.test(codigo_producto)) {
      baseCodigo = codigo_producto.substring(3);
    }

    // 3. Validar que el cÃ³digo base tenga suficientes caracteres
    if (baseCodigo.length < 3) {
      return error(req, res, 400, "CÃ³digo demasiado corto");
    }

    // 4. Construir cÃ³digo final: base[0..-2] + caracteristica + base[-2..]
    const codigoFinal =
      baseCodigo.slice(0, -2) + caracteristica + baseCodigo.slice(-2);

    // 5. Obtener producto origen
    const [[producto]] = await connection.query(
      `SELECT id_producto FROM productos WHERE codigo = ? AND estado = 'ACTIVO' LIMIT 1`,
      [baseCodigo],
    );
    if (!producto) {
      return error(req, res, 404, "Producto no encontrado");
    }

    // 6. Determinar bodegas segÃºn el flujo
    let bodegaConsumo;
    let bodegaDestino;
    let crearProductoNuevo;

    // Terminada Completo (25) + COMPLETO â†’ consume de Terminada Proceso (6) â†’ crea producto nuevo
    if (id_bodega_origen === 25 && tipo_movimiento === "COMPLETO") {
      bodegaConsumo = 6;
      bodegaDestino = 25;
      crearProductoNuevo = 1;
    }
    // Terminada Proceso (6) + PROCESO/ENTRADA â†’ consume de Montaje Completo (21) â†’ genera cÃ³digo con caracterÃ­stica
    else if (id_bodega_origen === 6 && ["PROCESO", "ENTRADA"].includes(tipo_movimiento)) {
      bodegaConsumo = 21;
      bodegaDestino = 6;
      crearProductoNuevo = 1;
    }
    // Flujo normal
    else {
      bodegaConsumo = id_bodega_origen;
      bodegaDestino = id_bodega_destino;
      crearProductoNuevo = 1;
    }

    // 7. Construir observaciÃ³n
    const observacion = `${crearProductoNuevo ? codigoFinal : baseCodigo}`;

    // 8. Llamar SP simplificado
    await connection.query(
      `CALL sp_finalizar_producto_terminada(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, @mensaje);`,
      [
        producto.id_producto,
        crearProductoNuevo ? codigoFinal : baseCodigo,
        caracteristica,
        cantidad,
        bodegaConsumo,
        bodegaDestino,
        id_usuario,
        tipo_movimiento,
        observacion,
        crearProductoNuevo,
      ],
    );

    const [[{ mensaje }]] = await connection.query(
      `SELECT @mensaje AS mensaje;`,
    );

    const esError = ["insuficiente", "error"].some((texto) =>
      mensaje.toLowerCase().includes(texto),
    );

    if (esError) {
      return error(req, res, 400, mensaje);
    }

    return success(
      req,
      res,
      200,
      { mensaje, codigo: crearProductoNuevo ? codigoFinal : baseCodigo },
      "PRODUCTO FINALIZADO EN TERMINADA EXITOSAMENTE",
    );
  } catch (err) {
    console.error("Error al finalizar producto en terminada:", err);
    return error(
      req,
      res,
      500,
      "Error interno del servidor al finalizar producto en terminada",
    );
  } finally {
    if (connection) connection.release();
  }
};

// Ajusta el inventario de un producto en una bodega a una cantidad contada
// en fÃ­sico. El enum de movimientos.tipo_movimiento no incluye 'AJUSTE', por
// eso se registra como 'ENTRADA' con el delta (positivo o negativo), igual
// que la importaciÃ³n de saldos. Devuelve el detalle del ajuste aplicado.
async function aplicarAjuste(connection, req, {
  id_bodega,
  id_producto,
  codigo_producto,
  cantidadFisica,
  idUsuario,
  motivo,
}) {
  let producto;

  if (Number.isInteger(id_producto)) {
    [[producto]] = await connection.query(
      `SELECT id_producto, codigo FROM productos WHERE id_producto = ? AND estado = 'ACTIVO' LIMIT 1`,
      [id_producto],
    );
  } else {
    [[producto]] = await connection.query(
      `SELECT id_producto, codigo FROM productos WHERE codigo = ? AND estado = 'ACTIVO' LIMIT 1`,
      [codigo_producto],
    );
  }

  if (!producto) {
    throw new Error(`Producto "${codigo_producto ?? id_producto}" no encontrado`);
  }

  const [[existente]] = await connection.query(
    `SELECT cantidad_disponible FROM inventario
     WHERE id_producto = ? AND id_bodega = ? FOR UPDATE`,
    [producto.id_producto, id_bodega],
  );
  const cantidadAnterior = Number(existente?.cantidad_disponible) || 0;
  const diferencia = cantidadFisica - cantidadAnterior;

  if (diferencia === 0) {
    return {
      id_producto: producto.id_producto,
      codigo: producto.codigo,
      anterior: cantidadAnterior,
      fisico: cantidadFisica,
      diferencia: 0,
      estado: "sin_cambios",
    };
  }

  await connection.query(
    `INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible)
     VALUES (?, ?, ?)
     ON DUPLICATE KEY UPDATE
       cantidad_disponible = VALUES(cantidad_disponible),
       fecha_actualizacion = CURRENT_TIMESTAMP`,
    [producto.id_producto, id_bodega, cantidadFisica],
  );

  const observaciones = construirObservacionFinal({
    observaciones: motivo,
    idBodegaOrigen: id_bodega,
    codigoProducto: producto.codigo,
    caracteristica: "",
  });

  await connection.query(
    `INSERT INTO movimientos
       (id_producto, id_bodega_destino, id_usuario_responsable, tipo_movimiento, cantidad, observaciones)
     VALUES (?, ?, ?, 'ENTRADA', ?, ?)`,
    [producto.id_producto, id_bodega, idUsuario, diferencia, observaciones],
  );

  await registrarAuditoria(connection, req, {
    tabla: "inventario",
    accion: "AJUSTE",
    datos_despues: {
      codigo: producto.codigo,
      id_bodega,
      cantidad_anterior: cantidadAnterior,
      cantidad_nueva: cantidadFisica,
      diferencia,
    },
  });

  return {
    id_producto: producto.id_producto,
    codigo: producto.codigo,
    anterior: cantidadAnterior,
    fisico: cantidadFisica,
    diferencia,
    estado: "ajustado",
  };
}

const ajustarInventario = async (req, res) => {
  const { id_bodega, codigo_producto, nueva_cantidad, motivo } = req.body;

  const idBodega = Number.parseInt(id_bodega, 10);
  const cantidadFisica = Number.parseInt(nueva_cantidad, 10);

  if (
    !Number.isInteger(idBodega) ||
    !codigo_producto ||
    Number.isNaN(cantidadFisica) ||
    cantidadFisica < 0
  ) {
    return error(req, res, 400, "Faltan campos obligatorios o cantidad invÃ¡lida");
  }

  const idUsuario = Number.parseInt(req.user.id_usuario, 10);
  let connection;

  try {
    connection = await conIdentidad(poolBetrost, req);
    await connection.beginTransaction();

    const resultado = await aplicarAjuste(connection, req, {
      id_bodega: idBodega,
      codigo_producto,
      cantidadFisica,
      idUsuario,
      motivo: normalizarMotivo(motivo),
    });

    await connection.commit();

    return success(req, res, 200, {
      mensaje: `Inventario ajustado. Anterior: ${resultado.anterior}, Nuevo: ${resultado.fisico}`,
      ...resultado,
    });
  } catch (e) {
    await connection?.rollback().catch(() => {});
    console.error("Error al ajustar inventario:", e);
    return error(req, res, 400, e.message || "Error interno al ajustar inventario");
  } finally {
    connection?.release();
  }
};

// Ajuste por lote (toma fÃ­sica): fija la cantidad contada de varios productos
// de una bodega en una sola transacciÃ³n. `ajustes` = [{ id_producto, codigo,
// cantidad_fisica }]. Solo aplica las filas cuya cantidad difiere del sistema.
const ajustarInventarioLote = async (req, res) => {
  const { id_bodega, motivo, ajustes } = req.body || {};

  const idBodega = Number.parseInt(id_bodega, 10);
  const motivoTexto = normalizarMotivo(motivo);

  if (!Number.isInteger(idBodega)) {
    return error(req, res, 400, "La bodega es obligatoria.");
  }
  if (!motivoTexto) {
    return error(req, res, 400, "El motivo del ajuste es obligatorio.");
  }
  if (!Array.isArray(ajustes) || ajustes.length === 0) {
    return error(req, res, 400, "Debe enviar al menos un producto a ajustar.");
  }
  if (ajustes.length > 2000) {
    return error(req, res, 400, "MÃ¡ximo 2000 productos por ajuste.");
  }

  const idUsuario = Number.parseInt(req.user.id_usuario, 10);
  let connection;

  try {
    connection = await conIdentidad(poolBetrost, req);
    await connection.beginTransaction();

    const resultados = [];

    for (const item of ajustes) {
      const cantidadFisica = Number.parseInt(item.cantidad_fisica, 10);
      if (Number.isNaN(cantidadFisica) || cantidadFisica < 0) {
        throw new Error(`Cantidad invÃ¡lida para "${item.codigo ?? item.id_producto}".`);
      }

      const resultado = await aplicarAjuste(connection, req, {
        id_bodega: idBodega,
        id_producto: Number.isInteger(item.id_producto)
          ? item.id_producto
          : Number.parseInt(item.id_producto, 10),
        codigo_producto: item.codigo,
        cantidadFisica,
        idUsuario,
        motivo: motivoTexto,
      });

      resultados.push(resultado);
    }

    await connection.commit();

    const ajustadas = resultados.filter((r) => r.estado === "ajustado").length;

    return success(req, res, 200, {
      mensaje: `Ajuste aplicado: ${ajustadas} producto(s) con diferencia.`,
      total: resultados.length,
      ajustadas,
      resultados,
    });
  } catch (e) {
    await connection?.rollback().catch(() => {});
    console.error("Error al ajustar inventario por lote:", e);
    return error(req, res, 400, e.message || "Error interno al ajustar inventario");
  } finally {
    connection?.release();
  }
};

function normalizarMotivo(valor) {
  return String(valor ?? "").trim();
}

const crear_producto = async (req, res) => {
  let { codigo, caracteristica } = req.body;

  // Validar el cÃ³digo
  if (!codigo || typeof codigo !== "string" || codigo.trim() === "") {
    return error(req, res, 400, "El cÃ³digo es obligatorio y debe ser texto.");
  }

  // Si no hay caracteristica, usar "N/A" por defecto
  if (
    !caracteristica ||
    typeof caracteristica !== "string" ||
    caracteristica.trim() === ""
  ) {
    caracteristica = "";
  }

  try {
    await poolBetrost.query(`CALL sp_crear_producto(?, ?)`, [
      codigo.trim(),
      caracteristica.trim(),
    ]);

    success(req, res, 200, { mensaje: "Producto creado correctamente." });
  } catch (err) {
    console.error("Error al crear producto:", err);

    if (err.errno === 1062) {
      return error(
        req,
        res,
        400,
        "El cÃ³digo ya estÃ¡ registrado o estÃ¡ inactivo.",
      );
    }

    error(req, res, 500, "Error interno del servidor al crear el producto.");
  }
};

const actualizarCaracteristica = async (req, res) => {
  console.log("BODY RECIBIDO:", req.body);
  const { codigo_producto, nueva_caracteristica } = req.body;

  if (!codigo_producto || !nueva_caracteristica) {
    return res.status(400).json({ error: "Faltan datos" });
  }

  try {
    const connection = await conIdentidad(poolBetrost, req);
    try {
      const [result] = await connection.query(
        `CALL sp_actualizar_caracteristica_producto(?, ?, @mensaje);`,
        [codigo_producto, nueva_caracteristica],
      );

      const [mensajeResult] = await connection.query(
        `SELECT @mensaje AS mensaje;`,
      );
      const mensaje = mensajeResult[0].mensaje;
      console.log("MENSAJE SP:", mensaje);

      res.status(200).json({ mensaje });
    } finally {
      connection.release();
    }
  } catch (error) {
    console.error("Error al actualizar caracterÃ­stica:", error);
    res.status(500).json({ error: "Error interno del servidor" });
  }
};


// CONTROLADORES PARA LA CONSULTA CREAR MODIFICAR O INHABILITAR PRODUCTOS EN EL CATALOGO

const consultarCodigo = async (req, res) => {
  const { codigo_barras } = req.body;

  if (!codigo_barras) {
    return res.status(400).json({
      ok: false,
      mensaje: "CÃ³digo requerido",
    });
  }

  try {
    const [rows] = await poolBetrost.query(
      `
            SELECT 
id_catalogo,
referencia,
sku,
codigo_barras,
fecha_creacion,
estado
            FROM catalogo_productos
            WHERE codigo_barras = ?
            AND estado = 1
            `,
      [codigo_barras],
    );

    if (!rows.length) {
      return res.status(404).json({
        ok: false,
        mensaje: "CÃ³digo no registrado",
      });
    }

    return res.status(200).json({
      ok: true,
      producto: rows[0],
    });
  } catch (err) {
    console.error(err);

    return res.status(500).json({
      ok: false,
      mensaje: "Error interno",
    });
  }
};
/**
 * Consulta informativa de SKU para la pantalla de transferencia.
 * Recibe { codigos: ["CI...", ...] } y devuelve solo los codigos que
 * existen en sku_productos. El frontend muestra "NA"/"N/A" para el resto.
 */
const consultarSku = async (req, res) => {
  try {
    const entrada = Array.isArray(req.body?.codigos) ? req.body.codigos : [];

    const codigos = [
      ...new Set(
        entrada
          .map((codigo) => String(codigo ?? "").trim().toUpperCase())
          .filter(Boolean),
      ),
    ];

    if (!codigos.length) {
      return res.status(400).json({
        ok: false,
        mensaje: "Códigos requeridos",
      });
    }

    if (codigos.length > 500) {
      return res.status(400).json({
        ok: false,
        mensaje: "Máximo 500 códigos por consulta",
      });
    }

    const [rows] = await poolBetrost.query(
      "SELECT codigo, sku, COALESCE(NULLIF(TRIM(descripcion), ''), 'N/A') AS descripcion FROM sku_productos WHERE codigo IN (?)",
      [codigos],
    );

    const skus = {};
    rows.forEach((fila) => {
      skus[fila.codigo] = {
        sku: fila.sku || "NA",
        descripcion: fila.descripcion || "N/A",
      };
    });

    return res.status(200).json({ ok: true, skus });
  } catch (err) {
    console.error(err);

    return res.status(500).json({
      ok: false,
      mensaje: "Error interno",
    });
  }
};
const listar_catalogo = async (req, res) => {
  const { limit, offset } = normalizarPaginacion(req.query);

  // El buscador del frontend filtra por estas mismas tres columnas, asÃ­
  // que el filtro viaja al servidor en lugar de recorrer la tabla entera
  // en el navegador.
  const busqueda = (req.query.buscar || "").trim();

  const where = busqueda
    ? "(codigo_barras LIKE ? OR sku LIKE ? OR referencia LIKE ?)"
    : "";

  const params = busqueda ? Array(3).fill(`%${busqueda}%`) : [];

  try {
    const total = await contarFilas(poolBetrost, "catalogo_productos", where, params);

    const [rows] = await poolBetrost.query(
      `SELECT
  id_catalogo,
  referencia,
  sku,
  codigo_barras,
  fecha_creacion,
  estado
FROM catalogo_productos
${where ? `WHERE ${where}` : ""}
ORDER BY id_catalogo DESC
LIMIT ? OFFSET ?`,
      [...params, limit, offset]
    );

    enviarTotalCount(res, total);

    return success(req, res, 200, rows);
  } catch (err) {
    console.error(err);

    return error(req, res, 500, "Error consultando catÃ¡logo");
  }
};

// Listado paginado de la tabla `productos` (maestro de productos), con
// bÃºsqueda por cÃ³digo/caracterÃ­stica y filtro opcional por estado.
const listar_productos = async (req, res) => {
  const { limit, offset } = normalizarPaginacion(req.query);

  const busqueda = (req.query.buscar || "").trim();
  const estado = (req.query.estado || "").trim().toUpperCase();

  const condiciones = [];
  const params = [];

  if (busqueda) {
    condiciones.push("(codigo LIKE ? OR caracteristica LIKE ?)");
    params.push(`%${busqueda}%`, `%${busqueda}%`);
  }

  if (estado === "ACTIVO" || estado === "INACTIVO") {
    condiciones.push("estado = ?");
    params.push(estado);
  }

  const where = condiciones.join(" AND ");

  try {
    const total = await contarFilas(poolBetrost, "productos", where, params);

    const [rows] = await poolBetrost.query(
      `SELECT
        id_producto,
        codigo,
        caracteristica,
        estado,
        fecha_creacion
      FROM productos
      ${where ? `WHERE ${where}` : ""}
      ORDER BY id_producto DESC
      LIMIT ? OFFSET ?`,
      [...params, limit, offset],
    );

    enviarTotalCount(res, total);

    return success(req, res, 200, rows);
  } catch (err) {
    console.error("Error al listar productos:", err);

    return error(req, res, 500, "Error consultando productos");
  }
};

/** Referencia, SKU y código del catálogo, recortados. Devuelve { datos } o { mensaje }. */
function datosCatalogo(body) {
  const referencia = texto(body.referencia);
  const sku = texto(body.sku);
  const codigo_barras = texto(body.codigo_barras);
  if (!referencia || !sku || !codigo_barras) return { mensaje: "Todos los campos son obligatorios" };
  const largoMal = largo(referencia, "La referencia", 1, 150) || largo(sku, "El SKU", 1, 100)
    || largo(codigo_barras, "El código de barras", 1, 50);
  if (largoMal) return { mensaje: largoMal };
  return { datos: { referencia, sku, codigo_barras } };
}

const crear_catalogo = async (req, res) => {
  const revision = datosCatalogo(req.body);
  if (revision.mensaje) return error(req, res, 400, revision.mensaje);
  const { referencia, sku, codigo_barras } = revision.datos;

  try {
    const [resultado] = await poolBetrost.query(
      `
INSERT INTO catalogo_productos
(
referencia,
sku,
codigo_barras,
fecha_creacion,
estado
)

VALUES
(?,?,?,NOW(),1)

`,
      [referencia, sku, codigo_barras],
    );

    await registrarAuditoria(poolBetrost, req, {
      tabla: "catalogo_productos",
      accion: "CREAR",
      id_registro: resultado.insertId ?? null,
      datos_despues: { referencia, sku, codigo_barras, estado: 1 },
    });

    return success(req, res, 200, {
      mensaje: "Producto agregado al catÃ¡logo",
    });
  } catch (err) {
    console.error(err);

    if (err.errno === 1062) {
      return error(req, res, 400, "El código de barras ya existe en el catálogo");
    }

    return error(req, res, 500, "Error creando producto");
  }
};

const actualizar_catalogo = async (req, res) => {
  const id_catalogo = enteroPositivo(req.body.id_catalogo);
  if (!id_catalogo) return error(req, res, 400, "Falta el producto a actualizar");
  const revision = datosCatalogo(req.body);
  if (revision.mensaje) return error(req, res, 400, revision.mensaje);
  const { referencia, sku, codigo_barras } = revision.datos;

  try {
    const [previo] = await poolBetrost.query(
      `SELECT referencia, sku, codigo_barras FROM catalogo_productos WHERE id_catalogo = ?`,
      [id_catalogo],
    );
    if (!previo.length) return error(req, res, 404, "El producto no existe en el catálogo");

    await poolBetrost.query(
      `

UPDATE catalogo_productos

SET

referencia=?,
sku=?,
codigo_barras=?

WHERE id_catalogo=?


`,
      [referencia, sku, codigo_barras, id_catalogo],
    );

    await registrarAuditoria(poolBetrost, req, {
      tabla: "catalogo_productos",
      accion: "MODIFICAR",
      id_registro: id_catalogo ?? null,
      datos_antes: recortarFila(previo[0], ["referencia", "sku", "codigo_barras"]),
      datos_despues: { referencia, sku, codigo_barras },
    });

    return success(req, res, 200, {
      mensaje: "CatÃ¡logo actualizado",
    });
  } catch (err) {
    console.error(err);
    if (err.errno === 1062) {
      return error(req, res, 400, "El código de barras ya existe en el catálogo");
    }

    return error(req, res, 500, "Error actualizando catÃ¡logo");
  }
};

const inhabilitar_catalogo = async (req, res) => {

  const { id_catalogo } = req.body;


  if (!id_catalogo) {

    return res.status(400).json({
      ok:false,
      mensaje:"ID del producto requerido"
    });

  }


  try {

    const [previo] = await poolBetrost.query(
      `SELECT estado FROM catalogo_productos WHERE id_catalogo = ?`,
      [id_catalogo]
    );

    const [resultado] = await poolBetrost.query(

      `
      UPDATE catalogo_productos
      SET estado='INACTIVO'
      WHERE id_catalogo=?
      `,

      [id_catalogo]

    );



    if(resultado.affectedRows === 0){

      return res.status(404).json({

        ok:false,

        mensaje:"Producto no encontrado"

      });

    }

    await registrarAuditoria(poolBetrost, req, {
      tabla: "catalogo_productos",
      accion: "CAMBIAR_ESTADO",
      id_registro: id_catalogo,
      datos_antes: recortarFila(previo[0], ["estado"]),
      datos_despues: { estado: "INACTIVO" },
    });



    return res.status(200).json({

      ok:true,

      mensaje:"Producto inhabilitado correctamente"

    });



  } catch(error){


    console.error("ERROR INHABILITAR:",error);


    return res.status(500).json({

      ok:false,

      mensaje:"Error interno al inhabilitar producto"

    });


  }

};

// ============================================================
// CONSUMO A LOGÃSTICA (Terminada Completo 25 â†’ LogÃ­stica 27)
// ============================================================

const BODEGA_TERMINADA_COMPLETO = 25;
const BODEGA_LOGISTICA = 27;
const BODEGA_TERMINADA_PROCESO = 6;

const consultarConsumoLogistica = async (req, res) => {
  const { codigo_barras } = req.query;

  if (!codigo_barras || typeof codigo_barras !== "string" || codigo_barras.trim() === "") {
    return error(req, res, 400, "El cÃ³digo de barras es obligatorio");
  }

  const barcode = codigo_barras.trim();

  try {
    // 1. Buscar la referencia en el catÃ¡logo
    const [rows] = await poolBetrost.query(
      `
      SELECT
        id_catalogo,
        referencia,
        sku,
        codigo_barras
      FROM catalogo_productos
      WHERE codigo_barras = ?
      AND estado = 1
      LIMIT 1
      `,
      [barcode],
    );

    if (!rows.length) {
      return error(req, res, 404, "CÃ³digo de barras no registrado en el catÃ¡logo");
    }

    const catalogo = rows[0];
    const talla = barcode.slice(-2);
    const codigoProducto = `${catalogo.referencia}${talla}`;

    // 2. Buscar el producto y su stock en Terminada Completo (25)
    const [productoRows] = await poolBetrost.query(
      `
      SELECT
        p.id_producto,
        p.codigo,
        p.caracteristica,
        IFNULL(i.cantidad_disponible, 0) AS stock_disponible
      FROM productos p
      LEFT JOIN inventario i  
        ON i.id_producto = p.id_producto
       AND i.id_bodega = ?
      WHERE p.codigo = ?
        AND p.estado = 'ACTIVO'
      LIMIT 1
      `,
      [BODEGA_TERMINADA_COMPLETO, codigoProducto],
    );

    const producto = productoRows[0] || null;

    return success(req, res, 200, {
      codigo_barras: barcode,
      referencia: catalogo.referencia,
      sku: catalogo.sku,
      talla,
      codigo_producto: codigoProducto,
      id_producto: producto ? producto.id_producto : null,
      caracteristica: producto ? producto.caracteristica : "",
      stock_disponible: producto ? producto.stock_disponible : 0,
      bodega_terminada_completo: BODEGA_TERMINADA_COMPLETO,
      bodega_logistica: BODEGA_LOGISTICA,
    });
  } catch (err) {
    console.error("Error consultando consumo logÃ­stica:", err);
    return error(req, res, 500, "Error interno del servidor al consultar el producto");
  }
};

const ejecutarConsumoLogistica = async (req, res) => {
  let { codigo_producto, cantidad, observaciones } = req.body;

  codigo_producto = codigo_producto?.trim();
  cantidad = Number.parseInt(cantidad, 10);
  const id_usuario = Number.parseInt(req.user.id_usuario, 10);
  observaciones = observaciones?.trim() || "";

  if (!codigo_producto || Number.isNaN(cantidad) || cantidad <= 0) {
    return error(req, res, 400, "CÃ³digo del producto y cantidad son obligatorios");
  }

  let connection;

  try {
    connection = await conIdentidad(poolBetrost, req);

    const [[usuario]] = await connection.query(
      `SELECT id_usuario FROM usuarios WHERE id_usuario = ? LIMIT 1`,
      [id_usuario],
    );

    if (!usuario) {
      return error(req, res, 404, "Usuario no existe");
    }

    const [[producto]] = await connection.query(
      `
      SELECT id_producto
      FROM productos
      WHERE codigo = ? AND estado = 'ACTIVO'
      LIMIT 1
      `,
      [codigo_producto],
    );

    if (!producto) {
      return error(req, res, 404, "Producto no encontrado");
    }

    await connection.query(
      `CALL sp_consumo_logistica(?, ?, ?, ?, ?, ?, @mensaje);`,
      [
        BODEGA_TERMINADA_COMPLETO,
        BODEGA_LOGISTICA,
        codigo_producto,
        cantidad,
        id_usuario,
        observaciones,
      ],
    );

    const [[mensajeResult]] = await connection.query(`SELECT @mensaje AS mensaje;`);
    const mensaje = mensajeResult?.mensaje || "Respuesta desconocida";

    const esError = ["insuficiente", "error", "no existe", "no encontrado"].some((texto) =>
      mensaje.toLowerCase().includes(texto),
    );

    if (esError) {
      return error(req, res, 400, mensaje);
    }

    return success(
      req,
      res,
      200,
      { mensaje, codigo_producto, cantidad },
      "CONSUMO A LOGÃSTICA EXITOSO",
    );
  } catch (err) {
    console.error("Error ejecutando consumo logÃ­stica:", err);
    return error(req, res, 500, "Error interno del servidor al consumir a logÃ­stica");
  } finally {
    if (connection) connection.release();
  }
};
// ============================================================
// CONSUMO TERMINADA COMPLETO (Terminada Proceso 6 â†’ Terminada Completo 25)
// ============================================================

const consultarConsumoTerminadaProceso = async (req, res) => {
  const { codigo_barras } = req.query;

  if (!codigo_barras || typeof codigo_barras !== "string" || codigo_barras.trim() === "") {
    return error(req, res, 400, "El cÃ³digo de barras es obligatorio");
  }

  const barcode = codigo_barras.trim();

  try {
    const [rows] = await poolBetrost.query(
      `
      SELECT
        id_catalogo,
        referencia,
        sku,
        codigo_barras
      FROM catalogo_productos
      WHERE codigo_barras = ?
      AND estado = 1
      LIMIT 1
      `,
      [barcode],
    );

    if (!rows.length) {
      return error(req, res, 404, "CÃ³digo de barras no registrado en el catÃ¡logo");
    }

    const catalogo = rows[0];
    const talla = barcode.slice(-2);
    const codigoProducto = `${catalogo.referencia}${talla}`;

    const [productoRows] = await poolBetrost.query(
      `
      SELECT
        p.id_producto,
        p.codigo,
        p.caracteristica,
        IFNULL(i.cantidad_disponible, 0) AS stock_disponible
      FROM productos p
      LEFT JOIN inventario i
        ON i.id_producto = p.id_producto
       AND i.id_bodega = ?
      WHERE p.codigo = ?
        AND p.estado = 'ACTIVO'
      LIMIT 1
      `,
      [BODEGA_TERMINADA_PROCESO, codigoProducto],
    );

    const producto = productoRows[0] || null;

    return success(req, res, 200, {
      codigo_barras: barcode,
      referencia: catalogo.referencia,
      sku: catalogo.sku,
      talla,
      codigo_producto: codigoProducto,
      id_producto: producto ? producto.id_producto : null,
      caracteristica: producto ? producto.caracteristica : "",
      stock_disponible: producto ? producto.stock_disponible : 0,
      bodega_terminada_proceso: BODEGA_TERMINADA_PROCESO,
      bodega_terminada_completo: BODEGA_TERMINADA_COMPLETO,
    });
  } catch (err) {
    console.error("Error consultando consumo terminada proceso:", err);
    return error(req, res, 500, "Error interno del servidor al consultar el producto");
  }
};

const ejecutarConsumoTerminadaProceso = async (req, res) => {
  let { codigo_producto, cantidad, observaciones } = req.body;

  codigo_producto = codigo_producto?.trim();
  cantidad = Number.parseInt(cantidad, 10);
  const id_usuario = Number.parseInt(req.user.id_usuario, 10);
  observaciones = observaciones?.trim() || "";

  if (!codigo_producto || Number.isNaN(cantidad) || cantidad <= 0) {
    return error(req, res, 400, "CÃ³digo del producto y cantidad son obligatorios");
  }

  let connection;

  try {
    connection = await conIdentidad(poolBetrost, req);

    const [[usuario]] = await connection.query(
      `SELECT id_usuario FROM usuarios WHERE id_usuario = ? LIMIT 1`,
      [id_usuario],
    );

    if (!usuario) {
      return error(req, res, 404, "Usuario no existe");
    }

    const [[producto]] = await connection.query(
      `
      SELECT id_producto
      FROM productos
      WHERE codigo = ? AND estado = 'ACTIVO'
      LIMIT 1
      `,
      [codigo_producto],
    );

    if (!producto) {
      return error(req, res, 404, "Producto no encontrado");
    }

    await connection.query(
      `CALL sp_consumo_terminada_proceso(?, ?, ?, ?, ?, ?, @mensaje);`,
      [
        BODEGA_TERMINADA_PROCESO,
        BODEGA_TERMINADA_COMPLETO,
        codigo_producto,
        cantidad,
        id_usuario,
        observaciones,
      ],
    );

    const [[mensajeResult]] = await connection.query(`SELECT @mensaje AS mensaje;`);
    const mensaje = mensajeResult?.mensaje || "Respuesta desconocida";

    const esError = ["insuficiente", "error", "no existe", "no encontrado"].some((texto) =>
      mensaje.toLowerCase().includes(texto),
    );

    if (esError) {
      return error(req, res, 400, mensaje);
    }

    return success(
      req,
      res,
      200,
      { mensaje, codigo_producto, cantidad },
      "CONSUMO A TERMINADA COMPLETO EXITOSO",
    );
  } catch (err) {
    console.error("Error ejecutando consumo terminada proceso:", err);
    return error(req, res, 500, "Error interno del servidor al consumir a Terminada Completo");
  } finally {
    if (connection) connection.release();
  }
};

const activar_catalogo = async (req,res)=>{

const { id_catalogo } = req.body;

if (!id_catalogo) {
  return res.status(400).json({
    ok: false,
    mensaje: "El id_catalogo es obligatorio"
  });
}

try{

const [previo]=await poolBetrost.query(
  `SELECT estado FROM catalogo_productos WHERE id_catalogo = ?`,
  [id_catalogo]
);

const [resultado]=await poolBetrost.query(

`
UPDATE catalogo_productos

SET estado='ACTIVO'

WHERE id_catalogo=?

`,

[id_catalogo]


);

if (previo[0]) {
  await registrarAuditoria(poolBetrost, req, {
    tabla: "catalogo_productos",
    accion: "CAMBIAR_ESTADO",
    id_registro: id_catalogo,
    datos_antes: recortarFila(previo[0], ["estado"]),
    datos_despues: { estado: "ACTIVO" },
  });
}



return res.json({

ok:true,

mensaje:"Producto activado"

});


}catch(error){


console.error(error);


return res.status(500).json({

ok:false,

mensaje:"Error activando producto"

});


}


};

export {
  consultar_inventario,
  consultar_movimientos,
  consultar_stock,
  iniciar_sesion_escaneo,
  agregar_producto_sesion,
  obtener_detalle_sesion,
  cancelar_sesion_escaneo,
  finalizarSesionEscaneo,
  transferirProducto,
  finalizarProductoTerminada,
  ajustarInventario,
  ajustarInventarioLote,
  crear_producto,
  actualizarCaracteristica,
  consultarCodigo,
  consultarSku,
  listar_catalogo,
  listar_productos,
  crear_catalogo,
  actualizar_catalogo,
  inhabilitar_catalogo,
  activar_catalogo,
  consultarConsumoLogistica,
  ejecutarConsumoLogistica,
  consultarConsumoTerminadaProceso,
  ejecutarConsumoTerminadaProceso,
};
