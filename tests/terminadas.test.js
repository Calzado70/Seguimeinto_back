/* Gian Carlos ADSO */
import test from "node:test";
import assert from "node:assert/strict";
import { iniciar, crearBase } from "./servidor.js";
import { leer as leerExcel } from "../app/invprod/excel.js";

const s = await iniciar();
test.after(() => s.cerrar());

// Catálogo de prueba: 717 → una referencia; 639 → dos referencias.
const CODIGO = "1010113722634";
const CODIGO_639 = "1010105420233";

const lectura = (b, extra) => ({
  uuid: s.uuid(), id_pareja: b.parejas[0].id, conteo: 1, codigo: CODIGO, cantidad: 1, ...extra,
});
const ver = async (zona, b, conteo = 1) =>
  (await s.api("GET", `/zonas/${zona}/lecturas?conteo=${conteo}&id_pareja=${b.parejas[0].id}`)).body;

test("inventario nuevo trae TERMINADA 1-4, fijas y primero en la lista", async () => {
  const inv = (await s.api("POST", "/inventarios", { nombre: "Solo fijas" })).body.id;
  const zonas = (await s.api("GET", `/inventarios/${inv}/zonas`)).body;
  assert.deepEqual(zonas.map((z) => [z.nombre, z.tipo]),
    [1, 2, 3, 4].map((n) => [`TERMINADA ${n}`, "TERMINADA"]));
  const z = zonas[0].id;
  const r1 = await s.api("PUT", `/inventarios/${inv}/zonas/${z}`, { nombre: "Otra" });
  assert.equal(r1.status, 409);
  assert.equal((await s.api("DELETE", `/inventarios/${inv}/zonas/${z}`)).status, 409);
  // El admin sigue creando zonas propias, que se pueden editar y borrar.
  const nueva = (await s.api("POST", `/inventarios/${inv}/zonas`, { nombre: "BODEGA MATERIALES" })).body.id;
  assert.equal((await s.api("PUT", `/inventarios/${inv}/zonas/${nueva}`, { nombre: "BODEGA PRODUCTO" })).status, 200);
  assert.equal((await s.api("DELETE", `/inventarios/${inv}/zonas/${nueva}`)).status, 200);
});

test("una zona normal llamada TERMINADA no activa la captura especial", async () => {
  const inv = (await s.api("POST", "/inventarios", { nombre: "Nombre parecido" })).body.id;
  const r = await s.api("POST", `/inventarios/${inv}/zonas`, { nombre: "TERMINADA 5" });
  const parejas = (await s.api("GET", `/inventarios/${inv}/parejas`)).body;
  const g = await s.api("POST", `/zonas/${r.body.id}/lecturas`,
    { uuid: s.uuid(), id_pareja: parejas[0].id, conteo: 1, codigo: CODIGO, cantidad: 1, sku: "999" }, null);
  assert.equal(g.status, 200);
  assert.equal(g.body.sku, "717"); // sale del código, ignora el SKU enviado
});

test("consulta de SKU: una referencia, varias, o no existe", async () => {
  const uno = await s.api("GET", "/catalogo/sku/717", undefined, null);
  assert.equal(uno.status, 200);
  assert.deepEqual(uno.body.referencias, ["CI0113015072P"]);
  const dos = await s.api("GET", "/catalogo/sku/639", undefined, null);
  assert.deepEqual(dos.body.referencias, ["CI0105013042C", "CI0105070042C"]);
  const no = await s.api("GET", "/catalogo/sku/NOEXISTE1", undefined, null);
  assert.equal(no.status, 404);
  assert.match(no.message, /No se encontró el producto/);
});

test("TERMINADA: SKU digitado y referencia del catálogo", async () => {
  const b = await crearBase(s, "Terminada captura");
  const z = b.terminadas[0].id;
  const malo = await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "NOEXISTE1" }), null);
  assert.equal(malo.status, 404);
  // Una referencia inventada se rechaza aunque el SKU exista.
  const ajena = await s.api("POST", `/zonas/${z}/lecturas`,
    lectura(b, { sku: "717", referencia: "CI0105013042C" }), null);
  assert.equal(ajena.status, 400);

  const ok = await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "717", cantidad: 2 }), null);
  assert.equal(ok.status, 200);
  assert.equal(ok.body.referencia, "CI0113015072P");
  assert.equal(ok.body.talla, "34");
  assert.deepEqual((await ver(z, b)).map((f) => [f.codigo, f.sku, f.referencia, Number(f.cantidad)]),
    [[CODIGO, "717", "CI0113015072P", 2]]);
});

test("TERMINADA: SKU con varias referencias exige escoger una", async () => {
  const b = await crearBase(s, "Terminada varias");
  const z = b.terminadas[1].id;
  const sin = await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: CODIGO_639, sku: "639" }), null);
  assert.equal(sin.status, 400);
  assert.match(sin.message, /varias referencias/);
  const con = await s.api("POST", `/zonas/${z}/lecturas`,
    lectura(b, { codigo: CODIGO_639, sku: "639", referencia: "ci0105070042c" }), null);
  assert.equal(con.status, 200);
  assert.equal(con.body.referencia, "CI0105070042C");
  // Otra referencia para el mismo código y SKU se rechaza.
  const otra = await s.api("POST", `/zonas/${z}/lecturas`,
    lectura(b, { codigo: CODIGO_639, sku: "639", referencia: "CI0105013042C" }), null);
  assert.equal(otra.status, 409);
});

test("TERMINADA: mismo código con dos SKU son filas separadas; editar y borrar por SKU", async () => {
  const b = await crearBase(s, "Terminada filas");
  const z = b.terminadas[2].id;
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "717" }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "639", referencia: "CI0105013042C" }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "717" }), null);
  const filas = await ver(z, b);
  assert.deepEqual(filas.map((f) => [f.sku, Number(f.cantidad)]).sort(), [["639", 1], ["717", 2]]);

  const base = { id_pareja: b.parejas[0].id, conteo: 1, codigo: CODIGO };
  assert.equal((await s.api("PUT", `/zonas/${z}/lecturas`,
    { ...base, uuid: s.uuid(), sku: "639", cantidad_total: 5 }, null)).status, 200);
  assert.equal((await s.api("DELETE", `/zonas/${z}/lecturas`, { ...base, uuid: s.uuid(), sku: "717" })).status, 200);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, Number(f.cantidad)]), [["639", 5]]);
});

test("TERMINADA: las zonas fijas son independientes entre sí y con los dos conteos", async () => {
  const b = await crearBase(s, "Terminada independientes");
  const [t1, t2] = b.terminadas.map((z) => z.id);
  await s.api("POST", `/zonas/${t1}/lecturas`, lectura(b, { sku: "717" }), null);
  await s.api("POST", `/zonas/${t1}/lecturas`, lectura(b, { sku: "717", conteo: 2, cantidad: 3 }), null);
  await s.api("POST", `/zonas/${t2}/lecturas`, lectura(b, { sku: "639", referencia: "CI0105070042C" }), null);
  assert.deepEqual((await ver(t1, b, 1)).map((f) => f.sku), ["717"]);
  assert.deepEqual((await ver(t1, b, 2)).map((f) => Number(f.cantidad)), [3]);
  assert.deepEqual((await ver(t2, b, 1)).map((f) => f.referencia), ["CI0105070042C"]);
});

test("TERMINADA: exportar, comparar y reconteo separan por código y SKU", async () => {
  const b = await crearBase(s, "Terminada validador");
  const z = b.terminadas[3].id;
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "717", cantidad: 2 }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "639", referencia: "CI0105013042C" }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "717", conteo: 2, cantidad: 2 }), null);
  await s.api("POST", `/zonas/${z}/lecturas`,
    lectura(b, { sku: "639", referencia: "CI0105013042C", conteo: 2, cantidad: 4 }), null);
  for (const n of [1, 2]) {
    const x = await s.api("GET", `/zonas/${z}/exportar?conteo=${n}`, undefined, null);
    const { filas } = await leerExcel(x.buffer, "CONTEO");
    assert.equal(filas.length, 2);
    assert.equal((await s.api("POST", `/zonas/${z}/conteos/${n}`, x.buffer)).status, 200);
  }
  const c = await s.api("POST", `/zonas/${z}/comparar`);
  assert.equal(c.status, 200, c.message);
  assert.equal(c.body.pendientes, 1);
  const v = (await s.api("GET", `/zonas/${z}/validacion`)).body;
  assert.deepEqual(v.diferencias.map((d) => [d.codigo, d.sku, d.c1, d.c2]), [[CODIGO, "639", 1, 4]]);
});

test("TERMINADA: escanear sin SKU crea un registro pendiente; releer suma en el mismo", async () => {
  const b = await crearBase(s, "Terminada pendiente");
  const z = b.terminadas[0].id;
  const r = await s.api("POST", `/zonas/${z}/lecturas`, lectura(b), null);
  assert.equal(r.status, 200);
  assert.equal(r.body.sku, "");
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { cantidad: 2 }), null);
  assert.deepEqual((await ver(z, b)).map((f) => [f.codigo, f.sku, f.referencia, Number(f.cantidad)]),
    [[CODIGO, "", "", 3]]);
  // No se exporta con códigos sin SKU.
  const x = await s.api("GET", `/zonas/${z}/exportar?conteo=1`, undefined, null);
  assert.equal(x.status, 409);
  assert.match(x.message, /sin SKU/);
});

test("TERMINADA: escribir el SKU en la tabla trae la referencia y conserva la cantidad", async () => {
  const b = await crearBase(s, "Terminada cambio sku");
  const z = b.terminadas[1].id;
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { cantidad: 3 }), null);
  const fila = { id_pareja: b.parejas[0].id, conteo: 1, codigo: CODIGO };
  const cambiar = (extra) => s.api("PUT", `/zonas/${z}/lecturas/sku`, { ...fila, uuid: s.uuid(), ...extra }, null);

  const no = await cambiar({ sku_anterior: "", sku: "NOEXISTE1" });
  assert.equal(no.status, 404);
  assert.match(no.message, /No se encontró el producto/);

  const ok = await cambiar({ sku_anterior: "", sku: "717" });
  assert.equal(ok.status, 200);
  assert.equal(ok.body.referencia, "CI0113015072P");
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, f.referencia, Number(f.cantidad)]),
    [["717", "CI0113015072P", 3]]);

  // Releer el código suma en el mismo registro, ya con su SKU.
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b), null);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, Number(f.cantidad)]), [["717", 4]]);

  // Corregir el SKU: varias referencias exige escoger.
  const varias = await cambiar({ sku_anterior: "717", sku: "639" });
  assert.equal(varias.status, 400);
  const corregido = await cambiar({ sku_anterior: "717", sku: "639", referencia: "CI0105013042C" });
  assert.equal(corregido.status, 200);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, f.referencia, Number(f.cantidad)]),
    [["639", "CI0105013042C", 4]]);

  // Reenviar el mismo cambio no lo aplica dos veces.
  const id = s.uuid();
  await s.api("PUT", `/zonas/${z}/lecturas/sku`, { ...fila, uuid: id, sku_anterior: "639", sku: "717" }, null);
  await s.api("PUT", `/zonas/${z}/lecturas/sku`, { ...fila, uuid: id, sku_anterior: "639", sku: "717" }, null);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, Number(f.cantidad)]), [["717", 4]]);
  assert.equal((await s.api("GET", `/zonas/${z}/exportar?conteo=1`, undefined, null)).status, 200);
});

test("TERMINADA: editar y borrar el registro pendiente; zona normal no acepta cambio de SKU", async () => {
  const b = await crearBase(s, "Terminada pendiente editar");
  const z = b.terminadas[2].id;
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b), null);
  const fila = { id_pareja: b.parejas[0].id, conteo: 1, codigo: CODIGO, sku: "" };
  assert.equal((await s.api("PUT", `/zonas/${z}/lecturas`, { ...fila, uuid: s.uuid(), cantidad_total: 6 }, null)).status, 200);
  assert.deepEqual((await ver(z, b)).map((f) => Number(f.cantidad)), [6]);
  assert.equal((await s.api("DELETE", `/zonas/${z}/lecturas`, { ...fila, uuid: s.uuid() })).status, 200);
  assert.equal((await ver(z, b)).length, 0);

  const normal = b.zonas[0].id;
  await s.api("POST", `/zonas/${normal}/lecturas`, lectura(b), null);
  const r = await s.api("PUT", `/zonas/${normal}/lecturas/sku`,
    { ...fila, uuid: s.uuid(), sku_anterior: "717", sku: "639" }, null);
  assert.equal(r.status, 409);
});
