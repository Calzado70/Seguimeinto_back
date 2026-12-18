"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.NA = exports.MAXIMOS = void 0;
exports.filasConteoMateria = filasConteoMateria;
exports.guardarProductoManual = guardarProductoManual;
exports.infoMateria = infoMateria;
exports.lecturasMateria = lecturasMateria;
var _objectWithoutProperties2 = _interopRequireDefault(require("@babel/runtime/helpers/objectWithoutProperties"));
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _toConsumableArray2 = _interopRequireDefault(require("@babel/runtime/helpers/toConsumableArray"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _reglas = require("./reglas.js");
var _comun = require("./comun.js");
var _auditoria = require("../utils/auditoria.js");
var _excluded = ["enCatalogo"],
  _excluded2 = ["editables"];
function _createForOfIteratorHelper(r, e) { var t = "undefined" != typeof Symbol && r[Symbol.iterator] || r["@@iterator"]; if (!t) { if (Array.isArray(r) || (t = _unsupportedIterableToArray(r)) || e && r && "number" == typeof r.length) { t && (r = t); var _n = 0, F = function F() {}; return { s: F, n: function n() { return _n >= r.length ? { done: !0 } : { done: !1, value: r[_n++] }; }, e: function e(r) { throw r; }, f: F }; } throw new TypeError("Invalid attempt to iterate non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method."); } var o, a = !0, u = !1; return { s: function s() { t = t.call(r); }, n: function n() { var r = t.next(); return a = r.done, r; }, e: function e(r) { u = !0, o = r; }, f: function f() { try { a || null == t["return"] || t["return"](); } finally { if (u) throw o; } } }; }
function _unsupportedIterableToArray(r, a) { if (r) { if ("string" == typeof r) return _arrayLikeToArray(r, a); var t = {}.toString.call(r).slice(8, -1); return "Object" === t && r.constructor && (t = r.constructor.name), "Map" === t || "Set" === t ? Array.from(r) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? _arrayLikeToArray(r, a) : void 0; } }
function _arrayLikeToArray(r, a) { (null == a || a > r.length) && (a = r.length); for (var e = 0, n = Array(a); e < a; e++) n[e] = r[e]; return n; }
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; } /* Gian Carlos ADSO */ // Materia Prima: datos del producto a partir del código de barras.
var NA = exports.NA = "N/A";
var real = function real(v) {
  var t = String(v !== null && v !== void 0 ? v : "").trim();
  return t && t !== NA ? t : null;
};

// Campos que se pueden escribir a mano y su largo en la base.
var MAXIMOS = exports.MAXIMOS = {
  referencia: 150,
  descripcion: 200
};
var NOMBRES = {
  referencia: "referencia",
  descripcion: "descripción"
};

/** Texto escrito a mano: en mayúsculas, sin espacios repetidos. Vacío o N/A es null. */
function textoManual(campo, valor) {
  var t = String(valor !== null && valor !== void 0 ? valor : "").replace(/[\s\u0000-\u001f]+/g, " ").trim().toUpperCase();
  if (t.length > MAXIMOS[campo]) {
    throw new _comun.ErrorDatos(400, "La ".concat(NOMBRES[campo], " admite m\xE1ximo ").concat(MAXIMOS[campo], " letras."));
  }
  return real(t);
}

/**
 * Guarda la referencia o la descripción escritas a mano, para ese código en todo
 * el inventario. `datos` trae solo los campos que cambian.
 */
function guardarProductoManual(_x, _x2, _x3, _x4, _x5) {
  return _guardarProductoManual.apply(this, arguments);
}
/**
 * Datos de cada código para una zona. Devuelve Map(código → { sku, referencia,
 * descripcion, talla, enCatalogo, editables }); la UM va en `sku`, como en las
 * lecturas. `editables`: los campos (referencia, descripcion) que no tienen dato
 * oficial y se pueden escribir a mano. Si el dato llega al catálogo, ese manda.
 * Orden: UM corregida en el inventario, lo ya registrado, el catálogo y N/A.
 * La UM es una sola por código en todo el inventario: así los dos conteos
 * coinciden en el validador. Lo que se registró como N/A se completa solo
 * cuando el código llega al catálogo.
 */
function _guardarProductoManual() {
  _guardarProductoManual = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(con, req, idInventario, codigo, datos) {
    var _req$user$id_usuario, _req$user;
    var campos, nuevo, _yield$con$query, _yield$con$query2, _yield$con$query2$, antes;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          campos = Object.keys(MAXIMOS).filter(function (c) {
            return datos[c] !== undefined;
          });
          if (campos.length) {
            _context.next = 1;
            break;
          }
          return _context.abrupt("return");
        case 1:
          nuevo = Object.fromEntries(campos.map(function (c) {
            return [c, textoManual(c, datos[c])];
          }));
          _context.next = 2;
          return con.query("SELECT referencia, descripcion FROM invprod_producto_mp WHERE id_inventario = ? AND codigo = ? FOR UPDATE", [idInventario, codigo]);
        case 2:
          _yield$con$query = _context.sent;
          _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
          _yield$con$query2$ = (0, _slicedToArray2["default"])(_yield$con$query2[0], 1);
          antes = _yield$con$query2$[0];
          if (!campos.every(function (c) {
            var _antes$c;
            return ((_antes$c = antes === null || antes === void 0 ? void 0 : antes[c]) !== null && _antes$c !== void 0 ? _antes$c : null) === nuevo[c];
          })) {
            _context.next = 3;
            break;
          }
          return _context.abrupt("return");
        case 3:
          _context.next = 4;
          return con.query("INSERT INTO invprod_producto_mp (id_inventario, codigo, ".concat(campos.join(", "), ", id_usuario)\n     VALUES (?, ?, ").concat(campos.map(function () {
            return "?";
          }).join(", "), ", ?)\n     ON DUPLICATE KEY UPDATE ").concat(campos.map(function (c) {
            return "".concat(c, " = VALUES(").concat(c, ")");
          }).join(", "), ", id_usuario = VALUES(id_usuario)"), [idInventario, codigo].concat((0, _toConsumableArray2["default"])(campos.map(function (c) {
            return nuevo[c];
          })), [(_req$user$id_usuario = (_req$user = req.user) === null || _req$user === void 0 ? void 0 : _req$user.id_usuario) !== null && _req$user$id_usuario !== void 0 ? _req$user$id_usuario : null]));
        case 4:
          _context.next = 5;
          return (0, _auditoria.registrarAuditoria)(con, req, {
            tabla: "invprod_producto_mp",
            accion: "MODIFICAR",
            id_registro: idInventario,
            datos_antes: _objectSpread({
              codigo: codigo
            }, antes),
            datos_despues: _objectSpread({
              codigo: codigo
            }, nuevo)
          });
        case 5:
        case "end":
          return _context.stop();
      }
    }, _callee);
  }));
  return _guardarProductoManual.apply(this, arguments);
}
function infoMateria(_x6, _x7, _x8, _x9) {
  return _infoMateria.apply(this, arguments);
}
/** Agrega los datos del producto a filas que ya vienen agrupadas por código. */
function _infoMateria() {
  _infoMateria = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(con, idInventario, idZona, codigos) {
    var info, _yield$con$query3, _yield$con$query4, corregidas, _yield$con$query5, _yield$con$query6, catalogo, _yield$con$query7, _yield$con$query8, escritos, _yield$con$query9, _yield$con$query0, registros, porCodigo, um, cat, manual, previos, _iterator, _step, r, _iterator2, _step2, _loop, _t;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          info = new Map();
          if (codigos.length) {
            _context3.next = 1;
            break;
          }
          return _context3.abrupt("return", info);
        case 1:
          _context3.next = 2;
          return con.query("SELECT codigo, um FROM invprod_um WHERE id_inventario = ? AND codigo IN (?)", [idInventario, codigos]);
        case 2:
          _yield$con$query3 = _context3.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          corregidas = _yield$con$query4[0];
          _context3.next = 3;
          return con.query("SELECT codigo, referencia, descripcion, talla, um FROM invprod_catalogo_mp WHERE codigo IN (?)", [codigos]);
        case 3:
          _yield$con$query5 = _context3.sent;
          _yield$con$query6 = (0, _slicedToArray2["default"])(_yield$con$query5, 1);
          catalogo = _yield$con$query6[0];
          _context3.next = 4;
          return con.query("SELECT codigo, referencia, descripcion FROM invprod_producto_mp WHERE id_inventario = ? AND codigo IN (?)", [idInventario, codigos]);
        case 4:
          _yield$con$query7 = _context3.sent;
          _yield$con$query8 = (0, _slicedToArray2["default"])(_yield$con$query7, 1);
          escritos = _yield$con$query8[0];
          _context3.next = 5;
          return con.query("SELECT l.codigo, l.id_zona, l.sku, l.referencia, l.descripcion, l.talla, SUM(l.cantidad) AS cantidad\n     FROM invprod_lectura l JOIN invprod_zona z ON z.id = l.id_zona\n     WHERE z.id_inventario = ? AND l.codigo IN (?)\n     GROUP BY l.codigo, l.id_zona, l.sku, l.referencia, l.descripcion, l.talla\n     ORDER BY MIN(l.id)", [idInventario, codigos]);
        case 5:
          _yield$con$query9 = _context3.sent;
          _yield$con$query0 = (0, _slicedToArray2["default"])(_yield$con$query9, 1);
          registros = _yield$con$query0[0];
          porCodigo = function porCodigo(filas) {
            return new Map(filas.map(function (f) {
              return [f.codigo, f];
            }));
          };
          um = porCodigo(corregidas), cat = porCodigo(catalogo), manual = porCodigo(escritos);
          previos = new Map();
          _iterator = _createForOfIteratorHelper(registros);
          try {
            for (_iterator.s(); !(_step = _iterator.n()).done;) {
              r = _step.value;
              previos.set(r.codigo, [].concat((0, _toConsumableArray2["default"])(previos.get(r.codigo) || []), [r]));
            }
          } catch (err) {
            _iterator.e(err);
          } finally {
            _iterator.f();
          }
          _iterator2 = _createForOfIteratorHelper(codigos);
          _context3.prev = 6;
          _loop = /*#__PURE__*/_regenerator["default"].mark(function _loop() {
            var _find, _um$get, _antes$find2;
            var codigo, c, antes, unidades, _iterator3, _step3, _r, usada, oficial, dato;
            return _regenerator["default"].wrap(function (_context2) {
              while (1) switch (_context2.prev = _context2.next) {
                case 0:
                  codigo = _step2.value;
                  c = cat.get(codigo);
                  antes = previos.get(codigo) || []; // Una unidad cuenta si todavía tiene cantidad: lo eliminado no la deja fija.
                  unidades = new Map();
                  _iterator3 = _createForOfIteratorHelper(antes);
                  try {
                    for (_iterator3.s(); !(_step3 = _iterator3.n()).done;) {
                      _r = _step3.value;
                      if (real(_r.sku)) unidades.set(_r.sku, (unidades.get(_r.sku) || 0) + (0, _reglas.milesimas)(_r.cantidad));
                    }
                  } catch (err) {
                    _iterator3.e(err);
                  } finally {
                    _iterator3.f();
                  }
                  usada = (_find = (0, _toConsumableArray2["default"])(unidades).find(function (_ref) {
                    var _ref2 = (0, _slicedToArray2["default"])(_ref, 2),
                      total = _ref2[1];
                    return total > 0;
                  })) === null || _find === void 0 ? void 0 : _find[0];
                  oficial = function oficial(campo) {
                    var _antes$find;
                    return real((_antes$find = antes.find(function (r) {
                      return real(r[campo]);
                    })) === null || _antes$find === void 0 ? void 0 : _antes$find[campo]) || real(c === null || c === void 0 ? void 0 : c[campo]);
                  };
                  dato = function dato(campo) {
                    var _manual$get;
                    return oficial(campo) || real((_manual$get = manual.get(codigo)) === null || _manual$get === void 0 ? void 0 : _manual$get[campo]) || NA;
                  };
                  info.set(codigo, {
                    sku: ((_um$get = um.get(codigo)) === null || _um$get === void 0 ? void 0 : _um$get.um) || usada || real(c === null || c === void 0 ? void 0 : c.um) || NA,
                    referencia: dato("referencia"),
                    descripcion: dato("descripcion"),
                    talla: real((_antes$find2 = antes.find(function (r) {
                      return r.id_zona === Number(idZona) && real(r.talla);
                    })) === null || _antes$find2 === void 0 ? void 0 : _antes$find2.talla) || real(c === null || c === void 0 ? void 0 : c.talla) || NA,
                    enCatalogo: Boolean(c),
                    editables: Object.keys(MAXIMOS).filter(function (campo) {
                      return !oficial(campo);
                    })
                  });
                case 1:
                case "end":
                  return _context2.stop();
              }
            }, _loop);
          });
          _iterator2.s();
        case 7:
          if ((_step2 = _iterator2.n()).done) {
            _context3.next = 9;
            break;
          }
          return _context3.delegateYield(_loop(), "t0", 8);
        case 8:
          _context3.next = 7;
          break;
        case 9:
          _context3.next = 11;
          break;
        case 10:
          _context3.prev = 10;
          _t = _context3["catch"](6);
          _iterator2.e(_t);
        case 11:
          _context3.prev = 11;
          _iterator2.f();
          return _context3.finish(11);
        case 12:
          return _context3.abrupt("return", info);
        case 13:
        case "end":
          return _context3.stop();
      }
    }, _callee2, null, [[6, 10, 11, 12]]);
  }));
  return _infoMateria.apply(this, arguments);
}
function completar(_x0, _x1, _x10) {
  return _completar.apply(this, arguments);
}
/** Tabla de registros de una pareja. */
function _completar() {
  _completar = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(con, zona, filas) {
    var info;
    return _regenerator["default"].wrap(function (_context4) {
      while (1) switch (_context4.prev = _context4.next) {
        case 0:
          _context4.next = 1;
          return infoMateria(con, zona.id_inventario, zona.id, (0, _toConsumableArray2["default"])(new Set(filas.map(function (f) {
            return f.codigo;
          }))));
        case 1:
          info = _context4.sent;
          return _context4.abrupt("return", filas.map(function (f) {
            var _info$get = info.get(f.codigo),
              enCatalogo = _info$get.enCatalogo,
              producto = (0, _objectWithoutProperties2["default"])(_info$get, _excluded);
            return _objectSpread(_objectSpread(_objectSpread({}, f), producto), {}, {
              cantidad: Number(f.cantidad)
            });
          }));
        case 2:
        case "end":
          return _context4.stop();
      }
    }, _callee3);
  }));
  return _completar.apply(this, arguments);
}
function lecturasMateria(_x11, _x12, _x13, _x14) {
  return _lecturasMateria.apply(this, arguments);
}
/** Igual que filasConteo, pero el producto es solo el código. */
function _lecturasMateria() {
  _lecturasMateria = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con, zona, conteo, idPareja) {
    var _yield$con$query1, _yield$con$query10, filas;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          _context5.next = 1;
          return con.query("SELECT codigo, SUM(cantidad) AS cantidad, MAX(fecha) AS fecha\n     FROM invprod_lectura WHERE id_zona = ? AND conteo = ? AND id_pareja = ?\n     GROUP BY codigo HAVING SUM(cantidad) > 0 ORDER BY MAX(id) DESC", [zona.id, conteo, idPareja]);
        case 1:
          _yield$con$query1 = _context5.sent;
          _yield$con$query10 = (0, _slicedToArray2["default"])(_yield$con$query1, 1);
          filas = _yield$con$query10[0];
          return _context5.abrupt("return", completar(con, zona, filas));
        case 2:
        case "end":
          return _context5.stop();
      }
    }, _callee4);
  }));
  return _lecturasMateria.apply(this, arguments);
}
function filasConteoMateria(_x15, _x16, _x17) {
  return _filasConteoMateria.apply(this, arguments);
}
function _filasConteoMateria() {
  _filasConteoMateria = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(con, zona, conteo) {
    var _yield$con$query11, _yield$con$query12, filas;
    return _regenerator["default"].wrap(function (_context6) {
      while (1) switch (_context6.prev = _context6.next) {
        case 0:
          _context6.next = 1;
          return con.query("SELECT p.nombre AS pareja, z.nombre AS zona, l.conteo, l.codigo,\n            SUM(l.cantidad) AS cantidad, DATE_FORMAT(MAX(l.fecha), '%Y-%m-%d') AS fecha\n     FROM invprod_lectura l\n     JOIN invprod_pareja p ON p.id = l.id_pareja\n     JOIN invprod_zona z ON z.id = l.id_zona\n     WHERE l.id_zona = ? AND l.conteo = ?\n     GROUP BY l.id_pareja, p.nombre, z.nombre, l.conteo, l.codigo\n     HAVING SUM(l.cantidad) > 0\n     ORDER BY p.nombre, l.codigo", [zona.id, conteo]);
        case 1:
          _yield$con$query11 = _context6.sent;
          _yield$con$query12 = (0, _slicedToArray2["default"])(_yield$con$query11, 1);
          filas = _yield$con$query12[0];
          _context6.next = 2;
          return completar(con, zona, filas);
        case 2:
          return _context6.abrupt("return", _context6.sent.map(function (_ref3) {
            var editables = _ref3.editables,
              f = (0, _objectWithoutProperties2["default"])(_ref3, _excluded2);
            return f;
          }));
        case 3:
        case "end":
          return _context6.stop();
      }
    }, _callee5);
  }));
  return _filasConteoMateria.apply(this, arguments);
}