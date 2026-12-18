/* Gian Carlos ADSO */
// Lee el Excel del catálogo de Materia Prima. Todo o nada: si hay errores, no se importa.
import ExcelJS from "exceljs";
import { normalizarCodigo } from "./reglas.js";
import { NA } from "./materia.js";

const MAX_FILAS = 50000;
const MAX_ERRORES = 10;
const COLUMNAS = [
  { campo: "referencia", titulo: "Referencia", largo: 150, nombres: ["referencia"] },
  { campo: "codigo", titulo: "Código de barras", largo: 50,
    nombres: ["codigobarraprincipal", "codigodebarras", "codigobarras", "codigobarra", "codigodebarrasprincipal"] },
  { campo: "descripcion", titulo: "Desc. item", largo: 200,
    nombres: ["descitem", "descripcionitem", "descripcion", "descripciondelarticulo"] },
  { campo: "talla", titulo: "Talla", largo: 10, nombres: ["talla"] },
  { campo: "um", titulo: "UM compra", largo: 20, nombres: ["umcompra", "umdecompra", "unidaddecompra"] },
];
const compacto = (t) => String(t ?? "").normalize("NFD").toLowerCase().replace(/[^a-z0-9]/g, "");

function textoCelda(v) {
  if (v === null || v === undefined) return "";
  if (typeof v === "string") return v.replace(/\s+/g, " ").trim();
  if (typeof v === "number") return Number.isInteger(v) ? v.toFixed(0) : String(v);
  if (v.richText) return v.richText.map((t) => t.text).join("").replace(/\s+/g, " ").trim();
  throw new Error("debe ser texto, sin fórmulas ni fechas");
}

function titulos(hoja) {
  const mapa = new Map();
  hoja.getRow(1).eachCell((celda, n) => {
    let t = "";
    try { t = compacto(textoCelda(celda.value)); } catch { return; }
    const c = COLUMNAS.find((x) => x.nombres.includes(t));
    if (c && !mapa.has(c.campo)) mapa.set(c.campo, n);
  });
  return mapa;
}

/** Devuelve { filas, numericos }. Lanza Error con un mensaje claro. */
export async function leerCatalogo(buffer) {
  const libro = new ExcelJS.Workbook();
  try {
    await libro.xlsx.load(buffer);
  } catch {
    throw new Error("El archivo está dañado o no es un Excel .xlsx.");
  }
  const hojas = libro.worksheets.map((hoja) => ({ hoja, columnas: titulos(hoja) }));
  const { hoja, columnas } = hojas.sort((a, b) => b.columnas.size - a.columnas.size)[0] || {};
  if (!hoja) throw new Error("El archivo no tiene datos.");
  const faltan = COLUMNAS.filter((c) => !columnas.has(c.campo)).map((c) => c.titulo);
  if (faltan.length) throw new Error(`Faltan columnas en la primera fila: ${faltan.join(", ")}.`);
  if (hoja.rowCount > MAX_FILAS + 1) throw new Error(`El catálogo admite máximo ${MAX_FILAS} filas.`);

  const productos = new Map();
  const errores = [];
  let numericos = 0;
  for (let i = 2; i <= hoja.rowCount; i++) {
    const valores = COLUMNAS.map((c) => hoja.getRow(i).getCell(columnas.get(c.campo)).value);
    if (valores.every((v) => v === null || v === undefined || v === "")) continue;
    const fila = {};
    try {
      COLUMNAS.forEach((c, j) => {
        let t;
        try { t = textoCelda(valores[j]); } catch (e) { throw new Error(`${c.titulo} ${e.message}`); }
        if (t.length > c.largo) throw new Error(`${c.titulo} tiene más de ${c.largo} caracteres`);
        fila[c.campo] = t;
      });
      const original = valores[COLUMNAS.findIndex((c) => c.campo === "codigo")];
      if (typeof original === "number") {
        // Excel solo conserva 15 dígitos en un número: después cambia el código.
        if (!Number.isInteger(original) || original < 0 || original >= 1e15) {
          throw new Error("el código de barras debe estar como texto: Excel ya lo alteró");
        }
        numericos++;
      }
      fila.codigo = normalizarCodigo(fila.codigo);
      if (fila.codigo.length < 3) throw new Error("falta el código de barras o no es válido");
      fila.talla = (fila.talla || NA).toUpperCase();
      fila.um = (fila.um || NA).toUpperCase();
      fila.referencia ||= NA;
      fila.descripcion ||= NA;
      const otra = productos.get(fila.codigo);
      if (otra && ["referencia", "descripcion", "talla", "um"].some((c) => otra[c] !== fila[c])) {
        throw new Error(`el código ${fila.codigo} está repetido con datos distintos`);
      }
      productos.set(fila.codigo, fila);
    } catch (e) {
      errores.push(`Fila ${i}: ${e.message}.`);
    }
  }
  if (errores.length) {
    const mas = errores.length > MAX_ERRORES ? ` Y ${errores.length - MAX_ERRORES} error(es) más.` : "";
    throw new Error(`No se importó nada. ${errores.slice(0, MAX_ERRORES).join(" ")}${mas}`);
  }
  if (!productos.size) throw new Error("El archivo no tiene productos.");
  return { filas: [...productos.values()], numericos };
}
