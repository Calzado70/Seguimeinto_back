"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.UNIDADES = exports.TALLA_MIN_TERCEROS = exports.TALLA_MIN = exports.TALLA_MAX = exports.TALLA_LIBRE_MIN = exports.TALLA_LIBRE_MAX = exports.SKU_TALLA_LIBRE = exports.ESTADOS = void 0;
exports.agrupar = agrupar;
exports.clave = void 0;
exports.comparar = comparar;
exports.milesimas = exports.mensajeTalla = void 0;
exports.normalizarCantidad = normalizarCantidad;
exports.normalizarCodigo = normalizarCodigo;
exports.resolver = resolver;
exports.tallaMinima = exports.sumar = exports.restar = void 0;
exports.tallaValida = tallaValida;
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

// Se compara en milésimas enteras: los decimales de JavaScript no son exactos.
// Producción usa enteros o ,5; Materia Prima, hasta 3 decimales.
var milesimas = exports.milesimas = function milesimas(x) {
  return Math.round(Number(x) * 1000);
};
var sumar = exports.sumar = function sumar(a, b) {
  return (milesimas(a) + milesimas(b)) / 1000;
};
var restar = exports.restar = function restar(a, b) {
  return (milesimas(a) - milesimas(b)) / 1000;
};
function normalizarCodigo(valor) {
  return String(valor !== null && valor !== void 0 ? valor : "").toUpperCase().replace(/[^A-Z0-9]/g, "");
}

// Materia Prima: unidades para corregir la UM Compra, escritas como en el catálogo
// (KG, MT y GALON; antes KILO, MTS y GAL). Se suman las que traiga el catálogo.
var UNIDADES = exports.UNIDADES = ["C24", "CM", "CM3", "DCM", "GALON", "GRS", "GURE", "KG", "LT", "MM", "MT", "PAQ", "PAR", "ROLLO", "TON", "UND"];

// Los dos últimos dígitos del código de barras son la talla.
var TALLA_MIN = exports.TALLA_MIN = 33;
var TALLA_MAX = exports.TALLA_MAX = 48;
// En la zona Terceros también hay tallas de niño: desde la 6 (termina en 06).
var TALLA_MIN_TERCEROS = exports.TALLA_MIN_TERCEROS = 6;

/** Talla mínima de la zona. Se reconoce por el nombre: "Terceros", "TERCEROS 2"… */
var tallaMinima = exports.tallaMinima = function tallaMinima(zona) {
  return (zona === null || zona === void 0 ? void 0 : zona.tipo) !== "TERMINADA" && /\bterceros?\b/i.test((zona === null || zona === void 0 ? void 0 : zona.nombre) || "") ? TALLA_MIN_TERCEROS : TALLA_MIN;
};
var mensajeTalla = exports.mensajeTalla = function mensajeTalla() {
  var minima = arguments.length > 0 && arguments[0] !== undefined ? arguments[0] : TALLA_MIN;
  return "El c\xF3digo de barras no contiene una talla v\xE1lida. Solo se permiten tallas entre ".concat(minima, " y ").concat(TALLA_MAX, ".");
};

// Zonas TERMINADA: solo con este SKU se puede escoger la talla, sin cambiar el código.
var SKU_TALLA_LIBRE = exports.SKU_TALLA_LIBRE = "444";
var TALLA_LIBRE_MIN = exports.TALLA_LIBRE_MIN = 34;
var TALLA_LIBRE_MAX = exports.TALLA_LIBRE_MAX = 48;

/** true si el código termina en dos dígitos entre la mínima (33) y 48. */
function tallaValida(codigo) {
  var minima = arguments.length > 1 && arguments[1] !== undefined ? arguments[1] : TALLA_MIN;
  var talla = String(codigo !== null && codigo !== void 0 ? codigo : "").slice(-2);
  return String(codigo !== null && codigo !== void 0 ? codigo : "").length > 2 && /^\d{2}$/.test(talla) && Number(talla) >= minima && Number(talla) <= TALLA_MAX;
}

/**
 * Devuelve null si está vacío. Producción: entero o ,5. Materia Prima
 * (`tresDecimales`): hasta 3 decimales.
 */
function normalizarCantidad(valor) {
  var tresDecimales = arguments.length > 1 && arguments[1] !== undefined ? arguments[1] : false;
  var texto = String(valor !== null && valor !== void 0 ? valor : "").trim().replace(",", ".");
  if (texto === "") return null;
  if (!/^\d+(\.\d+)?$/.test(texto)) throw new Error("Cantidad inv\xE1lida: \"".concat(texto, "\"."));
  var n = Number(texto);
  if (n > CANTIDAD_MAXIMA) throw new Error("Cantidad demasiado grande: \"".concat(texto, "\"."));
  if (tresDecimales) {
    if (!/^\d+(\.\d{1,3})?$/.test(texto)) throw new Error("La cantidad \"".concat(texto, "\" tiene m\xE1s de 3 decimales."));
    return n;
  }
  if (!Number.isInteger(n * 2)) {
    throw new Error("La cantidad \"".concat(texto, "\" debe ser entera o terminar en ,5."));
  }
  return n;
}

/**
 * Identifica un producto. En zonas normales el SKU sale del código, así que
 * equivale al código. En zonas TERMINADA el SKU se digita: un mismo código
 * con dos SKU son dos productos.
 */
var clave = exports.clave = function clave(p) {
  return JSON.stringify([p.codigo, p.sku]);
};

/** Suma las parejas de un mismo conteo por código y SKU. */
function agrupar(filas) {
  var productos = new Map();
  var errores = [];
  var vistos = new Set();
  var _iterator = _createForOfIteratorHelper(filas),
    _step;
  try {
    for (_iterator.s(); !(_step = _iterator.n()).done;) {
      var fila = _step.value;
      var enPareja = JSON.stringify([fila.pareja, fila.codigo, fila.sku]);
      if (vistos.has(enPareja)) {
        errores.push("El c\xF3digo ".concat(fila.codigo, " (SKU ").concat(fila.sku, ") est\xE1 repetido en ").concat(fila.pareja, "."));
        continue;
      }
      vistos.add(enPareja);
      var previo = productos.get(clave(fila));
      if (!previo) {
        productos.set(clave(fila), {
          codigo: fila.codigo,
          sku: fila.sku,
          talla: fila.talla,
          cantidad: Number(fila.cantidad)
        });
        continue;
      }
      if (previo.talla !== fila.talla) {
        errores.push("El c\xF3digo ".concat(fila.codigo, " (SKU ").concat(fila.sku, ") tiene tallas distintas."));
        continue;
      }
      previo.cantidad = sumar(previo.cantidad, fila.cantidad);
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
      var llave = _step2.value;
      var a = uno.productos.get(llave);
      var b = dos.productos.get(llave);
      var _ref = a || b,
        codigo = _ref.codigo,
        sku = _ref.sku;
      if (a && b && a.talla !== b.talla) {
        errores.push("El c\xF3digo ".concat(codigo, " (SKU ").concat(sku, ") tiene tallas distintas entre los dos conteos."));
        continue;
      }
      var c1 = a ? a.cantidad : 0;
      var c2 = b ? b.cantidad : 0;
      var producto = {
        codigo: codigo,
        sku: sku,
        talla: (a || b).talla,
        c1: c1,
        c2: c2,
        diferencia: restar(c2, c1),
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

/**
 * El reconteo vale si coincide con Conteo 1, Conteo 2 o el reconteo anterior.
 * `reconteo` y `reconteoAnterior` usan `clave(producto)`.
 */
function resolver(diferencias, reconteo, reconteoAnterior) {
  var resueltas = [];
  var pendientes = [];
  var _iterator3 = _createForOfIteratorHelper(diferencias),
    _step3;
  try {
    var _loop = function _loop() {
      var _reconteo$get, _reconteoAnterior$get;
      var p = _step3.value;
      var r = (_reconteo$get = reconteo.get(clave(p))) !== null && _reconteo$get !== void 0 ? _reconteo$get : null;
      var anterior = (_reconteoAnterior$get = reconteoAnterior.get(clave(p))) !== null && _reconteoAnterior$get !== void 0 ? _reconteoAnterior$get : null;
      var coincide = r !== null && [p.c1, p.c2, anterior].some(function (v) {
        return v !== null && milesimas(v) === milesimas(r);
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