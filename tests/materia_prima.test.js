/* Gian Carlos ADSO */
import test from "node:test";
import assert from "node:assert/strict";
import ExcelJS from "exceljs";
import { iniciar } from "./servidor.js";

const s = await iniciar();
test.after(() => s.cerrar());

// Catálogo mínimo, con los títulos del archivo real.
const TITULOS = ["Referencia", "Código barra principal", "Desc. item", "Talla", "UM compra"];
async function excelCatalogo(filas, encabezado = TITULOS) {
  const l = new ExcelJS.Workbook();
  const h = l.addWorksheet("Materias primas");
  h.addRow(encabezado);
  filas.forEach((f) => h.addRow(f));
  return Buffer.from(await l.xlsx.writeBuffer());
}
const importar = async (filas, quien = "admin") => s.api("POST", "/materia/catalogo", await excelCatalogo(filas), quien);

// Inventario de Materia Prima con sus cuatro zonas.
async function crearMateria(nombre) {
  const r = await s.api("POST", "/inventarios", { nombre, tipo: "MATERIA_PRIMA" });
  assert.equal(r.status, 201, r.message);
  const inv = r.body.id;
  const zonas = (await s.api("GET", `/inventarios/${inv}/zonas`)).body;
  const parejas = (await s.api("GET", `/inventarios/${inv}/parejas`)).body;
  const leer = (zona, datos, quien = null) => s.api("POST", `/zonas/${zona}/lecturas`,
    { uuid: s.uuid(), id_pareja: parejas[0].id, conteo: 1, ...datos }, quien);
  const ver = async (zona, conteo = 1, pareja = parejas[0].id) =>
    (await s.api("GET", `/zonas/${zona}/lecturas?conteo=${conteo}&id_pareja=${pareja}`)).body
      .map((f) => [f.codigo, f.referencia, f.descripcion, f.talla, f.sku, Number(f.cantidad)]);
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
  assert.deepEqual(m.zonas.map((z) => [z.nombre, z.tipo]), ["A1", "A2", "A3", "A4"].map((z) => [z, "NORMAL"]));
  assert.equal(m.parejas.length, 12);
  const mp = (await s.api("GET", "/inventarios?tipo=MATERIA_PRIMA", undefined, null)).body;
  const prod = (await s.api("GET", "/inventarios?tipo=PRODUCCION", undefined, null)).body;
  assert.ok(mp.some((i) => i.id === m.inv));
  assert.ok(!prod.some((i) => i.id === m.inv));
  assert.equal((await s.api("GET", "/inventarios?tipo=OTRO", undefined, null)).status, 400);
  assert.equal((await s.api("POST", "/inventarios", { nombre: "MP malo", tipo: "OTRO" })).status, 400);
});

test("Catálogo: importar, actualizar sin duplicar y conservar ceros", async () => {
  const filas = [
    ["TELA-R", "0012345678905", "TELA NEGRA", null, "MT"],
    ["PLANT-R", "5000000000336", "PLANTILLA", "36", "PAR"],
  ];
  assert.equal((await importar(filas, null)).status, 401);
  assert.equal((await importar(filas, "operario")).status, 403);
  const a = await importar(filas);
  assert.equal(a.status, 200, a.message);
  assert.deepEqual(a.body, { productos: 2, nuevos: 2, actualizados: 0, sinCambios: 0, conservados: 0, numericos: 0 });
  // Segunda carga: uno cambia, otro es nuevo y el que no viene se conserva.
  const b = await importar([["PLANT-R", "5000000000336", "PLANTILLA CONFORT", "36", "PAR"],
    ["PEGA-R", "ACPLAST015", "PEGANTE", null, "KG"]]);
  assert.deepEqual(b.body, { productos: 2, nuevos: 1, actualizados: 1, sinCambios: 0, conservados: 1, numericos: 0 });
  const [[{ n }]] = await s.pool.query("SELECT COUNT(*) AS n FROM invprod_catalogo_mp");
  assert.equal(n, 3);
  const p = (await s.api("GET", "/materia/productos/0012345678905", undefined, null)).body;
  assert.deepEqual(p, { codigo: "0012345678905", sku: "MT", referencia: "TELA-R", descripcion: "TELA NEGRA", talla: "N/A", enCatalogo: true, editables: [] });
  const u = (await s.api("GET", "/materia/unidades", undefined, null)).body;
  for (const x of ["KG", "MT", "PAR", "N/A"]) assert.ok(u.includes(x), x);
});

test("Catálogo: un archivo con errores no cambia nada", async () => {
  const antes = (await s.api("GET", "/materia/catalogo")).body.productos;
  const malo = await importar([["OK", "7000000000001", "BIEN", null, "UND"], ["X", null, "SIN CODIGO", null, "UND"]]);
  assert.equal(malo.status, 400);
  assert.match(malo.message, /No se importó nada. Fila 3: falta el código/);
  assert.match((await importar([["A", "7000000000002", "UNO", null, "UND"], ["B", "7000000000002", "DOS", null, "UND"]])).message,
    /repetido con datos distintos/);
  assert.match((await importar([["A", 12345678901234567890, "UNO", null, "UND"]])).message, /debe estar como texto/);
  const sinCol = await s.api("POST", "/materia/catalogo", await excelCatalogo([["A", "B"]], ["Referencia", "Talla"]));
  assert.match(sinCol.message, /Faltan columnas.*Código de barras, Desc. item, UM compra/);
  assert.equal((await s.api("POST", "/materia/catalogo", Buffer.from("basura"))).status, 400);
  assert.equal((await s.api("GET", "/materia/catalogo")).body.productos, antes);
});

test("Captura: los datos salen del catálogo y sin coincidencia se guarda N/A", async () => {
  const m = await crearMateria("MP captura");
  const z = m.zonas[0].id;
  const ok = await m.leer(z, { codigo: "5000000000336", cantidad: "1,25" });
  assert.equal(ok.status, 200, ok.message);
  assert.deepEqual(ok.body.advertencias, []);
  assert.equal((await m.leer(z, { codigo: "5000000000336", cantidad: 2 })).status, 200);
  const na = await m.leer(z, { codigo: "9999", cantidad: 0.5 });
  assert.equal(na.status, 200, na.message);
  assert.match(na.body.advertencias[0], /No está en el catálogo/);
  assert.deepEqual(await m.ver(z), [["9999", "N/A", "N/A", "N/A", "N/A", 0.5],
    ["5000000000336", "PLANT-R", "PLANTILLA CONFORT", "36", "PAR", 3.25]]);
  assert.match((await m.leer(z, { codigo: "9999", cantidad: 1.2345 })).message, /más de 3 decimales/);
  assert.equal((await m.leer(z, { codigo: "9999", cantidad: 0 })).status, 400);

  // Cuando el código llega al catálogo, el registro N/A se completa y no se parte en dos.
  await importar([["NUEVA-R", "9999", "RECIEN CREADA", null, "UND"]]);
  await m.leer(z, { codigo: "9999", cantidad: 1 });
  assert.deepEqual((await m.ver(z))[0], ["9999", "NUEVA-R", "RECIEN CREADA", "N/A", "UND", 1.5]);

  // Editar la cantidad y borrar van por código.
  const fila = { id_pareja: m.parejas[0].id, conteo: 1, codigo: "9999" };
  assert.equal((await s.api("PUT", `/zonas/${z}/lecturas`, { ...fila, uuid: s.uuid(), cantidad_total: "7,125" }, null)).status, 200);
  assert.equal((await m.ver(z)).find((f) => f[0] === "9999")[5], 7.125);
  assert.equal((await s.api("DELETE", `/zonas/${z}/lecturas`, { ...fila, uuid: s.uuid() }, null)).status, 200);
  assert.equal((await m.ver(z)).length, 1);
});

test("Referencia y descripción: se escriben a mano solo cuando faltan", async () => {
  const m = await crearMateria("MP manual");
  const otro = await crearMateria("MP manual otro");
  const [a1, a2] = m.zonas.map((z) => z.id);
  const editar = (datos, zona = a1) => s.api("PUT", `/zonas/${zona}/lecturas/producto`, datos, null);
  const consulta = async (codigo) => (await s.api("GET", `/materia/productos/${codigo}?zona=${a1}`, undefined, null)).body;
  assert.deepEqual((await consulta("MAN001")).editables, ["referencia", "descripcion"]);

  // Al registrar.
  const r = await m.leer(a1, { codigo: "MAN001", cantidad: 2, referencia: "  hilo-9 ", descripcion: "Hilo   rojo" });
  assert.equal(r.status, 200, r.message);
  assert.deepEqual(r.body.advertencias, []);
  assert.deepEqual(await m.ver(a1), [["MAN001", "HILO-9", "HILO ROJO", "N/A", "N/A", 2]]);
  // Vale para otra zona y el segundo conteo, no para otro inventario.
  await m.leer(a2, { codigo: "MAN001", cantidad: 1, conteo: 2 });
  assert.equal((await m.ver(a2, 2))[0][1], "HILO-9");
  await otro.leer(otro.zonas[0].id, { codigo: "MAN001", cantidad: 1 });
  assert.equal((await otro.ver(otro.zonas[0].id))[0][1], "N/A");

  // En la tabla: un campo a la vez, se puede corregir y dejar vacío.
  assert.equal((await editar({ codigo: "MAN001", referencia: "HILO-10" })).status, 200);
  assert.deepEqual((await m.ver(a1))[0].slice(1, 3), ["HILO-10", "HILO ROJO"]);
  assert.equal((await editar({ codigo: "MAN001", descripcion: "" })).body.descripcion, "N/A");
  assert.equal((await editar({ codigo: "MAN001", descripcion: "HILO ROJO" })).status, 200);
  const x = await hoja((await s.api("GET", `/zonas/${a1}/exportar?conteo=1`, undefined, null)).buffer);
  assert.deepEqual(x.getRow(2).values.slice(5, 7), ["HILO-10", "HILO ROJO"]);

  assert.equal((await editar({ codigo: "MAN001", referencia: "X".repeat(151) })).status, 400);
  assert.equal((await editar({ codigo: "MAN001" })).status, 400);
  assert.equal((await editar({ codigo: "NOESTA", referencia: "X" })).status, 404);

  // Lo que sí está en el catálogo no se cambia; solo se habilita lo que le falta.
  await importar([["BOT-1", "MAN002", null, null, "UND"]]);
  await m.leer(a1, { codigo: "MAN002", cantidad: 1, referencia: "OTRA", descripcion: "BOTON" });
  assert.deepEqual((await m.ver(a1))[0].slice(1, 3), ["BOT-1", "BOTON"]);
  assert.deepEqual((await consulta("MAN002")).editables, ["descripcion"]);
  assert.equal((await editar({ codigo: "MAN002", referencia: "OTRA" })).status, 409);

  // Cuando el producto llega al catálogo, manda el catálogo.
  await importar([["OFICIAL", "MAN001", "HILO OFICIAL", null, "UND"]]);
  assert.deepEqual((await m.ver(a1)).find((f) => f[0] === "MAN001").slice(1, 5), ["OFICIAL", "HILO OFICIAL", "N/A", "UND"]);
});

test("UM Compra: se edita en el inventario, en ambos conteos, sin tocar el catálogo", async () => {
  const m = await crearMateria("MP unidad");
  const n = await crearMateria("MP unidad otro");
  const [a1, a2] = m.zonas.map((z) => z.id);
  const cod = "5000000000336";
  await m.leer(a1, { codigo: cod, cantidad: 10 });
  await m.leer(a1, { codigo: cod, cantidad: 10, conteo: 2 });
  await n.leer(n.zonas[0].id, { codigo: cod, cantidad: 1 });
  const um = (zona, codigo, unidad) => s.api("PUT", `/zonas/${zona}/lecturas/unidad`, { codigo, unidad }, null);
  assert.equal((await um(a1, cod, "und")).status, 200);
  assert.equal((await m.ver(a1))[0][4], "UND");
  assert.equal((await m.ver(a1, 2))[0][4], "UND");
  await m.leer(a2, { codigo: cod, cantidad: 1 });
  assert.equal((await m.ver(a2))[0][4], "UND");
  // El otro inventario y el catálogo siguen igual, también al importar de nuevo.
  assert.equal((await n.ver(n.zonas[0].id))[0][4], "PAR");
  assert.equal((await s.api("GET", `/materia/productos/${cod}`, undefined, null)).body.sku, "PAR");
  await importar([["PLANT-R", cod, "PLANTILLA CONFORT", "36", "CM"]]);
  assert.equal((await m.ver(a1))[0][4], "UND");
  assert.equal((await n.ver(n.zonas[0].id))[0][4], "PAR"); // lo registrado se conserva
  await importar([["PLANT-R", cod, "PLANTILLA CONFORT", "36", "PAR"]]);

  assert.equal((await um(a1, cod, "XX")).status, 400);
  assert.equal((await um(a1, "0000", "KG")).status, 404);
  const inv = (await s.api("POST", "/inventarios", { nombre: "Prod sin UM" })).body.id;
  const zona = (await s.api("GET", `/inventarios/${inv}/zonas`)).body[0].id;
  assert.equal((await um(zona, cod, "KG")).status, 409);
});

test("Registros anteriores al catálogo: conservan su unidad y su talla", async () => {
  const m = await crearMateria("MP anterior");
  const z = m.zonas[0].id;
  await s.pool.query(
    `INSERT INTO invprod_lectura (uuid, id_zona, conteo, id_pareja, codigo, sku, referencia, talla, cantidad)
     VALUES (?, ?, 1, ?, 'ACPLAST015', 'KILO', 'N/A', 'XL', 4)`, [s.uuid(), z, m.parejas[0].id]);
  assert.deepEqual(await m.ver(z), [["ACPLAST015", "PEGA-R", "PEGANTE", "XL", "KILO", 4]]);
  await m.leer(z, { codigo: "ACPLAST015", cantidad: 1 });
  assert.deepEqual(await m.ver(z), [["ACPLAST015", "PEGA-R", "PEGANTE", "XL", "KILO", 5]]);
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
  await importar([["T-01", "TELA01", "TELA AZUL", null, "MT"]]); // PEG no está en el catálogo
  const leer = (pareja, conteo, codigo, cantidad) => s.api("POST", `/zonas/${z}/lecturas`,
    { uuid: s.uuid(), id_pareja: pareja, conteo, codigo, cantidad }, null);
  await leer(p1, 1, "TELA01", 10.5);
  await leer(p2, 1, "TELA01", 2.25);   // Conteo 1: 12,75
  await leer(p1, 1, "PEG", 3.125);
  await leer(p1, 2, "TELA01", 12.75);
  await leer(p1, 2, "PEG", 3.1);      // diferencia -0,025

  const exportarYCargar = async (n) => {
    const x = await s.api("GET", `/zonas/${z}/exportar?conteo=${n}`, undefined, null);
    assert.equal(x.status, 200);
    assert.deepEqual(titulos(await hoja(x.buffer)),
      ["Pareja", "Conteo", "Zona", "Codigo", "Referencia", "Descripción", "Talla", "UM Compra", "Cantidad", "Fecha"]);
    assert.equal((await s.api("POST", `/zonas/${z}/conteos/${n}`, x.buffer)).status, 200);
  };
  for (const n of [1, 2]) await exportarYCargar(n);
  // Cambiar la UM después de exportar obliga a exportar otra vez.
  await s.api("PUT", `/zonas/${z}/lecturas/unidad`, { codigo: "PEG", unidad: "KG" }, null);
  assert.match((await s.api("POST", `/zonas/${z}/comparar`)).message, /cambios de UM/);
  for (const n of [1, 2]) await exportarYCargar(n);
  const c = await s.api("POST", `/zonas/${z}/comparar`);
  assert.equal(c.status, 200, c.message);
  const v = (await s.api("GET", `/zonas/${z}/validacion`)).body;
  assert.equal(v.materia, true);
  assert.deepEqual(v.advertencias, []);
  assert.deepEqual(v.diferencias.map((d) => [d.codigo, d.sku, d.c1, d.c2, d.diferencia]),
    [["PEG", "KG", 3.125, 3.1, -0.025]]);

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
  assert.deepEqual(titulos(fin), ["Código de barras", "Referencia", "Descripción", "Talla", "UM Compra", "Cantidad final validada"]);
  const valores = [];
  fin.eachRow((row, i) => { if (i > 1) valores.push(row.values.slice(1)); });
  assert.deepEqual(valores.sort(), [["PEG", "N/A", "N/A", "N/A", "KG", 3.125],
    ["TELA01", "T-01", "TELA AZUL", "N/A", "MT", 12.75]]);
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
