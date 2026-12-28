"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.renombrar = exports.listarLecturas = exports.listarInventarios = exports.listar = exports.exportarConteo = exports.editarLectura = exports.crearInventario = exports.crear = exports.consultarSku = exports.cambiarTalla = exports.cambiarSku = exports.borrarLectura = exports.borrar = exports.agregarLectura = exports.ZONAS_TERMINADAS = exports.MIME_XLSX = exports.MENSAJE_SKU_AJENO = void 0;
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _toConsumableArray2 = _interopRequireDefault(require("@babel/runtime/helpers/toConsumableArray"));
var _objectWithoutProperties2 = _interopRequireDefault(require("@babel/runtime/helpers/objectWithoutProperties"));
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _nodeCrypto = require("node:crypto");
var _mysqlDb = _interopRequireDefault(require("../config/mysql.db.js"));
var _browser = require("../messages/browser.js");
var _auditoria = require("../utils/auditoria.js");
var _comun = require("../invprod/comun.js");
var _reglas = require("../invprod/reglas.js");
var _excel = require("../invprod/excel.js");
var _pendientes = require("../invprod/pendientes.js");
var _materia = require("../invprod/materia.js");
var _excluded = ["ultima"],
  _excluded2 = ["guardada"],
  _excluded3 = ["ultima"],
  _excluded4 = ["advertencias"];
/* Gian Carlos ADSO */
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; }
// Zonas fijas: no se renombran ni se borran. Se reconocen por la columna
// `tipo`, no por el nombre, para que una zona creada con un nombre parecido
// no cambie de comportamiento.
var ZONAS_TERMINADAS = exports.ZONAS_TERMINADAS = ["TERMINADA 1", "TERMINADA 2", "TERMINADA 3", "TERMINADA 4"];
var ZONAS_MATERIA = ["A1", "A2", "A3", "A4"]; // iniciales: el administrador puede cambiarlas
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
  _existeInventario = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee18(id) {
    var _yield$poolBetrost$qu15, _yield$poolBetrost$qu16, _yield$poolBetrost$qu17, inv;
    return _regenerator["default"].wrap(function (_context18) {
      while (1) switch (_context18.prev = _context18.next) {
        case 0:
          _context18.next = 1;
          return _mysqlDb["default"].query("SELECT id FROM invprod_inventario WHERE id = ?", [id]);
        case 1:
          _yield$poolBetrost$qu15 = _context18.sent;
          _yield$poolBetrost$qu16 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu15, 1);
          _yield$poolBetrost$qu17 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu16[0], 1);
          inv = _yield$poolBetrost$qu17[0];
          if (inv) {
            _context18.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(404, "El inventario no existe.");
        case 2:
        case "end":
          return _context18.stop();
      }
    }, _callee18);
  }));
  return _existeInventario.apply(this, arguments);
}
var TIPOS_INVENTARIO = ["PRODUCCION", "MATERIA_PRIMA"];

// ?tipo=PRODUCCION o MATERIA_PRIMA filtra; sin tipo, todos (el validador).
var listarInventarios = exports.listarInventarios = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
    var tipo, _yield$poolBetrost$qu, _yield$poolBetrost$qu2, filas;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          tipo = req.query.tipo;
          if (!(tipo !== undefined && !TIPOS_INVENTARIO.includes(tipo))) {
            _context.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Tipo de inventario no válido.");
        case 1:
          _context.next = 2;
          return _mysqlDb["default"].query("SELECT * FROM invprod_inventario ".concat(tipo ? "WHERE tipo = ?" : "", " ORDER BY id DESC"), tipo ? [tipo] : []);
        case 2:
          _yield$poolBetrost$qu = _context.sent;
          _yield$poolBetrost$qu2 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu, 1);
          filas = _yield$poolBetrost$qu2[0];
          (0, _browser.success)(req, res, 200, filas);
        case 3:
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
    var _req$body$tipo;
    var nombre, tipo, id;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          nombre = nombreValido(req.body.nombre);
          tipo = (_req$body$tipo = req.body.tipo) !== null && _req$body$tipo !== void 0 ? _req$body$tipo : "PRODUCCION";
          if (TIPOS_INVENTARIO.includes(tipo)) {
            _context3.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Tipo de inventario no válido.");
        case 1:
          _context3.next = 2;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(con) {
              var _yield$con$query, _yield$con$query2, r, zonas;
              return _regenerator["default"].wrap(function (_context2) {
                while (1) switch (_context2.prev = _context2.next) {
                  case 0:
                    _context2.next = 1;
                    return con.query("INSERT INTO invprod_inventario (nombre, tipo, id_usuario) VALUES (?, ?, ?)", [nombre, tipo, req.user.id_usuario]);
                  case 1:
                    _yield$con$query = _context2.sent;
                    _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
                    r = _yield$con$query2[0];
                    // Las zonas TERMINADA son de Producción.
                    zonas = tipo === "PRODUCCION" ? ZONAS_TERMINADAS.map(function (z) {
                      return [r.insertId, z, "TERMINADA"];
                    }) : ZONAS_MATERIA.map(function (z) {
                      return [r.insertId, z, "NORMAL"];
                    });
                    _context2.next = 2;
                    return con.query("INSERT INTO invprod_zona (id_inventario, nombre, tipo) VALUES ?", [zonas]);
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
                        nombre: nombre,
                        tipo: tipo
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
        case 2:
          id = _context3.sent;
          (0, _browser.success)(req, res, 201, {
            id: id,
            nombre: nombre,
            tipo: tipo
          });
        case 3:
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
      var orden, _yield$poolBetrost$qu3, _yield$poolBetrost$qu4, filas;
      return _regenerator["default"].wrap(function (_context4) {
        while (1) switch (_context4.prev = _context4.next) {
          case 0:
            _context4.next = 1;
            return existeInventario(req.params.id);
          case 1:
            // Las zonas fijas van primero.
            orden = tipo === "zonas" ? "tipo <> 'TERMINADA', id" : "id";
            _context4.next = 2;
            return _mysqlDb["default"].query("SELECT * FROM ".concat(TABLAS[tipo], " WHERE id_inventario = ? ORDER BY ").concat(orden), [req.params.id]);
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
function noEsFija(_x9, _x0) {
  return _noEsFija.apply(this, arguments);
}
function _noEsFija() {
  _noEsFija = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee19(tipo, req) {
    var _yield$poolBetrost$qu18, _yield$poolBetrost$qu19, _yield$poolBetrost$qu20, zona;
    return _regenerator["default"].wrap(function (_context19) {
      while (1) switch (_context19.prev = _context19.next) {
        case 0:
          if (!(tipo !== "zonas")) {
            _context19.next = 1;
            break;
          }
          return _context19.abrupt("return");
        case 1:
          _context19.next = 2;
          return _mysqlDb["default"].query("SELECT tipo FROM invprod_zona WHERE id = ? AND id_inventario = ?", [req.params.idItem, req.params.id]);
        case 2:
          _yield$poolBetrost$qu18 = _context19.sent;
          _yield$poolBetrost$qu19 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu18, 1);
          _yield$poolBetrost$qu20 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu19[0], 1);
          zona = _yield$poolBetrost$qu20[0];
          if (!((zona === null || zona === void 0 ? void 0 : zona.tipo) === "TERMINADA")) {
            _context19.next = 3;
            break;
          }
          throw new _comun.ErrorDatos(409, "Las zonas TERMINADA son fijas: no se pueden renombrar ni eliminar.");
        case 3:
        case "end":
          return _context19.stop();
      }
    }, _callee19);
  }));
  return _noEsFija.apply(this, arguments);
}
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
    return function (_x1, _x10) {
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
            return noEsFija(tipo, req);
          case 1:
            _context6.next = 2;
            return _mysqlDb["default"].query("UPDATE ".concat(TABLAS[tipo], " SET nombre = ? WHERE id = ? AND id_inventario = ?"), [nombre, req.params.idItem, req.params.id]);
          case 2:
            _yield$poolBetrost$qu7 = _context6.sent;
            _yield$poolBetrost$qu8 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu7, 1);
            r = _yield$poolBetrost$qu8[0];
            if (r.affectedRows) {
              _context6.next = 3;
              break;
            }
            throw new _comun.ErrorDatos(404, "No existe en este inventario.");
          case 3:
            _context6.next = 4;
            return (0, _auditoria.registrarAuditoria)(_mysqlDb["default"], req, {
              tabla: TABLAS[tipo],
              accion: "MODIFICAR",
              id_registro: Number(req.params.idItem),
              datos_despues: {
                nombre: nombre
              }
            });
          case 4:
            (0, _browser.success)(req, res, 200, {
              nombre: nombre
            });
          case 5:
          case "end":
            return _context6.stop();
        }
      }, _callee6);
    }));
    return function (_x11, _x12) {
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
            return noEsFija(tipo, req);
          case 1:
            _context7.next = 2;
            return _mysqlDb["default"].query("DELETE FROM ".concat(TABLAS[tipo], " WHERE id = ? AND id_inventario = ?"), [req.params.idItem, req.params.id]);
          case 2:
            _yield$poolBetrost$qu9 = _context7.sent;
            _yield$poolBetrost$qu0 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu9, 1);
            r = _yield$poolBetrost$qu0[0];
            if (r.affectedRows) {
              _context7.next = 3;
              break;
            }
            throw new _comun.ErrorDatos(404, "No existe en este inventario.");
          case 3:
            _context7.next = 4;
            return (0, _auditoria.registrarAuditoria)(_mysqlDb["default"], req, {
              tabla: TABLAS[tipo],
              accion: "ELIMINAR",
              id_registro: Number(req.params.idItem)
            });
          case 4:
            (0, _browser.success)(req, res, 200, {});
          case 5:
          case "end":
            return _context7.stop();
        }
      }, _callee7);
    }));
    return function (_x13, _x14) {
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
  var _ref8 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee9(req, res) {
    var conteo, _yield$poolBetrost$qu1, _yield$poolBetrost$qu10, _yield$poolBetrost$qu11, _zona, pareja, _yield$poolBetrost$qu12, _yield$poolBetrost$qu13, _yield$poolBetrost$qu14, zona, terminada, filas, _t, _t2, _t3;
    return _regenerator["default"].wrap(function (_context9) {
      while (1) switch (_context9.prev = _context9.next) {
        case 0:
          conteo = conteoValido(req.query.conteo);
          _context9.next = 1;
          return (0, _comun.esMateriaPrima)(_mysqlDb["default"], req.params.id);
        case 1:
          if (!_context9.sent) {
            _context9.next = 4;
            break;
          }
          _context9.next = 2;
          return _mysqlDb["default"].query("SELECT id, id_inventario FROM invprod_zona WHERE id = ?", [req.params.id]);
        case 2:
          _yield$poolBetrost$qu1 = _context9.sent;
          _yield$poolBetrost$qu10 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu1, 1);
          _yield$poolBetrost$qu11 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu10[0], 1);
          _zona = _yield$poolBetrost$qu11[0];
          _t = _browser.success;
          _t2 = req;
          _t3 = res;
          _context9.next = 3;
          return (0, _materia.lecturasMateria)(_mysqlDb["default"], _zona, conteo, Number(req.query.id_pareja) || 0);
        case 3:
          return _context9.abrupt("return", _t(_t2, _t3, 200, _context9.sent));
        case 4:
          pareja = Number(req.query.id_pareja) || 0;
          _context9.next = 5;
          return _mysqlDb["default"].query("SELECT tipo FROM invprod_zona WHERE id = ?", [req.params.id]);
        case 5:
          _yield$poolBetrost$qu12 = _context9.sent;
          _yield$poolBetrost$qu13 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu12, 1);
          _yield$poolBetrost$qu14 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu13[0], 1);
          zona = _yield$poolBetrost$qu14[0];
          terminada = (zona === null || zona === void 0 ? void 0 : zona.tipo) === "TERMINADA"; // Las dos consultas ven la misma foto de la base: si alguien asigna un SKU
          // entre una y otra, la lectura no sale repetida ni se pierde.
          _context9.next = 6;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref9 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee8(con) {
              var _yield$con$query3, _yield$con$query4, conSku, sinSku;
              return _regenerator["default"].wrap(function (_context8) {
                while (1) switch (_context8.prev = _context8.next) {
                  case 0:
                    _context8.next = 1;
                    return con.query("SELECT codigo, sku, MAX(referencia) AS referencia, MAX(talla) AS talla,\n              SUM(cantidad) AS cantidad, MAX(fecha) AS fecha, MAX(id) AS ultima\n       FROM invprod_lectura WHERE id_zona = ? AND conteo = ? AND id_pareja = ?".concat(terminada ? " AND sku <> ''" : "", "\n       GROUP BY codigo, sku HAVING SUM(cantidad) > 0 ORDER BY MAX(id) DESC"), [req.params.id, conteo, pareja]);
                  case 1:
                    _yield$con$query3 = _context8.sent;
                    _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
                    conSku = _yield$con$query4[0];
                    if (terminada) {
                      _context8.next = 2;
                      break;
                    }
                    return _context8.abrupt("return", conSku.map(function (_ref0) {
                      var ultima = _ref0.ultima,
                        f = (0, _objectWithoutProperties2["default"])(_ref0, _excluded);
                      return f;
                    }));
                  case 2:
                    _context8.next = 3;
                    return (0, _pendientes.lecturasPendientes)(con, req.params.id, conteo, pareja);
                  case 3:
                    sinSku = _context8.sent;
                    return _context8.abrupt("return", [].concat((0, _toConsumableArray2["default"])(conSku), (0, _toConsumableArray2["default"])(sinSku.map(function (_ref1) {
                      var guardada = _ref1.guardada,
                        f = (0, _objectWithoutProperties2["default"])(_ref1, _excluded2);
                      return _objectSpread(_objectSpread({}, f), {}, {
                        ultima: f.id
                      });
                    }))).sort(function (a, b) {
                      return b.ultima - a.ultima;
                    }).map(function (_ref10) {
                      var ultima = _ref10.ultima,
                        f = (0, _objectWithoutProperties2["default"])(_ref10, _excluded3);
                      return f;
                    }));
                  case 4:
                  case "end":
                    return _context8.stop();
                }
              }, _callee8);
            }));
            return function (_x17) {
              return _ref9.apply(this, arguments);
            };
          }());
        case 6:
          filas = _context9.sent;
          (0, _browser.success)(req, res, 200, filas);
        case 7:
        case "end":
          return _context9.stop();
      }
    }, _callee9);
  }));
  return function (_x15, _x16) {
    return _ref8.apply(this, arguments);
  };
}());
function skuValido(valor) {
  var sku = String(valor !== null && valor !== void 0 ? valor : "").trim().toUpperCase();
  if (!sku) throw new _comun.ErrorDatos(400, "Escribe el SKU.");
  if (sku.length > 100 || !/^[A-Z0-9._\/-]+$/.test(sku)) throw new _comun.ErrorDatos(400, "El SKU no es válido.");
  return sku;
}

/** Referencias del catálogo para un SKU. El catálogo tiene espacios al final. */
function buscarEnCatalogo(_x18, _x19) {
  return _buscarEnCatalogo.apply(this, arguments);
}
function _buscarEnCatalogo() {
  _buscarEnCatalogo = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee20(con, sku) {
    var _yield$con$query15, _yield$con$query16, filas;
    return _regenerator["default"].wrap(function (_context20) {
      while (1) switch (_context20.prev = _context20.next) {
        case 0:
          _context20.next = 1;
          return con.query("SELECT DISTINCT TRIM(sku) AS sku, TRIM(referencia) AS referencia FROM catalogo_productos\n     WHERE TRIM(sku) = ? AND estado = 'ACTIVO' AND TRIM(referencia) <> ''\n     ORDER BY referencia", [sku]);
        case 1:
          _yield$con$query15 = _context20.sent;
          _yield$con$query16 = (0, _slicedToArray2["default"])(_yield$con$query15, 1);
          filas = _yield$con$query16[0];
          if (filas.length) {
            _context20.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(404, "No se encontr\xF3 el producto con SKU ".concat(sku, "."));
        case 2:
          return _context20.abrupt("return", {
            sku: filas[0].sku,
            referencias: filas.map(function (f) {
              return f.referencia;
            })
          });
        case 3:
        case "end":
          return _context20.stop();
      }
    }, _callee20);
  }));
  return _buscarEnCatalogo.apply(this, arguments);
}
var MENSAJE_SKU_AJENO = exports.MENSAJE_SKU_AJENO = "El SKU ingresado no está asociado al código de barras escaneado. Verifica el SKU e intenta nuevamente.";

/**
 * SKU del catálogo asociados a un código de barras, sin importar la talla.
 * Código base = el código sin los dos últimos dígitos (la talla). Un SKU está
 * asociado si su referencia empieza por el código base (CI0720010 → 701 con
 * CI0720010069P), o si el catálogo o sku_productos lo tienen con ese código
 * base en otra talla. Devuelve Map(SKU en mayúsculas → Set de referencias).
 */
function skusDelCodigo(_x20, _x21) {
  return _skusDelCodigo.apply(this, arguments);
}
/**
 * Referencias que se pueden usar con ese SKU en ese código. Lanza si el SKU
 * no está asociado al código escaneado.
 */
function _skusDelCodigo() {
  _skusDelCodigo = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee21(con, codigo) {
    var base, mapa, agregar, _yield$con$query17, _yield$con$query18, catalogo, _yield$con$query19, _yield$con$query20, extra;
    return _regenerator["default"].wrap(function (_context21) {
      while (1) switch (_context21.prev = _context21.next) {
        case 0:
          base = codigo.slice(0, -2);
          mapa = new Map();
          agregar = function agregar(sku, referencia) {
            var clave = String(sku !== null && sku !== void 0 ? sku : "").trim().toUpperCase();
            if (!clave || clave === "NA" || clave === "N/A") return;
            if (!mapa.has(clave)) mapa.set(clave, new Set());
            if (referencia) mapa.get(clave).add(String(referencia).trim().toUpperCase());
          }; // `base` solo tiene letras y números: no trae comodines de LIKE.
          _context21.next = 1;
          return con.query("SELECT DISTINCT TRIM(sku) AS sku, TRIM(referencia) AS referencia FROM catalogo_productos\n     WHERE estado = 'ACTIVO' AND (TRIM(referencia) LIKE CONCAT(?, '%') OR TRIM(codigo_barras) LIKE CONCAT(?, '__'))", [base, base]);
        case 1:
          _yield$con$query17 = _context21.sent;
          _yield$con$query18 = (0, _slicedToArray2["default"])(_yield$con$query17, 1);
          catalogo = _yield$con$query18[0];
          catalogo.forEach(function (f) {
            return agregar(f.sku, f.referencia);
          });
          _context21.next = 2;
          return con.query("SELECT DISTINCT TRIM(sku) AS sku FROM sku_productos WHERE codigo LIKE CONCAT(?, '__')", [base]);
        case 2:
          _yield$con$query19 = _context21.sent;
          _yield$con$query20 = (0, _slicedToArray2["default"])(_yield$con$query19, 1);
          extra = _yield$con$query20[0];
          extra.forEach(function (f) {
            return agregar(f.sku);
          });
          return _context21.abrupt("return", mapa);
        case 3:
        case "end":
          return _context21.stop();
      }
    }, _callee21);
  }));
  return _skusDelCodigo.apply(this, arguments);
}
function referenciasPermitidas(_x22, _x23, _x24) {
  return _referenciasPermitidas.apply(this, arguments);
} // Con ?codigo= se valida que el SKU sea de ese producto y se filtran las referencias.
function _referenciasPermitidas() {
  _referenciasPermitidas = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee22(con, codigo, cat) {
    var asociados, propias, filtradas;
    return _regenerator["default"].wrap(function (_context22) {
      while (1) switch (_context22.prev = _context22.next) {
        case 0:
          _context22.next = 1;
          return skusDelCodigo(con, codigo);
        case 1:
          asociados = _context22.sent;
          if (asociados.size) {
            _context22.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(400, "El c\xF3digo ".concat(codigo, " no tiene SKU asociados en el cat\xE1logo. No se puede validar el SKU."));
        case 2:
          propias = asociados.get(cat.sku.toUpperCase());
          if (propias) {
            _context22.next = 3;
            break;
          }
          throw new _comun.ErrorDatos(400, MENSAJE_SKU_AJENO);
        case 3:
          // Si el SKU tiene varias referencias, se dejan las de este producto.
          filtradas = cat.referencias.filter(function (r) {
            return propias.has(r.toUpperCase());
          });
          return _context22.abrupt("return", filtradas.length ? filtradas : cat.referencias);
        case 4:
        case "end":
          return _context22.stop();
      }
    }, _callee22);
  }));
  return _referenciasPermitidas.apply(this, arguments);
}
var consultarSku = exports.consultarSku = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref11 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee0(req, res) {
    var cat, codigo;
    return _regenerator["default"].wrap(function (_context0) {
      while (1) switch (_context0.prev = _context0.next) {
        case 0:
          _context0.next = 1;
          return buscarEnCatalogo(_mysqlDb["default"], skuValido(req.params.sku));
        case 1:
          cat = _context0.sent;
          codigo = (0, _reglas.normalizarCodigo)(req.query.codigo);
          if (!codigo) {
            _context0.next = 3;
            break;
          }
          _context0.next = 2;
          return referenciasPermitidas(_mysqlDb["default"], codigo, cat);
        case 2:
          cat.referencias = _context0.sent;
        case 3:
          (0, _browser.success)(req, res, 200, cat);
        case 4:
        case "end":
          return _context0.stop();
      }
    }, _callee0);
  }));
  return function (_x25, _x26) {
    return _ref11.apply(this, arguments);
  };
}());

/** Zona TERMINADA: el SKU se digita y la referencia sale del catálogo. */
function productoPorSku(_x27, _x28, _x29, _x30) {
  return _productoPorSku.apply(this, arguments);
}
function _productoPorSku() {
  _productoPorSku = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee23(con, codigo, sku, referenciaElegida) {
    var cat, referencias, referencia, elegida;
    return _regenerator["default"].wrap(function (_context23) {
      while (1) switch (_context23.prev = _context23.next) {
        case 0:
          _context23.next = 1;
          return buscarEnCatalogo(con, sku);
        case 1:
          cat = _context23.sent;
          _context23.next = 2;
          return referenciasPermitidas(con, codigo, cat);
        case 2:
          referencias = _context23.sent;
          referencia = referencias.length === 1 ? referencias[0] : null;
          if (!(referenciaElegida !== undefined && referenciaElegida !== null && referenciaElegida !== "")) {
            _context23.next = 3;
            break;
          }
          elegida = String(referenciaElegida).trim();
          referencia = referencias.find(function (r) {
            return r.toUpperCase() === elegida.toUpperCase();
          });
          if (referencia) {
            _context23.next = 3;
            break;
          }
          throw new _comun.ErrorDatos(400, "La referencia ".concat(elegida, " no pertenece al SKU ").concat(cat.sku, "."));
        case 3:
          if (referencia) {
            _context23.next = 4;
            break;
          }
          throw new _comun.ErrorDatos(400, "El SKU ".concat(cat.sku, " tiene varias referencias: escoge una."));
        case 4:
          return _context23.abrupt("return", {
            sku: cat.sku,
            referencia: referencia,
            talla: codigo.slice(-2),
            advertencias: []
          });
        case 5:
        case "end":
          return _context23.stop();
      }
    }, _callee23);
  }));
  return _productoPorSku.apply(this, arguments);
}
function datosProducto(_x31, _x32) {
  return _datosProducto.apply(this, arguments);
}
/**
 * `calcular(actual)` devuelve cuánto sumar a la cantidad que ya hay.
 * Materia Prima (`mp`): el producto es el código; referencia, descripción, talla
 * y UM salen del catálogo (o N/A) y no hay regla de talla de 33 a 48.
 */
function _datosProducto() {
  _datosProducto = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee24(con, codigo) {
    var _yield$con$query21, _yield$con$query22, _yield$con$query22$, cat, _ref21, _ref22, _ref22$, extra, encontrado, sku, talla, advertencias, _t15;
    return _regenerator["default"].wrap(function (_context24) {
      while (1) switch (_context24.prev = _context24.next) {
        case 0:
          _context24.next = 1;
          return con.query("SELECT sku, referencia FROM catalogo_productos WHERE codigo_barras = ? AND estado = 'ACTIVO' LIMIT 1", [codigo]);
        case 1:
          _yield$con$query21 = _context24.sent;
          _yield$con$query22 = (0, _slicedToArray2["default"])(_yield$con$query21, 1);
          _yield$con$query22$ = (0, _slicedToArray2["default"])(_yield$con$query22[0], 1);
          cat = _yield$con$query22$[0];
          if (!cat) {
            _context24.next = 2;
            break;
          }
          _t15 = [[null]];
          _context24.next = 4;
          break;
        case 2:
          _context24.next = 3;
          return con.query("SELECT sku FROM sku_productos WHERE codigo = ? LIMIT 1", [codigo]);
        case 3:
          _t15 = _context24.sent;
        case 4:
          _ref21 = _t15;
          _ref22 = (0, _slicedToArray2["default"])(_ref21, 1);
          _ref22$ = (0, _slicedToArray2["default"])(_ref22[0], 1);
          extra = _ref22$[0];
          // El catálogo tiene valores con espacios al final.
          encontrado = String((cat === null || cat === void 0 ? void 0 : cat.sku) || (extra === null || extra === void 0 ? void 0 : extra.sku) || "").trim();
          sku = encontrado && encontrado !== "NA" ? encontrado : "N/A";
          talla = codigo.slice(-2);
          advertencias = [];
          if (sku === "N/A") advertencias.push("El código no tiene SKU registrado.");
          return _context24.abrupt("return", {
            sku: sku,
            referencia: String((cat === null || cat === void 0 ? void 0 : cat.referencia) || "").trim() || "N/A",
            talla: talla,
            advertencias: advertencias
          });
        case 5:
        case "end":
          return _context24.stop();
      }
    }, _callee24);
  }));
  return _datosProducto.apply(this, arguments);
}
function guardarLectura(_x33, _x34, _x35) {
  return _guardarLectura.apply(this, arguments);
}
function _guardarLectura() {
  _guardarLectura = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee27(req, calcular, accion) {
    var mp,
      _req$body2,
      uuid,
      id_pareja,
      conteo,
      codigo,
      _args27 = arguments;
    return _regenerator["default"].wrap(function (_context27) {
      while (1) switch (_context27.prev = _context27.next) {
        case 0:
          mp = _args27.length > 3 && _args27[3] !== undefined ? _args27[3] : false;
          _req$body2 = req.body, uuid = _req$body2.uuid, id_pareja = _req$body2.id_pareja;
          conteo = conteoValido(req.body.conteo);
          codigo = (0, _reglas.normalizarCodigo)(req.body.codigo);
          if (UUID.test(uuid || "")) {
            _context27.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Falta el identificador de la lectura.");
        case 1:
          if (!(codigo.length < 3 || codigo.length > 50)) {
            _context27.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(400, "El código no es válido.");
        case 2:
          return _context27.abrupt("return", (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref23 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee26(con) {
              var _req$body$sku2;
              var zona, terminada, minima, _yield$con$query23, _yield$con$query24, _yield$con$query24$, previa, _yield$con$query25, _yield$con$query26, _yield$con$query26$, pareja, sku, contexto, _yield$buscarPendient, pendiente, asignada, filtro, clave, _yield$con$query27, _yield$con$query28, _yield$con$query28$, total, _yield$con$query29, _yield$con$query30, _yield$con$query30$, anterior, producto, leer, escrito, incompleto, _req$body$referencia2, elegida, cambio, _req$user$id_usuario3, _req$user3, guardado;
              return _regenerator["default"].wrap(function (_context26) {
                while (1) switch (_context26.prev = _context26.next) {
                  case 0:
                    _context26.next = 1;
                    return (0, _comun.zonaAbierta)(con, req.params.id);
                  case 1:
                    zona = _context26.sent;
                    terminada = zona.tipo === "TERMINADA"; // Solo al registrar: editar o borrar un registro que ya existe sigue permitido.
                    minima = (0, _reglas.tallaMinima)(zona);
                    if (!(!mp && !accion && !(0, _reglas.tallaValida)(codigo, minima))) {
                      _context26.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(400, (0, _reglas.mensajeTalla)(minima));
                  case 2:
                    _context26.next = 3;
                    return con.query("SELECT sku, referencia, talla FROM invprod_lectura WHERE uuid = ?", [uuid]);
                  case 3:
                    _yield$con$query23 = _context26.sent;
                    _yield$con$query24 = (0, _slicedToArray2["default"])(_yield$con$query23, 1);
                    _yield$con$query24$ = (0, _slicedToArray2["default"])(_yield$con$query24[0], 1);
                    previa = _yield$con$query24$[0];
                    if (!previa) {
                      _context26.next = 4;
                      break;
                    }
                    return _context26.abrupt("return", _objectSpread({
                      codigo: codigo,
                      advertencias: []
                    }, previa));
                  case 4:
                    if (!(zona.estado !== _reglas.ESTADOS.CONTEOS && zona.estado !== _reglas.ESTADOS.VALIDACION)) {
                      _context26.next = 5;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona ya fue comparada. No admite más lecturas.");
                  case 5:
                    _context26.next = 6;
                    return con.query("SELECT id FROM invprod_pareja WHERE id = ? AND id_inventario = ?", [id_pareja, zona.id_inventario]);
                  case 6:
                    _yield$con$query25 = _context26.sent;
                    _yield$con$query26 = (0, _slicedToArray2["default"])(_yield$con$query25, 1);
                    _yield$con$query26$ = (0, _slicedToArray2["default"])(_yield$con$query26[0], 1);
                    pareja = _yield$con$query26$[0];
                    if (pareja) {
                      _context26.next = 7;
                      break;
                    }
                    throw new _comun.ErrorDatos(404, "La pareja no pertenece a este inventario.");
                  case 7:
                    // Zona normal: el producto es el código. Zona TERMINADA: código + SKU digitado.
                    // Sin SKU, cada escaneo es una fila nueva pendiente ("").
                    sku = null;
                    if (terminada) sku = String((_req$body$sku2 = req.body.sku) !== null && _req$body$sku2 !== void 0 ? _req$body$sku2 : "").trim() ? skuValido(req.body.sku) : "";
                    if (!(sku === "" && accion)) {
                      _context26.next = 11;
                      break;
                    }
                    // Editar o borrar una fila pendiente: solo esa lectura.
                    contexto = {
                      zona: zona,
                      conteo: conteo,
                      pareja: pareja
                    };
                    _context26.next = 8;
                    return (0, _pendientes.buscarPendiente)(con, _objectSpread(_objectSpread({}, contexto), {}, {
                      id: req.body.id_lectura,
                      codigo: codigo
                    }));
                  case 8:
                    _yield$buscarPendient = _context26.sent;
                    pendiente = _yield$buscarPendient.pendiente;
                    asignada = _yield$buscarPendient.asignada;
                    if (!asignada) {
                      _context26.next = 9;
                      break;
                    }
                    throw (0, _pendientes.yaAsignada)(asignada.sku);
                  case 9:
                    _context26.next = 10;
                    return (0, _pendientes.cantidadPendiente)(con, req, pendiente, contexto, (0, _reglas.sumar)(pendiente.cantidad, calcular(pendiente.cantidad)));
                  case 10:
                    return _context26.abrupt("return", {
                      codigo: codigo,
                      sku: "",
                      referencia: "",
                      talla: pendiente.talla,
                      advertencias: []
                    });
                  case 11:
                    filtro = terminada ? " AND sku = ?" : "";
                    clave = [zona.id, conteo, pareja.id, codigo].concat((0, _toConsumableArray2["default"])(terminada ? [sku] : []));
                    _context26.next = 12;
                    return con.query("SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura\n       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ?".concat(filtro), clave);
                  case 12:
                    _yield$con$query27 = _context26.sent;
                    _yield$con$query28 = (0, _slicedToArray2["default"])(_yield$con$query27, 1);
                    _yield$con$query28$ = (0, _slicedToArray2["default"])(_yield$con$query28[0], 1);
                    total = _yield$con$query28$[0].total;
                    _context26.next = 13;
                    return con.query("SELECT sku, referencia, talla FROM invprod_lectura\n       WHERE id_zona = ? AND codigo = ?".concat(filtro, " ORDER BY conteo = ? DESC, id LIMIT 1"), [zona.id, codigo].concat((0, _toConsumableArray2["default"])(terminada ? [sku] : []), [conteo]));
                  case 13:
                    _yield$con$query29 = _context26.sent;
                    _yield$con$query30 = (0, _slicedToArray2["default"])(_yield$con$query29, 1);
                    _yield$con$query30$ = (0, _slicedToArray2["default"])(_yield$con$query30[0], 1);
                    anterior = _yield$con$query30$[0];
                    if (!mp) {
                      _context26.next = 18;
                      break;
                    }
                    leer = /*#__PURE__*/function () {
                      var _ref24 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee25() {
                        return _regenerator["default"].wrap(function (_context25) {
                          while (1) switch (_context25.prev = _context25.next) {
                            case 0:
                              _context25.next = 1;
                              return (0, _materia.infoMateria)(con, zona.id_inventario, zona.id, [codigo]);
                            case 1:
                              return _context25.abrupt("return", _context25.sent.get(codigo));
                            case 2:
                            case "end":
                              return _context25.stop();
                          }
                        }, _callee25);
                      }));
                      return function leer() {
                        return _ref24.apply(this, arguments);
                      };
                    }();
                    _context26.next = 14;
                    return leer();
                  case 14:
                    producto = _context26.sent;
                    // Lo escrito a mano al registrar solo llena lo que falta: no cambia un dato del catálogo.
                    escrito = Object.fromEntries((accion ? [] : producto.editables).filter(function (c) {
                      var _req$body$c;
                      return String((_req$body$c = req.body[c]) !== null && _req$body$c !== void 0 ? _req$body$c : "").trim();
                    }).map(function (c) {
                      return [c, req.body[c]];
                    }));
                    if (!Object.keys(escrito).length) {
                      _context26.next = 17;
                      break;
                    }
                    _context26.next = 15;
                    return (0, _materia.guardarProductoManual)(con, req, zona.id_inventario, codigo, escrito);
                  case 15:
                    _context26.next = 16;
                    return leer();
                  case 16:
                    producto = _context26.sent;
                  case 17:
                    incompleto = producto.editables.some(function (c) {
                      return producto[c] === _materia.NA;
                    });
                    producto.advertencias = !accion && !producto.enCatalogo && incompleto ? ["No está en el catálogo. Puedes escribir la referencia y la descripción en la tabla."] : [];
                    _context26.next = 25;
                    break;
                  case 18:
                    if (terminada) {
                      _context26.next = 20;
                      break;
                    }
                    _context26.next = 19;
                    return datosProducto(con, codigo);
                  case 19:
                    producto = _context26.sent;
                    Object.assign(producto, anterior || {});
                    _context26.next = 25;
                    break;
                  case 20:
                    if (!(sku === "")) {
                      _context26.next = 21;
                      break;
                    }
                    // Sin SKU todavía: la fila queda pendiente y se completa en la tabla.
                    producto = {
                      sku: "",
                      referencia: "",
                      talla: codigo.slice(-2),
                      advertencias: []
                    };
                    _context26.next = 25;
                    break;
                  case 21:
                    if (!anterior) {
                      _context26.next = 23;
                      break;
                    }
                    elegida = String((_req$body$referencia2 = req.body.referencia) !== null && _req$body$referencia2 !== void 0 ? _req$body$referencia2 : "").trim();
                    if (!(elegida && elegida.toUpperCase() !== anterior.referencia.toUpperCase())) {
                      _context26.next = 22;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "El c\xF3digo ".concat(codigo, " con SKU ").concat(anterior.sku, " ya se registr\xF3 con la referencia ").concat(anterior.referencia, "."));
                  case 22:
                    producto = _objectSpread(_objectSpread({}, anterior), {}, {
                      advertencias: []
                    });
                    _context26.next = 25;
                    break;
                  case 23:
                    _context26.next = 24;
                    return productoPorSku(con, codigo, sku, req.body.referencia);
                  case 24:
                    producto = _context26.sent;
                  case 25:
                    cambio = calcular(Number(total));
                    if (!(cambio !== 0)) {
                      _context26.next = 27;
                      break;
                    }
                    // Lo escrito a mano vive en invprod_producto_mp: así se puede corregir después.
                    guardado = function guardado(campo) {
                      var _producto$editables, _producto$campo;
                      return (_producto$editables = producto.editables) !== null && _producto$editables !== void 0 && _producto$editables.includes(campo) ? _materia.NA : (_producto$campo = producto[campo]) !== null && _producto$campo !== void 0 ? _producto$campo : null;
                    };
                    _context26.next = 26;
                    return con.query("INSERT INTO invprod_lectura\n           (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, descripcion, talla, cantidad, id_usuario)\n         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)", [uuid, zona.id, conteo, pareja.id, codigo, producto.sku, guardado("referencia"), guardado("descripcion"), producto.talla, cambio, (_req$user$id_usuario3 = (_req$user3 = req.user) === null || _req$user3 === void 0 ? void 0 : _req$user3.id_usuario) !== null && _req$user$id_usuario3 !== void 0 ? _req$user$id_usuario3 : null]);
                  case 26:
                    if (!accion) {
                      _context26.next = 27;
                      break;
                    }
                    _context26.next = 27;
                    return (0, _auditoria.registrarAuditoria)(con, req, {
                      tabla: "invprod_lectura",
                      accion: accion,
                      id_registro: zona.id,
                      datos_antes: {
                        codigo: codigo,
                        sku: producto.sku,
                        conteo: conteo,
                        id_pareja: id_pareja,
                        cantidad: Number(total)
                      },
                      datos_despues: {
                        cantidad: (0, _reglas.sumar)(total, cambio)
                      }
                    });
                  case 27:
                    return _context26.abrupt("return", _objectSpread({
                      codigo: codigo
                    }, producto));
                  case 28:
                  case "end":
                    return _context26.stop();
                }
              }, _callee26);
            }));
            return function (_x51) {
              return _ref23.apply(this, arguments);
            };
          }()));
        case 3:
        case "end":
          return _context27.stop();
      }
    }, _callee27);
  }));
  return _guardarLectura.apply(this, arguments);
}
function cantidadPositiva(valor, mp) {
  var n;
  try {
    n = (0, _reglas.normalizarCantidad)(valor, mp);
  } catch (e) {
    throw new _comun.ErrorDatos(400, e.message);
  }
  if (!n) throw new _comun.ErrorDatos(400, "La cantidad debe ser mayor a 0.");
  return n;
}
var agregarLectura = exports.agregarLectura = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref12 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee1(req, res) {
    var mp, cantidad, _t4, _t5, _t6;
    return _regenerator["default"].wrap(function (_context1) {
      while (1) switch (_context1.prev = _context1.next) {
        case 0:
          _context1.next = 1;
          return (0, _comun.esMateriaPrima)(_mysqlDb["default"], req.params.id);
        case 1:
          mp = _context1.sent;
          cantidad = cantidadPositiva(req.body.cantidad, mp);
          _t4 = _browser.success;
          _t5 = req;
          _t6 = res;
          _context1.next = 2;
          return guardarLectura(req, function () {
            return cantidad;
          }, null, mp);
        case 2:
          _t4(_t5, _t6, 200, _context1.sent);
        case 3:
        case "end":
          return _context1.stop();
      }
    }, _callee1);
  }));
  return function (_x36, _x37) {
    return _ref12.apply(this, arguments);
  };
}());
var editarLectura = exports.editarLectura = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref13 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee10(req, res) {
    var mp, meta, _t7, _t8, _t9;
    return _regenerator["default"].wrap(function (_context10) {
      while (1) switch (_context10.prev = _context10.next) {
        case 0:
          _context10.next = 1;
          return (0, _comun.esMateriaPrima)(_mysqlDb["default"], req.params.id);
        case 1:
          mp = _context10.sent;
          meta = cantidadPositiva(req.body.cantidad_total, mp);
          _t7 = _browser.success;
          _t8 = req;
          _t9 = res;
          _context10.next = 2;
          return guardarLectura(req, function (actual) {
            return (0, _reglas.restar)(meta, actual);
          }, "MODIFICAR", mp);
        case 2:
          _t7(_t8, _t9, 200, _context10.sent);
        case 3:
        case "end":
          return _context10.stop();
      }
    }, _callee10);
  }));
  return function (_x38, _x39) {
    return _ref13.apply(this, arguments);
  };
}());
var borrarLectura = exports.borrarLectura = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref14 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee11(req, res) {
    var mp, _t0, _t1, _t10;
    return _regenerator["default"].wrap(function (_context11) {
      while (1) switch (_context11.prev = _context11.next) {
        case 0:
          _context11.next = 1;
          return (0, _comun.esMateriaPrima)(_mysqlDb["default"], req.params.id);
        case 1:
          mp = _context11.sent;
          _t0 = _browser.success;
          _t1 = req;
          _t10 = res;
          _context11.next = 2;
          return guardarLectura(req, function (actual) {
            return (0, _reglas.restar)(0, actual);
          }, "ELIMINAR", mp);
        case 2:
          _t0(_t1, _t10, 200, _context11.sent);
        case 3:
        case "end":
          return _context11.stop();
      }
    }, _callee11);
  }));
  return function (_x40, _x41) {
    return _ref14.apply(this, arguments);
  };
}());

/**
 * Zona TERMINADA: escribe o cambia el SKU de una fila de la tabla.
 * - Fila pendiente (sin SKU): se le pone a esa lectura, que se suma con las del
 *   mismo código y SKU.
 * - Fila que ya tenía SKU: se resta la cantidad del SKU anterior y se suma al nuevo.
 */
var cambiarSku = exports.cambiarSku = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref15 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee13(req, res) {
    var _req$body$sku_anterio;
    var _req$body, uuid, id_pareja, conteo, codigo, antes, nuevo, r;
    return _regenerator["default"].wrap(function (_context13) {
      while (1) switch (_context13.prev = _context13.next) {
        case 0:
          _req$body = req.body, uuid = _req$body.uuid, id_pareja = _req$body.id_pareja;
          conteo = conteoValido(req.body.conteo);
          codigo = (0, _reglas.normalizarCodigo)(req.body.codigo);
          if (UUID.test(uuid || "")) {
            _context13.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Falta el identificador de la lectura.");
        case 1:
          antes = String((_req$body$sku_anterio = req.body.sku_anterior) !== null && _req$body$sku_anterio !== void 0 ? _req$body$sku_anterio : "").trim();
          nuevo = skuValido(req.body.sku);
          _context13.next = 2;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref16 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee12(con) {
              var _req$user$id_usuario, _req$user;
              var zona, _yield$con$query5, _yield$con$query6, _yield$con$query6$, previa, _yield$con$query7, _yield$con$query8, _yield$con$query8$, pareja, fila, contexto, pendiente, total, _r$asignada, _r, _yield$con$query9, _yield$con$query0, _yield$con$query0$, _yield$con$query1, _yield$con$query10, _yield$con$query10$, existente, producto, _req$body$referencia, elegida, _yield$productoPorSku, advertencias, datos, quien, insertar, _yield$con$query11, _yield$con$query12, _yield$con$query12$, viejo, _t11, _t12, _t13;
              return _regenerator["default"].wrap(function (_context12) {
                while (1) switch (_context12.prev = _context12.next) {
                  case 0:
                    _context12.next = 1;
                    return (0, _comun.zonaAbierta)(con, req.params.id);
                  case 1:
                    zona = _context12.sent;
                    if (!(zona.tipo !== "TERMINADA")) {
                      _context12.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "El SKU solo se escribe en las zonas TERMINADA.");
                  case 2:
                    _context12.next = 3;
                    return con.query("SELECT sku, referencia, talla FROM invprod_lectura WHERE uuid = ?", [uuid]);
                  case 3:
                    _yield$con$query5 = _context12.sent;
                    _yield$con$query6 = (0, _slicedToArray2["default"])(_yield$con$query5, 1);
                    _yield$con$query6$ = (0, _slicedToArray2["default"])(_yield$con$query6[0], 1);
                    previa = _yield$con$query6$[0];
                    if (!previa) {
                      _context12.next = 4;
                      break;
                    }
                    return _context12.abrupt("return", _objectSpread({
                      codigo: codigo
                    }, previa));
                  case 4:
                    if (!(zona.estado !== _reglas.ESTADOS.CONTEOS && zona.estado !== _reglas.ESTADOS.VALIDACION)) {
                      _context12.next = 5;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona ya fue comparada. No admite cambios.");
                  case 5:
                    _context12.next = 6;
                    return con.query("SELECT id FROM invprod_pareja WHERE id = ? AND id_inventario = ?", [id_pareja, zona.id_inventario]);
                  case 6:
                    _yield$con$query7 = _context12.sent;
                    _yield$con$query8 = (0, _slicedToArray2["default"])(_yield$con$query7, 1);
                    _yield$con$query8$ = (0, _slicedToArray2["default"])(_yield$con$query8[0], 1);
                    pareja = _yield$con$query8$[0];
                    if (pareja) {
                      _context12.next = 7;
                      break;
                    }
                    throw new _comun.ErrorDatos(404, "La pareja no pertenece a este inventario.");
                  case 7:
                    fila = [zona.id, conteo, pareja.id, codigo];
                    contexto = {
                      zona: zona,
                      conteo: conteo,
                      pareja: pareja
                    };
                    pendiente = null;
                    total = 0;
                    if (antes) {
                      _context12.next = 11;
                      break;
                    }
                    _context12.next = 8;
                    return (0, _pendientes.buscarPendiente)(con, _objectSpread(_objectSpread({}, contexto), {}, {
                      id: req.body.id_lectura,
                      codigo: codigo
                    }));
                  case 8:
                    _r = _context12.sent;
                    if (!(((_r$asignada = _r.asignada) === null || _r$asignada === void 0 ? void 0 : _r$asignada.sku.toUpperCase()) === nuevo)) {
                      _context12.next = 9;
                      break;
                    }
                    return _context12.abrupt("return", _objectSpread({
                      codigo: codigo
                    }, _r.asignada));
                  case 9:
                    if (!_r.asignada) {
                      _context12.next = 10;
                      break;
                    }
                    throw (0, _pendientes.yaAsignada)(_r.asignada.sku);
                  case 10:
                    pendiente = _r.pendiente;
                    _context12.next = 13;
                    break;
                  case 11:
                    _context12.next = 12;
                    return con.query("SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura\n         WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku = ?", [].concat(fila, [antes]));
                  case 12:
                    _yield$con$query9 = _context12.sent;
                    _yield$con$query0 = (0, _slicedToArray2["default"])(_yield$con$query9, 1);
                    _yield$con$query0$ = (0, _slicedToArray2["default"])(_yield$con$query0[0], 1);
                    total = _yield$con$query0$[0].total;
                  case 13:
                    if (!(!pendiente && Number(total) <= 0)) {
                      _context12.next = 14;
                      break;
                    }
                    throw new _comun.ErrorDatos(404, "Ese registro ya no está en la tabla. Recarga.");
                  case 14:
                    _context12.next = 15;
                    return con.query("SELECT sku, referencia, talla FROM invprod_lectura\n       WHERE id_zona = ? AND codigo = ? AND sku = ? AND sku <> ''\n       ORDER BY conteo = ? DESC, id LIMIT 1", [zona.id, codigo, nuevo, conteo]);
                  case 15:
                    _yield$con$query1 = _context12.sent;
                    _yield$con$query10 = (0, _slicedToArray2["default"])(_yield$con$query1, 1);
                    _yield$con$query10$ = (0, _slicedToArray2["default"])(_yield$con$query10[0], 1);
                    existente = _yield$con$query10$[0];
                    if (!existente) {
                      _context12.next = 19;
                      break;
                    }
                    _t11 = referenciasPermitidas;
                    _t12 = con;
                    _t13 = codigo;
                    _context12.next = 16;
                    return buscarEnCatalogo(con, nuevo);
                  case 16:
                    _context12.next = 17;
                    return _t11(_t12, _t13, _context12.sent);
                  case 17:
                    elegida = String((_req$body$referencia = req.body.referencia) !== null && _req$body$referencia !== void 0 ? _req$body$referencia : "").trim();
                    if (!(elegida && elegida.toUpperCase() !== existente.referencia.toUpperCase())) {
                      _context12.next = 18;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "El c\xF3digo ".concat(codigo, " con SKU ").concat(existente.sku, " ya se registr\xF3 con la referencia ").concat(existente.referencia, "."));
                  case 18:
                    producto = existente;
                    _context12.next = 21;
                    break;
                  case 19:
                    _context12.next = 20;
                    return productoPorSku(con, codigo, nuevo, req.body.referencia);
                  case 20:
                    _yield$productoPorSku = _context12.sent;
                    advertencias = _yield$productoPorSku.advertencias;
                    datos = (0, _objectWithoutProperties2["default"])(_yield$productoPorSku, _excluded4);
                    producto = datos;
                  case 21:
                    if (!pendiente) {
                      _context12.next = 23;
                      break;
                    }
                    _context12.next = 22;
                    return (0, _pendientes.asignarSku)(con, req, pendiente, contexto, producto);
                  case 22:
                    return _context12.abrupt("return", _objectSpread({
                      codigo: codigo
                    }, producto));
                  case 23:
                    if (!(producto.sku.toUpperCase() === antes.toUpperCase())) {
                      _context12.next = 24;
                      break;
                    }
                    return _context12.abrupt("return", _objectSpread({
                      codigo: codigo
                    }, producto));
                  case 24:
                    quien = (_req$user$id_usuario = (_req$user = req.user) === null || _req$user === void 0 ? void 0 : _req$user.id_usuario) !== null && _req$user$id_usuario !== void 0 ? _req$user$id_usuario : null;
                    insertar = function insertar(id, p, cantidad) {
                      return con.query("INSERT INTO invprod_lectura\n         (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad, id_usuario)\n       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)", [id].concat(fila, [p.sku, p.referencia, p.talla, cantidad, quien]));
                    };
                    _context12.next = 25;
                    return con.query("SELECT referencia, talla FROM invprod_lectura\n       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku = ? ORDER BY id LIMIT 1", [].concat(fila, [antes]));
                  case 25:
                    _yield$con$query11 = _context12.sent;
                    _yield$con$query12 = (0, _slicedToArray2["default"])(_yield$con$query11, 1);
                    _yield$con$query12$ = (0, _slicedToArray2["default"])(_yield$con$query12[0], 1);
                    viejo = _yield$con$query12$[0];
                    _context12.next = 26;
                    return insertar(uuid, _objectSpread({
                      sku: antes
                    }, viejo), -Number(total));
                  case 26:
                    _context12.next = 27;
                    return insertar((0, _nodeCrypto.randomUUID)(), producto, Number(total));
                  case 27:
                    _context12.next = 28;
                    return (0, _auditoria.registrarAuditoria)(con, req, {
                      tabla: "invprod_lectura",
                      accion: "MODIFICAR",
                      id_registro: zona.id,
                      datos_antes: {
                        codigo: codigo,
                        conteo: conteo,
                        id_pareja: id_pareja,
                        sku: antes,
                        cantidad: Number(total)
                      },
                      datos_despues: {
                        sku: producto.sku,
                        referencia: producto.referencia
                      }
                    });
                  case 28:
                    return _context12.abrupt("return", _objectSpread({
                      codigo: codigo
                    }, producto));
                  case 29:
                  case "end":
                    return _context12.stop();
                }
              }, _callee12);
            }));
            return function (_x44) {
              return _ref16.apply(this, arguments);
            };
          }());
        case 2:
          r = _context13.sent;
          (0, _browser.success)(req, res, 200, r);
        case 3:
        case "end":
          return _context13.stop();
      }
    }, _callee13);
  }));
  return function (_x42, _x43) {
    return _ref15.apply(this, arguments);
  };
}());

/**
 * Zona TERMINADA con SKU 444: escoge la talla sin cambiar el código. Vale para
 * todas las lecturas de ese código en el conteo, también las de otras parejas:
 * el validador no admite dos tallas para el mismo producto.
 */
var cambiarTalla = exports.cambiarTalla = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref17 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee15(req, res) {
    var id_pareja, conteo, codigo, talla;
    return _regenerator["default"].wrap(function (_context15) {
      while (1) switch (_context15.prev = _context15.next) {
        case 0:
          id_pareja = req.body.id_pareja;
          conteo = conteoValido(req.body.conteo);
          codigo = (0, _reglas.normalizarCodigo)(req.body.codigo);
          talla = typeof req.body.talla === "number" ? String(req.body.talla) : req.body.talla;
          if (!(typeof talla !== "string" || !/^\d{2}$/.test(talla) || Number(talla) < _reglas.TALLA_LIBRE_MIN || Number(talla) > _reglas.TALLA_LIBRE_MAX)) {
            _context15.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "La talla debe estar entre ".concat(_reglas.TALLA_LIBRE_MIN, " y ").concat(_reglas.TALLA_LIBRE_MAX, "."));
        case 1:
          _context15.next = 2;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref18 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee14(con) {
              var _req$body$sku;
              var zona, _yield$con$query13, _yield$con$query14, _yield$con$query14$, fila;
              return _regenerator["default"].wrap(function (_context14) {
                while (1) switch (_context14.prev = _context14.next) {
                  case 0:
                    _context14.next = 1;
                    return (0, _comun.zonaAbierta)(con, req.params.id);
                  case 1:
                    zona = _context14.sent;
                    if (!(zona.tipo !== "TERMINADA" || String((_req$body$sku = req.body.sku) !== null && _req$body$sku !== void 0 ? _req$body$sku : "").trim() !== _reglas.SKU_TALLA_LIBRE)) {
                      _context14.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La talla solo se puede cambiar en las zonas TERMINADA con el SKU ".concat(_reglas.SKU_TALLA_LIBRE, "."));
                  case 2:
                    if (!(zona.estado !== _reglas.ESTADOS.CONTEOS && zona.estado !== _reglas.ESTADOS.VALIDACION)) {
                      _context14.next = 3;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona ya fue comparada. No admite cambios.");
                  case 3:
                    _context14.next = 4;
                    return con.query("SELECT MAX(talla) AS talla, COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura\n       WHERE id_zona = ? AND conteo = ? AND id_pareja = ? AND codigo = ? AND sku = ?", [zona.id, conteo, Number(id_pareja) || 0, codigo, _reglas.SKU_TALLA_LIBRE]);
                  case 4:
                    _yield$con$query13 = _context14.sent;
                    _yield$con$query14 = (0, _slicedToArray2["default"])(_yield$con$query13, 1);
                    _yield$con$query14$ = (0, _slicedToArray2["default"])(_yield$con$query14[0], 1);
                    fila = _yield$con$query14$[0];
                    if (!(Number(fila.total) <= 0)) {
                      _context14.next = 5;
                      break;
                    }
                    throw new _comun.ErrorDatos(404, "Ese registro ya no está en la tabla. Recarga.");
                  case 5:
                    if (!(fila.talla === talla)) {
                      _context14.next = 6;
                      break;
                    }
                    return _context14.abrupt("return");
                  case 6:
                    _context14.next = 7;
                    return con.query("UPDATE invprod_lectura SET talla = ?, fecha = fecha\n       WHERE id_zona = ? AND conteo = ? AND codigo = ? AND sku = ?", [talla, zona.id, conteo, codigo, _reglas.SKU_TALLA_LIBRE]);
                  case 7:
                    _context14.next = 8;
                    return (0, _auditoria.registrarAuditoria)(con, req, {
                      tabla: "invprod_lectura",
                      accion: "MODIFICAR",
                      id_registro: zona.id,
                      datos_antes: {
                        codigo: codigo,
                        sku: _reglas.SKU_TALLA_LIBRE,
                        conteo: conteo,
                        talla: fila.talla
                      },
                      datos_despues: {
                        talla: talla
                      }
                    });
                  case 8:
                  case "end":
                    return _context14.stop();
                }
              }, _callee14);
            }));
            return function (_x47) {
              return _ref18.apply(this, arguments);
            };
          }());
        case 2:
          (0, _browser.success)(req, res, 200, {
            codigo: codigo,
            sku: _reglas.SKU_TALLA_LIBRE,
            talla: talla
          });
        case 3:
        case "end":
          return _context15.stop();
      }
    }, _callee15);
  }));
  return function (_x45, _x46) {
    return _ref17.apply(this, arguments);
  };
}());
var exportarConteo = exports.exportarConteo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref19 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee17(req, res) {
    var conteo, buffer;
    return _regenerator["default"].wrap(function (_context17) {
      while (1) switch (_context17.prev = _context17.next) {
        case 0:
          conteo = conteoValido(req.query.conteo);
          _context17.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref20 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee16(con) {
              var _req$user$id_usuario2, _req$user2;
              var zona, mp, filas, sinSku, token, archivo, _t14;
              return _regenerator["default"].wrap(function (_context16) {
                while (1) switch (_context16.prev = _context16.next) {
                  case 0:
                    _context16.next = 1;
                    return (0, _comun.zonaBloqueada)(con, req.params.id);
                  case 1:
                    zona = _context16.sent;
                    _context16.next = 2;
                    return (0, _comun.esMateriaPrima)(con, zona.id);
                  case 2:
                    mp = _context16.sent;
                    if (!mp) {
                      _context16.next = 4;
                      break;
                    }
                    _context16.next = 3;
                    return (0, _materia.filasConteoMateria)(con, zona, conteo);
                  case 3:
                    _t14 = _context16.sent;
                    _context16.next = 6;
                    break;
                  case 4:
                    _context16.next = 5;
                    return (0, _comun.filasConteo)(con, zona.id, conteo);
                  case 5:
                    _t14 = _context16.sent;
                  case 6:
                    filas = _t14;
                    sinSku = filas.filter(function (f) {
                      return !f.sku;
                    });
                    if (!sinSku.length) {
                      _context16.next = 7;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "Hay ".concat(sinSku.length, " c\xF3digo(s) sin SKU en el Conteo ").concat(conteo, ": ") + "".concat(sinSku.map(function (f) {
                      return f.codigo;
                    }).join(", "), ". Escribe el SKU en la tabla antes de exportar."));
                  case 7:
                    // Vacío es válido: la pareja contó y no encontró nada.
                    token = (0, _nodeCrypto.randomUUID)();
                    _context16.next = 8;
                    return (0, _excel.crearConteo)({
                      token: token,
                      filas: filas,
                      materia: mp
                    });
                  case 8:
                    archivo = _context16.sent;
                    _context16.next = 9;
                    return con.query("INSERT INTO invprod_archivo (token, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)\n       VALUES (?, ?, ?, ?, 'EXPORTADO', ?, ?, ?, ?)", [token, zona.id, "CONTEO_".concat(conteo), zona.ronda_base, (0, _nodeCrypto.createHash)("sha256").update(archivo).digest("hex"), "Conteo_".concat(conteo, ".xlsx"), JSON.stringify(filas), (_req$user$id_usuario2 = (_req$user2 = req.user) === null || _req$user2 === void 0 ? void 0 : _req$user2.id_usuario) !== null && _req$user$id_usuario2 !== void 0 ? _req$user$id_usuario2 : null]);
                  case 9:
                    return _context16.abrupt("return", archivo);
                  case 10:
                  case "end":
                    return _context16.stop();
                }
              }, _callee16);
            }));
            return function (_x50) {
              return _ref20.apply(this, arguments);
            };
          }());
        case 1:
          buffer = _context17.sent;
          res.type(MIME_XLSX).send(buffer);
        case 2:
        case "end":
          return _context17.stop();
      }
    }, _callee17);
  }));
  return function (_x48, _x49) {
    return _ref19.apply(this, arguments);
  };
}());