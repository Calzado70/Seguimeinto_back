"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.resumenCatalogo = exports.listarUnidades = exports.importarCatalogo = exports.consultarCodigo = exports.cambiarUnidad = exports.cambiarProducto = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _toConsumableArray2 = _interopRequireDefault(require("@babel/runtime/helpers/toConsumableArray"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _mysqlDb = _interopRequireDefault(require("../config/mysql.db.js"));
var _browser = require("../messages/browser.js");
var _auditoria = require("../utils/auditoria.js");
var _comun = require("../invprod/comun.js");
var _reglas = require("../invprod/reglas.js");
var _materia = require("../invprod/materia.js");
var _catalogoExcel = require("../invprod/catalogo.excel.js");
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; } /* Gian Carlos ADSO */ // Materia Prima: catálogo cargado desde Excel y corrección de la UM Compra.
var CAMPOS = ["referencia", "descripcion", "talla", "um"];
var LOTE = 500;
function codigoValido(valor) {
  var codigo = (0, _reglas.normalizarCodigo)(valor);
  if (codigo.length < 3 || codigo.length > 50) throw new _comun.ErrorDatos(400, "El código no es válido.");
  return codigo;
}

/** Unidades que se pueden escoger: las del catálogo y las de uso común. */
function unidades(_x) {
  return _unidades.apply(this, arguments);
}
function _unidades() {
  _unidades = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee1(con) {
    var _yield$con$query3, _yield$con$query4, filas;
    return _regenerator["default"].wrap(function (_context1) {
      while (1) switch (_context1.prev = _context1.next) {
        case 0:
          _context1.next = 1;
          return con.query("SELECT DISTINCT um FROM invprod_catalogo_mp");
        case 1:
          _yield$con$query3 = _context1.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          filas = _yield$con$query4[0];
          return _context1.abrupt("return", (0, _toConsumableArray2["default"])(new Set([].concat((0, _toConsumableArray2["default"])(_reglas.UNIDADES), (0, _toConsumableArray2["default"])(filas.map(function (f) {
            return f.um;
          }))))).filter(function (u) {
            return u !== _materia.NA;
          }).sort().concat(_materia.NA));
        case 2:
        case "end":
          return _context1.stop();
      }
    }, _callee1);
  }));
  return _unidades.apply(this, arguments);
}
var listarUnidades = exports.listarUnidades = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
    var _t, _t2, _t3;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _t = _browser.success;
          _t2 = req;
          _t3 = res;
          _context.next = 1;
          return unidades(_mysqlDb["default"]);
        case 1:
          return _context.abrupt("return", _t(_t2, _t3, 200, _context.sent));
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
var resumenCatalogo = exports.resumenCatalogo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref2 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(req, res) {
    var _yield$poolBetrost$qu, _yield$poolBetrost$qu2, _yield$poolBetrost$qu3, r;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          _context2.next = 1;
          return _mysqlDb["default"].query("SELECT COUNT(*) AS productos, MAX(fecha) AS actualizado FROM invprod_catalogo_mp");
        case 1:
          _yield$poolBetrost$qu = _context2.sent;
          _yield$poolBetrost$qu2 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu, 1);
          _yield$poolBetrost$qu3 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu2[0], 1);
          r = _yield$poolBetrost$qu3[0];
          (0, _browser.success)(req, res, 200, r);
        case 2:
        case "end":
          return _context2.stop();
      }
    }, _callee2);
  }));
  return function (_x4, _x5) {
    return _ref2.apply(this, arguments);
  };
}());

/** Vista previa al escanear: lo mismo que quedaría al registrar en esa zona. */
var consultarCodigo = exports.consultarCodigo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(req, res) {
    var _zona$id_inventario, _zona$id;
    var codigo, _yield$poolBetrost$qu4, _yield$poolBetrost$qu5, _yield$poolBetrost$qu6, zona, info;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          codigo = codigoValido(req.params.codigo);
          _context3.next = 1;
          return _mysqlDb["default"].query("SELECT id, id_inventario FROM invprod_zona WHERE id = ?", [Number(req.query.zona) || 0]);
        case 1:
          _yield$poolBetrost$qu4 = _context3.sent;
          _yield$poolBetrost$qu5 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu4, 1);
          _yield$poolBetrost$qu6 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu5[0], 1);
          zona = _yield$poolBetrost$qu6[0];
          _context3.next = 2;
          return (0, _materia.infoMateria)(_mysqlDb["default"], (_zona$id_inventario = zona === null || zona === void 0 ? void 0 : zona.id_inventario) !== null && _zona$id_inventario !== void 0 ? _zona$id_inventario : 0, (_zona$id = zona === null || zona === void 0 ? void 0 : zona.id) !== null && _zona$id !== void 0 ? _zona$id : 0, [codigo]);
        case 2:
          info = _context3.sent;
          (0, _browser.success)(req, res, 200, _objectSpread({
            codigo: codigo
          }, info.get(codigo)));
        case 3:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return function (_x6, _x7) {
    return _ref3.apply(this, arguments);
  };
}());

/**
 * Importa el catálogo. Los códigos que ya existen se actualizan, los nuevos se
 * agregan y los que no vienen en el archivo se conservan.
 */
var importarCatalogo = exports.importarCatalogo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref4 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(req, res) {
    var leido, r, _t4;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          if (!(!Buffer.isBuffer(req.body) || !req.body.length)) {
            _context5.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Selecciona un archivo Excel (.xlsx).");
        case 1:
          _context5.prev = 1;
          _context5.next = 2;
          return (0, _catalogoExcel.leerCatalogo)(req.body);
        case 2:
          leido = _context5.sent;
          _context5.next = 4;
          break;
        case 3:
          _context5.prev = 3;
          _t4 = _context5["catch"](1);
          throw new _comun.ErrorDatos(400, _t4.message);
        case 4:
          _context5.next = 5;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref5 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con) {
              var _yield$con$query, _yield$con$query2, actuales, antes, nuevos, cambiados, guardar, i, resumen;
              return _regenerator["default"].wrap(function (_context4) {
                while (1) switch (_context4.prev = _context4.next) {
                  case 0:
                    _context4.next = 1;
                    return con.query("SELECT codigo, referencia, descripcion, talla, um FROM invprod_catalogo_mp FOR UPDATE");
                  case 1:
                    _yield$con$query = _context4.sent;
                    _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
                    actuales = _yield$con$query2[0];
                    antes = new Map(actuales.map(function (f) {
                      return [f.codigo, f];
                    }));
                    nuevos = leido.filas.filter(function (f) {
                      return !antes.has(f.codigo);
                    });
                    cambiados = leido.filas.filter(function (f) {
                      return antes.has(f.codigo) && CAMPOS.some(function (c) {
                        return antes.get(f.codigo)[c] !== f[c];
                      });
                    });
                    guardar = [].concat((0, _toConsumableArray2["default"])(nuevos), (0, _toConsumableArray2["default"])(cambiados));
                    i = 0;
                  case 2:
                    if (!(i < guardar.length)) {
                      _context4.next = 4;
                      break;
                    }
                    _context4.next = 3;
                    return con.query("INSERT INTO invprod_catalogo_mp (codigo, referencia, descripcion, talla, um, id_usuario) VALUES ?\n         ON DUPLICATE KEY UPDATE referencia = VALUES(referencia), descripcion = VALUES(descripcion),\n           talla = VALUES(talla), um = VALUES(um), id_usuario = VALUES(id_usuario)", [guardar.slice(i, i + LOTE).map(function (f) {
                      return [f.codigo].concat((0, _toConsumableArray2["default"])(CAMPOS.map(function (c) {
                        return f[c];
                      })), [req.user.id_usuario]);
                    })]);
                  case 3:
                    i += LOTE;
                    _context4.next = 2;
                    break;
                  case 4:
                    resumen = {
                      productos: leido.filas.length,
                      nuevos: nuevos.length,
                      actualizados: cambiados.length,
                      sinCambios: leido.filas.length - guardar.length,
                      conservados: antes.size - (leido.filas.length - nuevos.length),
                      numericos: leido.numericos
                    };
                    _context4.next = 5;
                    return (0, _auditoria.registrarAuditoria)(con, req, {
                      tabla: "invprod_catalogo_mp",
                      accion: "IMPORTAR",
                      datos_despues: resumen
                    });
                  case 5:
                    return _context4.abrupt("return", resumen);
                  case 6:
                  case "end":
                    return _context4.stop();
                }
              }, _callee4);
            }));
            return function (_x0) {
              return _ref5.apply(this, arguments);
            };
          }());
        case 5:
          r = _context5.sent;
          (0, _browser.success)(req, res, 200, r);
        case 6:
        case "end":
          return _context5.stop();
      }
    }, _callee5, null, [[1, 3]]);
  }));
  return function (_x8, _x9) {
    return _ref4.apply(this, arguments);
  };
}());

/** Zona donde se puede corregir ese registro de Materia Prima, ya bloqueada. */
function zonaEditable(_x1, _x10, _x11) {
  return _zonaEditable.apply(this, arguments);
}
/** Escribe la referencia o la descripción que el producto no tiene. El catálogo no cambia. */
function _zonaEditable() {
  _zonaEditable = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee10(con, idZona, codigo) {
    var zona, _yield$con$query5, _yield$con$query6, _yield$con$query6$, total;
    return _regenerator["default"].wrap(function (_context10) {
      while (1) switch (_context10.prev = _context10.next) {
        case 0:
          _context10.next = 1;
          return (0, _comun.zonaAbierta)(con, idZona);
        case 1:
          zona = _context10.sent;
          _context10.next = 2;
          return (0, _comun.esMateriaPrima)(con, zona.id);
        case 2:
          if (_context10.sent) {
            _context10.next = 3;
            break;
          }
          throw new _comun.ErrorDatos(409, "Estos datos solo se editan en inventarios de Materia Prima.");
        case 3:
          if (!(zona.estado !== _reglas.ESTADOS.CONTEOS && zona.estado !== _reglas.ESTADOS.VALIDACION)) {
            _context10.next = 4;
            break;
          }
          throw new _comun.ErrorDatos(409, "La zona ya fue comparada. No admite cambios.");
        case 4:
          _context10.next = 5;
          return con.query("SELECT COALESCE(SUM(cantidad), 0) AS total FROM invprod_lectura WHERE id_zona = ? AND codigo = ?", [zona.id, codigo]);
        case 5:
          _yield$con$query5 = _context10.sent;
          _yield$con$query6 = (0, _slicedToArray2["default"])(_yield$con$query5, 1);
          _yield$con$query6$ = (0, _slicedToArray2["default"])(_yield$con$query6[0], 1);
          total = _yield$con$query6$[0].total;
          if (!(Number(total) <= 0)) {
            _context10.next = 6;
            break;
          }
          throw new _comun.ErrorDatos(404, "Ese registro ya no está en la tabla. Recarga.");
        case 6:
          return _context10.abrupt("return", zona);
        case 7:
        case "end":
          return _context10.stop();
      }
    }, _callee10);
  }));
  return _zonaEditable.apply(this, arguments);
}
var cambiarProducto = exports.cambiarProducto = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref6 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee8(req, res) {
    var codigo, campos, r;
    return _regenerator["default"].wrap(function (_context8) {
      while (1) switch (_context8.prev = _context8.next) {
        case 0:
          codigo = codigoValido(req.body.codigo);
          campos = Object.keys(_materia.MAXIMOS).filter(function (c) {
            return req.body[c] !== undefined;
          });
          if (campos.length) {
            _context8.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Escribe la referencia o la descripción.");
        case 1:
          _context8.next = 2;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref7 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee7(con) {
              var zona, leer, _yield$leer, editables;
              return _regenerator["default"].wrap(function (_context7) {
                while (1) switch (_context7.prev = _context7.next) {
                  case 0:
                    _context7.next = 1;
                    return zonaEditable(con, req.params.id, codigo);
                  case 1:
                    zona = _context7.sent;
                    leer = /*#__PURE__*/function () {
                      var _ref8 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6() {
                        return _regenerator["default"].wrap(function (_context6) {
                          while (1) switch (_context6.prev = _context6.next) {
                            case 0:
                              _context6.next = 1;
                              return (0, _materia.infoMateria)(con, zona.id_inventario, zona.id, [codigo]);
                            case 1:
                              return _context6.abrupt("return", _context6.sent.get(codigo));
                            case 2:
                            case "end":
                              return _context6.stop();
                          }
                        }, _callee6);
                      }));
                      return function leer() {
                        return _ref8.apply(this, arguments);
                      };
                    }();
                    _context7.next = 2;
                    return leer();
                  case 2:
                    _yield$leer = _context7.sent;
                    editables = _yield$leer.editables;
                    if (!campos.some(function (c) {
                      return !editables.includes(c);
                    })) {
                      _context7.next = 3;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "Ese dato ya viene del catálogo y no se edita aquí. Recarga la tabla.");
                  case 3:
                    _context7.next = 4;
                    return (0, _materia.guardarProductoManual)(con, req, zona.id_inventario, codigo, Object.fromEntries(campos.map(function (c) {
                      return [c, req.body[c]];
                    })));
                  case 4:
                    return _context7.abrupt("return", leer());
                  case 5:
                  case "end":
                    return _context7.stop();
                }
              }, _callee7);
            }));
            return function (_x14) {
              return _ref7.apply(this, arguments);
            };
          }());
        case 2:
          r = _context8.sent;
          (0, _browser.success)(req, res, 200, _objectSpread({
            codigo: codigo
          }, r));
        case 3:
        case "end":
          return _context8.stop();
      }
    }, _callee8);
  }));
  return function (_x12, _x13) {
    return _ref6.apply(this, arguments);
  };
}());

/** Corrige la UM de un código en este inventario. El catálogo no cambia. */
var cambiarUnidad = exports.cambiarUnidad = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref9 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee0(req, res) {
    var _req$body$unidad;
    var codigo, um;
    return _regenerator["default"].wrap(function (_context0) {
      while (1) switch (_context0.prev = _context0.next) {
        case 0:
          codigo = codigoValido(req.body.codigo);
          um = String((_req$body$unidad = req.body.unidad) !== null && _req$body$unidad !== void 0 ? _req$body$unidad : "").trim().toUpperCase();
          if (um) {
            _context0.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Selecciona la UM Compra.");
        case 1:
          _context0.next = 2;
          return unidades(_mysqlDb["default"]);
        case 2:
          if (_context0.sent.includes(um)) {
            _context0.next = 3;
            break;
          }
          throw new _comun.ErrorDatos(400, "La unidad ".concat(um, " no es v\xE1lida."));
        case 3:
          _context0.next = 4;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref0 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee9(con) {
              var _req$user$id_usuario, _req$user;
              var zona, antes;
              return _regenerator["default"].wrap(function (_context9) {
                while (1) switch (_context9.prev = _context9.next) {
                  case 0:
                    _context9.next = 1;
                    return zonaEditable(con, req.params.id, codigo);
                  case 1:
                    zona = _context9.sent;
                    _context9.next = 2;
                    return (0, _materia.infoMateria)(con, zona.id_inventario, zona.id, [codigo]);
                  case 2:
                    antes = _context9.sent.get(codigo).sku;
                    if (!(antes === um)) {
                      _context9.next = 3;
                      break;
                    }
                    return _context9.abrupt("return");
                  case 3:
                    _context9.next = 4;
                    return con.query("INSERT INTO invprod_um (id_inventario, codigo, um, id_usuario) VALUES (?, ?, ?, ?)\n       ON DUPLICATE KEY UPDATE um = VALUES(um), id_usuario = VALUES(id_usuario)", [zona.id_inventario, codigo, um, (_req$user$id_usuario = (_req$user = req.user) === null || _req$user === void 0 ? void 0 : _req$user.id_usuario) !== null && _req$user$id_usuario !== void 0 ? _req$user$id_usuario : null]);
                  case 4:
                    _context9.next = 5;
                    return (0, _auditoria.registrarAuditoria)(con, req, {
                      tabla: "invprod_um",
                      accion: "MODIFICAR",
                      id_registro: zona.id_inventario,
                      datos_antes: {
                        codigo: codigo,
                        um: antes
                      },
                      datos_despues: {
                        codigo: codigo,
                        um: um
                      }
                    });
                  case 5:
                  case "end":
                    return _context9.stop();
                }
              }, _callee9);
            }));
            return function (_x17) {
              return _ref0.apply(this, arguments);
            };
          }());
        case 4:
          (0, _browser.success)(req, res, 200, {
            codigo: codigo,
            sku: um
          });
        case 5:
        case "end":
          return _context0.stop();
      }
    }, _callee0);
  }));
  return function (_x15, _x16) {
    return _ref9.apply(this, arguments);
  };
}());