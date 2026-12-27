/* Gian Carlos ADSO */
import test, { before, after } from "node:test";
import assert from "node:assert/strict";
import { iniciar, crearBase } from "./servidor.js";
let s, b;
before(async () => { s = await iniciar(); b = await crearBase(s, "Captura"); });
after(() => s?.cerrar());

test("permisos y listas iniciales", async () => {
  // Contar no pide credenciales; administrar y validar, sí.
  const z = b.zonas[6].id, p = b.parejas[0].id;
  const l = { uuid: s.uuid(), id_pareja: p, conteo: 1, codigo: "1020100403234", cantidad: 1 };
  assert.equal((await s.api("GET", "/inventarios", undefined, null)).status, 200);
  assert.equal((await s.api("POST", "/zonas/" + z + "/lecturas", l, null)).status, 200);
  assert.equal((await s.api("PUT", "/zonas/" + z + "/lecturas", { ...l, uuid: s.uuid(), cantidad_total: 2 }, null)).status, 200);
  assert.equal((await s.api("GET", "/zonas/" + z + "/exportar?conteo=1", undefined, null)).status, 200);
  // Borrar un registro tampoco pide sesión, igual que editarlo.
  assert.equal((await s.api("DELETE", "/zonas/" + z + "/lecturas", { ...l, uuid: s.uuid() }, null)).status, 200);
  for (const [m, r] of [["POST", "/inventarios"],
    ["POST", "/inventarios/" + b.inv + "/zonas"], ["PUT", "/inventarios/" + b.inv + "/zonas/" + z],
    ["DELETE", "/inventarios/" + b.inv + "/parejas/" + p], ["POST", "/zonas/" + z + "/conteos/1"],
    ["POST", "/zonas/" + z + "/comparar"], ["POST", "/zonas/" + z + "/reconteo"],
    ["POST", "/zonas/" + z + "/validar-reconteo"]]) {
    assert.equal((await s.api(m, r, l, null)).status, 401, r);
  }
  for (const r of ["validacion", "diferencias.xlsx", "final.xlsx"]) {
    assert.equal((await s.api("GET", "/zonas/" + z + "/" + r, undefined, null)).status, 401, r);
  }
  assert.equal((await s.api("POST", "/inventarios", { nombre: "x" }, "operario")).status, 403);
  assert.equal((await s.api("POST", `/inventarios/${b.inv}/zonas`, { nombre: "x" }, "operario")).status, 403);
  assert.equal(b.zonas.length, 8);
  assert.equal(b.parejas.length, 12);
  assert.equal((await s.api("POST", "/inventarios", { nombre: "Captura" })).status, 409);
});

test("conteo 3, zona ajena y cantidad inválida se rechazan", async () => {
  const z = b.zonas[0].id;
  assert.equal((await b.leer(z, 3, "1020100403234", 1)).status, 400);
  assert.equal((await b.leer(999999, 1, "1020100403234", 1)).status, 404);
  assert.equal((await b.leer(z, 1, "1020100403234", 0)).status, 400);
  assert.equal((await b.leer(z, 1, "1020100403234", 1.3)).status, 400);
  const otra = await crearBase(s, "Otro");
  assert.equal((await b.leer(z, 1, "1020100403234", 1, otra.parejas[0].id)).status, 404);
  assert.equal((await s.api("PUT", `/inventarios/${b.inv}/zonas/${otra.zonas[0].id}`, { nombre: "q" })).status, 404);
});

test("mismo uuid suma una vez; editar y borrar dejan historia", async () => {
  const z = b.zonas[1].id, id = s.uuid();
  const r = await b.leer(z, 1, "1020100403234", 5, b.parejas[0].id, id);
  assert.equal(r.status, 200);
  assert.equal(r.body.sku, "101");
  assert.equal(r.body.talla, "34");
  await b.leer(z, 1, "1020100403234", 5, b.parejas[0].id, id);
  const ver = async () => (await s.api("GET", `/zonas/${z}/lecturas?conteo=1&id_pareja=${b.parejas[0].id}`)).body;
  assert.equal(Number((await ver())[0].cantidad), 5);
  const cuerpo = { id_pareja: b.parejas[0].id, conteo: 1, codigo: "1020100403234" };
  assert.equal((await s.api("PUT", `/zonas/${z}/lecturas`, { ...cuerpo, uuid: s.uuid(), cantidad_total: 2.5 }, "operario")).status, 200);
  assert.equal(Number((await ver())[0].cantidad), 2.5);
  assert.equal((await s.api("DELETE", `/zonas/${z}/lecturas`, { ...cuerpo, uuid: s.uuid() }, "operario")).status, 200);
  assert.equal((await ver()).length, 0);
  const [[{ n }]] = await s.pool.query("SELECT COUNT(*) n FROM invprod_lectura WHERE id_zona=?", [z]);
  assert.equal(n, 3);
});

test("dos envíos simultáneos con el mismo uuid suman una vez", async () => {
  const z = b.zonas[5].id, id = s.uuid();
  const rs = await Promise.all([1, 2, 3].map(() => b.leer(z, 1, "1020100403234", 1, b.parejas[0].id, id)));
  assert.deepEqual(rs.map((r) => r.status), [200, 200, 200]);
});

test("código con letras y desconocido se conserva con aviso", async () => {
  const z = b.zonas[2].id;
  const r = await b.leer(z, 2, "ce004807233", 1);
  assert.equal(r.body.codigo, "CE004807233");
  assert.equal(r.body.sku, "903CE");
  const r2 = await b.leer(z, 2, "ZZ00AB40", 1);
  assert.equal(r2.body.sku, "N/A");
  assert.ok(r2.body.advertencias.length >= 1);
});

test("talla: solo códigos que terminan en 33 a 48", async () => {
  const z = b.zonas[3].id;
  for (const codigo of ["CI072001033", "CI072001038", "CI072001048"]) {
    assert.equal((await b.leer(z, 1, codigo, 1)).status, 200, codigo);
  }
  for (const codigo of ["CI072001049", "CI072001032", "CI0720010", "ZZ00AB", "1020100403261"]) {
    const r = await b.leer(z, 1, codigo, 1);
    assert.equal(r.status, 400, codigo);
    assert.match(r.message, /no contiene una talla válida\. Solo se permiten tallas entre 33 y 48/);
  }
  // Rechazado no deja rastro.
  const [[{ n }]] = await s.pool.query(
    "SELECT COUNT(*) n FROM invprod_lectura WHERE id_zona = ? AND codigo IN ('CI072001049','CI0720010')", [z]);
  assert.equal(n, 0);
});

test("talla en la zona Terceros: de la 6 a la 48", async () => {
  for (const nombre of ["Terceros", "TERCEROS 2"]) {
    const z = (await s.api("POST", `/inventarios/${b.inv}/zonas`, { nombre })).body.id;
    for (const codigo of ["CI072001006", "CI072001012", "CI072001032", "CI072001048"]) {
      const r = await b.leer(z, 1, codigo, 1);
      assert.equal(r.status, 200, r.message);
      assert.equal(r.body.talla, codigo.slice(-2));
    }
    for (const codigo of ["CI072001005", "CI072001000", "CI072001049", "ZZ00AB"]) {
      const r = await b.leer(z, 1, codigo, 1);
      assert.equal(r.status, 400, codigo);
      assert.match(r.message, /tallas entre 6 y 48/);
    }
  }
  assert.equal((await b.leer(b.terminadas[0].id, 1, "CI072001012", 1)).status, 400);
});

test("zona y pareja con lecturas no se borran", async () => {
  assert.equal((await s.api("DELETE", `/inventarios/${b.inv}/zonas/${b.zonas[2].id}`)).status, 409);
  assert.equal((await s.api("DELETE", `/inventarios/${b.inv}/parejas/${b.parejas[0].id}`)).status, 409);
  assert.equal((await s.api("DELETE", `/inventarios/${b.inv}/zonas/${b.zonas[7].id}`)).status, 200);
});

test("después de comparar no se puede escanear", async () => {
  const z = b.zonas[3].id;
  await s.pool.query("UPDATE invprod_zona SET estado='Con diferencias' WHERE id=?", [z]);
  assert.equal((await b.leer(z, 1, "1020100403234", 1)).status, 409);
  const cuerpo = { uuid: s.uuid(), id_pareja: b.parejas[0].id, conteo: 1, codigo: "1020100403234", cantidad_total: 1 };
  assert.equal((await s.api("PUT", `/zonas/${z}/lecturas`, cuerpo)).status, 409);
  assert.equal((await s.api("DELETE", `/zonas/${z}/lecturas`, cuerpo)).status, 409);
  assert.equal((await s.api("GET", `/zonas/${z}/lecturas?conteo=1&id_pareja=${b.parejas[0].id}`)).status, 200);
});
