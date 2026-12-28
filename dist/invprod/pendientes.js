"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.asignarSku = asignarSku;
exports.buscarPendiente = buscarPendiente;
exports.cantidadPendiente = cantidadPendiente;
exports.lecturasPendientes = lecturasPendientes;
exports.yaAsignada = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _toConsumableArray2 = _interopRequireDefault(require("@babel/runtime/helpers/toConsumableArray"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _nodeCrypto = require("node:crypto");
var _auditoria = require("../utils/auditoria.js");
var _comun = require("./comun.js");
var _reglas = require("./reglas.js");
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; }
function _createForOfIteratorHelper(r, e) { var t = "undefined" != typeof Symbol && r[Symbol.iterator] || r["@@iterator"]; if (!t) { if (Array.isArray(r) || (t = _unsupportedIterableToArray(r)) || e && r && "number" == typeof r.length) { t && (r = t); var _n = 0, F = function F() {}; return { s: F, n: function n() { return _n >= r.length ? { done: !0 } : { done: !1, value: r[_n++] }; }, e: function e(r) { throw r; }, f: F }; } throw new TypeError("Invalid attempt to iterate non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method."); } var o, a = !0, u = !1; return { s: function s() { t = t.call(r); }, n: function n() { var r = t.next(); return a = r.done, r; }, e: function e(r) { u = !0, o = r; }, f: function f() { try { a || null == t["return"] || t["return"](); } finally { if (u) throw o; } } }; }
function _unsupportedIterableToArray(r, a) { if (r) { if ("string" == typeof r) return _arrayLikeToArray(r, a); var t = {}.toString.call(r).slice(8, -1); return "Object" === t && r.constructor && (t = r.constructor.name), "Map" === t || "Set" === t ? Array.from(r) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? _arrayLikeToArray(r, a) : void 0; } }
function _arrayLikeToArray(r, a) { (null == a || a > r.length) && (a = r.length); for (var e = 0, n = Array(a); e < a; e++) n[e] = r[e]; return n; } /* Gian Carlos ADSO */ // Zonas TERMINADA: cada escaneo es una fila aparte hasta que se le escribe el SKU.
// La fila pendiente es la misma lectura guardada (sku = ''), identificada por su id.
// Al asignarle el SKU se actualiza esa lectura y se suma sola con las demás del
// mismo código y SKU, porque la tabla y la exportación agrupan por los dos.
var YA_NO_ESTA = "Ese registro ya no está en la tabla. Recarga.";

/**
 * Lecturas sin SKU con lo que queda de cada una. La versión anterior no cambiaba
 * la lectura: restaba con otra negativa del mismo código. Esas restas se aplican
 * a las lecturas más viejas, para que lo ya asignado o borrado no reaparezca.
 */
function lecturasPendientes(_x, _x2, _x3, _x4, _x5) {
  return _lecturasPendientes.apply(this, arguments);
}
/**
 * La fila pendiente que se quiere cambiar. Lanza 409 si otra persona ya le puso SKU.
 * Sin `id` (página sin recargar) solo se acepta si no hay duda de cuál es.
 * La zona ya debe estar bloqueada: así dos cambios a la vez no se cruzan.
 */
function _lecturasPendientes() {
  _lecturasPendientes = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(con, idZona, conteo, idPareja, codigo) {
    var _yield$con$query, _yield$con$query2, filas, restas, _iterator, _step, f, pendientes, _iterator2, _step2, _f, guardada, resta, _t;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _context.next = 1;
          return con.query("SELECT id, codigo, sku, referencia, talla, cantidad, fecha FROM invprod_lectura\n     WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND sku = ''".concat(codigo ? " AND codigo = ?" : "", "\n     ORDER BY id"), [idZona, conteo, idPareja].concat((0, _toConsumableArray2["default"])(codigo ? [codigo] : [])));
        case 1:
          _yield$con$query = _context.sent;
          _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
          filas = _yield$con$query2[0];
          restas = new Map();
          _iterator = _createForOfIteratorHelper(filas);
          try {
            for (_iterator.s(); !(_step = _iterator.n()).done;) {
              f = _step.value;
              if (Number(f.cantidad) < 0) restas.set(f.codigo, (0, _reglas.restar)(restas.get(f.codigo) || 0, f.cantidad));
            }
          } catch (err) {
            _iterator.e(err);
          } finally {
            _iterator.f();
          }
          pendientes = [];
          _iterator2 = _createForOfIteratorHelper(filas);
          _context.prev = 2;
          _iterator2.s();
        case 3:
          if ((_step2 = _iterator2.n()).done) {
            _context.next = 6;
            break;
          }
          _f = _step2.value;
          guardada = Number(_f.cantidad);
          if (!(guardada <= 0)) {
            _context.next = 4;
            break;
          }
          return _context.abrupt("continue", 5);
        case 4:
          resta = Math.min(guardada, restas.get(_f.codigo) || 0);
          restas.set(_f.codigo, (0, _reglas.restar)(restas.get(_f.codigo) || 0, resta));
          if (guardada > resta) pendientes.push(_objectSpread(_objectSpread({}, _f), {}, {
            guardada: guardada,
            cantidad: (0, _reglas.restar)(guardada, resta)
          }));
        case 5:
          _context.next = 3;
          break;
        case 6:
          _context.next = 8;
          break;
        case 7:
          _context.prev = 7;
          _t = _context["catch"](2);
          _iterator2.e(_t);
        case 8:
          _context.prev = 8;
          _iterator2.f();
          return _context.finish(8);
        case 9:
          return _context.abrupt("return", pendientes);
        case 10:
        case "end":
          return _context.stop();
      }
    }, _callee, null, [[2, 7, 8, 9]]);
  }));
  return _lecturasPendientes.apply(this, arguments);
}
function buscarPendiente(_x6, _x7) {
  return _buscarPendiente.apply(this, arguments);
}
function _buscarPendiente() {
  _buscarPendiente = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(con, _ref) {
    var id, zona, conteo, pareja, codigo, pendientes, pendiente, _yield$con$query3, _yield$con$query4, _yield$con$query4$, asignada;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          id = _ref.id, zona = _ref.zona, conteo = _ref.conteo, pareja = _ref.pareja, codigo = _ref.codigo;
          _context2.next = 1;
          return lecturasPendientes(con, zona.id, conteo, pareja.id, codigo);
        case 1:
          pendientes = _context2.sent;
          if (!(id === undefined || id === null || id === "")) {
            _context2.next = 4;
            break;
          }
          if (!(pendientes.length > 1)) {
            _context2.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(409, "Hay ".concat(pendientes.length, " lecturas de ").concat(codigo, " sin SKU. Recarga la p\xE1gina y escoge la fila."));
        case 2:
          if (pendientes.length) {
            _context2.next = 3;
            break;
          }
          throw new _comun.ErrorDatos(404, YA_NO_ESTA);
        case 3:
          return _context2.abrupt("return", {
            pendiente: pendientes[0]
          });
        case 4:
          pendiente = pendientes.find(function (f) {
            return f.id === Number(id);
          });
          if (!pendiente) {
            _context2.next = 5;
            break;
          }
          return _context2.abrupt("return", {
            pendiente: pendiente
          });
        case 5:
          _context2.next = 6;
          return con.query("SELECT sku, referencia, talla FROM invprod_lectura\n     WHERE id = ? AND id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku <> ''", [Number(id) || 0, zona.id, conteo, pareja.id, codigo]);
        case 6:
          _yield$con$query3 = _context2.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          _yield$con$query4$ = (0, _slicedToArray2["default"])(_yield$con$query4[0], 1);
          asignada = _yield$con$query4$[0];
          if (asignada) {
            _context2.next = 7;
            break;
          }
          throw new _comun.ErrorDatos(404, YA_NO_ESTA);
        case 7:
          return _context2.abrupt("return", {
            asignada: asignada
          });
        case 8:
        case "end":
          return _context2.stop();
      }
    }, _callee2);
  }));
  return _buscarPendiente.apply(this, arguments);
}
var yaAsignada = exports.yaAsignada = function yaAsignada(sku) {
  return new _comun.ErrorDatos(409, "Esa lectura ya tiene el SKU ".concat(sku, ". Recarga la tabla."));
};
var auditar = function auditar(con, req, f, accion, _ref2, despues) {
  var conteo = _ref2.conteo,
    pareja = _ref2.pareja,
    zona = _ref2.zona;
  return (0, _auditoria.registrarAuditoria)(con, req, {
    tabla: "invprod_lectura",
    accion: accion,
    id_registro: zona.id,
    datos_antes: {
      id_lectura: f.id,
      codigo: f.codigo,
      sku: "",
      conteo: conteo,
      id_pareja: pareja.id,
      cantidad: f.cantidad
    },
    datos_despues: despues
  });
};

/** Corrige la cantidad de una fila pendiente. Con 0 desaparece de la tabla, pero la lectura queda guardada. */
function cantidadPendiente(_x8, _x9, _x0, _x1, _x10) {
  return _cantidadPendiente.apply(this, arguments);
}
/** Le pone el SKU a una fila pendiente. */
function _cantidadPendiente() {
  _cantidadPendiente = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(con, req, f, contexto, cantidad) {
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          _context3.next = 1;
          return con.query("UPDATE invprod_lectura SET cantidad = ?, fecha = fecha WHERE id = ?", [(0, _reglas.sumar)(f.guardada, (0, _reglas.restar)(cantidad, f.cantidad)), f.id]);
        case 1:
          _context3.next = 2;
          return auditar(con, req, f, cantidad ? "MODIFICAR" : "ELIMINAR", contexto, {
            cantidad: cantidad
          });
        case 2:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return _cantidadPendiente.apply(this, arguments);
}
function asignarSku(_x11, _x12, _x13, _x14, _x15) {
  return _asignarSku.apply(this, arguments);
}
function _asignarSku() {
  _asignarSku = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con, req, f, contexto, producto) {
    var sku, referencia, talla;
    return _regenerator["default"].wrap(function (_context4) {
      while (1) switch (_context4.prev = _context4.next) {
        case 0:
          sku = producto.sku, referencia = producto.referencia, talla = producto.talla;
          if (!(f.guardada === f.cantidad)) {
            _context4.next = 2;
            break;
          }
          _context4.next = 1;
          return con.query("UPDATE invprod_lectura SET sku = ?, referencia = ?, talla = ?, fecha = fecha WHERE id = ?", [sku, referencia, talla, f.id]);
        case 1:
          _context4.next = 4;
          break;
        case 2:
          _context4.next = 3;
          return con.query("UPDATE invprod_lectura SET cantidad = ?, fecha = fecha WHERE id = ?", [(0, _reglas.restar)(f.guardada, f.cantidad), f.id]);
        case 3:
          _context4.next = 4;
          return con.query("INSERT INTO invprod_lectura\n         (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad, id_usuario, fecha)\n       SELECT ?, id_zona, conteo, id_pareja, codigo, ?, ?, ?, ?, id_usuario, fecha\n       FROM invprod_lectura WHERE id = ?", [(0, _nodeCrypto.randomUUID)(), sku, referencia, talla, f.cantidad, f.id]);
        case 4:
          _context4.next = 5;
          return auditar(con, req, f, "MODIFICAR", contexto, {
            sku: sku,
            referencia: referencia
          });
        case 5:
        case "end":
          return _context4.stop();
      }
    }, _callee4);
  }));
  return _asignarSku.apply(this, arguments);
}