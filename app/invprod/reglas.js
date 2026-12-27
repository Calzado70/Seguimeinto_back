/* Gian Carlos ADSO */
// Reglas de Inventario Producción. Sin base de datos, para poder probarlas solas.

export const ESTADOS = {
  CONTEOS: "Pendiente de conteos",
  VALIDACION: "Pendiente de validación",
  DIFERENCIAS: "Con diferencias",
  RECONTEO: "Pendiente de reconteo",
  VALIDADO: "Validado correctamente",
};

const CANTIDAD_MAXIMA = 1000000;

// Se compara en milésimas enteras: los decimales de JavaScript no son exactos.
// Producción usa enteros o ,5; Materia Prima, hasta 3 decimales.
export const milesimas = (x) => Math.round(Number(x) * 1000);
export const sumar = (a, b) => (milesimas(a) + milesimas(b)) / 1000;
export const restar = (a, b) => (milesimas(a) - milesimas(b)) / 1000;

export function normalizarCodigo(valor) {
  return String(valor ?? "").toUpperCase().replace(/[^A-Z0-9]/g, "");
}

// Materia Prima: unidades para corregir la UM Compra, escritas como en el catálogo
// (KG, MT y GALON; antes KILO, MTS y GAL). Se suman las que traiga el catálogo.
export const UNIDADES = ["C24", "CM", "CM3", "DCM", "GALON", "GRS", "GURE", "KG", "LT", "MM", "MT", "PAQ", "PAR", "ROLLO", "TON", "UND"];

// Los dos últimos dígitos del código de barras son la talla.
export const TALLA_MIN = 33;
export const TALLA_MAX = 48;
// En la zona Terceros también hay tallas de niño: desde la 6 (termina en 06).
export const TALLA_MIN_TERCEROS = 6;

/** Talla mínima de la zona. Se reconoce por el nombre: "Terceros", "TERCEROS 2"… */
export const tallaMinima = (zona) =>
  (zona?.tipo !== "TERMINADA" && /\bterceros?\b/i.test(zona?.nombre || "") ? TALLA_MIN_TERCEROS : TALLA_MIN);

export const mensajeTalla = (minima = TALLA_MIN) =>
  `El código de barras no contiene una talla válida. Solo se permiten tallas entre ${minima} y ${TALLA_MAX}.`;

// Zonas TERMINADA: solo con este SKU se puede escoger la talla, sin cambiar el código.
export const SKU_TALLA_LIBRE = "444";
export const TALLA_LIBRE_MIN = 34;
export const TALLA_LIBRE_MAX = 48;

/** true si el código termina en dos dígitos entre la mínima (33) y 48. */
export function tallaValida(codigo, minima = TALLA_MIN) {
  const talla = String(codigo ?? "").slice(-2);
  return String(codigo ?? "").length > 2 && /^\d{2}$/.test(talla)
    && Number(talla) >= minima && Number(talla) <= TALLA_MAX;
}

/**
 * Devuelve null si está vacío. Producción: entero o ,5. Materia Prima
 * (`tresDecimales`): hasta 3 decimales.
 */
export function normalizarCantidad(valor, tresDecimales = false) {
  const texto = String(valor ?? "").trim().replace(",", ".");
  if (texto === "") return null;
  if (!/^\d+(\.\d+)?$/.test(texto)) throw new Error(`Cantidad inválida: "${texto}".`);
  const n = Number(texto);
  if (n > CANTIDAD_MAXIMA) throw new Error(`Cantidad demasiado grande: "${texto}".`);
  if (tresDecimales) {
    if (!/^\d+(\.\d{1,3})?$/.test(texto)) throw new Error(`La cantidad "${texto}" tiene más de 3 decimales.`);
    return n;
  }
  if (!Number.isInteger(n * 2)) {
    throw new Error(`La cantidad "${texto}" debe ser entera o terminar en ,5.`);
  }
  return n;
}

/**
 * Identifica un producto. En zonas normales el SKU sale del código, así que
 * equivale al código. En zonas TERMINADA el SKU se digita: un mismo código
 * con dos SKU son dos productos.
 */
export const clave = (p) => JSON.stringify([p.codigo, p.sku]);

/** Suma las parejas de un mismo conteo por código y SKU. */
export function agrupar(filas) {
  const productos = new Map();
  const errores = [];
  const vistos = new Set();

  for (const fila of filas) {
    const enPareja = JSON.stringify([fila.pareja, fila.codigo, fila.sku]);
    if (vistos.has(enPareja)) {
      errores.push(`El código ${fila.codigo} (SKU ${fila.sku}) está repetido en ${fila.pareja}.`);
      continue;
    }
    vistos.add(enPareja);

    const previo = productos.get(clave(fila));
    if (!previo) {
      productos.set(clave(fila), {
        codigo: fila.codigo, sku: fila.sku, talla: fila.talla, cantidad: Number(fila.cantidad),
      });
      continue;
    }
    if (previo.talla !== fila.talla) {
      errores.push(`El código ${fila.codigo} (SKU ${fila.sku}) tiene tallas distintas.`);
      continue;
    }
    previo.cantidad = sumar(previo.cantidad, fila.cantidad);
  }
  return { productos, errores };
}

export function comparar(filas1, filas2) {
  const uno = agrupar(filas1);
  const dos = agrupar(filas2);
  const errores = [
    ...uno.errores.map((e) => `Conteo 1: ${e}`),
    ...dos.errores.map((e) => `Conteo 2: ${e}`),
  ];
  const iguales = [];
  const diferencias = [];

  for (const llave of new Set([...uno.productos.keys(), ...dos.productos.keys()])) {
    const a = uno.productos.get(llave);
    const b = dos.productos.get(llave);
    const { codigo, sku } = a || b;
    if (a && b && a.talla !== b.talla) {
      errores.push(`El código ${codigo} (SKU ${sku}) tiene tallas distintas entre los dos conteos.`);
      continue;
    }
    const c1 = a ? a.cantidad : 0;
    const c2 = b ? b.cantidad : 0;
    const producto = {
      codigo, sku, talla: (a || b).talla, c1, c2,
      diferencia: restar(c2, c1), causa: null,
    };
    if (a && b && producto.diferencia === 0) {
      iguales.push(producto);
      continue;
    }
    producto.causa = !b ? "SOLO_CONTEO_1" : !a ? "SOLO_CONTEO_2" : "CANTIDAD";
    diferencias.push(producto);
  }
  return { iguales, diferencias, errores };
}

/**
 * El reconteo vale si coincide con Conteo 1, Conteo 2 o el reconteo anterior.
 * `reconteo` y `reconteoAnterior` usan `clave(producto)`.
 */
export function resolver(diferencias, reconteo, reconteoAnterior) {
  const resueltas = [];
  const pendientes = [];
  for (const p of diferencias) {
    const r = reconteo.get(clave(p)) ?? null;
    const anterior = reconteoAnterior.get(clave(p)) ?? null;
    const coincide =
      r !== null && [p.c1, p.c2, anterior].some((v) => v !== null && milesimas(v) === milesimas(r));
    if (coincide) resueltas.push({ ...p, final: r });
    else pendientes.push({ ...p, reconteo: r });
  }
  return { resueltas, pendientes };
}
