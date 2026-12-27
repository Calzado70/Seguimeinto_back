/* Gian Carlos ADSO */
// Única tabla de movimientos permitidos entre bodegas. La usan el back para
// validar y la pantalla de Transferencias para saber qué mostrar.
// TRANSFIERE = sale de la bodega del usuario; CONSUME = entra a ella.

export const CORTE = 1;
export const GUARNECIDA_INTERNA = 5;
export const TERMINADA = 6;
export const TALLERES = [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19];
export const MONTAJE = 21;
export const CORTE_GUARNECIDO = 23;
export const EMPAQUE = 25;

export const FLUJOS = {
  [CORTE]: { accion: "TRANSFIERE", bodegas: TALLERES, tipo: "PROCESO" },
  [GUARNECIDA_INTERNA]: { accion: "CONSUME", bodegas: [CORTE], tipo: "PROCESO" },
  [CORTE_GUARNECIDO]: { accion: "CONSUME", bodegas: [GUARNECIDA_INTERNA, ...TALLERES], tipo: "COMPLETO", devuelve: true },
  [MONTAJE]: { accion: "CONSUME", bodegas: [CORTE_GUARNECIDO], tipo: "PROCESO" },
  [TERMINADA]: { accion: "CONSUME", bodegas: [MONTAJE], tipo: "PROCESO" },
  [EMPAQUE]: { accion: "CONSUME", bodegas: [TERMINADA, CORTE_GUARNECIDO], tipo: "COMPLETO" },
};

export const TIPO_DEVOLUCION = "ENTRADA";
export const MOTIVO_MINIMO = 5;
export const MOTIVO_MAXIMO = 300;

/** Regla de la bodega del usuario; null si no mueve producto. */
export const flujoDe = (idBodega) => FLUJOS[idBodega] || null;

/** Mensaje si el motivo de la devolución no sirve; null si está bien. */
export function errorMotivo(motivo) {
  if (motivo.length < MOTIVO_MINIMO) return `Escribe el defecto encontrado en la inspección (mínimo ${MOTIVO_MINIMO} caracteres).`;
  if (motivo.length > MOTIVO_MAXIMO) return `El defecto admite máximo ${MOTIVO_MAXIMO} caracteres.`;
  return null;
}

/**
 * Movimiento visto por el lado físico (sale de → entra a), como lo escribe la
 * carga masiva. Devuelve { tipo, devolucion } o null si no está permitido.
 */
export function movimientoFisico(sale, entra) {
  const origen = FLUJOS[sale];
  if (origen?.accion === "TRANSFIERE" && origen.bodegas.includes(entra)) return { tipo: origen.tipo, devolucion: false };
  const destino = FLUJOS[entra];
  if (destino?.accion === "CONSUME" && destino.bodegas.includes(sale)) return { tipo: destino.tipo, devolucion: false };
  if (origen?.devuelve && origen.bodegas.includes(entra)) return { tipo: TIPO_DEVOLUCION, devolucion: true };
  return null;
}
