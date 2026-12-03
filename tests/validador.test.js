/* Gian Carlos ADSO */
import test, { before, after } from "node:test";
import assert from "node:assert/strict";
import ExcelJS from "exceljs";
import { iniciar, crearBase } from "./servidor.js";
import { crearConteo } from "../app/invprod/excel.js";
let s, b;
const A = "1020100403234", B = "1020100403235", C = "1020100403236";
const TABLAS = ["inventario", "movimientos", "historial", "productos"];
const sumas = async () => JSON.stringify((await s.pool.query(`CHECKSUM TABLE ${TABLAS}`))[0]);
let antes;
before(async () => { s = await iniciar(); antes = await sumas(); b = await crearBase(s, "Validador"); });
after(() => s?.cerrar());

const exp = async (z, n) => (await s.api("GET", `/zonas/${z}/exportar?conteo=${n}`)).buffer;
const cargar = (z, n, buf, quien) => s.api("POST", `/zonas/${z}/conteos/${n}`, buf, quien);
const post = (z, r, c) => s.api("POST", `/zonas/${z}/${r}`, c);
const ver = async (z) => (await s.api("GET", `/zonas/${z}/validacion`)).body;
async function editar(buf, fn) {
  const l = new ExcelJS.Workbook(); await l.xlsx.load(buf); fn(l.worksheets[0]);
  return Buffer.from(await l.xlsx.writeBuffer());
}
const poner = (buf, valores) => editar(buf, (h) => {
  for (let i = 2; i <= h.rowCount; i++) {
    const v = valores[h.getRow(i).getCell(1).value];
    if (v !== undefined) h.getRow(i).getCell(5).value = v;
  }
});
async function preparar(z, c1, c2) {
  for (const [k, v] of Object.entries(c1)) await b.leer(z, 1, k, v);
  for (const [k, v] of Object.entries(c2)) await b.leer(z, 2, k, v, b.parejas[1].id);
  await cargar(z, 1, await exp(z, 1)); await cargar(z, 2, await exp(z, 2));
}
const difs = async (z) => (await s.api("GET", `/zonas/${z}/diferencias.xlsx`)).buffer;

test("rechaza archivos equivocados", async () => {
  const [z, z2] = b.zonas.map((x) => x.id);
  await b.leer(z, 1, A, 5); await b.leer(z2, 1, A, 5); await b.leer(z, 2, A, 5);
  const e1 = await exp(z, 1);
  const mal = async (p, re) => { const r = await p; assert.ok(r.status >= 400 && r.status < 500, r.status); assert.match(r.message, re); };
  await mal(cargar(z2, 1, e1), /otra zona/);
  await mal(cargar(z, 2, e1), /no corresponde/);
  await mal(cargar(z, 1, Buffer.from("x")), /dañado/);
  await mal(cargar(z, 1, await crearConteo({ token: "11111111-1111-4111-8111-111111111111", filas: [] })), /no fue generado/);
  await mal(cargar(z, 1, await editar(e1, (h) => { h.getCell("D2").value = "OTRO"; })), /modificado/);
  await mal(cargar(z, 1, await editar(e1, (h) => { h.getCell("H2").value = 9; })), /modificado/);
  await mal(cargar(z, 1, await editar(e1, (h) => { h.spliceRows(2, 1); })), /modificado/);
  await mal(post(z, "comparar"), /dos conteos/);
  assert.equal((await ver(z)).estado, "Pendiente de conteos");
  assert.equal((await cargar(z, 1, e1, "operario")).status, 403);
  assert.equal((await cargar(z, 1, e1)).status, 200);
  await mal(cargar(z, 1, e1), /ya fue cargado/);
  assert.equal((await cargar(z, 2, await exp(z, 2))).status, 200);
  assert.equal((await ver(z)).estado, "Pendiente de validación");
  await mal(cargar(z2, 3, e1), /1 o 2/);
});

test("si hay lecturas nuevas tras exportar, no compara con datos viejos", async () => {
  const z = b.zonas[2].id;
  await preparar(z, { [A]: 1 }, { [A]: 1 });
  await b.leer(z, 1, B, 1);
  const r = await post(z, "comparar");
  assert.equal(r.status, 409);
  assert.match(r.message, /lecturas nuevas/);
});

test("flujo: diferencias, dos reconteos, validado y final", async () => {
  const z = b.zonas[3].id;
  await preparar(z, { [A]: 5, [B]: 2 }, { [A]: 3, [C]: 1 });
  assert.equal((await post(z, "comparar")).status, 200);
  let v = await ver(z);
  assert.equal(v.estado, "Con diferencias");
  assert.deepEqual(v.resumen, { total: 3, sinDiferencia: 0, conDiferencia: 3 });
  assert.equal((await s.api("GET", `/zonas/${z}/final.xlsx`)).status, 409);
  assert.equal((await post(z, "comparar")).status, 409);
  const originales = async () => JSON.stringify((await s.pool.query("SELECT * FROM invprod_archivo WHERE id_zona=? AND tipo LIKE 'CONTEO%'", [z]))[0]);
  const o = await originales();
  const d0 = await difs(z);
  assert.equal((await ver(z)).estado, "Pendiente de reconteo");
  let r = await post(z, "reconteo", await editar(d0, (h) => { h.getCell("D2").value = 99; }));
  assert.match(r.message, /modificado/);
  r = await post(z, "reconteo", await editar(d0, (h) => { h.getCell("B2").value = "X"; }));
  assert.match(r.message, /modificado/);
  assert.equal((await post(z, "reconteo", await editar(d0, (h) => { h.getCell("E2").value = -1; }))).status, 400);
  const rec1 = await poner(d0, { [A]: 4, [B]: 2 });
  assert.equal((await post(z, "reconteo", rec1)).status, 200);
  assert.match((await post(z, "reconteo", rec1)).message, /ya fue cargado/);
  const dos = await Promise.all([post(z, "validar-reconteo"), post(z, "validar-reconteo")]);
  assert.deepEqual(dos.map((x) => x.status).sort(), [200, 409]);
  v = await ver(z);
  assert.equal(v.ronda, 1);
  assert.equal(v.estado, "Con diferencias");
  assert.deepEqual(v.diferencias.map((x) => x.codigo).sort(), [A, C]);
  assert.match((await post(z, "reconteo", await poner(d0, { [A]: 5 }))).message, /ronda/);
  const d1 = await difs(z);
  assert.equal((await post(z, "reconteo", await poner(d1, { [A]: 4, [C]: 0 }))).status, 200);
  assert.equal((await post(z, "validar-reconteo")).status, 200);
  v = await ver(z);
  assert.equal(v.estado, "Validado correctamente");
  const fin = new ExcelJS.Workbook();
  await fin.xlsx.load((await s.api("GET", `/zonas/${z}/final.xlsx`)).buffer);
  const filas = {};
  fin.worksheets[0].eachRow((f, i) => { if (i > 1) filas[f.getCell(1).value] = f.getCell(4).value; });
  assert.deepEqual(filas, { [A]: 4, [B]: 2, [C]: 0 });
  assert.equal(await originales(), o);
  assert.equal((await s.api("GET", `/zonas/${z}/diferencias.xlsx`)).status, 409);
  assert.equal((await b.leer(z, 1, A, 1)).status, 409);
});

test("sin diferencias valida de una vez", async () => {
  const z = b.zonas[4].id;
  await preparar(z, { [A]: 2.5 }, { [A]: 2.5 });
  await post(z, "comparar");
  assert.equal((await ver(z)).estado, "Validado correctamente");
});

test("reconteo vacío sigue pendiente", async () => {
  const z = b.zonas[5].id;
  await preparar(z, { [A]: 1 }, { [A]: 2 });
  await post(z, "comparar");
  await post(z, "reconteo", await difs(z));
  await post(z, "validar-reconteo");
  assert.equal((await ver(z)).estado, "Con diferencias");
});

test("no admin no entra y el stock no cambió", async () => {
  assert.equal((await s.api("GET", `/zonas/${b.zonas[0].id}/validacion`, undefined, "operario")).status, 403);
  assert.equal(await sumas(), antes);
});

test("revisión: zona con un conteo vacío o ambos vacíos se puede terminar", async () => {
  const c = await crearBase(s, "Vacios");
  const z = c.zonas[0].id, z2 = c.zonas[1].id;
  await c.leer(z, 1, A, 1);
  await cargar(z, 1, await exp(z, 1));
  assert.equal((await cargar(z, 2, await exp(z, 2))).status, 200);
  await post(z, "comparar");
  assert.equal((await ver(z)).diferencias[0].causa, "SOLO_CONTEO_1");
  for (const n of [1, 2]) await cargar(z2, n, await exp(z2, n));
  await post(z2, "comparar");
  assert.equal((await ver(z2)).estado, "Validado correctamente");
});

test("revisión: espacio final en el catálogo no bloquea la zona", async () => {
  const c = await crearBase(s, "Espacios");
  await s.pool.query("UPDATE catalogo_productos SET referencia='CO0495240C ', sku='101 ' WHERE codigo_barras=?", [A]);
  const z = c.zonas[0].id;
  for (const n of [1, 2]) await c.leer(z, n, A, n);
  for (const n of [1, 2]) assert.equal((await cargar(z, n, await exp(z, n))).status, 200);
  await post(z, "comparar");
  assert.equal((await post(z, "reconteo", await difs(z))).status, 200);
});

test("revisión: otro reconteo no reemplaza al anterior sin confirmar", async () => {
  const c = await crearBase(s, "Reemplazo");
  const z = c.zonas[0].id;
  for (const n of [1, 2]) await c.leer(z, n, B, n);
  for (const n of [1, 2]) await cargar(z, n, await exp(z, n));
  await post(z, "comparar");
  const d = await difs(z);
  assert.equal((await post(z, "reconteo", await poner(d, { [B]: 1 }))).status, 200);
  const otro = await poner(d, { [B]: 2 });
  const r = await post(z, "reconteo", otro);
  assert.equal(r.status, 409);
  assert.match(r.message, /Ya hay un reconteo/);
  assert.equal((await post(z, "reconteo?reemplazar=1", otro)).status, 200);
});
