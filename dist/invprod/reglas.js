"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.ESTADOS = void 0;
exports.agrupar = agrupar;
exports.comparar = comparar;
exports.decimas = void 0;
exports.normalizarCantidad = normalizarCantidad;
exports.normalizarCodigo = normalizarCodigo;
exports.resolver = resolver;
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _toConsumableArray2 = _interopRequireDefault(require("@babel/runtime/helpers/toConsumableArray"));
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; }
function _createForOfIteratorHelper(r, e) { var t = "undefined" != typeof Symbol && r[Symbol.iterator] || r["@@iterator"]; if (!t) { if (Array.isArray(r) || (t = _unsupportedIterableToArray(r)) || e && r && "number" == typeof r.length) { t && (r = t); var _n = 0, F = function F() {}; return { s: F, n: function n() { return _n >= r.length ? { done: !0 } : { done: !1, value: r[_n++] }; }, e: function e(r) { throw r; }, f: F }; } throw new TypeError("Invalid attempt to iterate non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method."); } var o, a = !0, u = !1; return { s: function s() { t = t.call(r); }, n: function n() { var r = t.next(); return a = r.done, r; }, e: function e(r) { u = !0, o = r; }, f: function f() { try { a || null == t["return"] || t["return"](); } finally { if (u) throw o; } } }; }
function _unsupportedIterableToArray(r, a) { if (r) { if ("string" == typeof r) return _arrayLikeToArray(r, a); var t = {}.toString.call(r).slice(8, -1); return "Object" === t && r.constructor && (t = r.constructor.name), "Map" === t || "Set" === t ? Array.from(r) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? _arrayLikeToArray(r, a) : void 0; } }
function _arrayLikeToArray(r, a) { (null == a || a > r.length) && (a = r.length); for (var e = 0, n = Array(a); e < a; e++) n[e] = r[e]; return n; }
/* Gian Carlos ADSO */
// Reglas de Inventario Producción. Sin base de datos, para poder probarlas solas.

var ESTADOS = exports.ESTADOS = {
  CONTEOS: "Pendiente de conteos",
  VALIDACION: "Pendiente de validación",
  DIFERENCIAS: "Con diferencias",
  RECONTEO: "Pendiente de reconteo",
  VALIDADO: "Validado correctamente"
};
var CANTIDAD_MAXIMA = 1000000;

// Se compara en décimas enteras: los decimales de JavaScript no son exactos.
var decimas = exports.decimas = function decimas(x) {
  return Math.round(Number(x) * 10);
};
function normalizarCodigo(valor) {
  return String(valor !== null && valor !== void 0 ? valor : "").toUpperCase().replace(/[^A-Z0-9]/g, "");
}

/** Devuelve null si está vacío. Lanza si no es un múltiplo de 0,5 desde 0. */
function normalizarCantidad(valor) {
  var texto = String(valor !== null && valor !== void 0 ? valor : "").trim().replace(",", ".");
  if (texto === "") return null;
  if (!/^\d+(\.\d+)?$/.test(texto)) throw new Error("Cantidad inv\xE1lida: \"".concat(texto, "\"."));
  var n = Number(texto);
  if (n > CANTIDAD_MAXIMA) throw new Error("Cantidad demasiado grande: \"".concat(texto, "\"."));
  if (!Number.isInteger(n * 2)) {
    throw new Error("La cantidad \"".concat(texto, "\" debe ser entera o terminar en ,5."));
  }
  return n;
}

/** Suma las parejas de un mismo conteo por código de barras. */
function agrupar(filas) {
  var productos = new Map();
  var errores = [];
  var vistos = new Set();
  var _iterator = _createForOfIteratorHelper(filas),
    _step;
  try {
    for (_iterator.s(); !(_step = _iterator.n()).done;) {
      var fila = _step.value;
      var clave = JSON.stringify([fila.pareja, fila.codigo]);
      if (vistos.has(clave)) {
        errores.push("El c\xF3digo ".concat(fila.codigo, " est\xE1 repetido en ").concat(fila.pareja, "."));
        continue;
      }
      vistos.add(clave);
      var previo = productos.get(fila.codigo);
      if (!previo) {
        productos.set(fila.codigo, {
          codigo: fila.codigo,
          sku: fila.sku,
          talla: fila.talla,
          cantidad: Number(fila.cantidad)
        });
        continue;
      }
      if (previo.sku !== fila.sku || previo.talla !== fila.talla) {
        errores.push("El c\xF3digo ".concat(fila.codigo, " tiene SKU o talla distintos."));
        continue;
      }
      previo.cantidad = (decimas(previo.cantidad) + decimas(fila.cantidad)) / 10;
    }
  } catch (err) {
    _iterator.e(err);
  } finally {
    _iterator.f();
  }
  return {
    productos: productos,
    errores: errores
  };
}
function comparar(filas1, filas2) {
  var uno = agrupar(filas1);
  var dos = agrupar(filas2);
  var errores = [].concat((0, _toConsumableArray2["default"])(uno.errores.map(function (e) {
    return "Conteo 1: ".concat(e);
  })), (0, _toConsumableArray2["default"])(dos.errores.map(function (e) {
    return "Conteo 2: ".concat(e);
  })));
  var iguales = [];
  var diferencias = [];
  var _iterator2 = _createForOfIteratorHelper(new Set([].concat((0, _toConsumableArray2["default"])(uno.productos.keys()), (0, _toConsumableArray2["default"])(dos.productos.keys())))),
    _step2;
  try {
    for (_iterator2.s(); !(_step2 = _iterator2.n()).done;) {
      var codigo = _step2.value;
      var a = uno.productos.get(codigo);
      var b = dos.productos.get(codigo);
      if (a && b && (a.sku !== b.sku || a.talla !== b.talla)) {
        errores.push("El c\xF3digo ".concat(codigo, " tiene SKU o talla distintos entre los dos conteos."));
        continue;
      }
      var c1 = a ? a.cantidad : 0;
      var c2 = b ? b.cantidad : 0;
      var producto = {
        codigo: codigo,
        sku: (a || b).sku,
        talla: (a || b).talla,
        c1: c1,
        c2: c2,
        diferencia: (decimas(c2) - decimas(c1)) / 10,
        causa: null
      };
      if (a && b && producto.diferencia === 0) {
        iguales.push(producto);
        continue;
      }
      producto.causa = !b ? "SOLO_CONTEO_1" : !a ? "SOLO_CONTEO_2" : "CANTIDAD";
      diferencias.push(producto);
    }
  } catch (err) {
    _iterator2.e(err);
  } finally {
    _iterator2.f();
  }
  return {
    iguales: iguales,
    diferencias: diferencias,
    errores: errores
  };
}

/** El reconteo vale si coincide con Conteo 1, Conteo 2 o el reconteo anterior. */
function resolver(diferencias, reconteo, reconteoAnterior) {
  var resueltas = [];
  var pendientes = [];
  var _iterator3 = _createForOfIteratorHelper(diferencias),
    _step3;
  try {
    var _loop = function _loop() {
      var _reconteo$get, _reconteoAnterior$get;
      var p = _step3.value;
      var r = (_reconteo$get = reconteo.get(p.codigo)) !== null && _reconteo$get !== void 0 ? _reconteo$get : null;
      var anterior = (_reconteoAnterior$get = reconteoAnterior.get(p.codigo)) !== null && _reconteoAnterior$get !== void 0 ? _reconteoAnterior$get : null;
      var coincide = r !== null && [p.c1, p.c2, anterior].some(function (v) {
        return v !== null && decimas(v) === decimas(r);
      });
      if (coincide) resueltas.push(_objectSpread(_objectSpread({}, p), {}, {
        "final": r
      }));else pendientes.push(_objectSpread(_objectSpread({}, p), {}, {
        reconteo: r
      }));
    };
    for (_iterator3.s(); !(_step3 = _iterator3.n()).done;) {
      _loop();
    }
  } catch (err) {
    _iterator3.e(err);
  } finally {
    _iterator3.f();
  }
  return {
    resueltas: resueltas,
    pendientes: pendientes
  };
}