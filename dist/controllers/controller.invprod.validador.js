"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.verValidacion = exports.validarReconteo = exports.descargarFinal = exports.descargarDiferencias = exports.compararConteos = exports.cargarReconteo = exports.cargarConteo = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _toConsumableArray2 = _interopRequireDefault(require("@babel/runtime/helpers/toConsumableArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _nodeCrypto = require("node:crypto");
var _mysqlDb = _interopRequireDefault(require("../config/mysql.db.js"));
var _browser = require("../messages/browser.js");
var _auditoria = require("../utils/auditoria.js");
var _comun = require("../invprod/comun.js");
var _reglas = require("../invprod/reglas.js");
var _materia = require("../invprod/materia.js");
var _excel = require("../invprod/excel.js");
var _controllerInvprodCaptura = require("./controller.invprod.captura.js");
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; } /* Gian Carlos ADSO */
var sha = function sha(b) {
  return (0, _nodeCrypto.createHash)("sha256").update(b).digest("hex");
};

// El orden de las filas no importa; el contenido sí.
var huella = function huella(filas, campos) {
  return JSON.stringify(filas.map(function (f) {
    return campos.map(function (c) {
      return typeof f[c] === "string" ? f[c].trim() : f[c];
    });
  }).map(function (f) {
    return JSON.stringify(f);
  }).sort());
};
var CAMPOS_CONTEO = ["pareja", "conteo", "zona", "sku", "referencia", "codigo", "talla", "cantidad", "fecha"];
// Materia Prima: la unidad va en `sku`. Referencia y descripción son informativas.
var CAMPOS_CONTEO_MP = CAMPOS_CONTEO.filter(function (c) {
  return c !== "referencia";
});
var CAMPOS_DIF = ["codigo", "sku", "talla", "diferencia"];
function leerSubida(_x, _x2) {
  return _leerSubida.apply(this, arguments);
}
function _leerSubida() {
  _leerSubida = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee12(req, tipo) {
    var _t8, _t9, _t0, _t1;
    return _regenerator["default"].wrap(function (_context12) {
      while (1) switch (_context12.prev = _context12.next) {
        case 0:
          if (!(!Buffer.isBuffer(req.body) || !req.body.length)) {
            _context12.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "Selecciona un archivo Excel (.xlsx).");
        case 1:
          _context12.prev = 1;
          _t8 = _objectSpread;
          _t9 = _objectSpread;
          _t0 = {};
          _context12.next = 2;
          return (0, _excel.leer)(req.body, tipo);
        case 2:
          return _context12.abrupt("return", _t8(_t9(_t0, _context12.sent), {}, {
            hash: sha(req.body)
          }));
        case 3:
          _context12.prev = 3;
          _t1 = _context12["catch"](1);
          throw new _comun.ErrorDatos(400, _t1.message);
        case 4:
        case "end":
          return _context12.stop();
      }
    }, _callee12, null, [[1, 3]]);
  }));
  return _leerSubida.apply(this, arguments);
}
function ultimoCargado(_x3, _x4, _x5, _x6) {
  return _ultimoCargado.apply(this, arguments);
}
function _ultimoCargado() {
  _ultimoCargado = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee13(con, idZona, tipo, ronda) {
    var _yield$con$query, _yield$con$query2, _yield$con$query2$, a;
    return _regenerator["default"].wrap(function (_context13) {
      while (1) switch (_context13.prev = _context13.next) {
        case 0:
          _context13.next = 1;
          return con.query("SELECT * FROM invprod_archivo WHERE id_zona = ? AND tipo = ? AND ronda = ? AND sentido = 'CARGADO'\n     ORDER BY id DESC LIMIT 1", [idZona, tipo, ronda]);
        case 1:
          _yield$con$query = _context13.sent;
          _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
          _yield$con$query2$ = (0, _slicedToArray2["default"])(_yield$con$query2[0], 1);
          a = _yield$con$query2$[0];
          return _context13.abrupt("return", a ? _objectSpread(_objectSpread({}, a), {}, {
            filas: JSON.parse(a.filas)
          }) : null);
        case 2:
        case "end":
          return _context13.stop();
      }
    }, _callee13);
  }));
  return _ultimoCargado.apply(this, arguments);
}
function detalleActual(_x7, _x8) {
  return _detalleActual.apply(this, arguments);
}
/** Comprueba que el archivo lo generó el sistema para esta zona y paso. */
function _detalleActual() {
  _detalleActual = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee14(con, zona) {
    var _yield$con$query3, _yield$con$query4, _yield$con$query4$, r;
    return _regenerator["default"].wrap(function (_context14) {
      while (1) switch (_context14.prev = _context14.next) {
        case 0:
          _context14.next = 1;
          return con.query("SELECT detalle FROM invprod_resultado WHERE id_zona = ? AND ronda = ?", [zona.id, zona.ronda]);
        case 1:
          _yield$con$query3 = _context14.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          _yield$con$query4$ = (0, _slicedToArray2["default"])(_yield$con$query4[0], 1);
          r = _yield$con$query4$[0];
          return _context14.abrupt("return", r ? JSON.parse(r.detalle) : null);
        case 2:
        case "end":
          return _context14.stop();
      }
    }, _callee14);
  }));
  return _detalleActual.apply(this, arguments);
}
function origenValido(_x9, _x0, _x1, _x10) {
  return _origenValido.apply(this, arguments);
}
function _origenValido() {
  _origenValido = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee15(con, zona, token, tipo) {
    var _yield$con$query5, _yield$con$query6, _yield$con$query6$, o;
    return _regenerator["default"].wrap(function (_context15) {
      while (1) switch (_context15.prev = _context15.next) {
        case 0:
          _context15.next = 1;
          return con.query("SELECT * FROM invprod_archivo WHERE token = ?", [token]);
        case 1:
          _yield$con$query5 = _context15.sent;
          _yield$con$query6 = (0, _slicedToArray2["default"])(_yield$con$query5, 1);
          _yield$con$query6$ = (0, _slicedToArray2["default"])(_yield$con$query6[0], 1);
          o = _yield$con$query6$[0];
          if (o) {
            _context15.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(400, "El archivo no fue generado por Inventario Producción.");
        case 2:
          if (!(o.id_zona !== zona.id)) {
            _context15.next = 3;
            break;
          }
          throw new _comun.ErrorDatos(400, "El archivo pertenece a otra zona o inventario.");
        case 3:
          if (!(o.tipo !== tipo)) {
            _context15.next = 4;
            break;
          }
          throw new _comun.ErrorDatos(400, "El archivo no corresponde a este conteo o paso.");
        case 4:
          if (!(o.ronda !== zona.ronda)) {
            _context15.next = 5;
            break;
          }
          throw new _comun.ErrorDatos(400, "El archivo es de una ronda anterior. Descarga el actual.");
        case 5:
          return _context15.abrupt("return", _objectSpread(_objectSpread({}, o), {}, {
            filas: JSON.parse(o.filas)
          }));
        case 6:
        case "end":
          return _context15.stop();
      }
    }, _callee15);
  }));
  return _origenValido.apply(this, arguments);
}
var sinTildes = function sinTildes(t) {
  return String(t !== null && t !== void 0 ? t : "").normalize("NFD").replace(/[̀-ͯ]/g, "").trim().toUpperCase();
};

/**
 * Excel de Inventario Inicial: no trae marca, así que no se puede comparar con
 * lo exportado. Se toman solo las filas de esta zona y del conteo indicado.
 */
function filasExternas(filas, zona, n) {
  var deZona = filas.filter(function (f) {
    return sinTildes(f.zona) === sinTildes(zona.nombre);
  });
  if (!deZona.length) {
    var zonas = (0, _toConsumableArray2["default"])(new Set(filas.map(function (f) {
      return f.zona;
    }).filter(Boolean))).join(", ") || "ninguna";
    throw new _comun.ErrorDatos(400, "El archivo no tiene filas de la zona ".concat(zona.nombre, ". Zonas en el archivo: ").concat(zonas, "."));
  }
  var otroConteo = deZona.find(function (f) {
    return f.conteo !== Number(n);
  });
  if (otroConteo) {
    throw new _comun.ErrorDatos(400, "El archivo tiene filas del Conteo ".concat(otroConteo.conteo, " en ").concat(zona.nombre, ". C\xE1rgalo en el Conteo que corresponde."));
  }
  var limpias = deZona.map(function (f, i) {
    var codigo = (0, _reglas.normalizarCodigo)(f.codigo);
    if (!codigo) throw new _comun.ErrorDatos(400, "Fila ".concat(i + 1, " de ").concat(zona.nombre, ": falta el c\xF3digo."));
    if (!f.pareja) throw new _comun.ErrorDatos(400, "C\xF3digo ".concat(codigo, ": falta la pareja."));
    if (f.cantidad === null) throw new _comun.ErrorDatos(400, "C\xF3digo ".concat(codigo, ": falta la cantidad."));
    return _objectSpread(_objectSpread({}, f), {}, {
      codigo: codigo,
      sku: f.sku || "N/A",
      referencia: f.referencia || "N/A"
    });
  });
  return {
    filas: limpias,
    ignoradas: filas.length - deZona.length
  };
}
function sinRepetir(_x11, _x12, _x13, _x14) {
  return _sinRepetir.apply(this, arguments);
}
function _sinRepetir() {
  _sinRepetir = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee16(con, zona, hash, idOrigen) {
    var _yield$con$query7, _yield$con$query8, _yield$con$query8$, r;
    return _regenerator["default"].wrap(function (_context16) {
      while (1) switch (_context16.prev = _context16.next) {
        case 0:
          _context16.next = 1;
          return con.query("SELECT id FROM invprod_archivo WHERE id_zona = ? AND sentido = 'CARGADO'\n     AND ronda = ? AND (sha256 = ? OR id_origen = ?) LIMIT 1", [zona.id, zona.ronda, hash, idOrigen]);
        case 1:
          _yield$con$query7 = _context16.sent;
          _yield$con$query8 = (0, _slicedToArray2["default"])(_yield$con$query7, 1);
          _yield$con$query8$ = (0, _slicedToArray2["default"])(_yield$con$query8[0], 1);
          r = _yield$con$query8$[0];
          if (!r) {
            _context16.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(409, "Este archivo ya fue cargado.");
        case 2:
        case "end":
          return _context16.stop();
      }
    }, _callee16);
  }));
  return _sinRepetir.apply(this, arguments);
}
function guardarCarga(_x15, _x16, _x17, _x18) {
  return _guardarCarga.apply(this, arguments);
}
function _guardarCarga() {
  _guardarCarga = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee17(con, req, zona, _ref) {
    var origen, tipo, hash, filas, _yield$con$query9, _yield$con$query0, r;
    return _regenerator["default"].wrap(function (_context17) {
      while (1) switch (_context17.prev = _context17.next) {
        case 0:
          origen = _ref.origen, tipo = _ref.tipo, hash = _ref.hash, filas = _ref.filas;
          _context17.next = 1;
          return con.query("INSERT INTO invprod_archivo (id_origen, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)\n     VALUES (?, ?, ?, ?, 'CARGADO', ?, ?, ?, ?)", [origen.id, zona.id, tipo, zona.ronda, hash, "".concat(tipo, ".xlsx"), JSON.stringify(filas), req.user.id_usuario]);
        case 1:
          _yield$con$query9 = _context17.sent;
          _yield$con$query0 = (0, _slicedToArray2["default"])(_yield$con$query9, 1);
          r = _yield$con$query0[0];
          _context17.next = 2;
          return (0, _auditoria.registrarAuditoria)(con, req, {
            tabla: "invprod_archivo",
            accion: "CARGAR",
            id_registro: r.insertId,
            datos_despues: {
              zona: zona.id,
              tipo: tipo,
              ronda: zona.ronda,
              productos: filas.length
            }
          });
        case 2:
        case "end":
          return _context17.stop();
      }
    }, _callee17);
  }));
  return _guardarCarga.apply(this, arguments);
}
var cambiarEstado = function cambiarEstado(con, zona, estado) {
  var ronda = arguments.length > 3 && arguments[3] !== undefined ? arguments[3] : zona.ronda;
  return con.query("UPDATE invprod_zona SET estado = ?, ronda = ? WHERE id = ?", [estado, ronda, zona.id]);
};
function guardarResultado(_x19, _x20, _x21, _x22, _x23) {
  return _guardarResultado.apply(this, arguments);
}
function _guardarResultado() {
  _guardarResultado = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee18(con, req, zona, ronda, productos) {
    var pendientes, estado;
    return _regenerator["default"].wrap(function (_context18) {
      while (1) switch (_context18.prev = _context18.next) {
        case 0:
          pendientes = productos.filter(function (p) {
            return p["final"] === null;
          }).length;
          _context18.next = 1;
          return con.query("INSERT INTO invprod_resultado (id_zona, ronda, detalle, id_usuario) VALUES (?, ?, ?, ?)", [zona.id, ronda, JSON.stringify(productos), req.user.id_usuario]);
        case 1:
          estado = pendientes ? _reglas.ESTADOS.DIFERENCIAS : _reglas.ESTADOS.VALIDADO;
          _context18.next = 2;
          return cambiarEstado(con, zona, estado, ronda);
        case 2:
          _context18.next = 3;
          return (0, _auditoria.registrarAuditoria)(con, req, {
            tabla: "invprod_resultado",
            accion: ronda === zona.ronda_base ? "COMPARAR" : "VALIDAR_RECONTEO",
            id_registro: zona.id,
            datos_despues: {
              ronda: ronda,
              productos: productos.length,
              pendientes: pendientes
            }
          });
        case 3:
          return _context18.abrupt("return", {
            estado: estado,
            ronda: ronda,
            pendientes: pendientes
          });
        case 4:
        case "end":
          return _context18.stop();
      }
    }, _callee18);
  }));
  return _guardarResultado.apply(this, arguments);
}
var verValidacion = exports.verValidacion = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref2 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
    var _yield$poolBetrost$qu, _yield$poolBetrost$qu2, _yield$poolBetrost$qu3, zona, mp, productos, diferencias, _yield$poolBetrost$qu4, _yield$poolBetrost$qu5, archivos, advertencias, cargado, _t;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _context.next = 1;
          return _mysqlDb["default"].query("SELECT * FROM invprod_zona WHERE id = ?", [req.params.id]);
        case 1:
          _yield$poolBetrost$qu = _context.sent;
          _yield$poolBetrost$qu2 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu, 1);
          _yield$poolBetrost$qu3 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu2[0], 1);
          zona = _yield$poolBetrost$qu3[0];
          if (zona) {
            _context.next = 2;
            break;
          }
          throw new _comun.ErrorDatos(404, "La zona no existe.");
        case 2:
          _context.next = 3;
          return (0, _comun.esMateriaPrima)(_mysqlDb["default"], zona.id);
        case 3:
          mp = _context.sent;
          _context.next = 4;
          return detalleActual(_mysqlDb["default"], zona);
        case 4:
          _t = _context.sent;
          if (_t) {
            _context.next = 5;
            break;
          }
          _t = [];
        case 5:
          productos = _t;
          diferencias = productos.filter(function (p) {
            return p["final"] === null;
          });
          _context.next = 6;
          return _mysqlDb["default"].query("SELECT a.tipo, a.ronda, a.sentido, a.fecha, u.nombre AS usuario,\n            (a.sentido = 'CARGADO' AND a.id_origen IS NULL AND a.tipo IN ('CONTEO_1','CONTEO_2')) AS externo\n     FROM invprod_archivo a LEFT JOIN usuarios u ON u.id_usuario = a.id_usuario\n     WHERE a.id_zona = ? ORDER BY a.id DESC", [zona.id]);
        case 6:
          _yield$poolBetrost$qu4 = _context.sent;
          _yield$poolBetrost$qu5 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu4, 1);
          archivos = _yield$poolBetrost$qu5[0];
          // En Materia Prima la talla es libre y no hay SKU: no se avisa.
          advertencias = mp ? [] : productos.flatMap(function (p) {
            return [].concat((0, _toConsumableArray2["default"])(p.sku === "N/A" ? ["".concat(p.codigo, ": no tiene SKU registrado.")] : []), (0, _toConsumableArray2["default"])(/^\d{2}$/.test(p.talla) ? [] : ["".concat(p.codigo, ": la talla \"").concat(p.talla, "\" no es un n\xFAmero.")]));
          });
          cargado = function cargado(tipo, ronda) {
            return archivos.some(function (a) {
              return a.tipo === tipo && a.ronda === ronda && a.sentido === "CARGADO";
            });
          };
          (0, _browser.success)(req, res, 200, {
            estado: zona.estado,
            ronda: zona.ronda,
            materia: mp,
            archivos: archivos,
            diferencias: diferencias,
            advertencias: advertencias,
            cargados: {
              // Una zona reactivada empieza en ronda_base: los conteos de antes quedan en el historial.
              conteo1: cargado("CONTEO_1", zona.ronda_base),
              conteo2: cargado("CONTEO_2", zona.ronda_base),
              reconteo: cargado("RECONTEO", zona.ronda)
            },
            resumen: {
              total: productos.length,
              sinDiferencia: productos.length - diferencias.length,
              conDiferencia: diferencias.length
            }
          });
        case 7:
        case "end":
          return _context.stop();
      }
    }, _callee);
  }));
  return function (_x24, _x25) {
    return _ref2.apply(this, arguments);
  };
}());
var cargarConteo = exports.cargarConteo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(req, res) {
    var n, tipo, mp, subida, campos, r;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          n = req.params.n;
          if (!(n !== "1" && n !== "2")) {
            _context3.next = 1;
            break;
          }
          throw new _comun.ErrorDatos(400, "El conteo debe ser 1 o 2.");
        case 1:
          tipo = "CONTEO_".concat(n); // Materia Prima solo acepta su propio Excel, siempre con la marca del sistema.
          _context3.next = 2;
          return (0, _comun.esMateriaPrima)(_mysqlDb["default"], req.params.id);
        case 2:
          mp = _context3.sent;
          _context3.next = 3;
          return leerSubida(req, mp ? "CONTEO_MP" : "CONTEO");
        case 3:
          subida = _context3.sent;
          campos = mp ? CAMPOS_CONTEO_MP : CAMPOS_CONTEO;
          _context3.next = 4;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref4 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(con) {
              var _origen$id;
              var zona, origen, filas, ignoradas, _filasExternas, otro;
              return _regenerator["default"].wrap(function (_context2) {
                while (1) switch (_context2.prev = _context2.next) {
                  case 0:
                    _context2.next = 1;
                    return (0, _comun.zonaAbierta)(con, req.params.id);
                  case 1:
                    zona = _context2.sent;
                    if (!(zona.estado !== _reglas.ESTADOS.CONTEOS && zona.estado !== _reglas.ESTADOS.VALIDACION)) {
                      _context2.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona ya fue comparada. Los conteos no se pueden cambiar.");
                  case 2:
                    ignoradas = 0;
                    if (!subida.token) {
                      _context2.next = 5;
                      break;
                    }
                    _context2.next = 3;
                    return origenValido(con, zona, subida.token, tipo);
                  case 3:
                    origen = _context2.sent;
                    if (!(huella(subida.filas, campos) !== huella(origen.filas, campos))) {
                      _context2.next = 4;
                      break;
                    }
                    throw new _comun.ErrorDatos(400, "El archivo fue modificado después de exportarlo.");
                  case 4:
                    filas = mp ? origen.filas : subida.filas;
                    _context2.next = 6;
                    break;
                  case 5:
                    // Inventario Inicial: sin origen. Queda en el historial como externo.
                    origen = {
                      id: null
                    };
                    _filasExternas = filasExternas(subida.filas, zona, n);
                    filas = _filasExternas.filas;
                    ignoradas = _filasExternas.ignoradas;
                  case 6:
                    _context2.next = 7;
                    return sinRepetir(con, zona, subida.hash, (_origen$id = origen.id) !== null && _origen$id !== void 0 ? _origen$id : 0);
                  case 7:
                    _context2.next = 8;
                    return guardarCarga(con, req, zona, {
                      origen: origen,
                      tipo: tipo,
                      hash: subida.hash,
                      filas: filas
                    });
                  case 8:
                    _context2.next = 9;
                    return ultimoCargado(con, zona.id, n === "1" ? "CONTEO_2" : "CONTEO_1", zona.ronda_base);
                  case 9:
                    otro = _context2.sent;
                    _context2.next = 10;
                    return cambiarEstado(con, zona, otro ? _reglas.ESTADOS.VALIDACION : _reglas.ESTADOS.CONTEOS);
                  case 10:
                    return _context2.abrupt("return", {
                      productos: filas.length,
                      ignoradas: ignoradas,
                      externo: !subida.token
                    });
                  case 11:
                  case "end":
                    return _context2.stop();
                }
              }, _callee2);
            }));
            return function (_x28) {
              return _ref4.apply(this, arguments);
            };
          }());
        case 4:
          r = _context3.sent;
          (0, _browser.success)(req, res, 200, r);
        case 5:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return function (_x26, _x27) {
    return _ref3.apply(this, arguments);
  };
}());
var compararConteos = exports.compararConteos = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref5 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(req, res) {
    var r;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          _context5.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref6 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con) {
              var zona, mp, cargas, _i, _arr, n, carga, actuales, campos, cambios, _comparar, iguales, diferencias, errores, _t2;
              return _regenerator["default"].wrap(function (_context4) {
                while (1) switch (_context4.prev = _context4.next) {
                  case 0:
                    _context4.next = 1;
                    return (0, _comun.zonaAbierta)(con, req.params.id);
                  case 1:
                    zona = _context4.sent;
                    if (!(zona.estado === _reglas.ESTADOS.CONTEOS)) {
                      _context4.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "Carga primero los dos conteos.");
                  case 2:
                    if (!(zona.estado !== _reglas.ESTADOS.VALIDACION)) {
                      _context4.next = 3;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona ya fue comparada.");
                  case 3:
                    _context4.next = 4;
                    return (0, _comun.esMateriaPrima)(con, zona.id);
                  case 4:
                    mp = _context4.sent;
                    cargas = [];
                    _i = 0, _arr = [1, 2];
                  case 5:
                    if (!(_i < _arr.length)) {
                      _context4.next = 13;
                      break;
                    }
                    n = _arr[_i];
                    _context4.next = 6;
                    return ultimoCargado(con, zona.id, "CONTEO_".concat(n), zona.ronda_base);
                  case 6:
                    carga = _context4.sent;
                    cargas.push(carga.filas);
                    // Inventario Inicial no guarda lecturas aquí: no hay con qué compararlo.
                    if (!(carga.id_origen === null)) {
                      _context4.next = 7;
                      break;
                    }
                    return _context4.abrupt("continue", 12);
                  case 7:
                    if (!mp) {
                      _context4.next = 9;
                      break;
                    }
                    _context4.next = 8;
                    return (0, _materia.filasConteoMateria)(con, zona, n);
                  case 8:
                    _t2 = _context4.sent;
                    _context4.next = 11;
                    break;
                  case 9:
                    _context4.next = 10;
                    return (0, _comun.filasConteo)(con, zona.id, n);
                  case 10:
                    _t2 = _context4.sent;
                  case 11:
                    actuales = _t2;
                    campos = ["pareja", "codigo", "sku", "cantidad", "talla"];
                    if (!(huella(actuales, campos) !== huella(carga.filas, campos))) {
                      _context4.next = 12;
                      break;
                    }
                    cambios = mp ? " o cambios de UM" : zona.tipo === "TERMINADA" ? " o cambios de talla" : "";
                    throw new _comun.ErrorDatos(409, "Hay lecturas nuevas".concat(cambios, " en el Conteo ").concat(n, ". Exp\xF3rtalo y c\xE1rgalo otra vez."));
                  case 12:
                    _i++;
                    _context4.next = 5;
                    break;
                  case 13:
                    _comparar = _reglas.comparar.apply(void 0, cargas), iguales = _comparar.iguales, diferencias = _comparar.diferencias, errores = _comparar.errores;
                    if (!errores.length) {
                      _context4.next = 14;
                      break;
                    }
                    throw new _comun.ErrorDatos(400, errores.join(" "));
                  case 14:
                    return _context4.abrupt("return", guardarResultado(con, req, zona, zona.ronda_base, [].concat((0, _toConsumableArray2["default"])(iguales.map(function (p) {
                      return _objectSpread(_objectSpread({}, p), {}, {
                        reconteos: [],
                        "final": p.c1
                      });
                    })), (0, _toConsumableArray2["default"])(diferencias.map(function (p) {
                      return _objectSpread(_objectSpread({}, p), {}, {
                        reconteos: [],
                        "final": null
                      });
                    })))));
                  case 15:
                  case "end":
                    return _context4.stop();
                }
              }, _callee4);
            }));
            return function (_x31) {
              return _ref6.apply(this, arguments);
            };
          }());
        case 1:
          r = _context5.sent;
          (0, _browser.success)(req, res, 200, r);
        case 2:
        case "end":
          return _context5.stop();
      }
    }, _callee5);
  }));
  return function (_x29, _x30) {
    return _ref5.apply(this, arguments);
  };
}());
var descargarDiferencias = exports.descargarDiferencias = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref7 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee7(req, res) {
    var buffer;
    return _regenerator["default"].wrap(function (_context7) {
      while (1) switch (_context7.prev = _context7.next) {
        case 0:
          _context7.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref8 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6(con) {
              var zona, filas, token, archivo, _t3, _t4, _t5, _t6;
              return _regenerator["default"].wrap(function (_context6) {
                while (1) switch (_context6.prev = _context6.next) {
                  case 0:
                    _context6.next = 1;
                    return (0, _comun.zonaBloqueada)(con, req.params.id);
                  case 1:
                    zona = _context6.sent;
                    if (!(zona.estado !== _reglas.ESTADOS.DIFERENCIAS && zona.estado !== _reglas.ESTADOS.RECONTEO)) {
                      _context6.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona no tiene diferencias para descargar.");
                  case 2:
                    _context6.next = 3;
                    return detalleActual(con, zona);
                  case 3:
                    filas = _context6.sent.filter(function (p) {
                      return p["final"] === null;
                    }).map(function (_ref9) {
                      var codigo = _ref9.codigo,
                        sku = _ref9.sku,
                        talla = _ref9.talla,
                        diferencia = _ref9.diferencia;
                      return {
                        codigo: codigo,
                        sku: sku,
                        talla: talla,
                        diferencia: diferencia
                      };
                    });
                    token = (0, _nodeCrypto.randomUUID)();
                    _t3 = _excel.crearDiferencias;
                    _t4 = token;
                    _t5 = filas;
                    _context6.next = 4;
                    return (0, _comun.esMateriaPrima)(con, zona.id);
                  case 4:
                    _t6 = _context6.sent;
                    _context6.next = 5;
                    return _t3({
                      token: _t4,
                      filas: _t5,
                      materia: _t6
                    });
                  case 5:
                    archivo = _context6.sent;
                    _context6.next = 6;
                    return con.query("INSERT INTO invprod_archivo (token, id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)\n       VALUES (?, ?, 'DIFERENCIAS', ?, 'EXPORTADO', ?, 'Diferencias.xlsx', ?, ?)", [token, zona.id, zona.ronda, sha(archivo), JSON.stringify(filas), req.user.id_usuario]);
                  case 6:
                    _context6.next = 7;
                    return cambiarEstado(con, zona, _reglas.ESTADOS.RECONTEO);
                  case 7:
                    return _context6.abrupt("return", archivo);
                  case 8:
                  case "end":
                    return _context6.stop();
                }
              }, _callee6);
            }));
            return function (_x34) {
              return _ref8.apply(this, arguments);
            };
          }());
        case 1:
          buffer = _context7.sent;
          res.type(_controllerInvprodCaptura.MIME_XLSX).send(buffer);
        case 2:
        case "end":
          return _context7.stop();
      }
    }, _callee7);
  }));
  return function (_x32, _x33) {
    return _ref7.apply(this, arguments);
  };
}());
var cargarReconteo = exports.cargarReconteo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref0 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee9(req, res) {
    var mp, _yield$leerSubida, token, filas, hash;
    return _regenerator["default"].wrap(function (_context9) {
      while (1) switch (_context9.prev = _context9.next) {
        case 0:
          _context9.next = 1;
          return (0, _comun.esMateriaPrima)(_mysqlDb["default"], req.params.id);
        case 1:
          mp = _context9.sent;
          _context9.next = 2;
          return leerSubida(req, mp ? "RECONTEO_MP" : "RECONTEO");
        case 2:
          _yield$leerSubida = _context9.sent;
          token = _yield$leerSubida.token;
          filas = _yield$leerSubida.filas;
          hash = _yield$leerSubida.hash;
          _context9.next = 3;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref1 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee8(con) {
              var zona, origen, _t7;
              return _regenerator["default"].wrap(function (_context8) {
                while (1) switch (_context8.prev = _context8.next) {
                  case 0:
                    _context8.next = 1;
                    return (0, _comun.zonaAbierta)(con, req.params.id);
                  case 1:
                    zona = _context8.sent;
                    _context8.next = 2;
                    return origenValido(con, zona, token, "DIFERENCIAS");
                  case 2:
                    origen = _context8.sent;
                    if (!(zona.estado !== _reglas.ESTADOS.RECONTEO)) {
                      _context8.next = 3;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona no espera un reconteo.");
                  case 3:
                    if (!(huella(filas, CAMPOS_DIF) !== huella(origen.filas, CAMPOS_DIF))) {
                      _context8.next = 4;
                      break;
                    }
                    throw new _comun.ErrorDatos(400, "El archivo fue modificado. Solo se puede escribir en Cantidad.");
                  case 4:
                    _context8.next = 5;
                    return sinRepetir(con, zona, hash, 0);
                  case 5:
                    _t7 = req.query.reemplazar !== "1";
                    if (!_t7) {
                      _context8.next = 7;
                      break;
                    }
                    _context8.next = 6;
                    return ultimoCargado(con, zona.id, "RECONTEO", zona.ronda);
                  case 6:
                    _t7 = _context8.sent;
                  case 7:
                    if (!_t7) {
                      _context8.next = 8;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "Ya hay un reconteo cargado en esta ronda.");
                  case 8:
                    _context8.next = 9;
                    return guardarCarga(con, req, zona, {
                      origen: origen,
                      tipo: "RECONTEO",
                      hash: hash,
                      filas: filas
                    });
                  case 9:
                  case "end":
                    return _context8.stop();
                }
              }, _callee8);
            }));
            return function (_x37) {
              return _ref1.apply(this, arguments);
            };
          }());
        case 3:
          (0, _browser.success)(req, res, 200, {
            productos: filas.length
          });
        case 4:
        case "end":
          return _context9.stop();
      }
    }, _callee9);
  }));
  return function (_x35, _x36) {
    return _ref0.apply(this, arguments);
  };
}());
var validarReconteo = exports.validarReconteo = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref10 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee1(req, res) {
    var r;
    return _regenerator["default"].wrap(function (_context1) {
      while (1) switch (_context1.prev = _context1.next) {
        case 0:
          _context1.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref11 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee0(con) {
              var zona, carga, productos, pendientes, actual, anterior, finales;
              return _regenerator["default"].wrap(function (_context0) {
                while (1) switch (_context0.prev = _context0.next) {
                  case 0:
                    _context0.next = 1;
                    return (0, _comun.zonaAbierta)(con, req.params.id);
                  case 1:
                    zona = _context0.sent;
                    if (!(zona.estado !== _reglas.ESTADOS.RECONTEO)) {
                      _context0.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona no espera un reconteo.");
                  case 2:
                    _context0.next = 3;
                    return ultimoCargado(con, zona.id, "RECONTEO", zona.ronda);
                  case 3:
                    carga = _context0.sent;
                    if (carga) {
                      _context0.next = 4;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "Carga primero el archivo de reconteo.");
                  case 4:
                    _context0.next = 5;
                    return detalleActual(con, zona);
                  case 5:
                    productos = _context0.sent;
                    pendientes = productos.filter(function (p) {
                      return p["final"] === null;
                    });
                    actual = new Map(carga.filas.map(function (f) {
                      return [(0, _reglas.clave)(f), f.cantidad];
                    }));
                    anterior = new Map(pendientes.map(function (p) {
                      var _p$reconteos$filter$a;
                      return [(0, _reglas.clave)(p), (_p$reconteos$filter$a = p.reconteos.filter(function (x) {
                        return x !== null;
                      }).at(-1)) !== null && _p$reconteos$filter$a !== void 0 ? _p$reconteos$filter$a : null];
                    }));
                    finales = new Map((0, _reglas.resolver)(pendientes, actual, anterior).resueltas.map(function (p) {
                      return [(0, _reglas.clave)(p), p["final"]];
                    }));
                    return _context0.abrupt("return", guardarResultado(con, req, zona, zona.ronda + 1, productos.map(function (p) {
                      var _actual$get, _finales$get;
                      return p["final"] !== null ? p : _objectSpread(_objectSpread({}, p), {}, {
                        reconteos: [].concat((0, _toConsumableArray2["default"])(p.reconteos), [(_actual$get = actual.get((0, _reglas.clave)(p))) !== null && _actual$get !== void 0 ? _actual$get : null]),
                        "final": (_finales$get = finales.get((0, _reglas.clave)(p))) !== null && _finales$get !== void 0 ? _finales$get : null
                      });
                    })));
                  case 6:
                  case "end":
                    return _context0.stop();
                }
              }, _callee0);
            }));
            return function (_x40) {
              return _ref11.apply(this, arguments);
            };
          }());
        case 1:
          r = _context1.sent;
          (0, _browser.success)(req, res, 200, r);
        case 2:
        case "end":
          return _context1.stop();
      }
    }, _callee1);
  }));
  return function (_x38, _x39) {
    return _ref10.apply(this, arguments);
  };
}());
var descargarFinal = exports.descargarFinal = (0, _comun.ruta)(/*#__PURE__*/function () {
  var _ref12 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee11(req, res) {
    var buffer;
    return _regenerator["default"].wrap(function (_context11) {
      while (1) switch (_context11.prev = _context11.next) {
        case 0:
          _context11.next = 1;
          return (0, _comun.transaccion)(_mysqlDb["default"], /*#__PURE__*/function () {
            var _ref13 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee10(con) {
              var zona, mp, filas, info, archivo;
              return _regenerator["default"].wrap(function (_context10) {
                while (1) switch (_context10.prev = _context10.next) {
                  case 0:
                    _context10.next = 1;
                    return (0, _comun.zonaBloqueada)(con, req.params.id);
                  case 1:
                    zona = _context10.sent;
                    if (!(zona.estado !== _reglas.ESTADOS.VALIDADO)) {
                      _context10.next = 2;
                      break;
                    }
                    throw new _comun.ErrorDatos(409, "La zona todavía no está validada.");
                  case 2:
                    _context10.next = 3;
                    return (0, _comun.esMateriaPrima)(con, zona.id);
                  case 3:
                    mp = _context10.sent;
                    _context10.next = 4;
                    return detalleActual(con, zona);
                  case 4:
                    filas = _context10.sent;
                    if (!mp) {
                      _context10.next = 6;
                      break;
                    }
                    _context10.next = 5;
                    return (0, _materia.infoMateria)(con, zona.id_inventario, zona.id, filas.map(function (f) {
                      return f.codigo;
                    }));
                  case 5:
                    info = _context10.sent;
                    filas = filas.map(function (f) {
                      var _info$get = info.get(f.codigo),
                        referencia = _info$get.referencia,
                        descripcion = _info$get.descripcion;
                      return _objectSpread(_objectSpread({}, f), {}, {
                        referencia: referencia,
                        descripcion: descripcion
                      });
                    });
                  case 6:
                    _context10.next = 7;
                    return (0, _excel.crearFinal)(filas, mp);
                  case 7:
                    archivo = _context10.sent;
                    _context10.next = 8;
                    return con.query("INSERT INTO invprod_archivo (id_zona, tipo, ronda, sentido, sha256, nombre, filas, id_usuario)\n       VALUES (?, 'FINAL', ?, 'EXPORTADO', ?, 'Inventario_OK.xlsx', ?, ?)", [zona.id, zona.ronda, sha(archivo), JSON.stringify(filas), req.user.id_usuario]);
                  case 8:
                    return _context10.abrupt("return", archivo);
                  case 9:
                  case "end":
                    return _context10.stop();
                }
              }, _callee10);
            }));
            return function (_x43) {
              return _ref13.apply(this, arguments);
            };
          }());
        case 1:
          buffer = _context11.sent;
          res.type(_controllerInvprodCaptura.MIME_XLSX).send(buffer);
        case 2:
        case "end":
          return _context11.stop();
      }
    }, _callee11);
  }));
  return function (_x41, _x42) {
    return _ref12.apply(this, arguments);
  };
}());