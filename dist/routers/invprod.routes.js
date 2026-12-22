"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
var _typeof = require("@babel/runtime/helpers/typeof");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports["default"] = void 0;
var _express = require("express");
var _jsonwebtoken = _interopRequireDefault(require("jsonwebtoken"));
var _oauth = require("../middleware/oauth.js");
var captura = _interopRequireWildcard(require("../controllers/controller.invprod.captura.js"));
var validador = _interopRequireWildcard(require("../controllers/controller.invprod.validador.js"));
var materia = _interopRequireWildcard(require("../controllers/controller.invprod.materia.js"));
var administrador = _interopRequireWildcard(require("../controllers/controller.invprod.admin.js"));
function _interopRequireWildcard(e, t) { if ("function" == typeof WeakMap) var r = new WeakMap(), n = new WeakMap(); return (_interopRequireWildcard = function _interopRequireWildcard(e, t) { if (!t && e && e.__esModule) return e; var o, i, f = { __proto__: null, "default": e }; if (null === e || "object" != _typeof(e) && "function" != typeof e) return f; if (o = t ? n : r) { if (o.has(e)) return o.get(e); o.set(e, f); } for (var _t in e) "default" !== _t && {}.hasOwnProperty.call(e, _t) && ((i = (o = Object.defineProperty) && Object.getOwnPropertyDescriptor(e, _t)) && (i.get || i.set) ? o(f, _t, i) : f[_t] = e[_t]); return f; })(e, t); }
/* Gian Carlos ADSO */

var rutaInvprod = (0, _express.Router)();
var admin = [_oauth.verifyToken, _oauth.verifyAdministrador];

// Contar no pide credenciales. Si llega un token válido, se registra quién fue.
// Un token vencido no estorba: se trata como captura sin usuario.
function usuarioOpcional(req, res, next) {
  var _req$headers$authoriz;
  var token = (_req$headers$authoriz = req.headers.authorization) === null || _req$headers$authoriz === void 0 ? void 0 : _req$headers$authoriz.split(" ")[1];
  try {
    req.user = token ? _jsonwebtoken["default"].verify(token, process.env.TOKEN_PRIVATEKEY) : undefined;
  } catch (_unused) {
    req.user = undefined;
  }
  next();
}
rutaInvprod.use(usuarioOpcional);
rutaInvprod.get("/inventarios", captura.listarInventarios);
rutaInvprod.post("/inventarios", admin, captura.crearInventario);
for (var _i = 0, _arr = ["zonas", "parejas"]; _i < _arr.length; _i++) {
  var tipo = _arr[_i];
  var base = "/inventarios/:id/".concat(tipo);
  rutaInvprod.get(base, captura.listar(tipo));
  rutaInvprod.post(base, admin, captura.crear(tipo));
  rutaInvprod.put("".concat(base, "/:idItem"), admin, captura.renombrar(tipo));
  rutaInvprod["delete"]("".concat(base, "/:idItem"), admin, captura.borrar(tipo));
}

// Zonas TERMINADA: el SKU digitado se busca en el catálogo existente.
rutaInvprod.get("/catalogo/sku/:sku", captura.consultarSku);
rutaInvprod.get("/zonas/:id/lecturas", captura.listarLecturas);
rutaInvprod.post("/zonas/:id/lecturas", captura.agregarLectura);
rutaInvprod.put("/zonas/:id/lecturas", captura.editarLectura);
rutaInvprod.put("/zonas/:id/lecturas/sku", captura.cambiarSku);
rutaInvprod.put("/zonas/:id/lecturas/talla", captura.cambiarTalla);
// Borrar un registro es como editarlo: no pide sesión y queda en auditoría.
rutaInvprod["delete"]("/zonas/:id/lecturas", captura.borrarLectura);
rutaInvprod.get("/zonas/:id/exportar", captura.exportarConteo);
var excel = (0, _express.raw)({
  type: captura.MIME_XLSX,
  limit: "5mb"
});

// Materia Prima: escanear y corregir la UM no piden sesión, como el resto de
// la captura. Importar el catálogo sí, y solo el administrador.
rutaInvprod.get("/materia/unidades", materia.listarUnidades);
rutaInvprod.get("/materia/productos/:codigo", materia.consultarCodigo);
rutaInvprod.put("/zonas/:id/lecturas/unidad", materia.cambiarUnidad);
rutaInvprod.put("/zonas/:id/lecturas/producto", materia.cambiarProducto);
rutaInvprod.get("/materia/catalogo", admin, materia.resumenCatalogo);
rutaInvprod.post("/materia/catalogo", admin, excel, materia.importarCatalogo);

// Validador: solo administradores.
rutaInvprod.get("/zonas/:id/validacion", admin, validador.verValidacion);
rutaInvprod.post("/zonas/:id/conteos/:n", admin, excel, validador.cargarConteo);
rutaInvprod.post("/zonas/:id/comparar", admin, validador.compararConteos);
rutaInvprod.get("/zonas/:id/diferencias.xlsx", admin, validador.descargarDiferencias);
rutaInvprod.post("/zonas/:id/reconteo", admin, excel, validador.cargarReconteo);
rutaInvprod.post("/zonas/:id/validar-reconteo", admin, validador.validarReconteo);
rutaInvprod.get("/zonas/:id/final.xlsx", admin, validador.descargarFinal);

// Administrador del Validador: solo administradores.
rutaInvprod.get("/admin/inventarios", admin, administrador.listarInventarios);
rutaInvprod.get("/admin/inventarios/:id/zonas", admin, administrador.listarZonas);
rutaInvprod.get("/admin/inventarios/:id/historial", admin, administrador.historial);
rutaInvprod.put("/admin/inventarios/:id/estado", admin, administrador.cambiarEstadoInventario);
rutaInvprod.post("/admin/zonas/:id/reactivar", admin, administrador.reactivarZona);
var _default = exports["default"] = rutaInvprod;