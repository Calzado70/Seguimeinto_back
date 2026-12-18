"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.crearConteo = crearConteo;
exports.crearDiferencias = crearDiferencias;
exports.crearFinal = crearFinal;
exports.leer = leer;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _typeof2 = _interopRequireDefault(require("@babel/runtime/helpers/typeof"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _nodeCrypto = require("node:crypto");
var _exceljs = _interopRequireDefault(require("exceljs"));
var _reglas = require("./reglas.js");
function _createForOfIteratorHelper(r, e) { var t = "undefined" != typeof Symbol && r[Symbol.iterator] || r["@@iterator"]; if (!t) { if (Array.isArray(r) || (t = _unsupportedIterableToArray(r)) || e && r && "number" == typeof r.length) { t && (r = t); var _n = 0, F = function F() {}; return { s: F, n: function n() { return _n >= r.length ? { done: !0 } : { done: !1, value: r[_n++] }; }, e: function e(r) { throw r; }, f: F }; } throw new TypeError("Invalid attempt to iterate non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method."); } var o, a = !0, u = !1; return { s: function s() { t = t.call(r); }, n: function n() { var r = t.next(); return a = r.done, r; }, e: function e(r) { u = !0, o = r; }, f: function f() { try { a || null == t["return"] || t["return"](); } finally { if (u) throw o; } } }; }
function _unsupportedIterableToArray(r, a) { if (r) { if ("string" == typeof r) return _arrayLikeToArray(r, a); var t = {}.toString.call(r).slice(8, -1); return "Object" === t && r.constructor && (t = r.constructor.name), "Map" === t || "Set" === t ? Array.from(r) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? _arrayLikeToArray(r, a) : void 0; } }
function _arrayLikeToArray(r, a) { (null == a || a > r.length) && (a = r.length); for (var e = 0, n = Array(a); e < a; e++) n[e] = r[e]; return n; } /* Gian Carlos ADSO */
var COLUMNAS = {
  CONTEO: ["Pareja", "Conteo", "Zona", "sku", "Referencia", "Codigo", "Talla", "Cantidad", "Fecha"],
  RECONTEO: ["Código de barras", "SKU", "Talla", "Diferencia", "Cantidad"],
  FINAL: ["Código de barras", "SKU", "Talla", "Cantidad final validada"],
  // Materia Prima: la UM ocupa el lugar del SKU.
  CONTEO_MP: ["Pareja", "Conteo", "Zona", "Codigo", "Referencia", "Descripción", "Talla", "UM Compra", "Cantidad", "Fecha"],
  // Conteos exportados antes de tener catálogo: todavía se pueden cargar.
  CONTEO_MP_ANTES: ["Pareja", "Conteo", "Zona", "Codigo", "Unidad", "Talla", "Cantidad", "Fecha"],
  RECONTEO_MP: ["Código de barras", "Unidad", "Talla", "Diferencia", "Cantidad"],
  FINAL_MP: ["Código de barras", "Referencia", "Descripción", "Talla", "UM Compra", "Cantidad final validada"]
};
var TEXTO = new Set(["Pareja", "Conteo", "Zona", "sku", "SKU", "Referencia", "Codigo", "Código de barras", "Talla", "Fecha", "Unidad", "Descripción", "UM Compra"]);
function hojaNueva(nombre, columnas) {
  var libro = new _exceljs["default"].Workbook();
  var hoja = libro.addWorksheet(nombre);
  hoja.columns = columnas.map(function (c) {
    return {
      header: c,
      key: c,
      width: Math.max(14, c.length + 4)
    };
  });
  hoja.getRow(1).font = {
    bold: true
  };
  hoja.views = [{
    state: "frozen",
    ySplit: 1
  }];
  return {
    libro: libro,
    hoja: hoja
  };
}
function llenar(hoja, columnas, filas) {
  var _iterator = _createForOfIteratorHelper(filas),
    _step;
  try {
    var _loop = function _loop() {
      var valores = _step.value;
      var fila = hoja.addRow(valores);
      columnas.forEach(function (c, i) {
        if (TEXTO.has(c)) fila.getCell(i + 1).numFmt = "@"; // Excel no quita ceros
      });
    };
    for (_iterator.s(); !(_step = _iterator.n()).done;) {
      _loop();
    }
  } catch (err) {
    _iterator.e(err);
  } finally {
    _iterator.f();
  }
}
function marcar(libro, token) {
  var meta = libro.addWorksheet("_meta", {
    state: "veryHidden"
  });
  meta.getCell("A1").value = token;
}
var aBuffer = /*#__PURE__*/function () {
  var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(libro) {
    var _t;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _t = Buffer;
          _context.next = 1;
          return libro.xlsx.writeBuffer();
        case 1:
          return _context.abrupt("return", _t.from.call(_t, _context.sent));
        case 2:
        case "end":
          return _context.stop();
      }
    }, _callee);
  }));
  return function aBuffer(_x) {
    return _ref.apply(this, arguments);
  };
}();
function crearConteo(_x2) {
  return _crearConteo.apply(this, arguments);
}
function _crearConteo() {
  _crearConteo = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(_ref2) {
    var token, filas, _ref2$materia, materia, columnas, _hojaNueva, libro, hoja;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          token = _ref2.token, filas = _ref2.filas, _ref2$materia = _ref2.materia, materia = _ref2$materia === void 0 ? false : _ref2$materia;
          columnas = materia ? COLUMNAS.CONTEO_MP : COLUMNAS.CONTEO;
          _hojaNueva = hojaNueva("Inventario", columnas), libro = _hojaNueva.libro, hoja = _hojaNueva.hoja;
          llenar(hoja, columnas, filas.map(function (f) {
            return materia ? [f.pareja, "Conteo ".concat(f.conteo), f.zona, f.codigo, f.referencia, f.descripcion, f.talla, f.sku, f.cantidad, f.fecha] : [f.pareja, "Conteo ".concat(f.conteo), f.zona, f.sku, f.referencia, f.codigo, f.talla, f.cantidad, f.fecha];
          }));
          marcar(libro, token);
          return _context2.abrupt("return", aBuffer(libro));
        case 1:
        case "end":
          return _context2.stop();
      }
    }, _callee2);
  }));
  return _crearConteo.apply(this, arguments);
}
function crearDiferencias(_x3) {
  return _crearDiferencias.apply(this, arguments);
}
function _crearDiferencias() {
  _crearDiferencias = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(_ref3) {
    var token, filas, _ref3$materia, materia, columnas, _hojaNueva2, libro, hoja, i, celda;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          token = _ref3.token, filas = _ref3.filas, _ref3$materia = _ref3.materia, materia = _ref3$materia === void 0 ? false : _ref3$materia;
          columnas = materia ? COLUMNAS.RECONTEO_MP : COLUMNAS.RECONTEO;
          _hojaNueva2 = hojaNueva("Reconteo", columnas), libro = _hojaNueva2.libro, hoja = _hojaNueva2.hoja;
          llenar(hoja, columnas, filas.map(function (f) {
            return [f.codigo, f.sku, f.talla, f.diferencia, null];
          }));
          for (i = 2; i <= hoja.rowCount; i++) {
            celda = hoja.getRow(i).getCell(5);
            celda.protection = {
              locked: false
            };
            celda.fill = {
              type: "pattern",
              pattern: "solid",
              fgColor: {
                argb: "FFFFF9C4"
              }
            };
          }
          // Clave aleatoria que nadie conoce: evita cambios por error.
          // La defensa real es que el servidor compara con lo que guardó.
          _context3.next = 1;
          return hoja.protect((0, _nodeCrypto.randomUUID)(), {
            selectLockedCells: true,
            selectUnlockedCells: true,
            spinCount: 1000
          });
        case 1:
          marcar(libro, token);
          return _context3.abrupt("return", aBuffer(libro));
        case 2:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return _crearDiferencias.apply(this, arguments);
}
function crearFinal(_x4) {
  return _crearFinal.apply(this, arguments);
}
function _crearFinal() {
  _crearFinal = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(filas) {
    var materia,
      columnas,
      _hojaNueva3,
      libro,
      hoja,
      _args4 = arguments;
    return _regenerator["default"].wrap(function (_context4) {
      while (1) switch (_context4.prev = _context4.next) {
        case 0:
          materia = _args4.length > 1 && _args4[1] !== undefined ? _args4[1] : false;
          columnas = materia ? COLUMNAS.FINAL_MP : COLUMNAS.FINAL;
          _hojaNueva3 = hojaNueva("Inventario OK", columnas), libro = _hojaNueva3.libro, hoja = _hojaNueva3.hoja;
          llenar(hoja, columnas, filas.map(function (f) {
            return materia ? [f.codigo, f.referencia, f.descripcion, f.talla, f.sku, f["final"]] : [f.codigo, f.sku, f.talla, f["final"]];
          }));
          return _context4.abrupt("return", aBuffer(libro));
        case 1:
        case "end":
          return _context4.stop();
      }
    }, _callee4);
  }));
  return _crearFinal.apply(this, arguments);
}
function texto(celda, donde) {
  var v = celda.value;
  if (v === null || v === undefined) return "";
  if (typeof v === "string") return v.trim();
  if (v.richText) return v.richText.map(function (t) {
    return t.text;
  }).join("").trim();
  throw new Error("".concat(donde, ": debe ser texto. Excel lo cambi\xF3; descarga el archivo otra vez."));
}

/**
 * Para Excel sin marca (Inventario Inicial): si alguien lo abrió y guardó en
 * Excel, los códigos y tallas quedan como números y la fecha como fecha.
 */
function textoFlexible(celda, donde) {
  var v = celda.value;
  if (typeof v === "number" && Number.isFinite(v)) return Number.isInteger(v) ? v.toFixed(0) : String(v);
  if (v instanceof Date) return v.toISOString().slice(0, 10);
  return texto(celda, donde);
}
function numero(celda, donde, tresDecimales) {
  var v = celda.value;
  if (v !== null && (0, _typeof2["default"])(v) === "object" && !v.richText) {
    throw new Error("".concat(donde, ": escribe solo un n\xFAmero, sin f\xF3rmulas."));
  }
  try {
    return (0, _reglas.normalizarCantidad)(v !== null && v !== void 0 && v.richText ? texto(celda, donde) : v, tresDecimales);
  } catch (e) {
    throw new Error("".concat(donde, ": ").concat(e.message));
  }
}

/**
 * Lee un Excel del sistema. Lanza Error con un mensaje claro.
 * En CONTEO, `token` vacío significa que no trae la marca de Producción.
 */
function leer(_x5, _x6) {
  return _leer.apply(this, arguments);
}
function _leer() {
  _leer = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(buffer, tipo) {
    var _meta$getCell$value;
    var libro, meta, token, hoja, columnas, filas, _loop2, i, _t2;
    return _regenerator["default"].wrap(function (_context6) {
      while (1) switch (_context6.prev = _context6.next) {
        case 0:
          libro = new _exceljs["default"].Workbook();
          _context6.prev = 1;
          _context6.next = 2;
          return libro.xlsx.load(buffer);
        case 2:
          _context6.next = 4;
          break;
        case 3:
          _context6.prev = 3;
          _t2 = _context6["catch"](1);
          throw new Error("El archivo está dañado o no es un Excel .xlsx.");
        case 4:
          meta = libro.getWorksheet("_meta");
          token = meta ? String((_meta$getCell$value = meta.getCell("A1").value) !== null && _meta$getCell$value !== void 0 ? _meta$getCell$value : "") : ""; // Un conteo sin marca puede venir de Inventario Inicial: lo decide quien llama.
          if (!(!token && tipo !== "CONTEO")) {
            _context6.next = 5;
            break;
          }
          throw new Error("El archivo no fue generado por Inventario Producción.");
        case 5:
          hoja = libro.worksheets.find(function (h) {
            return h.name !== "_meta";
          });
          if (hoja) {
            _context6.next = 6;
            break;
          }
          throw new Error("El archivo no tiene datos.");
        case 6:
          if (tipo === "CONTEO_MP" && hoja.getRow(1).getCell(5).value === "Unidad") tipo = "CONTEO_MP_ANTES";
          columnas = COLUMNAS[tipo];
          columnas.forEach(function (c, i) {
            var titulo = "";
            try {
              titulo = texto(hoja.getRow(1).getCell(i + 1), "Título");
            } catch (_unused2) {/* no coincide */}
            if (titulo !== c) {
              throw new Error("Falta la columna \"".concat(c, "\". Carga el archivo que corresponde a este paso."));
            }
          });
          filas = [];
          _loop2 = /*#__PURE__*/_regenerator["default"].mark(function _loop2(i) {
            var fila, vacia, t, n, d;
            return _regenerator["default"].wrap(function (_context5) {
              while (1) switch (_context5.prev = _context5.next) {
                case 0:
                  fila = hoja.getRow(i);
                  vacia = columnas.every(function (_, j) {
                    var v = fila.getCell(j + 1).value;
                    return v === null || v === undefined || v === "";
                  });
                  if (!vacia) {
                    _context5.next = 1;
                    break;
                  }
                  return _context5.abrupt("return", 1);
                case 1:
                  t = function t(j) {
                    return (token ? texto : textoFlexible)(fila.getCell(j), "Fila ".concat(i, ", ").concat(columnas[j - 1]));
                  };
                  n = function n(j) {
                    return numero(fila.getCell(j), "Fila ".concat(i, ", ").concat(columnas[j - 1]), tipo.includes("_MP"));
                  };
                  if (!(tipo === "CONTEO_MP")) {
                    _context5.next = 2;
                    break;
                  }
                  filas.push({
                    pareja: t(1),
                    conteo: Number(t(2).replace("Conteo ", "")),
                    zona: t(3),
                    codigo: t(4),
                    referencia: t(5),
                    descripcion: t(6),
                    talla: t(7),
                    sku: t(8),
                    cantidad: n(9),
                    fecha: t(10)
                  });
                  _context5.next = 6;
                  break;
                case 2:
                  if (!(tipo === "CONTEO_MP_ANTES")) {
                    _context5.next = 3;
                    break;
                  }
                  filas.push({
                    pareja: t(1),
                    conteo: Number(t(2).replace("Conteo ", "")),
                    zona: t(3),
                    codigo: t(4),
                    sku: t(5),
                    talla: t(6),
                    cantidad: n(7),
                    fecha: t(8)
                  });
                  _context5.next = 6;
                  break;
                case 3:
                  if (!(tipo === "CONTEO")) {
                    _context5.next = 4;
                    break;
                  }
                  filas.push({
                    pareja: t(1),
                    conteo: Number(t(2).replace("Conteo ", "")),
                    zona: t(3),
                    sku: t(4),
                    referencia: t(5),
                    codigo: t(6),
                    talla: t(7),
                    cantidad: n(8),
                    fecha: t(9)
                  });
                  _context5.next = 6;
                  break;
                case 4:
                  d = fila.getCell(4).value;
                  if (!(typeof d !== "number")) {
                    _context5.next = 5;
                    break;
                  }
                  throw new Error("Fila ".concat(i, ", Diferencia: fue modificada."));
                case 5:
                  filas.push({
                    codigo: t(1),
                    sku: t(2),
                    talla: t(3),
                    diferencia: d,
                    cantidad: n(5)
                  });
                case 6:
                case "end":
                  return _context5.stop();
              }
            }, _loop2);
          });
          i = 2;
        case 7:
          if (!(i <= hoja.rowCount)) {
            _context6.next = 10;
            break;
          }
          return _context6.delegateYield(_loop2(i), "t0", 8);
        case 8:
          if (!_context6.t0) {
            _context6.next = 9;
            break;
          }
          return _context6.abrupt("continue", 9);
        case 9:
          i++;
          _context6.next = 7;
          break;
        case 10:
          return _context6.abrupt("return", {
            token: token,
            filas: filas
          });
        case 11:
        case "end":
          return _context6.stop();
      }
    }, _callee5, null, [[1, 3]]);
  }));
  return _leer.apply(this, arguments);
}