/* Gian Carlos ADSO */
// Tabla de movimientos entre bodegas: quién envía, quién consume, tipo fijo,
// permisos en el servidor y devolución por defecto.
import test from "node:test";
import assert from "node:assert/strict";
import { iniciar } from "./servidor.js";

const s = await iniciar();
test.after(() => s.cerrar());
const BASE = "ZZ990100138", FINAL = "ZZ9901001110P38"; // con característica 110P
const TALLERES = [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19];

const id = async (codigo) => (await s.pool.query("SELECT id_producto FROM productos WHERE codigo = ?", [codigo]))[0][0]?.id_producto;
await s.pool.query("INSERT INTO productos (codigo, estado) VALUES (?, 'ACTIVO')", [BASE]);
await s.pool.query("INSERT IGNORE INTO caracteristicas (valor) VALUES ('110P')");

/** Pone al operario (id 5) en una bodega con esos permisos y fija los saldos. */
async function preparar(bodega, permisos, saldos) {
  await s.pool.query("UPDATE usuarios SET id_bodega = ? WHERE id_usuario = 5", [bodega]);
  await s.pool.query("DELETE FROM permisos_bodegas WHERE id_usuario = 5");
  for (const b of permisos) await s.pool.query("INSERT INTO permisos_bodegas (id_usuario, id_bodega) VALUES (5, ?)", [b]);
  await s.pool.query("DELETE i FROM inventario i JOIN productos p USING (id_producto) WHERE p.codigo LIKE 'ZZ99%'");
  for (const [b, n] of Object.entries(saldos)) {
    await s.pool.query("INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible) VALUES (?, ?, ?)", [await id(BASE), b, n]);
  }
}
async function stock(codigo = BASE) {
  const [f] = await s.pool.query(
    "SELECT i.id_bodega b, i.cantidad_disponible n FROM inventario i JOIN productos p USING (id_producto) WHERE p.codigo = ? ORDER BY 1", [codigo]);
  return Object.fromEntries(f.map((x) => [x.b, Number(x.n)]));
}
const ultimo = async () => (await s.pool.query("SELECT * FROM movimientos ORDER BY id_movimiento DESC LIMIT 1"))[0][0];
const mover = (o, d, extra = {}, quien = "operario") => s.http("PUT", "/product/transferencia",
  { id_bodega_origen: o, id_bodega_destino: d, codigo_producto: BASE, cantidad: 10, ...extra }, quien);
const ok = (r) => assert.equal(r.status, 200, r.message);

test("Corte transfiere a un taller, y solo a talleres", async () => {
  await preparar(1, [7, 5], { 1: 50 });
  ok(await mover(1, 7, { tipo_movimiento: "PROCESO" }));
  assert.deepEqual(await stock(), { 1: 40, 7: 10 });
  const r = await mover(1, 5);
  assert.equal(r.status, 400);
  assert.match(r.message, /no puede transferir a/);
});

test("Guarnecida Interna consume de Corte: sale de Corte y entra a ella", async () => {
  await preparar(5, [1], { 1: 50, 5: 3 });
  ok(await mover(5, 1, { cantidad: 1.5 }));
  assert.deepEqual(await stock(), { 1: 48.5, 5: 4.5 });
  assert.equal((await ultimo()).tipo_movimiento, "PROCESO");
  const sin = await mover(5, 1, { cantidad: 500 });
  assert.equal(sin.status, 400);
  assert.match(sin.message, /Stock insuficiente en Corte/);
  assert.deepEqual(await stock(), { 1: 48.5, 5: 4.5 });
});

test("Corte Guarnecido consume de taller y de Guarnecida Interna sin descontar dos veces", async () => {
  await preparar(23, [5, 7], { 5: 50, 7: 20 });
  ok(await mover(23, 7));
  ok(await mover(23, 5));
  assert.deepEqual(await stock(), { 5: 40, 7: 10, 23: 20 });
});

test("Montaje consume de Corte Guarnecido y solo acepta PROCESO", async () => {
  await preparar(21, [23], { 2: 5, 5: 50, 23: 30 });
  for (const tipo of ["COMPLETO", "ENTRADA"]) {
    const r = await mover(21, 23, { tipo_movimiento: tipo });
    assert.equal(r.status, 400);
    assert.match(r.message, /solo puede usar PROCESO/);
  }
  ok(await mover(21, 23));
  assert.deepEqual(await stock(), { 2: 5, 5: 50, 21: 10, 23: 20 });
});

test("Terminada consume de Montaje agregando la característica y cuenta medias unidades", async () => {
  await preparar(6, [21], { 21: 30 });
  assert.match((await mover(6, 21)).message, /característica es obligatoria/);
  const fin = (extra) => s.http("PUT", "/product/finalizar-terminada", { codigo_producto: BASE, caracteristica: "110P",
    cantidad: 1.5, id_bodega_origen: 6, id_bodega_destino: 21, tipo_movimiento: "PROCESO", ...extra }, "operario");
  ok(await fin());
  assert.deepEqual(await stock(), { 21: 28.5 });
  assert.deepEqual(await stock(FINAL), { 6: 1.5 });
  assert.equal((await fin({ id_bodega_destino: 23 })).status, 400);
  assert.equal((await fin({ id_bodega_origen: 2 })).status, 400);
});

test("Empaque consume de Terminada o de Corte Guarnecido según lo escogido", async () => {
  await preparar(25, [6, 23], { 23: 30 });
  await s.pool.query("INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible) VALUES (?, 6, 8)", [await id(FINAL)]);
  ok(await mover(25, 6, { codigo_producto: FINAL, cantidad: 2 }));
  assert.deepEqual(await stock(FINAL), { 6: 6, 25: 2 });
  assert.deepEqual(await stock(), { 23: 30 });

  // Cementado: la caja trae la característica y en Corte Guarnecido no está.
  ok(await mover(25, 23, { codigo_producto: FINAL, cantidad: 4 }));
  assert.deepEqual(await stock(), { 23: 26 });
  assert.deepEqual(await stock(FINAL), { 6: 6, 25: 6 });
  const m = await ultimo();
  assert.deepEqual([m.id_bodega_origen, m.id_bodega_destino, m.tipo_movimiento], [23, 25, "COMPLETO"]);
  assert.match((await mover(25, 23, { codigo_producto: FINAL, cantidad: 400 })).message, /Stock insuficiente/);

  const barras = "9990001110038";
  await s.pool.query("INSERT INTO catalogo_productos (referencia, sku, codigo_barras, estado) VALUES ('ZZ9901001110P', '1', ?, 'ACTIVO')", [barras]);
  const ver = async (b) => Number((await s.http("GET", `/product/consumo-terminada-proceso?codigo_barras=${barras}${b}`, undefined, "operario")).body.stock_disponible);
  assert.equal(await ver("&id_bodega_consumo=23"), 26);
  assert.equal(await ver(""), 6);
  await s.pool.query("DELETE FROM catalogo_productos WHERE codigo_barras = ?", [barras]);
});

test("Solo Corte Guarnecido devuelve, y con el defecto escrito", async () => {
  await preparar(23, [5, 7], { 5: 1, 7: 1, 23: 30 });
  const devolver = (d, observaciones) => mover(23, d, { devolucion: true, observaciones, cantidad: 2 });
  assert.match((await devolver(7, "")).message, /defecto encontrado/);
  assert.match((await devolver(7, "  ab ")).message, /mínimo 5/);
  ok(await devolver(7, "Costura abierta"));
  ok(await devolver(5, "Mancha en la capellada"));
  assert.deepEqual(await stock(), { 5: 3, 7: 3, 23: 26 });
  const m = await ultimo();
  assert.equal(m.tipo_movimiento, "ENTRADA");
  assert.match(m.observaciones, /^DEVOLUCIÓN POR DEFECTO: Mancha en la capellada/);

  await preparar(21, [23], { 21: 10 });
  const r = await mover(21, 23, { devolucion: true, observaciones: "Suela despegada" });
  assert.equal(r.status, 400);
  assert.match(r.message, /no puede devolver/);
});

test("El servidor exige la bodega propia y el permiso; al administrador, solo la tabla", async () => {
  await preparar(23, [7], { 7: 20, 8: 20, 23: 20 });
  const sinPermiso = await mover(23, 8);
  assert.equal(sinPermiso.status, 403);
  assert.match(sinPermiso.message, /No tienes permiso/);
  assert.match((await mover(23, 8, { devolucion: true, observaciones: "Costura abierta" })).message, /No tienes permiso/);
  const ajena = await mover(21, 23);
  assert.equal(ajena.status, 403);
  assert.match(ajena.message, /no pertenece/);
  assert.equal((await s.http("PUT", "/product/consumo-terminada-proceso", { codigo_producto: BASE, cantidad: 1 }, "operario")).status, 403);
  assert.deepEqual(await stock(), { 7: 20, 8: 20, 23: 20 });
  ok(await mover(23, 8, {}, "admin"));
  assert.equal((await mover(4, 23, {}, "admin")).status, 400);
  assert.equal((await mover(23, 23)).status, 400);
  assert.equal((await mover(23, 7, { cantidad: 0 })).status, 400);
  assert.equal((await mover(23, 7, {}, null)).status, 401);
});

test("La pantalla recibe solo lo que el usuario puede hacer", async () => {
  await preparar(23, [5, 7, 21], {});
  const ver = async () => (await s.http("GET", "/product/flujo", undefined, "operario")).body;
  let f = await ver();
  assert.deepEqual([f.id_bodega, f.accion, f.tipo, f.devuelve, f.bodegas.map((b) => b.id_bodega).sort((a, b) => a - b)],
    [23, "CONSUME", "COMPLETO", true, [5, 7]]);
  await preparar(1, TALLERES, {});
  f = await ver();
  assert.deepEqual([f.accion, f.tipo, f.devuelve, f.bodegas.length], ["TRANSFIERE", "PROCESO", false, 13]);
  await preparar(4, [1], {});
  assert.equal((await ver()).accion, null);
});

test("La carga masiva respeta la misma tabla", async () => {
  await preparar(1, [], { 1: 50, 23: 50 });
  const validar = async (o, d, tipo, observaciones = "") => {
    const r = await s.http("POST", "/import/importar", { tipo: "transferencias", modo: "validar",
      filas: [{ codigo: BASE, bodega_origen: o, bodega_destino: d, cantidad: 1, tipo_movimiento: tipo, observaciones }] });
    return JSON.stringify(r.json);
  };
  assert.match(await validar(1, 21, "PROCESO"), /No está permitido mover/);
  assert.match(await validar(1, 7, "ENTRADA"), /es PROCESO/);
  assert.match(await validar(23, 7, "ENTRADA"), /defecto encontrado/);
  for (const caso of [[1, 7, "PROCESO"], [1, 5, "PROCESO"], [23, 21, "PROCESO"], [23, 25, "COMPLETO"], [23, 7, "ENTRADA", "Costura abierta"]]) {
    assert.doesNotMatch(await validar(...caso), /no_permitido|no_corresponde|motivo"/, caso.join());
  }
});
