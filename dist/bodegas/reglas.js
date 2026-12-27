"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.TIPO_DEVOLUCION = exports.TERMINADA = exports.TALLERES = exports.MOTIVO_MINIMO = exports.MOTIVO_MAXIMO = exports.MONTAJE = exports.GUARNECIDA_INTERNA = exports.FLUJOS = exports.EMPAQUE = exports.CORTE_GUARNECIDO = exports.CORTE = void 0;
exports.errorMotivo = errorMotivo;
exports.flujoDe = void 0;
exports.movimientoFisico = movimientoFisico;
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
/* Gian Carlos ADSO */
// Única tabla de movimientos permitidos entre bodegas. La usan el back para
// validar y la pantalla de Transferencias para saber qué mostrar.
// TRANSFIERE = sale de la bodega del usuario; CONSUME = entra a ella.

var CORTE = exports.CORTE = 1;
var GUARNECIDA_INTERNA = exports.GUARNECIDA_INTERNA = 5;
var TERMINADA = exports.TERMINADA = 6;
var TALLERES = exports.TALLERES = [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19];
var MONTAJE = exports.MONTAJE = 21;
var CORTE_GUARNECIDO = exports.CORTE_GUARNECIDO = 23;
var EMPAQUE = exports.EMPAQUE = 25;
var FLUJOS = exports.FLUJOS = (0, _defineProperty2["default"])((0, _defineProperty2["default"])((0, _defineProperty2["default"])((0, _defineProperty2["default"])((0, _defineProperty2["default"])((0, _defineProperty2["default"])({}, CORTE, {
  accion: "TRANSFIERE",
  bodegas: TALLERES,
  tipo: "PROCESO"
}), GUARNECIDA_INTERNA, {
  accion: "CONSUME",
  bodegas: [CORTE],
  tipo: "PROCESO"
}), CORTE_GUARNECIDO, {
  accion: "CONSUME",
  bodegas: [GUARNECIDA_INTERNA].concat(TALLERES),
  tipo: "COMPLETO",
  devuelve: true
}), MONTAJE, {
  accion: "CONSUME",
  bodegas: [CORTE_GUARNECIDO],
  tipo: "PROCESO"
}), TERMINADA, {
  accion: "CONSUME",
  bodegas: [MONTAJE],
  tipo: "PROCESO"
}), EMPAQUE, {
  accion: "CONSUME",
  bodegas: [TERMINADA, CORTE_GUARNECIDO],
  tipo: "COMPLETO"
});
var TIPO_DEVOLUCION = exports.TIPO_DEVOLUCION = "ENTRADA";
var MOTIVO_MINIMO = exports.MOTIVO_MINIMO = 5;
var MOTIVO_MAXIMO = exports.MOTIVO_MAXIMO = 300;

/** Regla de la bodega del usuario; null si no mueve producto. */
var flujoDe = exports.flujoDe = function flujoDe(idBodega) {
  return FLUJOS[idBodega] || null;
};

/** Mensaje si el motivo de la devolución no sirve; null si está bien. */
function errorMotivo(motivo) {
  if (motivo.length < MOTIVO_MINIMO) return "Escribe el defecto encontrado en la inspecci\xF3n (m\xEDnimo ".concat(MOTIVO_MINIMO, " caracteres).");
  if (motivo.length > MOTIVO_MAXIMO) return "El defecto admite m\xE1ximo ".concat(MOTIVO_MAXIMO, " caracteres.");
  return null;
}

/**
 * Movimiento visto por el lado físico (sale de → entra a), como lo escribe la
 * carga masiva. Devuelve { tipo, devolucion } o null si no está permitido.
 */
function movimientoFisico(sale, entra) {
  var origen = FLUJOS[sale];
  if ((origen === null || origen === void 0 ? void 0 : origen.accion) === "TRANSFIERE" && origen.bodegas.includes(entra)) return {
    tipo: origen.tipo,
    devolucion: false
  };
  var destino = FLUJOS[entra];
  if ((destino === null || destino === void 0 ? void 0 : destino.accion) === "CONSUME" && destino.bodegas.includes(sale)) return {
    tipo: destino.tipo,
    devolucion: false
  };
  if (origen !== null && origen !== void 0 && origen.devuelve && origen.bodegas.includes(entra)) return {
    tipo: TIPO_DEVOLUCION,
    devolucion: true
  };
  return null;
}