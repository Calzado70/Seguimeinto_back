"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.zonaValidada = exports.reactivarZona = exports.listarZonas = exports.listarInventarios = exports.historial = exports.cambiarEstadoInventario = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _mysqlDb = _interopRequireDefault(require("../config/mysql.db.js"));
var _browser = require("../messages/browser.js");
var _auditoria = require("../utils/auditoria.js");
var _comun = require("../invprod/comun.js");
var _reglas = require("../invprod/reglas.js");
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; }
function _createForOfIteratorHelper(r, e) { var t = "undefined" != typeof Symbol && r[Symbol.iterator] || r["@@iterator"]; if (!t) { if (Array.isArray(r) || (t = _unsupportedIterableToArray(r)) || e && r && "number" == typeof r.length) { t && (r = t); var _n = 0, F = function F() {}; return { s: F, n: function n() { return _n >= r.length ? { done: !0 } : { done: !1, value: r[_n++] }; }, e: function e(r) { throw r; }, f: F }; } throw new TypeError("Invalid attempt to iterate non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method."); } var o, a = !0, u = !1; return { s: function s() { t = t.call(r); }, n: function n() { var r = t.next(); return a = r.done, r; }, e: function e(r) { u = !0, o = r; }, f: function f() { try { a || null == t["return"] || t["return"](); } finally { if (u) throw o; } } }; }
function _unsupportedIterableToArray(r, a) { if (r) { if ("string" == typeof r) return _arrayLikeToArray(r, a); var t = {}.toString.call(r).slice(8, -1); return "Object" === t && r.constructor && (t = r.constructor.name), "Map" === t || "Set" === t ? Array.from(r) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? _arrayLikeToArray(r, a) : void 0; } }
function _arrayLikeToArray(r, a) { (null == a || a > r.length) && (a = r.length); for (var e = 0, n = Array(a); e < a; e++) n[e] = r[e]; return n; } /* Gian Carlos ADSO */ // Administrador del Validador: abrir y cerrar inventarios, y reactivar zonas validadas.
// Nada se borra: cada cambio queda en invprod_cambio y en la auditoría.
var NOTA_MAXIMA = 500;

/** Una zona está VALIDADA cuando ya se compararon sus conteos. */
var zonaValidada = exports.zonaValidada = function zonaValidada(estado) {
  return estado !== _reglas.ESTADOS.CONTEOS && estado !== _reglas.ESTADOS.VALIDACION;
};
function textoNota(valor, obligatoria) {
  var nota = typeof valor === "string" ? valor.trim() : "";
  if (obligatoria && nota.length < 5) {
    throw new _comun.ErrorDatos(400, "Escribe el motivo del cierre (mínimo 5 letras).");
  }
  if (nota.length > NOTA_MAXIMA) throw new _comun.ErrorDatos(400, "La nota admite m\xE1ximo ".concat(NOTA_MAXIMA, " letras."));
  return nota || null;
}
function guardarCambio(_x, _x2, _x3) {
  return _guardarCambio.apply(this, arguments);
} // Inventarios con el conteo de zonas validadas y pendientes.
function _guardarCambio() {
  _guardarCambio = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee8(con, req, cambio) {
    var _cambio$id_zona, _cambio$id_zona2;
    return _regenerator["default"].wrap(function (_context8) {
      while (1) switch (_context8.prev = _context8.next) {
        case 0:
          _context8.next = 1;
          return con.query("INSERT INTO invprod_cambio (id_inventario, id_zona, accion, estado_antes, estado_despues, nota, id_usuario)\n     VALUES (?, ?, ?, ?, ?, ?, ?)", [cambio.id_inventario, (_cambio$id_zona = cambio.id_zona) !== null && _cambio$id_zona !== void 0 ? _cambio$id_zona : null, cambio.accion, cambio.antes, cambio.despues, cambio.nota, req.user.id_usuario]);
        case 1:
          _context8.next = 2;
          return (0, _auditoria.registrarAuditoria)(con, req, {
            tabla: cambio.id_zona ? "invprod_zona" : "invprod_inventario",
            accion: cambio.accion,
            id_registro: (_cambio$id_zona2 = cambio.id_zona) !== null && _cambio$id_zona2 !== void 0 ? _cambio$id_zona2 : cambio.id_inventario,
            datos_antes: {
              estado: cambio.antes
            },
            datos_despues: _objectSpread({
              estado: cambio.despues,
              nota: cambio.nota
            }, cambio.extra)
          });
        case 2:
        case "end":
          return _context8.stop();
      }
    }, _callee8);
  }));
  return _guardarCambio.apply(this, arguments);
}
var listarInventarios = exports.listarInventarios = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
    var _yield$poolBetrost$qu, _yield$poolBetrost$qu2, inventarios, _yield$poolBetrost$qu3, _yield$poolBetrost$qu4, zonas, resumen, _iterator, _step, z, r, _t;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _context.next = 1;
          return _mysqlDb["default"].query("SELECT i.id, i.nombre, i.tipo, i.estado, i.nota, i.fecha, u.nombre AS creado_por\n     FROM invprod_inventario i LEFT JOIN usuarios u ON u.id_usuario = i.id_usuario\n     ORDER BY i.id DESC");
        case 1:
          _yield$poolBetrost$qu = _context.sent;
          _yield$poolBetrost$qu2 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu, 1);
          inventarios = _yield$poolBetrost$qu2[0];
          _context.next = 2;
          return _mysqlDb["default"].query("SELECT id_inventario, estado FROM invprod_zona");
        case 2:
          _yield$poolBetrost$qu3 = _context.sent;
          _yield$poolBetrost$qu4 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu3, 1);
          zonas = _yield$poolBetrost$qu4[0];
          resumen = new Map(inventarios.map(function (i) {
            return [i.id, {
              zonas: 0,
              validadas: 0
            }];
          }));
          _iterator = _createForOfIteratorHelper(zonas);
          _context.prev = 3;
          _iterator.s();
        case 4:
          if ((_step = _iterator.n()).done) {
            _context.next = 7;
            break;
          }
          z = _step.value;
          r = resumen.get(z.id_inventario);
          if (r) {
            _context.next = 5;
            break;
          }
          return _context.abrupt("continue", 6);
        case 5:
          r.zonas++;
          if (zonaValidada(z.estado)) r.validadas++;
        case 6:
          _context.next = 4;
          break;
        case 7:
          _context.next = 9;
          break;
        case 8:
          _context.prev = 8;
          _t = _context["catch"](3);
          _iterator.e(_t);
        case 9:
          _context.prev = 9;
          _iterator.f();
          return _context.finish(9);
        case 10:
          (0, _browser.success)(req, res, 200, inventarios.map(function (i) {
            var r = resumen.get(i.id);
            return _objectSpread(_objectSpread({}, i), {}, {
              zonas: r.zonas,
              validadas: r.validadas,
              pendientes: r.zonas - r.validadas
            });
          }));
        case 11:
        case "end":
          return _context.stop();
      }
    }, _callee, null, [[3, 8, 9, 10]]);
  }));
  return function (_x4, _x5) {
    return _ref.apply(this, arguments);
  };
}());

// Zonas del inventario con su estado general (PENDIENTE / VALIDADA) y el detalle del validador.
var listarZonas = exports.listarZonas = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref2 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(req, res) {
    var _yield$poolBetrost$qu5, _yield$poolBetrost$qu6, _yield$poolBetrost$qu7, inv, _yield$poolBetrost$qu8, _yield$poolBetrost$qu9, zonas;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          _context2.next = 1;
          return _mysqlDb["default"].query("SELECT id, nombre, tipo, estado, nota FROM invprod_inventario WHERE id = ?", [req.params.id]);
        case 1:
          _yield$poolBetrost$qu5 = _context2.sent;
          _yield$poolBetrost$qu6 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu5, 1);
          _yield$poolBetrost$qu7 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu6[0], 1);
          inv = _yield$poolBetrost$qu7[0];
          if (inv) {
            _context2.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(404, "El inventario no existe.");
        case 2:
          _context2.next = 3;
          return _mysqlDb["default"].query("SELECT z.id, z.nombre, z.tipo, z.estado AS detalle, z.ronda,\n            (SELECT COUNT(*) FROM invprod_cambio c WHERE c.id_zona = z.id AND c.accion = 'REACTIVAR_ZONA') AS reactivaciones\n     FROM invprod_zona z WHERE z.id_inventario = ? ORDER BY z.tipo DESC, z.nombre", [inv.id]);
        case 3:
          _yield$poolBetrost$qu8 = _context2.sent;
          _yield$poolBetrost$qu9 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu8, 1);
          zonas = _yield$poolBetrost$qu9[0];
          (0, _browser.success)(req, res, 200, {
            inventario: inv,
            zonas: zonas.map(function (z) {
              return _objectSpread(_objectSpread({}, z), {}, {
                reactivaciones: Number(z.reactivaciones),
                estado: zonaValidada(z.detalle) ? "VALIDADA" : "PENDIENTE"
              });
            })
          });
        case 4:
        case "end":
          return _context2.stop();
      }
    }, _callee2);
  }));
  return function (_x6, _x7) {
    return _ref2.apply(this, arguments);
  };
}());

// Historial de cambios del inventario: cierres, reaperturas y zonas reactivadas.
var historial = exports.historial = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(req, res) {
    var _yield$poolBetrost$qu0, _yield$poolBetrost$qu1, filas;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          _context3.next = 1;
          return _mysqlDb["default"].query("SELECT c.id, c.accion, c.estado_antes, c.estado_despues, c.nota, c.fecha,\n            z.nombre AS zona, u.nombre AS usuario\n     FROM invprod_cambio c\n     LEFT JOIN invprod_zona z ON z.id = c.id_zona\n     LEFT JOIN usuarios u ON u.id_usuario = c.id_usuario\n     WHERE c.id_inventario = ? ORDER BY c.id DESC", [req.params.id]);
        case 1:
          _yield$poolBetrost$qu0 = _context3.sent;
          _yield$poolBetrost$qu1 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu0, 1);
          filas = _yield$poolBetrost$qu1[0];
          (0, _browser.success)(req, res, 200, filas);
        case 2:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return function (_x8, _x9) {
    return _ref3.apply(this, arguments);
  };
}());

// ABIERTO <-> CERRADO. Cerrar pide nota; reabrir conserva la nota del último cierre.
var cambiarEstadoInventario = exports.cambiarEstadoInventario = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref4 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(req, res) {
    var estado, nota, r;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          estado = req.body.estado;
          if (!(estado !== "ABIERTO" && estado !== "CERRADO")) {
            _context5.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "El estado debe ser ABIERTO o CERRADO.");
        case 1:
          nota = textoNota(req.body.nota, estado === "CERRADO");
          _context5.next = 2;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref5 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con) {
              var _yield$con$query, _yield$con$query2, _yield$con$query2$, inv;
              return _regenerator["default"].wrap(function (_context4) {
                while (1) switch (_context4.prev = _context4.next) {
                  case 0:
                    _context4.next = 1;
                    return con.query("SELECT * FROM invprod_inventario WHERE id = ? FOR UPDATE", [req.params.id]);
                  case 1:
                    _yield$con$query = _context4.sent;
                    _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
                    _yield$con$query2$ = (0, _slicedToArray2["default"])(_yield$con$query2[0], 1);
                    inv = _yield$con$query2$[0];
                    if (inv) {
                      _context4.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(404, "El inventario no existe.");
                  case 2:
                    if (!(inv.estado === estado)) {
                      _context4.next = 3;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "El inventario ya est\xE1 ".concat(estado === "ABIERTO" ? "abierto" : "cerrado", "."));
                  case 3:
                    if (!(estado === "CERRADO")) {
                      _context4.next = 5;
                      break;
                    }
                    _context4.next = 4;
                    return con.query("UPDATE invprod_inventario SET estado = 'CERRADO', nota = ? WHERE id = ?", [nota, inv.id]);
                  case 4:
                    _context4.next = 6;
                    break;
                  case 5:
                    _context4.next = 6;
                    return con.query("UPDATE invprod_inventario SET estado = 'ABIERTO' WHERE id = ?", [inv.id]);
                  case 6:
                    _context4.next = 7;
                    return guardarCambio(con, req, {
                      id_inventario: inv.id,
                      accion: estado === "CERRADO" ? "CERRAR" : "ABRIR",
                      antes: inv.estado,
                      despues: estado,
                      nota: nota
                    });
                  case 7:
                    return _context4.abrupt("return", {
                      id: inv.id,
                      estado: estado,
                      nota: estado === "CERRADO" ? nota : inv.nota
                    });
                  case 8:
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
          r = _context5.sent;
          (0, _browser.success)(req, res, 200, r);
        case 3:
        case "end":
          return _context5.stop();
      }
    }, _callee5);
  }));
  return function (_x0, _x1) {
    return _ref4.apply(this, arguments);
  };
}());

// Vuelve una zona validada a "Pendiente de conteos" en una ronda nueva.
// No toca lecturas, archivos ni resultados anteriores, ni las demás zonas.
var reactivarZona = exports.reactivarZona = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref6 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee7(req, res) {
    var _req$body;
    var nota, r;
    return _regenerator["default"].wrap(function (_context7) {
      while (1) switch (_context7.prev = _context7.next) {
        case 0:
          nota = textoNota((_req$body = req.body) === null || _req$body === void 0 ? void 0 : _req$body.nota, false);
          _context7.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref7 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6(con) {
              var zona, _yield$con$query3, _yield$con$query4, _yield$con$query4$, inv, ronda;
              return _regenerator["default"].wrap(function (_context6) {
                while (1) switch (_context6.prev = _context6.next) {
                  case 0:
                    _context6.next = 1;
                    return (0, _comun.zonaBloqueada)(con, req.params.id);
                  case 1:
                    zona = _context6.sent;
                    _context6.next = 2;
                    return con.query("SELECT estado FROM invprod_inventario WHERE id = ? LOCK IN SHARE MODE", [zona.id_inventario]);
                  case 2:
                    _yield$con$query3 = _context6.sent;
                    _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
                    _yield$con$query4$ = (0, _slicedToArray2["default"])(_yield$con$query4[0], 1);
                    inv = _yield$con$query4$[0];
                    if (!(inv.estado !== "ABIERTO")) {
                      _context6.next = 3;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, _comun.MENSAJE_CERRADO);
                  case 3:
                    if (zonaValidada(zona.estado)) {
                      _context6.next = 4;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona ".concat(zona.nombre, " est\xE1 pendiente: no hay validaci\xF3n que reactivar."));
                  case 4:
                    ronda = zona.ronda + 1;
                    _context6.next = 5;
                    return con.query("UPDATE invprod_zona SET estado = ?, ronda = ?, ronda_base = ? WHERE id = ?", [_reglas.ESTADOS.CONTEOS, ronda, ronda, zona.id]);
                  case 5:
                    _context6.next = 6;
                    return guardarCambio(con, req, {
                      id_inventario: zona.id_inventario,
                      id_zona: zona.id,
                      accion: "REACTIVAR_ZONA",
                      antes: zona.estado,
                      despues: _reglas.ESTADOS.CONTEOS,
                      nota: nota,
                      extra: {
                        ronda_anterior: zona.ronda,
                        ronda: ronda
                      }
                    });
                  case 6:
                    return _context6.abrupt("return", {
                      id: zona.id,
                      estado: _reglas.ESTADOS.CONTEOS,
                      ronda: ronda
                    });
                  case 7:
                  case "end":
                    return _context6.stop();
                }
              }, _callee6);
            }));
            return function (_x13) {
              return _ref7.apply(this, arguments);
            };
          }());
        case 1:
          r = _context7.sent;
          (0, _browser.success)(req, res, 200, r);
        case 2:
        case "end":
          return _context7.stop();
      }
    }, _callee7);
  }));
  return function (_x11, _x12) {
    return _ref6.apply(this, arguments);
  };
}());