"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.MENSAJE_CERRADO = exports.ErrorDatos = void 0;
exports.esMateriaPrima = esMateriaPrima;
exports.filasConteo = filasConteo;
exports.ruta = void 0;
exports.transaccion = transaccion;
exports.zonaAbierta = zonaAbierta;
exports.zonaBloqueada = zonaBloqueada;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _createClass2 = _interopRequireDefault(require("@babel/runtime/helpers/createClass"));
var _classCallCheck2 = _interopRequireDefault(require("@babel/runtime/helpers/classCallCheck"));
var _possibleConstructorReturn2 = _interopRequireDefault(require("@babel/runtime/helpers/possibleConstructorReturn"));
var _getPrototypeOf2 = _interopRequireDefault(require("@babel/runtime/helpers/getPrototypeOf"));
var _inherits2 = _interopRequireDefault(require("@babel/runtime/helpers/inherits"));
var _wrapNativeSuper2 = _interopRequireDefault(require("@babel/runtime/helpers/wrapNativeSuper"));
var _browser = require("../messages/browser.js");
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; }
function _callSuper(t, o, e) { return o = (0, _getPrototypeOf2["default"])(o), (0, _possibleConstructorReturn2["default"])(t, _isNativeReflectConstruct() ? Reflect.construct(o, e || [], (0, _getPrototypeOf2["default"])(t).constructor) : o.apply(t, e)); }
function _isNativeReflectConstruct() { try { var t = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function () {})); } catch (t) {} return (_isNativeReflectConstruct = function _isNativeReflectConstruct() { return !!t; })(); } /* Gian Carlos ADSO */
var ErrorDatos = exports.ErrorDatos = /*#__PURE__*/function (_Error) {
  function ErrorDatos(status, mensaje) {
    var _this;
    (0, _classCallCheck2["default"])(this, ErrorDatos);
    _this = _callSuper(this, ErrorDatos, [mensaje]);
    _this.status = status;
    return _this;
  }
  (0, _inherits2["default"])(ErrorDatos, _Error);
  return (0, _createClass2["default"])(ErrorDatos);
}(/*#__PURE__*/(0, _wrapNativeSuper2["default"])(Error));
/** Envuelve un controlador: los errores previstos llevan su código HTTP. */
var ruta = exports.ruta = function ruta(fn) {
  return /*#__PURE__*/function () {
    var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
      var _t;
      return _regenerator["default"].wrap(function (_context) {
        while (1) switch (_context.prev = _context.next) {
          case 0:
            _context.prev = 0;
            _context.next = 1;
            return fn(req, res);
          case 1:
            _context.next = 6;
            break;
          case 2:
            _context.prev = 2;
            _t = _context["catch"](0);
            if (!(_t instanceof ErrorDatos)) {
              _context.next = 3;
              break;
            }
            return _context.abrupt("return", (0, _browser.error)(req, res, _t.status, _t.message));
          case 3:
            if (!(_t.code === "ER_DUP_ENTRY")) {
              _context.next = 4;
              break;
            }
            return _context.abrupt("return", (0, _browser.error)(req, res, 409, "Ya existe un registro con ese nombre."));
          case 4:
            if (!(_t.code === "ER_ROW_IS_REFERENCED_2")) {
              _context.next = 5;
              break;
            }
            return _context.abrupt("return", (0, _browser.error)(req, res, 409, "Tiene conteos registrados; no se puede borrar."));
          case 5:
            console.error("invprod:", _t);
            return _context.abrupt("return", (0, _browser.error)(req, res, 500, "Error interno del servidor."));
          case 6:
          case "end":
            return _context.stop();
        }
      }, _callee, null, [[0, 2]]);
    }));
    return function (_x, _x2) {
      return _ref.apply(this, arguments);
    };
  }();
};
function transaccion(_x3, _x4) {
  return _transaccion.apply(this, arguments);
}
/** Lee la zona y la bloquea hasta terminar la transacción. */
function _transaccion() {
  _transaccion = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(pool, fn) {
    var con, r, _t2;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          _context2.next = 1;
          return pool.getConnection();
        case 1:
          con = _context2.sent;
          _context2.prev = 2;
          _context2.next = 3;
          return con.beginTransaction();
        case 3:
          _context2.next = 4;
          return fn(con);
        case 4:
          r = _context2.sent;
          _context2.next = 5;
          return con.commit();
        case 5:
          return _context2.abrupt("return", r);
        case 6:
          _context2.prev = 6;
          _t2 = _context2["catch"](2);
          _context2.next = 7;
          return con.rollback()["catch"](function () {});
        case 7:
          throw _t2;
        case 8:
          _context2.prev = 8;
          con.release();
          return _context2.finish(8);
        case 9:
        case "end":
          return _context2.stop();
      }
    }, _callee2, null, [[2, 6, 8, 9]]);
  }));
  return _transaccion.apply(this, arguments);
}
function zonaBloqueada(_x5, _x6) {
  return _zonaBloqueada.apply(this, arguments);
}
function _zonaBloqueada() {
  _zonaBloqueada = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(con, id) {
    var _yield$con$query, _yield$con$query2, _yield$con$query2$, zona;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          _context3.next = 1;
          return con.query("SELECT * FROM invprod_zona WHERE id = ? FOR UPDATE", [id]);
        case 1:
          _yield$con$query = _context3.sent;
          _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
          _yield$con$query2$ = (0, _slicedToArray2["default"])(_yield$con$query2[0], 1);
          zona = _yield$con$query2$[0];
          if (zona) {
            _context3.next = 2;
            break;
          }
          throw new ErrorDatos(404, "La zona no existe.");
        case 2:
          return _context3.abrupt("return", zona);
        case 3:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return _zonaBloqueada.apply(this, arguments);
}
var MENSAJE_CERRADO = exports.MENSAJE_CERRADO = "El inventario está cerrado. Un administrador debe reabrirlo desde el Administrador del Validador.";

/**
 * Lee y bloquea la zona, y exige que su inventario esté ABIERTO.
 * El inventario se lee en modo compartido: un cierre al mismo tiempo espera.
 */
function zonaAbierta(_x7, _x8) {
  return _zonaAbierta.apply(this, arguments);
}
/** true si la zona es de un inventario de Materia Prima. */
function _zonaAbierta() {
  _zonaAbierta = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con, id) {
    var zona, _yield$con$query3, _yield$con$query4, _yield$con$query4$, inv;
    return _regenerator["default"].wrap(function (_context4) {
      while (1) switch (_context4.prev = _context4.next) {
        case 0:
          _context4.next = 1;
          return zonaBloqueada(con, id);
        case 1:
          zona = _context4.sent;
          _context4.next = 2;
          return con.query("SELECT estado FROM invprod_inventario WHERE id = ? LOCK IN SHARE MODE", [zona.id_inventario]);
        case 2:
          _yield$con$query3 = _context4.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          _yield$con$query4$ = (0, _slicedToArray2["default"])(_yield$con$query4[0], 1);
          inv = _yield$con$query4$[0];
          if (!((inv === null || inv === void 0 ? void 0 : inv.estado) !== "ABIERTO")) {
            _context4.next = 3;
            break;
          }
          throw new ErrorDatos(409, MENSAJE_CERRADO);
        case 3:
          return _context4.abrupt("return", zona);
        case 4:
        case "end":
          return _context4.stop();
      }
    }, _callee4);
  }));
  return _zonaAbierta.apply(this, arguments);
}
function esMateriaPrima(_x9, _x0) {
  return _esMateriaPrima.apply(this, arguments);
}
/** Totales actuales por pareja, código y SKU de un conteo. */
function _esMateriaPrima() {
  _esMateriaPrima = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(con, idZona) {
    var _yield$con$query5, _yield$con$query6, _yield$con$query6$, r;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          _context5.next = 1;
          return con.query("SELECT i.tipo FROM invprod_zona z JOIN invprod_inventario i ON i.id = z.id_inventario WHERE z.id = ?", [idZona]);
        case 1:
          _yield$con$query5 = _context5.sent;
          _yield$con$query6 = (0, _slicedToArray2["default"])(_yield$con$query5, 1);
          _yield$con$query6$ = (0, _slicedToArray2["default"])(_yield$con$query6[0], 1);
          r = _yield$con$query6$[0];
          return _context5.abrupt("return", (r === null || r === void 0 ? void 0 : r.tipo) === "MATERIA_PRIMA");
        case 2:
        case "end":
          return _context5.stop();
      }
    }, _callee5);
  }));
  return _esMateriaPrima.apply(this, arguments);
}
function filasConteo(_x1, _x10, _x11) {
  return _filasConteo.apply(this, arguments);
}
function _filasConteo() {
  _filasConteo = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6(con, idZona, conteo) {
    var _yield$con$query7, _yield$con$query8, filas;
    return _regenerator["default"].wrap(function (_context6) {
      while (1) switch (_context6.prev = _context6.next) {
        case 0:
          _context6.next = 1;
          return con.query("SELECT p.nombre AS pareja, z.nombre AS zona, l.conteo, l.sku,\n            MAX(l.referencia) AS referencia, l.codigo, MAX(l.talla) AS talla,\n            SUM(l.cantidad) AS cantidad, DATE_FORMAT(MAX(l.fecha), '%Y-%m-%d') AS fecha\n     FROM invprod_lectura l\n     JOIN invprod_pareja p ON p.id = l.id_pareja\n     JOIN invprod_zona z ON z.id = l.id_zona\n     WHERE l.id_zona = ? AND l.conteo = ?\n     GROUP BY l.id_pareja, p.nombre, z.nombre, l.conteo, l.codigo, l.sku\n     HAVING SUM(l.cantidad) > 0\n     ORDER BY p.nombre, l.codigo, l.sku", [idZona, conteo]);
        case 1:
          _yield$con$query7 = _context6.sent;
          _yield$con$query8 = (0, _slicedToArray2["default"])(_yield$con$query7, 1);
          filas = _yield$con$query8[0];
          return _context6.abrupt("return", filas.map(function (f) {
            return _objectSpread(_objectSpread({}, f), {}, {
              cantidad: Number(f.cantidad)
            });
          }));
        case 2:
        case "end":
          return _context6.stop();
      }
    }, _callee6);
  }));
  return _filasConteo.apply(this, arguments);
}