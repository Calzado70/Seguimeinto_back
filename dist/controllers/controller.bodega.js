"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.mostrar = exports.modificar = exports.eliminarPermisoBodega = exports.eliminar = exports.crear = exports.bodegasPorUsuario = exports.asignarBodegaUsuario = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _mysql = _interopRequireDefault(require("../config/mysql.db"));
var _browser = require("../messages/browser");
var _dotenv = require("dotenv");
var _validar = require("../utils/validar");
var _comun = require("../invprod/comun.js");
function _createForOfIteratorHelper(r, e) { var t = "undefined" != typeof Symbol && r[Symbol.iterator] || r["@@iterator"]; if (!t) { if (Array.isArray(r) || (t = _unsupportedIterableToArray(r)) || e && r && "number" == typeof r.length) { t && (r = t); var _n = 0, F = function F() {}; return { s: F, n: function n() { return _n >= r.length ? { done: !0 } : { done: !1, value: r[_n++] }; }, e: function e(r) { throw r; }, f: F }; } throw new TypeError("Invalid attempt to iterate non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method."); } var o, a = !0, u = !1; return { s: function s() { t = t.call(r); }, n: function n() { var r = t.next(); return a = r.done, r; }, e: function e(r) { u = !0, o = r; }, f: function f() { try { a || null == t["return"] || t["return"](); } finally { if (u) throw o; } } }; }
function _unsupportedIterableToArray(r, a) { if (r) { if ("string" == typeof r) return _arrayLikeToArray(r, a); var t = {}.toString.call(r).slice(8, -1); return "Object" === t && r.constructor && (t = r.constructor.name), "Map" === t || "Set" === t ? Array.from(r) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? _arrayLikeToArray(r, a) : void 0; } }
function _arrayLikeToArray(r, a) { (null == a || a > r.length) && (a = r.length); for (var e = 0, n = Array(a); e < a; e++) n[e] = r[e]; return n; } /* Gian ADSO */
(0, _dotenv.config)();
var mostrar = exports.mostrar = /*#__PURE__*/function () {
  var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
    var id, query, params, _yield$poolBetrost$qu, _yield$poolBetrost$qu2, respuesta, _t;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _context.prev = 0;
          id = req.query.id;
          params = [];
          if (id) {
            query = "CALL sp_mostrar_bodega_por_id(?)";
            params = [id];
          } else {
            query = "CALL sp_mostrar_bodega()";
          }
          _context.next = 1;
          return _mysql["default"].query(query, params);
        case 1:
          _yield$poolBetrost$qu = _context.sent;
          _yield$poolBetrost$qu2 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu, 1);
          respuesta = _yield$poolBetrost$qu2[0];
          if (!(!respuesta || !respuesta[0])) {
            _context.next = 2;
            break;
          }
          return _context.abrupt("return", res.status(404).json({
            success: false,
            message: id ? 'Bodega no encontrada' : 'No hay bodegas registradas'
          }));
        case 2:
          res.status(200).json({
            success: true,
            data: respuesta[0]
          });
          _context.next = 4;
          break;
        case 3:
          _context.prev = 3;
          _t = _context["catch"](0);
          console.error("Error en mostrar bodegas:", _t);
          res.status(500).json({
            success: false,
            message: "Error al obtener bodegas",
            error: _t.message,
            sqlMessage: _t.sqlMessage // Para depuración
          });
        case 4:
        case "end":
          return _context.stop();
      }
    }, _callee, null, [[0, 3]]);
  }));
  return function mostrar(_x, _x2) {
    return _ref.apply(this, arguments);
  };
}();

/**
 * Revisa nombre, capacidad y estado. Devuelve { datos } o { mensaje }.
 * La capacidad es INT en la base: con decimales se redondeaba sin avisar.
 */
function datosBodega(body, estadoPorDefecto) {
  var nombre = (0, _validar.texto)(body.nombre);
  var estado = (0, _validar.texto)(body.estado) || estadoPorDefecto;
  if (!nombre || body.capacidad === undefined || body.capacidad === null || body.capacidad === "") {
    return {
      mensaje: "Nombre y capacidad son obligatorios"
    };
  }
  var errNombre = (0, _validar.largo)(nombre, "El nombre", 3, 100);
  if (errNombre) return {
    mensaje: errNombre
  };
  var capacidad = (0, _validar.enteroPositivo)(body.capacidad);
  if (!capacidad) return {
    mensaje: "La capacidad debe ser un número entero mayor a 0"
  };
  if (!["ACTIVA", "INACTIVA"].includes(estado)) return {
    mensaje: "El estado debe ser ACTIVA o INACTIVA"
  };
  return {
    datos: {
      nombre: nombre,
      capacidad: capacidad,
      estado: estado
    }
  };
}

/** true si otra bodega ya usa ese nombre (sin distinguir mayúsculas). */
function nombreOcupado(_x3) {
  return _nombreOcupado.apply(this, arguments);
}
function _nombreOcupado() {
  _nombreOcupado = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee9(nombre) {
    var idPropio,
      _yield$poolBetrost$qu10,
      _yield$poolBetrost$qu11,
      _yield$poolBetrost$qu12,
      otra,
      _args9 = arguments;
    return _regenerator["default"].wrap(function (_context9) {
      while (1) switch (_context9.prev = _context9.next) {
        case 0:
          idPropio = _args9.length > 1 && _args9[1] !== undefined ? _args9[1] : 0;
          _context9.next = 1;
          return _mysql["default"].query("SELECT id_bodega FROM bodegas WHERE nombre = ? AND id_bodega <> ? LIMIT 1", [nombre, idPropio]);
        case 1:
          _yield$poolBetrost$qu10 = _context9.sent;
          _yield$poolBetrost$qu11 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu10, 1);
          _yield$poolBetrost$qu12 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu11[0], 1);
          otra = _yield$poolBetrost$qu12[0];
          return _context9.abrupt("return", Boolean(otra));
        case 2:
        case "end":
          return _context9.stop();
      }
    }, _callee9);
  }));
  return _nombreOcupado.apply(this, arguments);
}
var crear = exports.crear = /*#__PURE__*/function () {
  var _ref2 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(req, res) {
    var revision, _revision$datos, nombre, capacidad, estado, _yield$poolBetrost$qu3, _yield$poolBetrost$qu4, respuesta, _t2;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          revision = datosBodega(req.body, "ACTIVA");
          if (!revision.mensaje) {
            _context2.next = 1;
            break;
          }
          return _context2.abrupt("return", res.status(400).json({
            success: false,
            message: revision.mensaje
          }));
        case 1:
          _revision$datos = revision.datos, nombre = _revision$datos.nombre, capacidad = _revision$datos.capacidad, estado = _revision$datos.estado;
          _context2.prev = 2;
          _context2.next = 3;
          return nombreOcupado(nombre);
        case 3:
          if (!_context2.sent) {
            _context2.next = 4;
            break;
          }
          return _context2.abrupt("return", res.status(400).json({
            success: false,
            message: "Ya existe una bodega con ese nombre"
          }));
        case 4:
          _context2.next = 5;
          return _mysql["default"].query("CALL sp_crear_bodegas(?, ?, ?)", [nombre, capacidad, estado]);
        case 5:
          _yield$poolBetrost$qu3 = _context2.sent;
          _yield$poolBetrost$qu4 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu3, 1);
          respuesta = _yield$poolBetrost$qu4[0];
          if (!(respuesta.affectedRows === 1)) {
            _context2.next = 6;
            break;
          }
          return _context2.abrupt("return", res.status(201).json({
            success: true,
            message: "Bodega creada correctamente",
            data: {
              id_bodega: respuesta.insertId,
              nombre: nombre,
              capacidad: capacidad,
              estado: estado
            }
          }));
        case 6:
          return _context2.abrupt("return", res.status(400).json({
            success: false,
            message: "No se pudo crear la bodega"
          }));
        case 7:
          _context2.prev = 7;
          _t2 = _context2["catch"](2);
          console.error("Error al crear bodega:", _t2);
          if (!(_t2.code === 'ER_DUP_ENTRY')) {
            _context2.next = 8;
            break;
          }
          return _context2.abrupt("return", res.status(400).json({
            success: false,
            message: "Ya existe una bodega con ese nombre"
          }));
        case 8:
          return _context2.abrupt("return", res.status(500).json({
            success: false,
            message: "Error en el servidor",
            error: _t2.message
          }));
        case 9:
        case "end":
          return _context2.stop();
      }
    }, _callee2, null, [[2, 7]]);
  }));
  return function crear(_x4, _x5) {
    return _ref2.apply(this, arguments);
  };
}();
var modificar = exports.modificar = /*#__PURE__*/function () {
  var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(req, res) {
    var id_bodega, revision, _revision$datos2, nombre, capacidad, estado, _yield$poolBetrost$qu5, _yield$poolBetrost$qu6, _yield$poolBetrost$qu7, actual, _yield$poolBetrost$qu8, _yield$poolBetrost$qu9, respuesta, _t3, _t4;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          id_bodega = (0, _validar.enteroPositivo)(req.body.id_bodega);
          if (!(!id_bodega || !(0, _validar.texto)(req.body.estado))) {
            _context3.next = 1;
            break;
          }
          return _context3.abrupt("return", res.status(400).json({
            success: false,
            message: "Todos los campos son obligatorios"
          }));
        case 1:
          revision = datosBodega(req.body);
          if (!revision.mensaje) {
            _context3.next = 2;
            break;
          }
          return _context3.abrupt("return", res.status(400).json({
            success: false,
            message: revision.mensaje
          }));
        case 2:
          _revision$datos2 = revision.datos, nombre = _revision$datos2.nombre, capacidad = _revision$datos2.capacidad, estado = _revision$datos2.estado;
          _context3.prev = 3;
          _context3.next = 4;
          return _mysql["default"].query("SELECT nombre FROM bodegas WHERE id_bodega = ?", [id_bodega]);
        case 4:
          _yield$poolBetrost$qu5 = _context3.sent;
          _yield$poolBetrost$qu6 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu5, 1);
          _yield$poolBetrost$qu7 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu6[0], 1);
          actual = _yield$poolBetrost$qu7[0];
          if (actual) {
            _context3.next = 5;
            break;
          }
          return _context3.abrupt("return", res.status(404).json({
            success: false,
            message: "La bodega no existe"
          }));
        case 5:
          _t3 = nombre.toLowerCase() !== String(actual.nombre).trim().toLowerCase();
          if (!_t3) {
            _context3.next = 7;
            break;
          }
          _context3.next = 6;
          return nombreOcupado(nombre, id_bodega);
        case 6:
          _t3 = _context3.sent;
        case 7:
          if (!_t3) {
            _context3.next = 8;
            break;
          }
          return _context3.abrupt("return", res.status(400).json({
            success: false,
            message: "Ya existe una bodega con ese nombre"
          }));
        case 8:
          _context3.next = 9;
          return _mysql["default"].query("CALL sp_modificar_bodega(?, ?, ?, ?)", [id_bodega, nombre, capacidad, estado]);
        case 9:
          _yield$poolBetrost$qu8 = _context3.sent;
          _yield$poolBetrost$qu9 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu8, 1);
          respuesta = _yield$poolBetrost$qu9[0];
          if (!(respuesta.affectedRows <= 1)) {
            _context3.next = 10;
            break;
          }
          return _context3.abrupt("return", res.status(200).json({
            success: true,
            message: "Bodega modificada correctamente",
            data: {
              id_bodega: id_bodega,
              nombre: nombre,
              capacidad: capacidad,
              estado: estado
            }
          }));
        case 10:
          return _context3.abrupt("return", res.status(400).json({
            success: false,
            message: "No se pudo modificar la bodega"
          }));
        case 11:
          _context3.prev = 11;
          _t4 = _context3["catch"](3);
          console.error("Error al modificar bodega:", _t4);
          if (!(_t4.code === 'ER_DUP_ENTRY')) {
            _context3.next = 12;
            break;
          }
          return _context3.abrupt("return", res.status(400).json({
            success: false,
            message: "Ya existe una bodega con ese nombre"
          }));
        case 12:
          return _context3.abrupt("return", res.status(500).json({
            success: false,
            message: "Error en el servidor",
            error: _t4.message
          }));
        case 13:
        case "end":
          return _context3.stop();
      }
    }, _callee3, null, [[3, 11]]);
  }));
  return function modificar(_x6, _x7) {
    return _ref3.apply(this, arguments);
  };
}();

/** Lo que la bodega tiene registrado, en texto ("2 usuarios"). Vacío si no tiene nada. */
function datosDeBodega(_x8, _x9) {
  return _datosDeBodega.apply(this, arguments);
}
function _datosDeBodega() {
  _datosDeBodega = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee0(con, id) {
    var _yield$con$query3, _yield$con$query4, _yield$con$query4$, n, nombres;
    return _regenerator["default"].wrap(function (_context0) {
      while (1) switch (_context0.prev = _context0.next) {
        case 0:
          _context0.next = 1;
          return con.query("SELECT (SELECT COUNT(*) FROM inventario WHERE id_bodega = ?) AS inventario,\n                (SELECT COUNT(*) FROM usuarios WHERE id_bodega = ?) AS usuarios,\n                (SELECT COUNT(*) FROM movimientos WHERE id_bodega_origen = ? OR id_bodega_destino = ?) AS movimientos,\n                (SELECT COUNT(*) FROM sesiones_escaneo WHERE id_bodega = ?) AS sesiones,\n                (SELECT COUNT(*) FROM historial WHERE id_bodega = ?) AS historial", [id, id, id, id, id, id]);
        case 1:
          _yield$con$query3 = _context0.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          _yield$con$query4$ = (0, _slicedToArray2["default"])(_yield$con$query4[0], 1);
          n = _yield$con$query4$[0];
          nombres = {
            inventario: ["producto en inventario", "productos en inventario"],
            usuarios: ["usuario", "usuarios"],
            movimientos: ["movimiento", "movimientos"],
            sesiones: ["sesión de escaneo", "sesiones de escaneo"],
            historial: ["registro de historial", "registros de historial"]
          };
          return _context0.abrupt("return", Object.entries(nombres).filter(function (_ref9) {
            var _ref0 = (0, _slicedToArray2["default"])(_ref9, 1),
              k = _ref0[0];
            return n[k] > 0;
          }).map(function (_ref1) {
            var _ref10 = (0, _slicedToArray2["default"])(_ref1, 2),
              k = _ref10[0],
              _ref10$ = (0, _slicedToArray2["default"])(_ref10[1], 2),
              uno = _ref10$[0],
              varios = _ref10$[1];
            return "".concat(n[k], " ").concat(n[k] === 1 ? uno : varios);
          }));
        case 2:
        case "end":
          return _context0.stop();
      }
    }, _callee0);
  }));
  return _datosDeBodega.apply(this, arguments);
}
var eliminar = exports.eliminar = /*#__PURE__*/function () {
  var _ref4 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(req, res) {
    var id_bodega, falla, _t5;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          id_bodega = (0, _validar.enteroPositivo)(req.body.id_bodega);
          if (id_bodega) {
            _context5.next = 1;
            break;
          }
          return _context5.abrupt("return", (0, _browser.error)(req, res, 400, "La bodega no es válida"));
        case 1:
          _context5.prev = 1;
          _context5.next = 2;
          return (0, _comun.transaccion)(_mysql["default"], /*#__PURE__*/function () {
            var _ref5 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con) {
              var _yield$con$query, _yield$con$query2, _yield$con$query2$, bodega, datos;
              return _regenerator["default"].wrap(function (_context4) {
                while (1) switch (_context4.prev = _context4.next) {
                  case 0:
                    _context4.next = 1;
                    return con.query("SELECT nombre FROM bodegas WHERE id_bodega = ? FOR UPDATE", [id_bodega]);
                  case 1:
                    _yield$con$query = _context4.sent;
                    _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
                    _yield$con$query2$ = (0, _slicedToArray2["default"])(_yield$con$query2[0], 1);
                    bodega = _yield$con$query2$[0];
                    if (bodega) {
                      _context4.next = 2;
                      break;
                    }
                    return _context4.abrupt("return", {
                      estado: 404,
                      mensaje: "La bodega ya no existe. Recarga la página."
                    });
                  case 2:
                    _context4.next = 3;
                    return datosDeBodega(con, id_bodega);
                  case 3:
                    datos = _context4.sent;
                    if (!datos.length) {
                      _context4.next = 4;
                      break;
                    }
                    return _context4.abrupt("return", {
                      estado: 409,
                      mensaje: "No se puede eliminar ".concat(bodega.nombre, ": tiene ").concat(datos.join(", "), ". ") + "Si ya no se usa, edítala y ponla INACTIVA."
                    });
                  case 4:
                    _context4.next = 5;
                    return con.query("CALL sp_eliminar_bodega(?)", [id_bodega]);
                  case 5:
                    return _context4.abrupt("return", null);
                  case 6:
                  case "end":
                    return _context4.stop();
                }
              }, _callee4);
            }));
            return function (_x10) {
              return _ref5.apply(this, arguments);
            };
          }());
        case 2:
          falla = _context5.sent;
          if (!falla) {
            _context5.next = 3;
            break;
          }
          return _context5.abrupt("return", (0, _browser.error)(req, res, falla.estado, falla.mensaje));
        case 3:
          (0, _browser.success)(req, res, 201, "Bodega eliminada correctamente");
          _context5.next = 5;
          break;
        case 4:
          _context5.prev = 4;
          _t5 = _context5["catch"](1);
          console.error("Error al eliminar bodega:", _t5);
          (0, _browser.error)(req, res, 500, "Error en el servidor");
        case 5:
        case "end":
          return _context5.stop();
      }
    }, _callee5, null, [[1, 4]]);
  }));
  return function eliminar(_x0, _x1) {
    return _ref4.apply(this, arguments);
  };
}();
var bodegasPorUsuario = exports.bodegasPorUsuario = /*#__PURE__*/function () {
  var _ref6 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6(req, res) {
    var id_usuario, _yield$poolBetrost$qu0, _yield$poolBetrost$qu1, rows, _t6;
    return _regenerator["default"].wrap(function (_context6) {
      while (1) switch (_context6.prev = _context6.next) {
        case 0:
          id_usuario = req.params.id_usuario;
          _context6.prev = 1;
          _context6.next = 2;
          return _mysql["default"].query("\n      SELECT b.id_bodega, b.nombre\n      FROM bodegas b\n      INNER JOIN permisos_bodegas bu \n        ON bu.id_bodega = b.id_bodega\n      WHERE bu.id_usuario = ?\n      ", [id_usuario]);
        case 2:
          _yield$poolBetrost$qu0 = _context6.sent;
          _yield$poolBetrost$qu1 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu0, 1);
          rows = _yield$poolBetrost$qu1[0];
          res.json({
            success: true,
            data: rows
          });
          _context6.next = 4;
          break;
        case 3:
          _context6.prev = 3;
          _t6 = _context6["catch"](1);
          console.error("Error obteniendo bodegas del usuario:", _t6);
          res.status(500).json({
            success: false,
            message: "Error al obtener bodegas"
          });
        case 4:
        case "end":
          return _context6.stop();
      }
    }, _callee6, null, [[1, 3]]);
  }));
  return function bodegasPorUsuario(_x11, _x12) {
    return _ref6.apply(this, arguments);
  };
}();
var asignarBodegaUsuario = exports.asignarBodegaUsuario = /*#__PURE__*/function () {
  var _ref7 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee7(req, res) {
    var _req$body, id_usuario, bodegas, _iterator, _step, id_bodega, _t7, _t8;
    return _regenerator["default"].wrap(function (_context7) {
      while (1) switch (_context7.prev = _context7.next) {
        case 0:
          _req$body = req.body, id_usuario = _req$body.id_usuario, bodegas = _req$body.bodegas;
          _context7.prev = 1;
          _iterator = _createForOfIteratorHelper(bodegas);
          _context7.prev = 2;
          _iterator.s();
        case 3:
          if ((_step = _iterator.n()).done) {
            _context7.next = 5;
            break;
          }
          id_bodega = _step.value;
          _context7.next = 4;
          return _mysql["default"].query("CALL sp_asignar_bodega_usuario(?,?)", [id_usuario, id_bodega]);
        case 4:
          _context7.next = 3;
          break;
        case 5:
          _context7.next = 7;
          break;
        case 6:
          _context7.prev = 6;
          _t7 = _context7["catch"](2);
          _iterator.e(_t7);
        case 7:
          _context7.prev = 7;
          _iterator.f();
          return _context7.finish(7);
        case 8:
          res.json({
            success: true,
            message: "Bodegas asignadas correctamente"
          });
          _context7.next = 10;
          break;
        case 9:
          _context7.prev = 9;
          _t8 = _context7["catch"](1);
          console.error("Error asignando bodega:", _t8);
          res.status(500).json({
            success: false,
            message: "Error asignando bodegas"
          });
        case 10:
        case "end":
          return _context7.stop();
      }
    }, _callee7, null, [[1, 9], [2, 6, 7, 8]]);
  }));
  return function asignarBodegaUsuario(_x13, _x14) {
    return _ref7.apply(this, arguments);
  };
}();
var eliminarPermisoBodega = exports.eliminarPermisoBodega = /*#__PURE__*/function () {
  var _ref8 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee8(req, res) {
    var _req$body2, id_usuario, id_bodega, _t9;
    return _regenerator["default"].wrap(function (_context8) {
      while (1) switch (_context8.prev = _context8.next) {
        case 0:
          _req$body2 = req.body, id_usuario = _req$body2.id_usuario, id_bodega = _req$body2.id_bodega;
          _context8.prev = 1;
          _context8.next = 2;
          return _mysql["default"].query("CALL sp_eliminar_permiso_bodega(?,?)", [id_usuario, id_bodega]);
        case 2:
          res.json({
            success: true,
            message: "Permiso eliminado"
          });
          _context8.next = 4;
          break;
        case 3:
          _context8.prev = 3;
          _t9 = _context8["catch"](1);
          console.error("Error eliminando permiso:", _t9);
          res.status(500).json({
            success: false,
            message: "Error eliminando permiso"
          });
        case 4:
        case "end":
          return _context8.stop();
      }
    }, _callee8, null, [[1, 3]]);
  }));
  return function eliminarPermisoBodega(_x15, _x16) {
    return _ref8.apply(this, arguments);
  };
}();