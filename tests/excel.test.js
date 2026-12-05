/* Gian Carlos ADSO */
import test from "node:test";
import assert from "node:assert/strict";
import ExcelJS from "exceljs";
import { crearConteo, crearDiferencias, crearFinal, leer } from "../app/invprod/excel.js";
const abrir = async (b) => { const l = new ExcelJS.Workbook(); await l.xlsx.load(b); return l; };
const fila = { pareja: "Pareja 1", conteo: 1, zona: "Z", sku: "N/A", referencia: "N/A", codigo: "0012345678901", talla: "01", cantidad: 2.5, fecha: "2026-12-03" };
const dif = { codigo: "0012345678901", sku: "S", talla: "01", diferencia: -2 };

test("conteo ida y vuelta conserva ceros y token", async () => {
  const r = await leer(await crearConteo({ token: "T1", filas: [fila] }), "CONTEO");
  assert.equal(r.token, "T1");
  assert.deepEqual(r.filas, [fila]);
});
test("diferencias: 5 columnas, solo Cantidad editable, hoja protegida", async () => {
  const l = await abrir(await crearDiferencias({ token: "T", filas: [dif] }));
  const h = l.getWorksheet("Reconteo");
  assert.deepEqual(h.getRow(1).values.slice(1), ["Código de barras", "SKU", "Talla", "Diferencia", "Cantidad"]);
  assert.ok(h.sheetProtection);
  for (const c of [1, 2, 3, 4]) assert.notEqual(h.getRow(2).getCell(c).protection?.locked, false);
  assert.equal(h.getRow(2).getCell(5).protection.locked, false);
  assert.equal(l.getWorksheet("_meta").state, "veryHidden");
});
test("cantidad vacía es null y cero es cero", async () => {
  const l = await abrir(await crearDiferencias({ token: "T", filas: [dif, { ...dif, codigo: "B" }] }));
  l.getWorksheet("Reconteo").getCell("E3").value = 0;
  const r = await leer(Buffer.from(await l.xlsx.writeBuffer()), "RECONTEO");
  assert.deepEqual(r.filas.map((f) => f.cantidad), [null, 0]);
});
test("final tiene 4 columnas", async () => {
  const h = (await abrir(await crearFinal([{ ...dif, final: 3 }]))).worksheets[0];
  assert.deepEqual(h.getRow(1).values.slice(1), ["Código de barras", "SKU", "Talla", "Cantidad final validada"]);
  assert.equal(h.getCell("A2").value, "0012345678901");
});
test("rechazos con mensaje claro", async () => {
  await assert.rejects(leer(Buffer.from("basura"), "CONTEO"), /dañado/);
  const l = await abrir(await crearConteo({ token: "T", filas: [fila] }));
  l.worksheets[0].getCell("F2").value = 12345678901;
  await assert.rejects(leer(Buffer.from(await l.xlsx.writeBuffer()), "CONTEO"), /debe ser texto/);
  l.worksheets[0].getCell("F1").value = "Otra";
  await assert.rejects(leer(Buffer.from(await l.xlsx.writeBuffer()), "CONTEO"), /Falta la columna "Codigo"/);
  // Un conteo sin marca (Inventario Inicial) se lee; el validador decide.
  const sinMarca = await abrir(await crearConteo({ token: "T", filas: [fila] }));
  sinMarca.removeWorksheet(sinMarca.getWorksheet("_meta").id);
  assert.equal((await leer(Buffer.from(await sinMarca.xlsx.writeBuffer()), "CONTEO")).token, "");
  const d = await abrir(await crearDiferencias({ token: "T", filas: [dif] }));
  const dSinMarca = await abrir(await crearDiferencias({ token: "T", filas: [dif] }));
  dSinMarca.removeWorksheet(dSinMarca.getWorksheet("_meta").id);
  await assert.rejects(leer(Buffer.from(await dSinMarca.xlsx.writeBuffer()), "RECONTEO"), /no fue generado/);
  d.worksheets[0].getCell("E2").value = { formula: "1+1", result: 2 };
  await assert.rejects(leer(Buffer.from(await d.xlsx.writeBuffer()), "RECONTEO"), /sin fórmulas/);
});
