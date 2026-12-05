/* Gian Carlos ADSO */
// Excel de Inventario Inicial (sin marca de Producción) en el validador.
import test from "node:test";
import assert from "node:assert/strict";
import ExcelJS from "exceljs";
import { iniciar, crearBase } from "./servidor.js";

const s = await iniciar();
test.after(() => s.cerrar());

const COLUMNAS = ["Pareja", "Conteo", "Zona", "sku", "Referencia", "Codigo", "Talla", "Cantidad", "Fecha"];

/** Igual al que descarga Inventario Inicial: una hoja, sin _meta. */
async function excelInicial(filas) {
  const libro = new ExcelJS.Workbook();
  const hoja = libro.addWorksheet("Inventario");
  hoja.addRow(COLUMNAS);
  for (const f of filas) hoja.addRow(f);
  return Buffer.from(await libro.xlsx.writeBuffer());
}
const fila = (zona, conteo, codigo, cantidad, pareja = "Pareja 1") =>
  [pareja, `Conteo ${conteo}`, zona, "N/A", "N/A", codigo, codigo.slice(-2), cantidad, "5/12/2026"];

async function zonaTerceros(nombre) {
  const b = await crearBase(s, nombre);
  const id = (await s.api("POST", `/inventarios/${b.inv}/zonas`, { nombre: "Terceros" })).body.id;
  return { b, id };
}

test("toma solo las filas de la zona y del conteo; compara con el otro conteo", async () => {
  const { id } = await zonaTerceros("Inicial compara");
  const c1 = await excelInicial([
    fila("Terceros", 1, "1010105692033", 2), fila("Terceros", 1, "1010105692034", 1, "Pareja 2"),
    fila("Oficina", 1, "1010105692035", 5),
  ]);
  const r1 = await s.api("POST", `/zonas/${id}/conteos/1`, c1);
  assert.equal(r1.status, 200, r1.message);
  assert.deepEqual(r1.body, { productos: 2, ignoradas: 1, externo: true });

  // El mismo archivo no sirve como Conteo 2.
  const mal = await s.api("POST", `/zonas/${id}/conteos/2`, c1);
  assert.equal(mal.status, 400);
  assert.match(mal.message, /Conteo 1/);

  const c2 = await excelInicial([fila("terceros", 2, "1010105692033", 2), fila("Terceros", 2, "1010105692034", 3)]);
  assert.equal((await s.api("POST", `/zonas/${id}/conteos/2`, c2)).status, 200);
  const c = await s.api("POST", `/zonas/${id}/comparar`);
  assert.equal(c.status, 200, c.message);
  assert.equal(c.body.pendientes, 1);

  const v = (await s.api("GET", `/zonas/${id}/validacion`)).body;
  assert.deepEqual(v.diferencias.map((d) => [d.codigo, d.c1, d.c2]), [["1010105692034", 1, 3]]);
  assert.equal(v.archivos.filter((a) => a.externo).length, 2);
  // El Excel de diferencias que genera el sistema sí lleva marca y sigue igual.
  assert.equal((await s.api("GET", `/zonas/${id}/diferencias.xlsx`)).status, 200);
});

test("rechaza un archivo sin filas de la zona y uno repetido", async () => {
  const { id } = await zonaTerceros("Inicial rechazos");
  const otra = await excelInicial([fila("Oficina", 1, "1010105692035", 5)]);
  const r = await s.api("POST", `/zonas/${id}/conteos/1`, otra);
  assert.equal(r.status, 400);
  assert.match(r.message, /no tiene filas de la zona Terceros.*Oficina/);

  const ok = await excelInicial([fila("Terceros", 1, "1010105692033", 1)]);
  assert.equal((await s.api("POST", `/zonas/${id}/conteos/1`, ok)).status, 200);
  assert.equal((await s.api("POST", `/zonas/${id}/conteos/1`, ok)).status, 409);
});

test("acepta códigos y tallas que Excel volvió números", async () => {
  const { id } = await zonaTerceros("Inicial numeros");
  const libro = await excelInicial([["Pareja 1", "Conteo 1", "Terceros", "N/A", "N/A", 1010105692033, 33, 4, new Date("2026-12-05")]]);
  const r = await s.api("POST", `/zonas/${id}/conteos/1`, libro);
  assert.equal(r.status, 200, r.message);
  assert.equal(r.body.productos, 1);
});

test("un Excel de Producción modificado sigue rechazándose", async () => {
  const { b } = await zonaTerceros("Produccion intacta");
  const z = b.zonas[0].id;
  await b.leer(z, 1, "1020100403234", 1);
  const x = await s.api("GET", `/zonas/${z}/exportar?conteo=1`, undefined, null);
  const libro = new ExcelJS.Workbook();
  await libro.xlsx.load(x.buffer);
  libro.getWorksheet("Inventario").getRow(2).getCell(8).value = 99;
  const cambiado = Buffer.from(await libro.xlsx.writeBuffer());
  const r = await s.api("POST", `/zonas/${z}/conteos/1`, cambiado);
  assert.equal(r.status, 400);
  assert.match(r.message, /modificado/);
});
