"use strict";

Object.defineProperty(exports, "__esModule", {
  value: true
});
exports["default"] = void 0;
var _express = require("express");
var _controller = require("../controllers/controller.producto");
var _oauth = require("../middleware/oauth");
/* Gian ADSO */

var rutaCatalogo = (0, _express.Router)();
rutaCatalogo.get("/listar", _controller.listar_catalogo);

// Cambiar el catálogo exige sesión: antes cualquiera en la red podía hacerlo.
// No se exige administrador porque la pantalla /catalogo la usan todos los roles.
rutaCatalogo.post("/crear", _oauth.verifyToken, _controller.crear_catalogo);
rutaCatalogo.put("/actualizar", _oauth.verifyToken, _controller.actualizar_catalogo);
rutaCatalogo.put("/inhabilitar", _oauth.verifyToken, _controller.inhabilitar_catalogo);
rutaCatalogo.put("/activar", _oauth.verifyToken, _controller.activar_catalogo);
var _default = exports["default"] = rutaCatalogo;