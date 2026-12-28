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
// Código base CI0720010: el catálogo le asocia 701, 703, 711, 712, 721, 764...; no 661.
const CI = "CI072001038";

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
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: CI, sku: "701" }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: CI, sku: "703" }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: CI, sku: "701" }), null);
  const filas = await ver(z, b);
  assert.deepEqual(filas.map((f) => [f.sku, Number(f.cantidad)]).sort(), [["701", 2], ["703", 1]]);

  const base = { id_pareja: b.parejas[0].id, conteo: 1, codigo: CI };
  assert.equal((await s.api("PUT", `/zonas/${z}/lecturas`,
    { ...base, uuid: s.uuid(), sku: "703", cantidad_total: 5 }, null)).status, 200);
  assert.equal((await s.api("DELETE", `/zonas/${z}/lecturas`, { ...base, uuid: s.uuid(), sku: "701" }, null)).status, 200);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, Number(f.cantidad)]), [["703", 5]]);
});

test("TERMINADA: las zonas fijas son independientes entre sí y con los dos conteos", async () => {
  const b = await crearBase(s, "Terminada independientes");
  const [t1, t2] = b.terminadas.map((z) => z.id);
  await s.api("POST", `/zonas/${t1}/lecturas`, lectura(b, { sku: "717" }), null);
  await s.api("POST", `/zonas/${t1}/lecturas`, lectura(b, { sku: "717", conteo: 2, cantidad: 3 }), null);
  await s.api("POST", `/zonas/${t2}/lecturas`,
    lectura(b, { codigo: CODIGO_639, sku: "639", referencia: "CI0105070042C" }), null);
  assert.deepEqual((await ver(t1, b, 1)).map((f) => f.sku), ["717"]);
  assert.deepEqual((await ver(t1, b, 2)).map((f) => Number(f.cantidad)), [3]);
  assert.deepEqual((await ver(t2, b, 1)).map((f) => f.referencia), ["CI0105070042C"]);
});

test("TERMINADA: exportar, comparar y reconteo separan por código y SKU", async () => {
  const b = await crearBase(s, "Terminada validador");
  const z = b.terminadas[3].id;
  const ci = (extra) => lectura(b, { codigo: CI, ...extra });
  await s.api("POST", `/zonas/${z}/lecturas`, ci({ sku: "701", cantidad: 2 }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, ci({ sku: "703" }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, ci({ sku: "701", conteo: 2, cantidad: 2 }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, ci({ sku: "703", conteo: 2, cantidad: 4 }), null);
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
  assert.deepEqual(v.diferencias.map((d) => [d.codigo, d.sku, d.c1, d.c2]), [[CI, "703", 1, 4]]);
});

test("TERMINADA: cada escaneo sin SKU crea su propia fila pendiente", async () => {
  const b = await crearBase(s, "Terminada pendiente");
  const z = b.terminadas[0].id;
  const r = await s.api("POST", `/zonas/${z}/lecturas`, lectura(b), null);
  assert.equal(r.status, 200);
  assert.equal(r.body.sku, "");
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { cantidad: 2 }), null);
  assert.deepEqual((await ver(z, b)).map((f) => [f.codigo, f.sku, f.referencia, Number(f.cantidad)]),
    [[CODIGO, "", "", 2], [CODIGO, "", "", 1]]);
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

  // Releer el código crea otra fila pendiente; suma solo cuando se le escribe el mismo SKU.
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b), null);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, Number(f.cantidad)]), [["", 1], ["717", 3]]);
  assert.equal((await cambiar({ sku_anterior: "", sku: "717" })).status, 200);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, Number(f.cantidad)]), [["717", 4]]);

  // Un SKU que existe pero no es de este código se rechaza y no cambia nada.
  const ajeno = await cambiar({ sku_anterior: "717", sku: "639", referencia: "CI0105013042C" });
  assert.equal(ajeno.status, 400);
  assert.match(ajeno.message, /no está asociado al código de barras escaneado/);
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

test("TERMINADA: el SKU tiene que estar asociado al código base, sin importar la talla", async () => {
  const consulta = (sku, codigo) => s.api("GET", `/catalogo/sku/${sku}?codigo=${codigo}`, undefined, null);
  // 701 tiene dos referencias en el catálogo; para este código solo sirve la que empieza por CI0720010.
  const r701 = await consulta("701", CI);
  assert.equal(r701.status, 200);
  assert.deepEqual(r701.body.referencias, ["CI0720010069P"]);
  // Otra talla del mismo producto: mismo resultado.
  for (const sku of ["701", "703", "711", "712", "721", "764"]) {
    assert.equal((await consulta(sku, "CI072001044")).status, 200, sku);
  }
  const ajeno = await consulta("661", CI);
  assert.equal(ajeno.status, 400);
  assert.equal(ajeno.message,
    "El SKU ingresado no está asociado al código de barras escaneado. Verifica el SKU e intenta nuevamente.");

  const b = await crearBase(s, "Terminada asociado");
  const z = b.terminadas[0].id;
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: CI, cantidad: 2 }), null);
  const fila = { id_pareja: b.parejas[0].id, conteo: 1, codigo: CI };
  const cambiar = (extra, id = s.uuid()) =>
    s.api("PUT", `/zonas/${z}/lecturas/sku`, { ...fila, uuid: id, ...extra }, null);

  // Sin saltarse la validación: ni en la tabla ni al registrar con el SKU escrito.
  assert.equal((await cambiar({ sku_anterior: "", sku: "661" })).status, 400);
  assert.equal((await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: CI, sku: "661" }), null)).status, 400);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, Number(f.cantidad)]), [["", 2]]);

  // Reenviar el mismo cambio no lo aplica dos veces.
  const id = s.uuid();
  const id_lectura = (await ver(z, b))[0].id;
  for (let i = 0; i < 2; i++) assert.equal((await cambiar({ id_lectura, sku_anterior: "", sku: "701" }, id)).status, 200);
  assert.deepEqual((await ver(z, b)).map((f) => [f.sku, f.referencia, Number(f.cantidad)]),
    [["701", "CI0720010069P", 2]]);

  // Un código sin SKU asociados en el catálogo no deja escribir ninguno.
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: "ZZ9999940" }), null);
  const sinCatalogo = await s.api("PUT", `/zonas/${z}/lecturas/sku`,
    { ...fila, codigo: "ZZ9999940", uuid: s.uuid(), sku_anterior: "", sku: "701" }, null);
  assert.equal(sinCatalogo.status, 400);
  assert.match(sinCatalogo.message, /no tiene SKU asociados en el catálogo/);
});

// SKU 444: la talla se escoge (34 a 48). El código escaneado no cambia.
const C444 = "1010701420234";
const cambiarTalla = (zona, b, extra) => s.api("PUT", `/zonas/${zona}/lecturas/talla`,
  { id_pareja: b.parejas[0].id, conteo: 1, codigo: C444, sku: "444", ...extra }, null);

test("SKU 444: en TERMINADA se escoge la talla de 34 a 48 y el código se conserva", async () => {
  const b = await crearBase(s, "Talla 444");
  const z = b.terminadas[0].id;
  const leer444 = (extra) => s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: C444, ...extra }), null);
  assert.equal((await leer444({ sku: "444", cantidad: 3 })).body.talla, "34");
  for (const talla of ["48", "34", "40"]) assert.equal((await cambiarTalla(z, b, { talla })).status, 200, talla);
  assert.deepEqual((await ver(z, b)).map((f) => [f.codigo, f.sku, f.talla, Number(f.cantidad)]), [[C444, "444", "40", 3]]);

  // Volver a escanear, editar la cantidad y otra pareja del mismo conteo conservan la talla.
  await leer444({});
  const suma = await s.api("PUT", `/zonas/${z}/lecturas/sku`,
    { uuid: s.uuid(), id_pareja: b.parejas[0].id, conteo: 1, codigo: C444, sku_anterior: "", sku: "444" }, null);
  assert.equal(suma.body.talla, "40");
  await s.api("PUT", `/zonas/${z}/lecturas`,
    { uuid: s.uuid(), id_pareja: b.parejas[0].id, conteo: 1, codigo: C444, sku: "444", cantidad_total: 6 }, null);
  assert.deepEqual((await ver(z, b)).map((f) => [f.talla, Number(f.cantidad)]), [["40", 6]]);
  assert.equal((await leer444({ sku: "444", id_pareja: b.parejas[1].id })).body.talla, "40");

  for (const talla of ["33", "49", "40.5", "", "abc", null, ["40"]]) {
    const r = await cambiarTalla(z, b, { talla });
    assert.equal(r.status, 400, String(talla));
    assert.match(r.message, /34 y 48/);
  }
  assert.equal((await ver(z, b))[0].talla, "40");
});

test("SKU 444: la talla no cambia con otro SKU, sin SKU ni fuera de TERMINADA", async () => {
  const b = await crearBase(s, "Talla solo 444");
  const z = b.terminadas[1].id;
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { sku: "717" }), null);
  const otro = await cambiarTalla(z, b, { codigo: CODIGO, sku: "717", talla: "40" });
  assert.equal(otro.status, 409);
  assert.match(otro.message, /SKU 444/);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: C444 }), null);
  assert.equal((await cambiarTalla(z, b, { sku: "", talla: "40" })).status, 409);
  assert.equal((await cambiarTalla(z, b, { talla: "40" })).status, 404); // la fila aún no tiene el SKU 444

  const normal = b.zonas[0].id;
  const r = await s.api("POST", `/zonas/${normal}/lecturas`, lectura(b, { codigo: C444 }), null);
  assert.equal(r.body.sku, "444");
  assert.equal((await cambiarTalla(normal, b, { talla: "40" })).status, 409);
  assert.equal((await ver(normal, b))[0].talla, "34");
});

test("SKU 444: cada conteo guarda su talla y el validador usa la escogida", async () => {
  const b = await crearBase(s, "Talla validador");
  const z = b.terminadas[2].id;
  for (const conteo of [1, 2]) {
    await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: C444, sku: "444", conteo }), null);
  }
  await cambiarTalla(z, b, { talla: "40" });
  await cambiarTalla(z, b, { talla: "41", conteo: 2 });
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: C444, sku: "444", conteo: 2, cantidad: 1 }), null);
  await s.api("POST", `/zonas/${z}/lecturas`, lectura(b, { codigo: C444, sku: "444", cantidad: 1 }), null);
  assert.deepEqual([(await ver(z, b, 1))[0].talla, (await ver(z, b, 2))[0].talla], ["40", "41"]);

  const cargar = async (n) => {
    const x = await s.api("GET", `/zonas/${z}/exportar?conteo=${n}`, undefined, null);
    const { filas } = await leerExcel(x.buffer, "CONTEO");
    assert.equal((await s.api("POST", `/zonas/${z}/conteos/${n}`, x.buffer)).status, 200);
    return filas.map((f) => [f.codigo, f.talla]);
  };
  assert.deepEqual(await cargar(1), [[C444, "40"]]);
  assert.deepEqual(await cargar(2), [[C444, "41"]]);
  const distintas = await s.api("POST", `/zonas/${z}/comparar`);
  assert.equal(distintas.status, 400);
  assert.match(distintas.message, /tallas distintas entre los dos conteos/);

  // Si se corrige la talla después de exportar, hay que exportar otra vez.
  assert.equal((await cambiarTalla(z, b, { talla: "40", conteo: 2 })).status, 200);
  const viejo = await s.api("POST", `/zonas/${z}/comparar`);
  assert.equal(viejo.status, 409);
  assert.match(viejo.message, /talla/);
  await cargar(2);
  const ok = await s.api("POST", `/zonas/${z}/comparar`);
  assert.equal(ok.status, 200, ok.message);
  // Con la zona ya comparada no se admite el cambio.
  assert.equal((await cambiarTalla(z, b, { talla: "42" })).status, 409);
});

// ---------- Una fila por lectura hasta que tenga SKU ----------
const resumen = (filas) => filas.map((f) => [f.sku, Number(f.cantidad)]).sort((a, b) => a[0].localeCompare(b[0]) || a[1] - b[1]);
function ayudas(b, z, codigo = "CI072001047") {
  const fila = { id_pareja: b.parejas[0].id, conteo: 1, codigo };
  const pedir = (metodo, ruta, extra) => s.api(metodo, `/zonas/${z}/lecturas${ruta}`, { ...fila, uuid: s.uuid(), ...extra }, null);
  return {
    escanear: (extra) => pedir("POST", "", { cantidad: 1, ...extra }),
    asignar: (id_lectura, sku, extra) => pedir("PUT", "/sku", { id_lectura, sku_anterior: "", sku, ...extra }),
    editar: (id_lectura, cantidad_total) => pedir("PUT", "", { id_lectura, sku: "", cantidad_total }),
    borrar: (id_lectura) => pedir("DELETE", "", { id_lectura, sku: "" }),
    pendientes: async () => (await ver(z, b)).filter((f) => !f.sku),
  };
}

test("TERMINADA: el ejemplo completo, con dos SKU para el mismo código en las 4 zonas", async () => {
  const b = await crearBase(s, "Pendientes ejemplo");
  for (const { id: z } of b.terminadas) {
    const a = ayudas(b, z);
    await a.escanear();
    assert.equal((await a.asignar((await a.pendientes())[0].id, "701")).status, 200);
    await a.escanear();
    assert.deepEqual(resumen(await ver(z, b)), [["", 1], ["701", 1]]);
    await a.asignar((await a.pendientes())[0].id, "701");
    assert.deepEqual(resumen(await ver(z, b)), [["701", 2]]);
    await a.escanear();
    assert.equal((await a.asignar((await a.pendientes())[0].id, "703")).status, 200);
    assert.deepEqual(resumen(await ver(z, b)), [["701", 2], ["703", 1]]);
  }
});

test("TERMINADA: el SKU, la edición y el borrado tocan solo la fila escogida", async () => {
  const b = await crearBase(s, "Pendientes por fila");
  const z = b.terminadas[0].id;
  const a = ayudas(b, z);
  for (let i = 0; i < 4; i++) await a.escanear();
  const [f4, f3, f2, f1] = await a.pendientes();
  assert.equal(new Set([f1.id, f2.id, f3.id, f4.id]).size, 4);

  assert.equal((await a.asignar(f2.id, "661")).status, 400); // SKU ajeno: sigue pendiente
  assert.equal((await a.pendientes()).length, 4);
  assert.equal((await a.asignar(f2.id, "701")).status, 200);
  assert.equal((await a.editar(f3.id, 5)).status, 200);
  assert.equal((await a.borrar(f1.id)).status, 200);
  assert.deepEqual((await a.pendientes()).map((f) => [f.id, Number(f.cantidad)]), [[f4.id, 1], [f3.id, 5]]);

  // Lo que otra persona ya cambió no se pisa.
  assert.equal((await a.editar(f1.id, 9)).status, 404);
  assert.equal((await a.asignar(f1.id, "701")).status, 404);
  assert.equal((await a.editar(f2.id, 9)).status, 409);
  assert.equal((await a.borrar(f2.id)).status, 409);
  assert.equal((await a.asignar(f2.id, "703")).status, 409);
  // Sin decir cuál, y habiendo varias, no se adivina.
  assert.equal((await a.asignar(undefined, "701")).status, 409);
  // Una fila de otra pareja, código o conteo no sirve.
  assert.equal((await a.asignar(f4.id, "701", { id_pareja: b.parejas[1].id })).status, 404);
  assert.equal((await a.asignar(f4.id, "701", { conteo: 2 })).status, 404);

  await a.asignar(f3.id, "701");
  assert.deepEqual(resumen(await ver(z, b)), [["", 1], ["701", 6]]);
});

test("TERMINADA: lecturas y SKU simultáneos no se pierden ni se duplican", async () => {
  const b = await crearBase(s, "Pendientes simultaneas");
  const z = b.terminadas[1].id;
  const a = ayudas(b, z);
  await Promise.all(Array.from({ length: 8 }, () => a.escanear()));
  const filas = await a.pendientes();
  assert.equal(filas.length, 8);
  // Cada fila se asigna dos veces a la vez (doble clic), mientras entran más lecturas.
  const r = await Promise.all([
    ...filas.flatMap((f) => [a.asignar(f.id, "701"), a.asignar(f.id, "701")]), a.escanear(), a.escanear()]);
  assert.deepEqual([...new Set(r.map((x) => x.status))], [200]);
  assert.deepEqual(resumen(await ver(z, b)), [["", 1], ["", 1], ["701", 8]]);
  // Dos personas con SKU distinto para la misma fila: gana una sola.
  const [f] = await a.pendientes();
  const dos = await Promise.all([a.asignar(f.id, "701"), a.asignar(f.id, "703")]);
  assert.deepEqual(dos.map((x) => x.status).sort(), [200, 409]);
  assert.equal((await ver(z, b)).reduce((t, x) => t + Number(x.cantidad), 0), 10);
});

test("TERMINADA: reenviar la misma lectura no crea otra fila, tampoco después de borrarla", async () => {
  const b = await crearBase(s, "Pendientes reenvio");
  const z = b.terminadas[2].id;
  const a = ayudas(b, z);
  const uuid = s.uuid();
  await a.escanear({ uuid });
  await a.escanear({ uuid });
  assert.equal((await a.pendientes()).length, 1);
  await a.borrar((await a.pendientes())[0].id);
  await a.escanear({ uuid });
  assert.equal((await a.pendientes()).length, 0);
});

test("TERMINADA: lo contado con la versión anterior no reaparece ni cambia de total", async () => {
  const b = await crearBase(s, "Pendientes version anterior");
  const z = b.terminadas[3].id;
  const a = ayudas(b, z);
  // Antes, asignar o corregir restaba con otra lectura sin SKU: 1+2 leídos, 3 pasados a 701,
  // luego 4 leídos y corregidos a 3.
  const vieja = (sku, cantidad) => s.pool.query(
    `INSERT INTO invprod_lectura (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad)
     VALUES (?, ?, 1, ?, 'CI072001047', ?, ?, '47', ?)`,
    [s.uuid(), z, b.parejas[0].id, sku, sku ? "CI0720010069P" : "", cantidad]);
  for (const [sku, n] of [["", 1], ["", 2], ["", -3], ["701", 3], ["", 4], ["", -1]]) await vieja(sku, n);
  assert.deepEqual(resumen(await ver(z, b)), [["", 3], ["701", 3]]);
  await a.escanear();
  const [nueva, parcial] = await a.pendientes();
  assert.equal((await a.asignar(nueva.id, "701")).status, 200);
  assert.deepEqual(resumen(await ver(z, b)), [["", 3], ["701", 4]]);
  assert.equal((await a.editar(parcial.id, 2)).status, 200);
  assert.deepEqual(resumen(await ver(z, b)), [["", 2], ["701", 4]]);
  assert.equal((await a.asignar(parcial.id, "703")).status, 200);
  assert.deepEqual(resumen(await ver(z, b)), [["701", 4], ["703", 2]]);
});

test("zona normal: releer un código sigue sumando en la misma fila", async () => {
  const b = await crearBase(s, "Normal sigue igual");
  const z = b.zonas[0].id;
  for (let i = 0; i < 3; i++) await s.api("POST", `/zonas/${z}/lecturas`, lectura(b), null);
  assert.deepEqual((await ver(z, b)).map((f) => [f.codigo, f.sku, Number(f.cantidad)]), [[CODIGO, "717", 3]]);
});
