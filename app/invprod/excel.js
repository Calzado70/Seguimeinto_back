/* Gian Carlos ADSO */
import { randomUUID } from "node:crypto";
import ExcelJS from "exceljs";
import { normalizarCantidad } from "./reglas.js";

const COLUMNAS = {
  CONTEO: ["Pareja", "Conteo", "Zona", "sku", "Referencia", "Codigo", "Talla", "Cantidad", "Fecha"],
  RECONTEO: ["Código de barras", "SKU", "Talla", "Diferencia", "Cantidad"],
  FINAL: ["Código de barras", "SKU", "Talla", "Cantidad final validada"],
  // Materia Prima: la UM ocupa el lugar del SKU.
  CONTEO_MP: ["Pareja", "Conteo", "Zona", "Codigo", "Referencia", "Descripción", "Talla", "UM Compra", "Cantidad", "Fecha"],
  // Conteos exportados antes de tener catálogo: todavía se pueden cargar.
  CONTEO_MP_ANTES: ["Pareja", "Conteo", "Zona", "Codigo", "Unidad", "Talla", "Cantidad", "Fecha"],
  RECONTEO_MP: ["Código de barras", "Unidad", "Talla", "Diferencia", "Cantidad"],
  FINAL_MP: ["Código de barras", "Referencia", "Descripción", "Talla", "UM Compra", "Cantidad final validada"],
};
const TEXTO = new Set(["Pareja", "Conteo", "Zona", "sku", "SKU", "Referencia", "Codigo", "Código de barras", "Talla",
  "Fecha", "Unidad", "Descripción", "UM Compra"]);

function hojaNueva(nombre, columnas) {
  const libro = new ExcelJS.Workbook();
  const hoja = libro.addWorksheet(nombre);
  hoja.columns = columnas.map((c) => ({ header: c, key: c, width: Math.max(14, c.length + 4) }));
  hoja.getRow(1).font = { bold: true };
  hoja.views = [{ state: "frozen", ySplit: 1 }];
  return { libro, hoja };
}

function llenar(hoja, columnas, filas) {
  for (const valores of filas) {
    const fila = hoja.addRow(valores);
    columnas.forEach((c, i) => {
      if (TEXTO.has(c)) fila.getCell(i + 1).numFmt = "@"; // Excel no quita ceros
    });
  }
}

function marcar(libro, token) {
  const meta = libro.addWorksheet("_meta", { state: "veryHidden" });
  meta.getCell("A1").value = token;
}

const aBuffer = async (libro) => Buffer.from(await libro.xlsx.writeBuffer());

export async function crearConteo({ token, filas, materia = false }) {
  const columnas = materia ? COLUMNAS.CONTEO_MP : COLUMNAS.CONTEO;
  const { libro, hoja } = hojaNueva("Inventario", columnas);
  llenar(hoja, columnas, filas.map((f) => (materia
    ? [f.pareja, `Conteo ${f.conteo}`, f.zona, f.codigo, f.referencia, f.descripcion, f.talla, f.sku, f.cantidad, f.fecha]
    : [f.pareja, `Conteo ${f.conteo}`, f.zona, f.sku, f.referencia, f.codigo, f.talla, f.cantidad, f.fecha])));
  marcar(libro, token);
  return aBuffer(libro);
}

export async function crearDiferencias({ token, filas, materia = false }) {
  const columnas = materia ? COLUMNAS.RECONTEO_MP : COLUMNAS.RECONTEO;
  const { libro, hoja } = hojaNueva("Reconteo", columnas);
  llenar(hoja, columnas, filas.map((f) => [f.codigo, f.sku, f.talla, f.diferencia, null]));
  for (let i = 2; i <= hoja.rowCount; i++) {
    const celda = hoja.getRow(i).getCell(5);
    celda.protection = { locked: false };
    celda.fill = { type: "pattern", pattern: "solid", fgColor: { argb: "FFFFF9C4" } };
  }
  // Clave aleatoria que nadie conoce: evita cambios por error.
  // La defensa real es que el servidor compara con lo que guardó.
  await hoja.protect(randomUUID(), { selectLockedCells: true, selectUnlockedCells: true, spinCount: 1000 });
  marcar(libro, token);
  return aBuffer(libro);
}

export async function crearFinal(filas, materia = false) {
  const columnas = materia ? COLUMNAS.FINAL_MP : COLUMNAS.FINAL;
  const { libro, hoja } = hojaNueva("Inventario OK", columnas);
  llenar(hoja, columnas, filas.map((f) => (materia
    ? [f.codigo, f.referencia, f.descripcion, f.talla, f.sku, f.final]
    : [f.codigo, f.sku, f.talla, f.final])));
  return aBuffer(libro);
}

function texto(celda, donde) {
  const v = celda.value;
  if (v === null || v === undefined) return "";
  if (typeof v === "string") return v.trim();
  if (v.richText) return v.richText.map((t) => t.text).join("").trim();
  throw new Error(`${donde}: debe ser texto. Excel lo cambió; descarga el archivo otra vez.`);
}

/**
 * Para Excel sin marca (Inventario Inicial): si alguien lo abrió y guardó en
 * Excel, los códigos y tallas quedan como números y la fecha como fecha.
 */
function textoFlexible(celda, donde) {
  const v = celda.value;
  if (typeof v === "number" && Number.isFinite(v)) return Number.isInteger(v) ? v.toFixed(0) : String(v);
  if (v instanceof Date) return v.toISOString().slice(0, 10);
  return texto(celda, donde);
}

function numero(celda, donde, tresDecimales) {
  const v = celda.value;
  if (v !== null && typeof v === "object" && !v.richText) {
    throw new Error(`${donde}: escribe solo un número, sin fórmulas.`);
  }
  try {
    return normalizarCantidad(v?.richText ? texto(celda, donde) : v, tresDecimales);
  } catch (e) {
    throw new Error(`${donde}: ${e.message}`);
  }
}

/**
 * Lee un Excel del sistema. Lanza Error con un mensaje claro.
 * En CONTEO, `token` vacío significa que no trae la marca de Producción.
 */
export async function leer(buffer, tipo) {
  const libro = new ExcelJS.Workbook();
  try {
    await libro.xlsx.load(buffer);
  } catch {
    throw new Error("El archivo está dañado o no es un Excel .xlsx.");
  }
  const meta = libro.getWorksheet("_meta");
  const token = meta ? String(meta.getCell("A1").value ?? "") : "";
  // Un conteo sin marca puede venir de Inventario Inicial: lo decide quien llama.
  if (!token && tipo !== "CONTEO") {
    throw new Error("El archivo no fue generado por Inventario Producción.");
  }
  const hoja = libro.worksheets.find((h) => h.name !== "_meta");
  if (!hoja) throw new Error("El archivo no tiene datos.");
  if (tipo === "CONTEO_MP" && hoja.getRow(1).getCell(5).value === "Unidad") tipo = "CONTEO_MP_ANTES";
  const columnas = COLUMNAS[tipo];
  columnas.forEach((c, i) => {
    let titulo = "";
    try { titulo = texto(hoja.getRow(1).getCell(i + 1), "Título"); } catch { /* no coincide */ }
    if (titulo !== c) {
      throw new Error(`Falta la columna "${c}". Carga el archivo que corresponde a este paso.`);
    }
  });

  const filas = [];
  for (let i = 2; i <= hoja.rowCount; i++) {
    const fila = hoja.getRow(i);
    const vacia = columnas.every((_, j) => {
      const v = fila.getCell(j + 1).value;
      return v === null || v === undefined || v === "";
    });
    if (vacia) continue;
    const t = (j) => (token ? texto : textoFlexible)(fila.getCell(j), `Fila ${i}, ${columnas[j - 1]}`);
    const n = (j) => numero(fila.getCell(j), `Fila ${i}, ${columnas[j - 1]}`, tipo.includes("_MP"));
    if (tipo === "CONTEO_MP") {
      filas.push({
        pareja: t(1), conteo: Number(t(2).replace("Conteo ", "")), zona: t(3), codigo: t(4),
        referencia: t(5), descripcion: t(6), talla: t(7), sku: t(8), cantidad: n(9), fecha: t(10),
      });
    } else if (tipo === "CONTEO_MP_ANTES") {
      filas.push({
        pareja: t(1), conteo: Number(t(2).replace("Conteo ", "")), zona: t(3), codigo: t(4),
        sku: t(5), talla: t(6), cantidad: n(7), fecha: t(8),
      });
    } else if (tipo === "CONTEO") {
      filas.push({
        pareja: t(1), conteo: Number(t(2).replace("Conteo ", "")), zona: t(3), sku: t(4),
        referencia: t(5), codigo: t(6), talla: t(7), cantidad: n(8), fecha: t(9),
      });
    } else {
      const d = fila.getCell(4).value;
      if (typeof d !== "number") throw new Error(`Fila ${i}, Diferencia: fue modificada.`);
      filas.push({ codigo: t(1), sku: t(2), talla: t(3), diferencia: d, cantidad: n(5) });
    }
  }
  return { token, filas };
}
