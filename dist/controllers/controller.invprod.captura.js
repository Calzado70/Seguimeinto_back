"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.renombrar = exports.listarLecturas = exports.listarInventarios = exports.listar = exports.exportarConteo = exports.editarLectura = exports.crearInventario = exports.crear = exports.borrarLectura = exports.borrar = exports.agregarLectura = exports.MIME_XLSX = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _nodeCrypto = require("node:crypto");
var _mysqlDb = _interopRequireDefault(require("../config/mysql.db.js"));
var _browser = require("../messages/browser.js");
var _auditoria = require("../utils/auditoria.js");
var _comun = require("../invprod/comun.js");
var _reglas = require("../invprod/reglas.js");
var _excel = require("../invprod/excel.js");
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; } /* Gian Carlos ADSO */
// Mismas listas con las que arranca Inventario Inicial. Aquí sí se pueden editar.
var ZONAS = ["Terceros", "Oficina", "Mezanini", "Pecera", "Prendas", "Estanteria_lado_A", "Estanteria_lado_B", "Estanteria_lado_C"];
var PAREJAS = Array.from({
  length: 12
}, function (_, i) {
  return "Pareja ".concat(i + 1);
});
var TABLAS = {
  zonas: "invprod_zona",
  parejas: "invprod_pareja"
};
var UUID = /^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i;
var MIME_XLSX = exports.MIME_XLSX = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
function nombreValido(valor) {
  var nombre = typeof valor === "string" ? valor.trim() : "";
  if (!nombre || nombre.length > 100) {
    throw new _comun.ErrorDatos(400, "El nombre es obligatorio (máximo 100 letras).");
  }
  return nombre;
}
function existeInventario(_x) {
  return _existeInventario.apply(this, arguments);
}
function _existeInventario() {
  _existeInventario = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee12(id) {
    var _yield$poolBetrost$qu11, _yield$poolBetrost$qu12, _yield$poolBetrost$qu13, inv;
    return _regenerator["default"].wrap(function (_context12) {
      while (1) switch (_context12.prev = _context12.next) {
        case 0:
          _context12.next = 1;
          return _mysqlDb["default"].query("SELECT id FROM invprod_inventario WHERE id = ?", [id]);
        case 1:
          _yield$poolBetrost$qu11 = _context12.sent;
          _yield$poolBetrost$qu12 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu11, 1);
          _yield$poolBetrost$qu13 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu12[0], 1);
          inv = _yield$poolBetrost$qu13[0];
          if (inv) {
            _context12.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(404, "El inventario no existe.");
        case 2:
        case "end":
          return _context12.stop();
      }
    }, _callee12);
  }));
  return _existeInventario.apply(this, arguments);
}
var listarInventarios = exports.listarInventarios = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
    var _yield$poolBetrost$qu, _yield$poolBetrost$qu2, filas;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _context.next = 1;
          return _mysqlDb["default"].query("SELECT * FROM invprod_inventario ORDER BY id DESC");
        case 1:
          _yield$poolBetrost$qu = _context.sent;
          _yield$poolBetrost$qu2 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu, 1);
          filas = _yield$poolBetrost$qu2[0];
          (0, _browser.success)(req, res, 200, filas);
        case 2:
        case "end":
          return _context.stop();
      }
    }, _callee);
  }));
  return function (_x2, _x3) {
    return _ref.apply(this, arguments);
  };
}());
var crearInventario = exports.crearInventario = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref2 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(req, res) {
    var nombre, id;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          nombre = nombreValido(req.body.nombre);
          _context3.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(con) {
              var _yield$con$query, _yield$con$query2, r;
              return _regenerator["default"].wrap(function (_context2) {
                while (1) switch (_context2.prev = _context2.next) {
                  case 0:
                    _context2.next = 1;
                    return con.query("INSERT INTO invprod_inventario (nombre, id_usuario) VALUES (?, ?)", [nombre, req.user.id_usuario]);
                  case 1:
                    _yield$con$query = _context2.sent;
                    _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
                    r = _yield$con$query2[0];
                    _context2.next = 2;
                    return con.query("INSERT INTO invprod_zona (id_inventario, nombre) VALUES ?", [ZONAS.map(function (z) {
                      return [r.insertId, z];
                    })]);
                  case 2:
                    _context2.next = 3;
                    return con.query("INSERT INTO invprod_pareja (id_inventario, nombre) VALUES ?", [PAREJAS.map(function (p) {
                      return [r.insertId, p];
                    })]);
                  case 3:
                    _context2.next = 4;
                    return (0, _auditoria.registrarAuditoria)(con, req, {
                      tabla: "invprod_inventario",
                      accion: "CREAR",
                      id_registro: r.insertId,
                      datos_despues: {
                        nombre: nombre
                      }
                    });
                  case 4:
                    return _context2.abrupt("return", r.insertId);
                  case 5:
                  case "end":
                    return _context2.stop();
                }
              }, _callee2);
            }));
            return function (_x6) {
              return _ref3.apply(this, arguments);
            };
          }());
        case 1:
          id = _context3.sent;
          (0, _browser.success)(req, res, 201, {
            id: id,
            nombre: nombre
          });
        case 2:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return function (_x4, _x5) {
    return _ref2.apply(this, arguments);
  };
}());

// Zonas y parejas se administran igual.
var listar = exports.listar = function listar(tipo) {
  return (0, _comun.ruta)(/*#__PURE__*/function () {
    var _ref4 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(req, res) {
      var _yield$poolBetrost$qu3, _yield$poolBetrost$qu4, filas;
      return _regenerator["default"].wrap(function (_context4) {
        while (1) switch (_context4.prev = _context4.next) {
          case 0:
            _context4.next = 1;
            return existeInventario(req.params.id);
          case 1:
            _context4.next = 2;
            return _mysqlDb["default"].query("SELECT * FROM ".concat(TABLAS[tipo], " WHERE id_inventario = ? ORDER BY id"), [req.params.id]);
          case 2:
            _yield$poolBetrost$qu3 = _context4.sent;
            _yield$poolBetrost$qu4 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu3, 1);
            filas = _yield$poolBetrost$qu4[0];
            (0, _browser.success)(req, res, 200, filas);
          case 3:
          case "end":
            return _context4.stop();
        }
      }, _callee4);
    }));
    return function (_x7, _x8) {
      return _ref4.apply(this, arguments);
    };
  }());
};
var crear = exports.crear = function crear(tipo) {
  return (0, _comun.ruta)(/*#__PURE__*/function () {
    var _ref5 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(req, res) {
      var nombre, _yield$poolBetrost$qu5, _yield$poolBetrost$qu6, r;
      return _regenerator["default"].wrap(function (_context5) {
        while (1) switch (_context5.prev = _context5.next) {
          case 0:
            _context5.next = 1;
            return existeInventario(req.params.id);
          case 1:
            nombre = nombreValido(req.body.nombre);
            _context5.next = 2;
            return _mysqlDb["default"].query("INSERT INTO ".concat(TABLAS[tipo], " (id_inventario, nombre) VALUES (?, ?)"), [req.params.id, nombre]);
          case 2:
            _yield$poolBetrost$qu5 = _context5.sent;
            _yield$poolBetrost$qu6 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu5, 1);
            r = _yield$poolBetrost$qu6[0];
            _context5.next = 3;
            return (0, _auditoria.registrarAuditoria)(_mysqlDb["default"], req, {
              tabla: TABLAS[tipo],
              accion: "CREAR",
              id_registro: r.insertId,
              datos_despues: {
                nombre: nombre
              }
            });
          case 3:
            (0, _browser.success)(req, res, 201, {
              id: r.insertId,
              nombre: nombre
            });
          case 4:
          case "end":
            return _context5.stop();
        }
      }, _callee5);
    }));
    return function (_x9, _x0) {
      return _ref5.apply(this, arguments);
    };
  }());
};
var renombrar = exports.renombrar = function renombrar(tipo) {
  return (0, _comun.ruta)(/*#__PURE__*/function () {
    var _ref6 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6(req, res) {
      var nombre, _yield$poolBetrost$qu7, _yield$poolBetrost$qu8, r;
      return _regenerator["default"].wrap(function (_context6) {
        while (1) switch (_context6.prev = _context6.next) {
          case 0:
            nombre = nombreValido(req.body.nombre);
            _context6.next = 1;
            return _mysqlDb["default"].query("UPDATE ".concat(TABLAS[tipo], " SET nombre = ? WHERE id = ? AND id_inventario = ?"), [nombre, req.params.idItem, req.params.id]);
          case 1:
            _yield$poolBetrost$qu7 = _context6.sent;
            _yield$poolBetrost$qu8 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu7, 1);
            r = _yield$poolBetrost$qu8[0];
            if (r.affectedRows) {
              _context6.next = 2;
              break;
            }
            throw new _comun.ErrorDatos(404, "No existe en este inventario.");
          case 2:
            _context6.next = 3;
            return (0, _auditoria.registrarAuditoria)(_mysqlDb["default"], req, {
              tabla: TABLAS[tipo],
              accion: "MODIFICAR",
              id_registro: Number(req.params.idItem),
              datos_despues: {
                nombre: nombre
              }
            });
          case 3:
            (0, _browser.success)(req, res, 200, {
              nombre: nombre
            });
          case 4:
          case "end":
            return _context6.stop();
        }
      }, _callee6);
    }));
    return function (_x1, _x10) {
      return _ref6.apply(this, arguments);
    };
  }());
};

// Las llaves foráneas impiden borrar si hay lecturas o archivos.
var borrar = exports.borrar = function borrar(tipo) {
  return (0, _comun.ruta)(/*#__PURE__*/function () {
    var _ref7 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee7(req, res) {
      var _yield$poolBetrost$qu9, _yield$poolBetrost$qu0, r;
      return _regenerator["default"].wrap(function (_context7) {
        while (1) switch (_context7.prev = _context7.next) {
          case 0:
            _context7.next = 1;
            return _mysqlDb["default"].query("DELETE FROM ".concat(TABLAS[tipo], " WHERE id = ? AND id_inventario = ?"), [req.params.idItem, req.params.id]);
          case 1:
            _yield$poolBetrost$qu9 = _context7.sent;
            _yield$poolBetrost$qu0 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu9, 1);
            r = _yield$poolBetrost$qu0[0];
            if (r.affectedRows) {
              _context7.next = 2;
              break;
            }
            throw new _comun.ErrorDatos(404, "No existe en este inventario.");
          case 2:
            _context7.next = 3;
            return (0, _auditoria.registrarAuditoria)(_mysqlDb["default"], req, {
              tabla: TABLAS[tipo],
              accion: "ELIMINAR",
              id_registro: Number(req.params.idItem)
            });
          case 3:
            (0, _browser.success)(req, res, 200, {});
          case 4:
          case "end":
            return _context7.stop();
        }
      }, _callee7);
    }));
    return function (_x11, _x12) {
      return _ref7.apply(this, arguments);
    };
  }());
};
function conteoValido(valor) {
  var n = Number(valor);
  if (n !== 1 && n !== 2) throw new _comun.ErrorDatos(400, "El conteo debe ser 1 o 2.");
  return n;
}
var listarLecturas = exports.listarLecturas = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref8 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee8(req, res) {
    var conteo, _yield$poolBetrost$qu1, _yield$poolBetrost$qu10, filas;
    return _regenerator["default"].wrap(function (_context8) {
      while (1) switch (_context8.prev = _context8.next) {
        case 0:
          conteo = conteoValido(req.query.conteo);
          _context8.next = 1;
          return _mysqlDb["default"].query("SELECT codigo, MAX(sku) AS sku, MAX(referencia) AS referencia, MAX(talla) AS talla,\n            SUM(cantidad) AS cantidad, MAX(fecha) AS fecha\n     FROM invprod_lectura WHERE id_zona = ? AND conteo = ? AND id_pareja = ?\n     GROUP BY codigo HAVING SUM(cantidad) > 0 ORDER BY MAX(id) DESC", [req.params.id, conteo, Number(req.query.id_pareja) || 0]);
        case 1:
          _yield$poolBetrost$qu1 = _context8.sent;
          _yield$poolBetrost$qu10 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu1, 1);
          filas = _yield$poolBetrost$qu10[0];
          (0, _browser.success)(req, res, 200, filas);
        case 2:
        case "end":
          return _context8.stop();
      }
    }, _callee8);
  }));
  return function (_x13, _x14) {
    return _ref8.apply(this, arguments);
  };
}());
function datosProducto(_x15, _x16) {
  return _datosProducto.apply(this, arguments);
}
/** `calcular(actual)` devuelve cuánto sumar a la cantidad que ya hay. */
function _datosProducto() {
  _datosProducto = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee13(con, codigo) {
    var _yield$con$query3, _yield$con$query4, _yield$con$query4$, cat, _ref12, _ref13, _ref13$, extra, encontrado, sku, talla, advertencias, _t0;
    return _regenerator["default"].wrap(function (_context13) {
      while (1) switch (_context13.prev = _context13.next) {
        case 0:
          _context13.next = 1;
          return con.query("SELECT sku, referencia FROM catalogo_productos WHERE codigo_barras = ? AND estado = 'ACTIVO' LIMIT 1", [codigo]);
        case 1:
          _yield$con$query3 = _context13.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          _yield$con$query4$ = (0, _slicedToArray2["default"])(_yield$con$query4[0], 1);
          cat = _yield$con$query4$[0];
          if (!cat) {
            _context13.next = 2;
            break;
          }
          _t0 = [[null]];
          _context13.next = 4;
          break;
        case 2:
          _context13.next = 3;
          return con.query("SELECT sku FROM sku_productos WHERE codigo = ? LIMIT 1", [codigo]);
        case 3:
          _t0 = _context13.sent;
        case 4:
          _ref12 = _t0;
          _ref13 = (0, _slicedToArray2["default"])(_ref12, 1);
          _ref13$ = (0, _slicedToArray2["default"])(_ref13[0], 1);
          extra = _ref13$[0];
          // El catálogo tiene valores con espacios al final.
          encontrado = String((cat === null || cat === void 0 ? void 0 : cat.sku) || (extra === null || extra === void 0 ? void 0 : extra.sku) || "").trim();
          sku = encontrado && encontrado !== "NA" ? encontrado : "N/A";
          talla = codigo.slice(-2);
          advertencias = [];
          if (sku === "N/A") advertencias.push("El código no tiene SKU registrado.");
          if (!/^\d{2}$/.test(talla)) advertencias.push("La talla \"".concat(talla, "\" no es un n\xFAmero."));
          return _context13.abrupt("return", {
            sku: sku,
            referencia: String((cat === null || cat === void 0 ? void 0 : cat.referencia) || "").trim() || "N/A",
            talla: talla,
            advertencias: advertencias
          });
        case 5:
        case "end":
          return _context13.stop();
      }
    }, _callee13);
  }));
  return _datosProducto.apply(this, arguments);
}
function guardarLectura(_x17, _x18, _x19) {
  return _guardarLectura.apply(this, arguments);
}
function _guardarLectura() {
  _guardarLectura = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee15(req, calcular, accion) {
    var _req$body, uuid, id_pareja, conteo, codigo;
    return _regenerator["default"].wrap(function (_context15) {
      while (1) switch (_context15.prev = _context15.next) {
        case 0:
          _req$body = req.body, uuid = _req$body.uuid, id_pareja = _req$body.id_pareja;
          conteo = conteoValido(req.body.conteo);
          codigo = (0, _reglas.normalizarCodigo)(req.body.codigo);
          if (UUID.test(uuid || "")) {
            _context15.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Falta el identificador de la lectura.");
        case 1:
          if (!(codigo.length < 3 || codigo.length > 50)) {
            _context15.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(400, "El código no es válido.");
        case 2:
          return _context15.abrupt("return", (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref14 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee14(con) {
              var zona, producto, _yield$con$query5, _yield$con$query6, _yield$con$query6$, previa, _yield$con$query7, _yield$con$query8, _yield$con$query8$, pareja, clave, _yield$con$query9, _yield$con$query0, _yield$con$query0$, total, cambio, _req$user$id_usuario2, _req$user2, _yield$con$query1, _yield$con$query10, _yield$con$query10$, anterior;
              return _regenerator["default"].wrap(function (_context14) {
                while (1) switch (_context14.prev = _context14.next) {
                  case 0:
                    _context14.next = 1;
                    return (0, _comun.zonaBloqueada)(con, req.params.id);
                  case 1:
                    zona = _context14.sent;
                    _context14.next = 2;
                    return datosProducto(con, codigo);
                  case 2:
                    producto = _context14.sent;
                    _context14.next = 3;
                    return con.query("SELECT sku, referencia, talla FROM invprod_lectura WHERE uuid = ?", [uuid]);
                  case 3:
                    _yield$con$query5 = _context14.sent;
                    _yield$con$query6 = (0, _slicedToArray2["default"])(_yield$con$query5, 1);
                    _yield$con$query6$ = (0, _slicedToArray2["default"])(_yield$con$query6[0], 1);
                    previa = _yield$con$query6$[0];
                    if (!previa) {
                      _context14.next = 4;
                      break;
                    }
                    return _context14.abrupt("return", _objectSpread(_objectSpread({
                      codigo: codigo
                    }, producto), previa));
                  case 4:
                    if (!(zona.estado !== _reglas.ESTADOS.CONTEOS && zona.estado !== _reglas.ESTADOS.VALIDACION)) {
                      _context14.next = 5;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona ya fue comparada. No admite más lecturas.");
                  case 5:
                    _context14.next = 6;
                    return con.query("SELECT id FROM invprod_pareja WHERE id = ? AND id_inventario = ?", [id_pareja, zona.id_inventario]);
                  case 6:
                    _yield$con$query7 = _context14.sent;
                    _yield$con$query8 = (0, _slicedToArray2["default"])(_yield$con$query7, 1);
                    _yield$con$query8$ = (0, _slicedToArray2["default"])(_yield$con$query8[0], 1);
                    pareja = _yield$con$query8$[0];
                    if (pareja) {
                      _context14.next = 7;
                      break;
                    }
                    throw new _comun.ErrorDatos(404, "La pareja no pertenece a este inventario.");
                  case 7:
                    clave = [zona.id, conteo, pareja.id, codigo];
                    _context14.next = 8;
                    return con.query("SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura\n       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ?", clave);
                  case 8:
                    _yield$con$query9 = _context14.sent;
                    _yield$con$query0 = (0, _slicedToArray2["default"])(_yield$con$query9, 1);
                    _yield$con$query0$ = (0, _slicedToArray2["default"])(_yield$con$query0[0], 1);
                    total = _yield$con$query0$[0].total;
                    cambio = calcular(Number(total));
                    if (!(cambio !== 0)) {
                      _context14.next = 11;
                      break;
                    }
                    _context14.next = 9;
                    return con.query("SELECT sku, referencia, talla FROM invprod_lectura\n         WHERE id_zona = ? AND codigo = ? ORDER BY id LIMIT 1", [zona.id, codigo]);
                  case 9:
                    _yield$con$query1 = _context14.sent;
                    _yield$con$query10 = (0, _slicedToArray2["default"])(_yield$con$query1, 1);
                    _yield$con$query10$ = (0, _slicedToArray2["default"])(_yield$con$query10[0], 1);
                    anterior = _yield$con$query10$[0];
                    Object.assign(producto, anterior || {});
                    _context14.next = 10;
                    return con.query("INSERT INTO invprod_lectura\n           (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad, id_usuario)\n         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)", [uuid].concat(clave, [producto.sku, producto.referencia, producto.talla, cambio, (_req$user$id_usuario2 = (_req$user2 = req.user) === null || _req$user2 === void 0 ? void 0 : _req$user2.id_usuario) !== null && _req$user$id_usuario2 !== void 0 ? _req$user$id_usuario2 : null]));
                  case 10:
                    if (!accion) {
                      _context14.next = 11;
                      break;
                    }
                    _context14.next = 11;
                    return (0, _auditoria.registrarAuditoria)(con, req, {
                      tabla: "invprod_lectura",
                      accion: accion,
                      id_registro: zona.id,
                      datos_antes: {
                        codigo: codigo,
                        conteo: conteo,
                        id_pareja: id_pareja,
                        cantidad: Number(total)
                      },
                      datos_despues: {
                        cantidad: ((0, _reglas.decimas)(total) + (0, _reglas.decimas)(cambio)) / 10
                      }
                    });
                  case 11:
                    return _context14.abrupt("return", _objectSpread({
                      codigo: codigo
                    }, producto));
                  case 12:
                  case "end":
                    return _context14.stop();
                }
              }, _callee14);
            }));
            return function (_x29) {
              return _ref14.apply(this, arguments);
            };
          }()));
        case 3:
        case "end":
          return _context15.stop();
      }
    }, _callee15);
  }));
  return _guardarLectura.apply(this, arguments);
}
function cantidadPositiva(valor) {
  var n;
  try {
    n = (0, _reglas.normalizarCantidad)(valor);
  } catch (e) {
    throw new _comun.ErrorDatos(400, e.message);
  }
  if (!n) throw new _comun.ErrorDatos(400, "La cantidad debe ser mayor a 0.");
  return n;
}
var agregarLectura = exports.agregarLectura = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref9 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee9(req, res) {
    var cantidad, _t, _t2, _t3;
    return _regenerator["default"].wrap(function (_context9) {
      while (1) switch (_context9.prev = _context9.next) {
        case 0:
          cantidad = cantidadPositiva(req.body.cantidad);
          _t = _browser.success;
          _t2 = req;
          _t3 = res;
          _context9.next = 1;
          return guardarLectura(req, function () {
            return cantidad;
          }, null);
        case 1:
          _t(_t2, _t3, 200, _context9.sent);
        case 2:
        case "end":
          return _context9.stop();
      }
    }, _callee9);
  }));
  return function (_x20, _x21) {
    return _ref9.apply(this, arguments);
  };
}());
var editarLectura = exports.editarLectura = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref0 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee0(req, res) {
    var meta, _t4, _t5, _t6;
    return _regenerator["default"].wrap(function (_context0) {
      while (1) switch (_context0.prev = _context0.next) {
        case 0:
          meta = cantidadPositiva(req.body.cantidad_total);
          _t4 = _browser.success;
          _t5 = req;
          _t6 = res;
          _context0.next = 1;
          return guardarLectura(req, function (actual) {
            return ((0, _reglas.decimas)(meta) - (0, _reglas.decimas)(actual)) / 10;
          }, "MODIFICAR");
        case 1:
          _t4(_t5, _t6, 200, _context0.sent);
        case 2:
        case "end":
          return _context0.stop();
      }
    }, _callee0);
  }));
  return function (_x22, _x23) {
    return _ref0.apply(this, arguments);
  };
}());
var borrarLectura = exports.borrarLectura = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref1 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee1(req, res) {
    var _t7, _t8, _t9;
    return _regenerator["default"].wrap(function (_context1) {
      while (1) switch (_context1.prev = _context1.next) {
        case 0:
          _t7 = _browser.success;
          _t8 = req;
          _t9 = res;
          _context1.next = 1;
          return guardarLectura(req, function (actual) {
            return -actual;
          }, "ELIMINAR");
        case 1:
          _t7(_t8, _t9, 200, _context1.sent);
        case 2:
        case "end":
          return _context1.stop();
      }
    }, _callee1);
  }));
  return function (_x24, _x25) {
    return _ref1.apply(this, arguments);
  };
}());
var exportarConteo = exports.exportarConteo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref10 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee11(req, res) {
    var conteo, buffer;
    return _regenerator["default"].wrap(function (_context11) {
      while (1) switch (_context11.prev = _context11.next) {
        case 0:
          conteo = conteoValido(req.query.conteo);
          _context11.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref11 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee10(con) {
              var _req$user$id_usuario, _req$user;
              var zona, filas, token, archivo;
              return _regenerator["default"].wrap(function (_context10) {
                while (1) switch (_context10.prev = _context10.next) {
                  case 0:
                    _context10.next = 1;
                    return (0, _comun.zonaBloqueada)(con, req.params.id);
                  case 1:
                    zona = _context10.sent;
                    _context10.next = 2;
                    return (0, _comun.filasConteo)(con, zona.id, conteo);
                  case 2:
                    filas = _context10.sent;
                    // Vacío es válido: la pareja contó y no encontró nada.
                    token = (0, _nodeCrypto.randomUUID)();
                    _context10.next = 3;
                    return (0, _excel.crearConteo)({
                      token: token,
                      filas: filas
                    });
                  case 3:
                    archivo = _context10.sent;
                    _context10.next = 4;
                    return con.query("INSERT INTO invprod_archivo (token, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)\n       VALUES (?, ?, ?, 0, 'EXPORTADO', ?, ?, ?, ?)", [token, zona.id, "CONTEO_".concat(conteo), (0, _nodeCrypto.createHash)("sha256").update(archivo).digest("hex"), "Conteo_".concat(conteo, ".xlsx"), JSON.stringify(filas), (_req$user$id_usuario = (_req$user = req.user) === null || _req$user === void 0 ? void 0 : _req$user.id_usuario) !== null && _req$user$id_usuario !== void 0 ? _req$user$id_usuario : null]);
                  case 4:
                    return _context10.abrupt("return", archivo);
                  case 5:
                  case "end":
                    return _context10.stop();
                }
              }, _callee10);
            }));
            return function (_x28) {
              return _ref11.apply(this, arguments);
            };
          }());
        case 1:
          buffer = _context11.sent;
          res.type(MIME_XLSX).send(buffer);
        case 2:
        case "end":
          return _context11.stop();
      }
    }, _callee11);
  }));
  return function (_x26, _x27) {
    return _ref10.apply(this, arguments);
  };
}());