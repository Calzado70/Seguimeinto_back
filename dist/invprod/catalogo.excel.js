"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.leerCatalogo = leerCatalogo;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _toConsumableArray2 = _interopRequireDefault(require("@babel/runtime/helpers/toConsumableArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _exceljs = _interopRequireDefault(require("exceljs"));
var _reglas = require("./reglas.js");
var _materia = require("./materia.js");
/* Gian Carlos ADSO */
// Lee el Excel del catálogo de Materia Prima. Todo o nada: si hay errores, no se importa.

var MAX_FILAS = 50000;
var MAX_ERRORES = 10;
var COLUMNAS = [{
  campo: "referencia",
  titulo: "Referencia",
  largo: 150,
  nombres: ["referencia"]
}, {
  campo: "codigo",
  titulo: "Código de barras",
  largo: 50,
  nombres: ["codigobarraprincipal", "codigodebarras", "codigobarras", "codigobarra", "codigodebarrasprincipal"]
}, {
  campo: "descripcion",
  titulo: "Desc. item",
  largo: 200,
  nombres: ["descitem", "descripcionitem", "descripcion", "descripciondelarticulo"]
}, {
  campo: "talla",
  titulo: "Talla",
  largo: 10,
  nombres: ["talla"]
}, {
  campo: "um",
  titulo: "UM compra",
  largo: 20,
  nombres: ["umcompra", "umdecompra", "unidaddecompra"]
}];
var compacto = function compacto(t) {
  return String(t !== null && t !== void 0 ? t : "").normalize("NFD").toLowerCase().replace(/[^a-z0-9]/g, "");
};
function textoCelda(v) {
  if (v === null || v === undefined) return "";
  if (typeof v === "string") return v.replace(/\s+/g, " ").trim();
  if (typeof v === "number") return Number.isInteger(v) ? v.toFixed(0) : String(v);
  if (v.richText) return v.richText.map(function (t) {
    return t.text;
  }).join("").replace(/\s+/g, " ").trim();
  throw new Error("debe ser texto, sin fórmulas ni fechas");
}
function titulos(hoja) {
  var mapa = new Map();
  hoja.getRow(1).eachCell(function (celda, n) {
    var t = "";
    try {
      t = compacto(textoCelda(celda.value));
    } catch (_unused) {
      return;
    }
    var c = COLUMNAS.find(function (x) {
      return x.nombres.includes(t);
    });
    if (c && !mapa.has(c.campo)) mapa.set(c.campo, n);
  });
  return mapa;
}

/** Devuelve { filas, numericos }. Lanza Error con un mensaje claro. */
function leerCatalogo(_x) {
  return _leerCatalogo.apply(this, arguments);
}
function _leerCatalogo() {
  _leerCatalogo = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(buffer) {
    var libro, hojas, _ref, hoja, columnas, faltan, productos, errores, numericos, _loop, i, mas, _t2;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          libro = new _exceljs["default"].Workbook();
          _context2.prev = 1;
          _context2.next = 2;
          return libro.xlsx.load(buffer);
        case 2:
          _context2.next = 4;
          break;
        case 3:
          _context2.prev = 3;
          _t2 = _context2["catch"](1);
          throw new Error("El archivo está dañado o no es un Excel .xlsx.");
        case 4:
          hojas = libro.worksheets.map(function (hoja) {
            return {
              hoja: hoja,
              columnas: titulos(hoja)
            };
          });
          _ref = hojas.sort(function (a, b) {
            return b.columnas.size - a.columnas.size;
          })[0] || {}, hoja = _ref.hoja, columnas = _ref.columnas;
          if (hoja) {
            _context2.next = 5;
            break;
          }
          throw new Error("El archivo no tiene datos.");
        case 5:
          faltan = COLUMNAS.filter(function (c) {
            return !columnas.has(c.campo);
          }).map(function (c) {
            return c.titulo;
          });
          if (!faltan.length) {
            _context2.next = 6;
            break;
          }
          throw new Error("Faltan columnas en la primera fila: ".concat(faltan.join(", "), "."));
        case 6:
          if (!(hoja.rowCount > MAX_FILAS + 1)) {
            _context2.next = 7;
            break;
          }
          throw new Error("El cat\xE1logo admite m\xE1ximo ".concat(MAX_FILAS, " filas."));
        case 7:
          productos = new Map();
          errores = [];
          numericos = 0;
          _loop = /*#__PURE__*/_regenerator["default"].mark(function _loop(i) {
            var valores, fila, original, otra, _t;
            return _regenerator["default"].wrap(function (_context) {
              while (1) switch (_context.prev = _context.next) {
                case 0:
                  valores = COLUMNAS.map(function (c) {
                    return hoja.getRow(i).getCell(columnas.get(c.campo)).value;
                  });
                  if (!valores.every(function (v) {
                    return v === null || v === undefined || v === "";
                  })) {
                    _context.next = 1;
                    break;
                  }
                  return _context.abrupt("return", 1);
                case 1:
                  fila = {};
                  _context.prev = 2;
                  COLUMNAS.forEach(function (c, j) {
                    var t;
                    try {
                      t = textoCelda(valores[j]);
                    } catch (e) {
                      throw new Error("".concat(c.titulo, " ").concat(e.message));
                    }
                    if (t.length > c.largo) throw new Error("".concat(c.titulo, " tiene m\xE1s de ").concat(c.largo, " caracteres"));
                    fila[c.campo] = t;
                  });
                  original = valores[COLUMNAS.findIndex(function (c) {
                    return c.campo === "codigo";
                  })];
                  if (!(typeof original === "number")) {
                    _context.next = 4;
                    break;
                  }
                  if (!(!Number.isInteger(original) || original < 0 || original >= 1e15)) {
                    _context.next = 3;
                    break;
                  }
                  throw new Error("el código de barras debe estar como texto: Excel ya lo alteró");
                case 3:
                  numericos++;
                case 4:
                  fila.codigo = (0, _reglas.normalizarCodigo)(fila.codigo);
                  if (!(fila.codigo.length < 3)) {
                    _context.next = 5;
                    break;
                  }
                  throw new Error("falta el código de barras o no es válido");
                case 5:
                  fila.talla = (fila.talla || _materia.NA).toUpperCase();
                  fila.um = (fila.um || _materia.NA).toUpperCase();
                  fila.referencia || (fila.referencia = _materia.NA);
                  fila.descripcion || (fila.descripcion = _materia.NA);
                  otra = productos.get(fila.codigo);
                  if (!(otra && ["referencia", "descripcion", "talla", "um"].some(function (c) {
                    return otra[c] !== fila[c];
                  }))) {
                    _context.next = 6;
                    break;
                  }
                  throw new Error("el c\xF3digo ".concat(fila.codigo, " est\xE1 repetido con datos distintos"));
                case 6:
                  productos.set(fila.codigo, fila);
                  _context.next = 8;
                  break;
                case 7:
                  _context.prev = 7;
                  _t = _context["catch"](2);
                  errores.push("Fila ".concat(i, ": ").concat(_t.message, "."));
                case 8:
                case "end":
                  return _context.stop();
              }
            }, _loop, null, [[2, 7]]);
          });
          i = 2;
        case 8:
          if (!(i <= hoja.rowCount)) {
            _context2.next = 11;
            break;
          }
          return _context2.delegateYield(_loop(i), "t0", 9);
        case 9:
          if (!_context2.t0) {
            _context2.next = 10;
            break;
          }
          return _context2.abrupt("continue", 10);
        case 10:
          i++;
          _context2.next = 8;
          break;
        case 11:
          if (!errores.length) {
            _context2.next = 12;
            break;
          }
          mas = errores.length > MAX_ERRORES ? " Y ".concat(errores.length - MAX_ERRORES, " error(es) m\xE1s.") : "";
          throw new Error("No se import\xF3 nada. ".concat(errores.slice(0, MAX_ERRORES).join(" ")).concat(mas));
        case 12:
          if (productos.size) {
            _context2.next = 13;
            break;
          }
          throw new Error("El archivo no tiene productos.");
        case 13:
          return _context2.abrupt("return", {
            filas: (0, _toConsumableArray2["default"])(productos.values()),
            numericos: numericos
          });
        case 14:
        case "end":
          return _context2.stop();
      }
    }, _callee, null, [[1, 3]]);
  }));
  return _leerCatalogo.apply(this, arguments);
}