"use strict";

var _typeof = require("@babel/runtime/helpers/typeof");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports["default"] = void 0;
var _express = require("express");
var _oauth = require("../middleware/oauth.js");
var captura = _interopRequireWildcard(require("../controllers/controller.invprod.captura.js"));
var validador = _interopRequireWildcard(require("../controllers/controller.invprod.validador.js"));
function _interopRequireWildcard(e, t) { if ("function" == typeof WeakMap) var r = new WeakMap(), n = new WeakMap(); return (_interopRequireWildcard = function _interopRequireWildcard(e, t) { if (!t && e && e.__esModule) return e; var o, i, f = { __proto__: null, "default": e }; if (null === e || "object" != _typeof(e) && "function" != typeof e) return f; if (o = t ? n : r) { if (o.has(e)) return o.get(e); o.set(e, f); } for (var _t in e) "default" !== _t && {}.hasOwnProperty.call(e, _t) && ((i = (o = Object.defineProperty) && Object.getOwnPropertyDescriptor(e, _t)) && (i.get || i.set) ? o(f, _t, i) : f[_t] = e[_t]); return f; })(e, t); }
/* Gian Carlos ADSO */

var rutaInvprod = (0, _express.Router)();
rutaInvprod.use(_oauth.verifyToken);
rutaInvprod.get("/inventarios", captura.listarInventarios);
rutaInvprod.post("/inventarios", _oauth.verifyAdministrador, captura.crearInventario);
for (var _i = 0, _arr = ["zonas", "parejas"]; _i < _arr.length; _i++) {
  var tipo = _arr[_i];
  var base = "/inventarios/:id/".concat(tipo);
  rutaInvprod.get(base, captura.listar(tipo));
  rutaInvprod.post(base, _oauth.verifyAdministrador, captura.crear(tipo));
  rutaInvprod.put("".concat(base, "/:idItem"), _oauth.verifyAdministrador, captura.renombrar(tipo));
  rutaInvprod["delete"]("".concat(base, "/:idItem"), _oauth.verifyAdministrador, captura.borrar(tipo));
}
rutaInvprod.get("/zonas/:id/lecturas", captura.listarLecturas);
rutaInvprod.post("/zonas/:id/lecturas", captura.agregarLectura);
rutaInvprod.put("/zonas/:id/lecturas", captura.editarLectura);
rutaInvprod["delete"]("/zonas/:id/lecturas", _oauth.verifyAdministrador, captura.borrarLectura);
rutaInvprod.get("/zonas/:id/exportar", captura.exportarConteo);

// Validador: solo administradores.
var excel = (0, _express.raw)({
  type: captura.MIME_XLSX,
  limit: "5mb"
});
var admin = _oauth.verifyAdministrador;
rutaInvprod.get("/zonas/:id/validacion", admin, validador.verValidacion);
rutaInvprod.post("/zonas/:id/conteos/:n", admin, excel, validador.cargarConteo);
rutaInvprod.post("/zonas/:id/comparar", admin, validador.compararConteos);
rutaInvprod.get("/zonas/:id/diferencias.xlsx", admin, validador.descargarDiferencias);
rutaInvprod.post("/zonas/:id/reconteo", admin, excel, validador.cargarReconteo);
rutaInvprod.post("/zonas/:id/validar-reconteo", admin, validador.validarReconteo);
rutaInvprod.get("/zonas/:id/final.xlsx", admin, validador.descargarFinal);
var _default = exports["default"] = rutaInvprod;