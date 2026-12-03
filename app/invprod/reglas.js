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

// Se compara en décimas enteras: los decimales de JavaScript no son exactos.
export const decimas = (x) => Math.round(Number(x) * 10);

export function normalizarCodigo(valor) {
  return String(valor ?? "").toUpperCase().replace(/[^A-Z0-9]/g, "");
}

/** Devuelve null si está vacío. Lanza si no es un múltiplo de 0,5 desde 0. */
export function normalizarCantidad(valor) {
  const texto = String(valor ?? "").trim().replace(",", ".");
  if (texto === "") return null;
  if (!/^\d+(\.\d+)?$/.test(texto)) throw new Error(`Cantidad inválida: "${texto}".`);
  const n = Number(texto);
  if (n > CANTIDAD_MAXIMA) throw new Error(`Cantidad demasiado grande: "${texto}".`);
  if (!Number.isInteger(n * 2)) {
    throw new Error(`La cantidad "${texto}" debe ser entera o terminar en ,5.`);
  }
  return n;
}

/** Suma las parejas de un mismo conteo por código de barras. */
export function agrupar(filas) {
  const productos = new Map();
  const errores = [];
  const vistos = new Set();

  for (const fila of filas) {
    const clave = JSON.stringify([fila.pareja, fila.codigo]);
    if (vistos.has(clave)) {
      errores.push(`El código ${fila.codigo} está repetido en ${fila.pareja}.`);
      continue;
    }
    vistos.add(clave);

    const previo = productos.get(fila.codigo);
    if (!previo) {
      productos.set(fila.codigo, {
        codigo: fila.codigo, sku: fila.sku, talla: fila.talla, cantidad: Number(fila.cantidad),
      });
      continue;
    }
    if (previo.sku !== fila.sku || previo.talla !== fila.talla) {
      errores.push(`El código ${fila.codigo} tiene SKU o talla distintos.`);
      continue;
    }
    previo.cantidad = (decimas(previo.cantidad) + decimas(fila.cantidad)) / 10;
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

  for (const codigo of new Set([...uno.productos.keys(), ...dos.productos.keys()])) {
    const a = uno.productos.get(codigo);
    const b = dos.productos.get(codigo);
    if (a && b && (a.sku !== b.sku || a.talla !== b.talla)) {
      errores.push(`El código ${codigo} tiene SKU o talla distintos entre los dos conteos.`);
      continue;
    }
    const c1 = a ? a.cantidad : 0;
    const c2 = b ? b.cantidad : 0;
    const producto = {
      codigo, sku: (a || b).sku, talla: (a || b).talla, c1, c2,
      diferencia: (decimas(c2) - decimas(c1)) / 10, causa: null,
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

/** El reconteo vale si coincide con Conteo 1, Conteo 2 o el reconteo anterior. */
export function resolver(diferencias, reconteo, reconteoAnterior) {
  const resueltas = [];
  const pendientes = [];
  for (const p of diferencias) {
    const r = reconteo.get(p.codigo) ?? null;
    const anterior = reconteoAnterior.get(p.codigo) ?? null;
    const coincide =
      r !== null && [p.c1, p.c2, anterior].some((v) => v !== null && decimas(v) === decimas(r));
    if (coincide) resueltas.push({ ...p, final: r });
    else pendientes.push({ ...p, reconteo: r });
  }
  return { resueltas, pendientes };
}
