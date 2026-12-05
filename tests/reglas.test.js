/* Gian Carlos ADSO */
import test from "node:test";
import assert from "node:assert/strict";
import {
  normalizarCodigo, normalizarCantidad, agrupar, comparar, resolver, clave,
} from "../app/invprod/reglas.js";

const f = (codigo, cantidad, extra = {}) => ({
  pareja: "Pareja 1", codigo, sku: "S", referencia: "R", talla: "38", cantidad, ...extra,
});

test("código conserva ceros y letras", () => {
  assert.equal(normalizarCodigo(" ce004807233 "), "CE004807233");
  assert.equal(normalizarCodigo("0012345678901"), "0012345678901");
});

test("cantidad: vacío no es cero y solo múltiplos de 0,5", () => {
  assert.equal(normalizarCantidad(""), null);
  assert.equal(normalizarCantidad("0"), 0);
  assert.equal(normalizarCantidad("2,5"), 2.5);
  for (const malo of ["-1", "1.3", "abc", "1e3", "100000001"]) {
    assert.throws(() => normalizarCantidad(malo));
  }
});

test("parejas suman y repetido en la misma pareja es error", () => {
  const ok = agrupar([f("A", 3), f("A", 2, { pareja: "Pareja 2" })]);
  assert.equal(ok.productos.get(clave({ codigo: "A", sku: "S" })).cantidad, 5);
  assert.equal(ok.errores.length, 0);
  assert.equal(agrupar([f("A", 3), f("A", 2)]).errores.length, 1);
});

test("comparar clasifica las cuatro situaciones", () => {
  const r = comparar(
    [f("IG", 2), f("DI", 5), f("U1", 1)],
    [f("IG", 2), f("DI", 3), f("U2", 4)],
  );
  assert.deepEqual(r.iguales.map((x) => x.codigo), ["IG"]);
  const por = Object.fromEntries(r.diferencias.map((x) => [x.codigo, x]));
  assert.equal(por.DI.diferencia, -2);
  assert.equal(por.DI.causa, "CANTIDAD");
  assert.equal(por.U1.causa, "SOLO_CONTEO_1");
  assert.equal(por.U1.diferencia, -1);
  assert.equal(por.U2.causa, "SOLO_CONTEO_2");
});

test("decimales de varias parejas no generan diferencias falsas", () => {
  const r = comparar([f("A", 0.5), f("A", 1.5, { pareja: "Pareja 2" })], [f("A", 2)]);
  assert.equal(r.diferencias.length, 0);
});

test("talla distinta bloquea; SKU distinto es otro producto", () => {
  assert.equal(comparar([f("A", 1)], [f("A", 1, { talla: "39" })]).errores.length, 1);
  const r = comparar([f("A", 1)], [f("A", 1, { sku: "Z" })]);
  assert.equal(r.errores.length, 0);
  assert.deepEqual(r.diferencias.map((x) => [x.sku, x.causa]), [["S", "SOLO_CONTEO_1"], ["Z", "SOLO_CONTEO_2"]]);
  // En una misma pareja, mismo código con dos SKU no es repetido.
  assert.equal(agrupar([f("A", 1), f("A", 2, { sku: "Z" })]).errores.length, 0);
});

test("resolver aplica la regla aprobada", () => {
  const d = comparar([f("A", 5)], [f("A", 3)]).diferencias;
  const rec = (n) => new Map([[clave({ codigo: "A", sku: "S" }), n]]);
  assert.equal(resolver(d, rec(3), new Map()).resueltas[0].final, 3);
  assert.equal(resolver(d, rec(5), new Map()).resueltas[0].final, 5);
  assert.equal(resolver(d, rec(4), new Map()).pendientes.length, 1);
  assert.equal(resolver(d, rec(4), rec(4)).resueltas[0].final, 4);
  assert.equal(resolver(d, rec(null), rec(null)).pendientes.length, 1);
  const solo = comparar([f("A", 1)], []).diferencias;
  assert.equal(resolver(solo, rec(null), new Map()).pendientes.length, 1);
  assert.equal(resolver(solo, rec(0), new Map()).resueltas[0].final, 0);
});
