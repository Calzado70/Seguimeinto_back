/* Gian Carlos ADSO */
import test from "node:test";
import assert from "node:assert/strict";
import ExcelJS from "exceljs";
import { iniciar } from "./servidor.js";

const s = await iniciar();
test.after(() => s.cerrar());

// Inventario de Materia Prima con dos ubicaciones.
async function crearMateria(nombre) {
  const r = await s.api("POST", "/inventarios", { nombre, tipo: "MATERIA_PRIMA" });
  assert.equal(r.status, 201, r.message);
  const inv = r.body.id;
  for (const z of ["A1", "A2"]) await s.api("POST", `/inventarios/${inv}/zonas`, { nombre: z });
  const zonas = (await s.api("GET", `/inventarios/${inv}/zonas`)).body;
  const parejas = (await s.api("GET", `/inventarios/${inv}/parejas`)).body;
  const leer = (zona, datos, quien = null) => s.api("POST", `/zonas/${zona}/lecturas`,
    { uuid: s.uuid(), id_pareja: parejas[0].id, conteo: 1, ...datos }, quien);
  const ver = async (zona, conteo = 1, pareja = parejas[0].id) =>
    (await s.api("GET", `/zonas/${zona}/lecturas?conteo=${conteo}&id_pareja=${pareja}`)).body
      .map((f) => [f.codigo, f.sku, f.talla, Number(f.cantidad)]);
  return { inv, zonas, parejas, leer, ver };
}

async function hoja(buffer) {
  const l = new ExcelJS.Workbook();
  await l.xlsx.load(buffer);
  return l.worksheets[0];
}
const titulos = (h) => h.getRow(1).values.slice(1);

test("Materia Prima: inventario sin zonas TERMINADA y separado de Producción", async () => {
  const m = await crearMateria("MP listas");
  assert.deepEqual(m.zonas.map((z) => [z.nombre, z.tipo]), [["A1", "NORMAL"], ["A2", "NORMAL"]]);
  assert.equal(m.parejas.length, 12);
  const mp = (await s.api("GET", "/inventarios?tipo=MATERIA_PRIMA", undefined, null)).body;
  const prod = (await s.api("GET", "/inventarios?tipo=PRODUCCION", undefined, null)).body;
  assert.ok(mp.some((i) => i.id === m.inv));
  assert.ok(!prod.some((i) => i.id === m.inv));
  assert.equal((await s.api("GET", "/inventarios?tipo=OTRO", undefined, null)).status, 400);
  assert.equal((await s.api("POST", "/inventarios", { nombre: "MP malo", tipo: "OTRO" })).status, 400);
});

test("Materia Prima: unidad obligatoria, 3 decimales, cualquier código y talla libre", async () => {
  const m = await crearMateria("MP captura");
  const z = m.zonas[0].id;
  assert.match((await m.leer(z, { codigo: "TELA-01", cantidad: 1 })).message, /unidad de medida/);
  assert.equal((await m.leer(z, { codigo: "TELA01", unidad: "XX", cantidad: 1 })).status, 400);
  assert.match((await m.leer(z, { codigo: "TELA01", unidad: "MTS", cantidad: 1.2345 })).message, /más de 3 decimales/);

  // Sin la regla de talla 33-48 y con códigos de cualquier largo.
  assert.equal((await m.leer(z, { codigo: "tela-01", unidad: "mts", cantidad: "1,25", talla: "xl" })).status, 200);
  assert.equal((await m.leer(z, { codigo: "TELA01", unidad: "MTS", cantidad: 2.125 })).status, 200);
  assert.equal((await m.leer(z, { codigo: "PEG", unidad: "KILO", cantidad: 0.5 })).status, 200);
  assert.deepEqual((await m.ver(z)).sort(), [["PEG", "KILO", "N/A", 0.5], ["TELA01", "MTS", "XL", 3.375]]);

  // Otra talla para el mismo código en la zona: se avisa.
  assert.match((await m.leer(z, { codigo: "TELA01", unidad: "MTS", cantidad: 1, talla: "M" })).message,
    /ya se registró en esta zona con talla XL/);
});

test("Materia Prima: la unidad es fija por código en todo el inventario", async () => {
  const m = await crearMateria("MP unidad");
  const [a1, a2] = m.zonas.map((z) => z.id);
  assert.equal((await m.leer(a1, { codigo: "HILO7", unidad: "MTS", cantidad: 10 })).status, 200);
  const otra = await m.leer(a2, { codigo: "HILO7", unidad: "CM", cantidad: 5 });
  assert.equal(otra.status, 409);
  assert.match(otra.message, /ya se contó en MTS en este inventario/);
  // En otro inventario no hay conflicto.
  const n = await crearMateria("MP unidad otro");
  assert.equal((await n.leer(n.zonas[0].id, { codigo: "HILO7", unidad: "CM", cantidad: 5 })).status, 200);

  // Editar y borrar se hacen por código y unidad. Sin cantidad, la unidad queda libre.
  const fila = { id_pareja: m.parejas[0].id, conteo: 1, codigo: "HILO7", unidad: "MTS" };
  assert.equal((await s.api("PUT", `/zonas/${a1}/lecturas`,
    { ...fila, uuid: s.uuid(), cantidad_total: "7,125" }, null)).status, 200);
  assert.deepEqual(await m.ver(a1), [["HILO7", "MTS", "N/A", 7.125]]);
  assert.equal((await s.api("DELETE", `/zonas/${a1}/lecturas`, { ...fila, uuid: s.uuid() }, null)).status, 200);
  assert.deepEqual(await m.ver(a1), []);
  assert.equal((await m.leer(a2, { codigo: "HILO7", unidad: "CM", cantidad: 5 })).status, 200);
});

test("Producción no cambia: sigue en enteros o ,5", async () => {
  const inv = (await s.api("POST", "/inventarios", { nombre: "Prod decimales" })).body.id;
  const zona = (await s.api("GET", `/inventarios/${inv}/zonas`)).body[0].id; // TERMINADA 1
  const pareja = (await s.api("GET", `/inventarios/${inv}/parejas`)).body[0].id;
  const leer = (cantidad) => s.api("POST", `/zonas/${zona}/lecturas`,
    { uuid: s.uuid(), id_pareja: pareja, conteo: 1, codigo: "1010113722634", cantidad }, null);
  assert.equal((await leer(1.25)).status, 400);
  assert.equal((await leer(1.5)).status, 200);
});

test("Materia Prima: exportar, validar, reconteo con decimales y archivo final", async () => {
  const m = await crearMateria("MP validador");
  const z = m.zonas[0].id;
  const [p1, p2] = m.parejas.map((p) => p.id);
  const leer = (pareja, conteo, codigo, unidad, cantidad) => s.api("POST", `/zonas/${z}/lecturas`,
    { uuid: s.uuid(), id_pareja: pareja, conteo, codigo, unidad, cantidad }, null);
  await leer(p1, 1, "TELA01", "MTS", 10.5);
  await leer(p2, 1, "TELA01", "MTS", 2.25);   // Conteo 1: 12,75
  await leer(p1, 1, "PEG", "KILO", 3.125);
  await leer(p1, 2, "TELA01", "MTS", 12.75);
  await leer(p1, 2, "PEG", "KILO", 3.1);      // diferencia -0,025

  for (const n of [1, 2]) {
    const x = await s.api("GET", `/zonas/${z}/exportar?conteo=${n}`, undefined, null);
    assert.equal(x.status, 200);
    assert.deepEqual(titulos(await hoja(x.buffer)),
      ["Pareja", "Conteo", "Zona", "Codigo", "Unidad", "Talla", "Cantidad", "Fecha"]);
    assert.equal((await s.api("POST", `/zonas/${z}/conteos/${n}`, x.buffer)).status, 200);
  }
  const c = await s.api("POST", `/zonas/${z}/comparar`);
  assert.equal(c.status, 200, c.message);
  const v = (await s.api("GET", `/zonas/${z}/validacion`)).body;
  assert.equal(v.materia, true);
  assert.deepEqual(v.advertencias, []);
  assert.deepEqual(v.diferencias.map((d) => [d.codigo, d.sku, d.c1, d.c2, d.diferencia]),
    [["PEG", "KILO", 3.125, 3.1, -0.025]]);

  const d = await s.api("GET", `/zonas/${z}/diferencias.xlsx`);
  const libro = new ExcelJS.Workbook();
  await libro.xlsx.load(d.buffer);
  const h = libro.worksheets[0];
  assert.deepEqual(titulos(h), ["Código de barras", "Unidad", "Talla", "Diferencia", "Cantidad"]);
  h.getRow(2).getCell(5).value = 3.125;
  const rec = Buffer.from(await libro.xlsx.writeBuffer());
  assert.equal((await s.api("POST", `/zonas/${z}/reconteo`, rec)).status, 200);
  const r = await s.api("POST", `/zonas/${z}/validar-reconteo`);
  assert.equal(r.status, 200, r.message);
  assert.equal(r.body.pendientes, 0);

  const fin = await hoja((await s.api("GET", `/zonas/${z}/final.xlsx`)).buffer);
  assert.deepEqual(titulos(fin), ["Código de barras", "Unidad", "Talla", "Cantidad final validada"]);
  const valores = [];
  fin.eachRow((row, i) => { if (i > 1) valores.push(row.values.slice(1)); });
  assert.deepEqual(valores.sort(), [["PEG", "KILO", "N/A", 3.125], ["TELA01", "MTS", "N/A", 12.75]]);
});

test("Materia Prima: no acepta un Excel de Producción ni uno sin marca", async () => {
  const m = await crearMateria("MP archivo ajeno");
  const z = m.zonas[0].id;
  const l = new ExcelJS.Workbook();
  const h = l.addWorksheet("Inventario");
  h.addRow(["Pareja", "Conteo", "Zona", "Codigo", "Unidad", "Talla", "Cantidad", "Fecha"]);
  h.addRow(["Pareja 1", "Conteo 1", "A1", "TELA01", "MTS", "N/A", 5, "2026-12-14"]);
  const sinMarca = Buffer.from(await l.xlsx.writeBuffer());
  const r = await s.api("POST", `/zonas/${z}/conteos/1`, sinMarca);
  assert.equal(r.status, 400);
  assert.match(r.message, /no fue generado/);
});
