"use strict";

Object.defineProperty(exports, "__esModule", {
  value: true
});
exports["default"] = void 0;
var _express = require("express");
var _controller = require("../controllers/controller.producto");
var _controller2 = require("../controllers/controller.transferencias");
var _oauth = require("../middleware/oauth");
/* Gian ADSO */

var rutaProducto = (0, _express.Router)();

// METODO GET -- CONSULTAS
rutaProducto.get("/listar", _oauth.verifyToken, _controller.listar_productos);
rutaProducto.get("/inventario", _oauth.verifyToken, _controller.consultar_inventario);
// Qué puede mover el usuario desde su bodega (bodegas/reglas.js).
rutaProducto.get("/flujo", _oauth.verifyToken, _controller2.consultarFlujo);
rutaProducto.get("/stock", _oauth.verifyToken, _controller.consultar_stock);
rutaProducto.get("/movi", _oauth.verifyToken, _controller.consultar_movimientos);
rutaProducto.get("/detalle", _oauth.verifyToken, _controller.obtener_detalle_sesion);
rutaProducto.get("/consumo-logistica", _oauth.verifyToken, _controller.consultarConsumoLogistica);
rutaProducto.get("/consumo-terminada-proceso", _oauth.verifyToken, _controller2.consultarConsumoTerminadaProceso);

// METODO POST -- CREAR
rutaProducto.post("/inicio", _oauth.verifyToken, _controller.iniciar_sesion_escaneo);
rutaProducto.post("/agregar", _oauth.verifyToken, _controller.agregar_producto_sesion);
rutaProducto.post("/crear", _oauth.verifyToken, _controller.crear_producto);
// Consulta informativa de SKU (tabla sku_productos) para la transferencia.
rutaProducto.post("/sku", _oauth.verifyToken, _controller.consultarSku);
rutaProducto.post("/consultar", _controller.consultarCodigo);

// METODO PUT -- ACTUALIZAR
rutaProducto.put("/finalizar", _oauth.verifyToken, _controller.finalizarSesionEscaneo);
rutaProducto.put("/transferencia", _oauth.verifyToken, _controller2.transferirProducto);
rutaProducto.put("/finalizar-terminada", _oauth.verifyToken, _controller2.finalizarProductoTerminada);
rutaProducto.put('/ajustar', _oauth.verifyToken, _controller.ajustarInventario);
rutaProducto.put('/ajustar-lote', _oauth.verifyToken, _oauth.verifyAdministrador, _controller.ajustarInventarioLote);
rutaProducto.put('/actualizar', _oauth.verifyToken, _controller.actualizarCaracteristica);
rutaProducto.put("/consumo-logistica", _oauth.verifyToken, _controller.ejecutarConsumoLogistica);
rutaProducto.put("/consumo-terminada-proceso", _oauth.verifyToken, _controller2.ejecutarConsumoTerminadaProceso);

// METODO DELETE -- ELIMINAR
rutaProducto["delete"]("/cancelar", _oauth.verifyToken, _controller.cancelar_sesion_escaneo);
var _default = exports["default"] = rutaProducto;