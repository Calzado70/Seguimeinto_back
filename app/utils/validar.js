/* Gian Carlos ADSO */
// Fase 4: revisión de datos de los formularios en el servidor. La pantalla ya
// valida lo mismo, pero una petición puede llegar sin pasar por ella.

/** Texto sin espacios a los lados; lo que no es texto ni número queda vacío. */
export const texto = (v) => (typeof v === "string" ? v.trim() : typeof v === "number" ? String(v) : "");

/** Entero positivo que cabe en INT; si no, null. */
export const enteroPositivo = (v) => {
  if (v === null || v === undefined || v === "" || typeof v === "boolean") return null;
  const n = Number(v);
  return Number.isInteger(n) && n > 0 && n <= 2147483647 ? n : null;
};

export const CORREO = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
export const ROLES = ["ADMINISTRADOR", "OPERARIO", "SUPERVISOR", "LOGISTICA"];

/** Mensaje si el texto no cumple el largo; null si está bien. */
export function largo(valor, campo, min, max) {
  if (valor.length < min) return min <= 1 ? `${campo} es obligatorio.` : `${campo} debe tener al menos ${min} caracteres.`;
  if (valor.length > max) return `${campo} admite máximo ${max} caracteres.`;
  return null;
}

/** bcrypt solo usa los primeros 72 bytes: una contraseña más larga no se acepta. */
export function errorContrasena(contrasena) {
  if (typeof contrasena !== "string" || contrasena.length < 6) return "La contraseña debe tener al menos 6 caracteres.";
  if (Buffer.byteLength(contrasena, "utf8") > 72) return "La contraseña admite máximo 72 caracteres.";
  return null;
}
