/* Gian Carlos ADSO */
// Fase 4: el servidor rechaza los datos inválidos de los formularios aunque
// lleguen sin pasar por la pantalla, y evita registros repetidos.
import test from "node:test";
import assert from "node:assert/strict";
import { iniciar } from "./servidor.js";

const s = await iniciar();
test.after(() => s.cerrar());
const marca = Date.now().toString(36);
const [[bodega]] = await s.pool.query("SELECT id_bodega FROM bodegas ORDER BY id_bodega LIMIT 1");

test("Usuarios: crear valida los datos y no repite nombre ni correo", async () => {
  const base = { id_bodega: bodega.id_bodega, nombre: `prueba.${marca}`, correo: `p${marca}@trost.com`,
    contrasena: "secreta1", rol: "OPERARIO", estado: "ACTIVO" };
  const crear = (cambios, quien) => s.http("POST", "/user/insertarusuario", { ...base, ...cambios }, quien);
  const casos = [
    [{ nombre: "ab" }, /al menos 3/], [{ correo: "sin-arroba" }, /correo válido/],
    [{ contrasena: "123" }, /al menos 6/], [{ contrasena: "x".repeat(73) }, /máximo 72/],
    [{ rol: "JEFE" }, /rol válido/], [{ estado: "BORRADO" }, /estado válido/],
    [{ id_bodega: "abc" }, /bodega/], [{ id_bodega: 999999 }, /no existe/], [{ contrasena: undefined }, /al menos 6/],
  ];
  for (const [cambio, mensaje] of casos) {
    const r = await crear(cambio);
    assert.equal(r.status, 400, JSON.stringify(cambio));
    assert.match(r.json.message, mensaje);
  }
  assert.equal((await crear({}, "operario")).status, 403);
  assert.equal((await crear({})).status, 201);
  const otraVez = await crear({ correo: `q${marca}@trost.com` });
  assert.equal(otraVez.status, 409);
  assert.match(otraVez.json.message, /usuario con ese nombre/);
  assert.match((await crear({ nombre: `otro.${marca}` })).json.message, /correo ya está registrado/);
});

test("Usuarios: modificar funciona por id y conserva la contraseña si no se cambia", async () => {
  const nombre = `editar.${marca}`;
  await s.http("POST", "/user/insertarusuario", { id_bodega: bodega.id_bodega, nombre, correo: `e${marca}@trost.com`,
    contrasena: "inicial1", rol: "OPERARIO", estado: "ACTIVO" });
  const [[u]] = await s.pool.query("SELECT id_usuario, contrasena FROM usuarios WHERE nombre = ?", [nombre]);
  const modificar = (datos) => s.http("PUT", "/user/modificar", { id_usuario: u.id_usuario, id_bodega: bodega.id_bodega, nombre, ...datos });
  const login = (contrasena) => s.http("POST", "/user/loginusuario", { nombre, contrasena }, null);

  const sinClave = await modificar({ contrasena: "" });
  assert.equal(sinClave.status, 200, sinClave.message);
  const [[despues]] = await s.pool.query("SELECT contrasena FROM usuarios WHERE id_usuario = ?", [u.id_usuario]);
  assert.equal(despues.contrasena, u.contrasena);
  assert.equal((await login("inicial1")).status, 200);

  assert.match((await modificar({ contrasena: "123" })).message, /al menos 6/);
  assert.match((await modificar({ id_bodega: 999999 })).message, /no existe/);
  assert.equal((await modificar({ id_usuario: 99999999 })).status, 404);
  assert.equal((await modificar({ contrasena: "nueva123" })).status, 200);
  assert.equal((await login("inicial1")).status, 401);
  assert.equal((await login("nueva123")).status, 200);
  assert.equal((await s.http("POST", "/user/loginusuario", { nombre }, null)).status, 400);

  // Mismo mensaje y estado si el usuario no existe o la clave es errada:
  // así nadie puede averiguar qué usuarios existen.
  const malaClave = await login("otraClave9");
  const sinUsuario = await s.http("POST", "/user/loginusuario", { nombre: "no-existe-" + marca, contrasena: "otraClave9" }, null);
  assert.equal(malaClave.status, 401);
  assert.equal(sinUsuario.status, 401);
  assert.equal(malaClave.message, "Usuario o contraseña incorrectos.");
  assert.equal(sinUsuario.message, malaClave.message);
});

test("Bodegas: capacidad entera, nombre válido y sin nombres repetidos", async () => {
  const nombre = `Bodega ${marca}`;
  const crear = (datos) => s.http("POST", "/bode/crear", { nombre, capacidad: 10, ...datos });
  assert.match((await crear({ capacidad: 2.5 })).json.message, /entero mayor a 0/);
  assert.match((await crear({ capacidad: -1 })).json.message, /entero mayor a 0/);
  assert.match((await crear({ nombre: " ab " })).json.message, /al menos 3/);
  assert.match((await crear({ estado: "OTRA" })).json.message, /ACTIVA o INACTIVA/);
  assert.equal((await crear({ capacidad: "20" })).status, 201);
  assert.match((await crear({ nombre: nombre.toUpperCase() })).json.message, /Ya existe una bodega/);

  const [[b]] = await s.pool.query("SELECT id_bodega FROM bodegas WHERE nombre = ?", [nombre]);
  const modificar = (datos) => s.http("PUT", "/bode/modificar", { id_bodega: b.id_bodega, nombre, capacidad: 20, estado: "ACTIVA", ...datos });
  const igual = await modificar({});
  assert.equal(igual.status, 200, igual.json.message); // guardar sin cambios no es un error
  assert.equal((await modificar({ capacidad: 30 })).status, 200);
  const [[{ nombre: otra }]] = await s.pool.query("SELECT nombre FROM bodegas WHERE id_bodega <> ? LIMIT 1", [b.id_bodega]);
  assert.match((await modificar({ nombre: otra })).json.message, /Ya existe una bodega/);
  assert.equal((await modificar({ id_bodega: 99999999 })).status, 404);
});

test("Características: largo máximo 10 y estado válido", async () => {
  const valor = marca.slice(-6).toUpperCase();
  assert.match((await s.http("POST", "/caracter/crear", { valor: "X".repeat(11) })).message, /máximo 10/);
  assert.match((await s.http("POST", "/caracter/crear", { valor: 123 })).message, /.+/); // número: se acepta como texto
  const r = await s.http("POST", "/caracter/crear", { valor });
  assert.equal(r.status, 201, r.message);
  assert.match((await s.http("POST", "/caracter/crear", { valor: valor.toLowerCase() })).message, /Ya existe/);
  const id = r.body.id;
  assert.match((await s.http("PUT", "/caracter/modificar", { id, valor, estado: "BORRADA" })).message, /ACTIVA o INACTIVA/);
  const igual = await s.http("PUT", "/caracter/modificar", { id, valor, estado: "ACTIVA" });
  assert.equal(igual.status, 200, igual.message);
  await s.http("DELETE", "/caracter/eliminar", { id });
  await s.pool.query("DELETE FROM caracteristicas WHERE valor = '123'");
});

test("Catálogo: exige sesión, los tres campos y código sin repetir", async () => {
  const codigo = `T${marca}`.slice(0, 20);
  const producto = { referencia: `REF-${marca}`, sku: `SKU-${marca}`, codigo_barras: codigo };
  assert.equal((await s.http("POST", "/catalogo/crear", producto, null)).status, 401);
  assert.equal((await s.http("PUT", "/catalogo/actualizar", producto, null)).status, 401);
  assert.match((await s.http("POST", "/catalogo/crear", { ...producto, codigo_barras: "  " }, "operario")).message, /obligatorios/);
  assert.match((await s.http("POST", "/catalogo/crear", { ...producto, sku: "S".repeat(101) }, "operario")).message, /máximo 100/);
  assert.equal((await s.http("POST", "/catalogo/crear", producto, "operario")).status, 200);
  assert.match((await s.http("POST", "/catalogo/crear", producto, "operario")).message, /ya existe/);
  const [[fila]] = await s.pool.query("SELECT id_catalogo FROM catalogo_productos WHERE codigo_barras = ?", [codigo]);
  const [[otro]] = await s.pool.query("SELECT codigo_barras FROM catalogo_productos WHERE id_catalogo <> ? AND codigo_barras <> '' LIMIT 1", [fila.id_catalogo]);
  const actualizar = (datos) => s.http("PUT", "/catalogo/actualizar", { id_catalogo: fila.id_catalogo, ...producto, ...datos }, "operario");
  assert.match((await actualizar({ codigo_barras: otro.codigo_barras })).message, /ya existe/);
  assert.equal((await actualizar({ id_catalogo: 99999999 })).status, 404);
  assert.equal((await actualizar({ referencia: "NUEVA" })).status, 200);
  await s.pool.query("DELETE FROM catalogo_productos WHERE id_catalogo = ?", [fila.id_catalogo]);
});

test("Sesión de escaneo: la cantidad debe ser entera", async () => {
  const r = await s.http("POST", "/product/agregar", { id_sesion: 1, codigo_producto: "ABC", cantidad: 2.5 }, "operario");
  assert.equal(r.status, 400);
  assert.match(r.message, /entero positivo/);
});

test("Bodegas: eliminar responde 201 y la quita; repetirlo responde error", async () => {
  const nombre = `Borrar ${marca}`;
  assert.equal((await s.http("POST", "/bode/crear", { nombre, capacidad: 5, estado: "ACTIVA" })).status, 201);
  const [[b]] = await s.pool.query("SELECT id_bodega FROM bodegas WHERE nombre = ?", [nombre]);
  const r = await s.http("DELETE", "/bode/eliminar", { id_bodega: b.id_bodega });
  assert.equal(r.status, 201);
  assert.equal(r.json.error, false);
  const [quedan] = await s.pool.query("SELECT id_bodega FROM bodegas WHERE id_bodega = ?", [b.id_bodega]);
  assert.equal(quedan.length, 0);
  assert.equal((await s.http("DELETE", "/bode/eliminar", { id_bodega: b.id_bodega })).status, 404);
});

test("Bodegas: no se elimina si tiene inventario, usuarios, movimientos o sesiones", async () => {
  const [[u]] = await s.pool.query("SELECT id_usuario FROM usuarios ORDER BY id_usuario LIMIT 1");
  const [[p]] = await s.pool.query("SELECT id_producto FROM productos ORDER BY id_producto LIMIT 1");
  const casos = [
    ["usuarios", /1 usuario\b/, "INSERT INTO usuarios (id_bodega, nombre, correo, contrasena, rol) VALUES (?, ?, ?, 'x', 'OPERARIO')",
      (id) => [id, `uso.${marca}`, `uso${marca}@trost.com`]],
    // Con cantidad 0 también: la fila de inventario existe.
    ["inventario", /inventario/, "INSERT INTO inventario (id_bodega, id_producto, cantidad_disponible) VALUES (?, ?, 0)", (id) => [id, p.id_producto]],
    ["movimientos", /1 movimiento\b/, "INSERT INTO movimientos (id_bodega_origen, id_producto, id_usuario_responsable, tipo_movimiento, cantidad) VALUES (?, ?, ?, 'PROCESO', 1)",
      (id) => [id, p.id_producto, u.id_usuario]],
    ["movimientos", /1 movimiento\b/, "INSERT INTO movimientos (id_bodega_destino, id_producto, id_usuario_responsable, tipo_movimiento, cantidad) VALUES (?, ?, ?, 'PROCESO', 1)",
      (id) => [id, p.id_producto, u.id_usuario]],
    ["sesiones_escaneo", /1 sesión/, "INSERT INTO sesiones_escaneo (id_bodega, id_usuario) VALUES (?, ?)", (id) => [id, u.id_usuario]],
  ];
  for (const [i, [tabla, mensaje, sql, valores]] of casos.entries()) {
    const nombre = `Con datos ${i} ${marca}`;
    await s.http("POST", "/bode/crear", { nombre, capacidad: 5, estado: "ACTIVA" });
    const [[b]] = await s.pool.query("SELECT id_bodega FROM bodegas WHERE nombre = ?", [nombre]);
    await s.pool.query(sql, valores(b.id_bodega));
    const r = await s.http("DELETE", "/bode/eliminar", { id_bodega: b.id_bodega });
    assert.equal(r.status, 409, tabla);
    assert.match(r.message, mensaje);
    assert.match(r.message, /INACTIVA/);
    const [[sigue]] = await s.pool.query("SELECT COUNT(*) AS n FROM bodegas WHERE id_bodega = ?", [b.id_bodega]);
    assert.equal(sigue.n, 1, tabla);
  }
  assert.equal((await s.http("DELETE", "/bode/eliminar", { id_bodega: 99999999 })).status, 404);
  assert.equal((await s.http("DELETE", "/bode/eliminar", { id_bodega: "abc" })).status, 400);
});

test("Permisos de bodegas: se consultan, se agregan sin repetir y se quitan por usuario", async () => {
  const nombre = `permisos.${marca}`;
  await s.http("POST", "/user/insertarusuario", { id_bodega: bodega.id_bodega, nombre, correo: `pb${marca}@trost.com`,
    contrasena: "secreta1", rol: "OPERARIO", estado: "ACTIVO" });
  const [[u]] = await s.pool.query("SELECT id_usuario FROM usuarios WHERE nombre = ?", [nombre]);
  const [bodegas] = await s.pool.query("SELECT id_bodega FROM bodegas ORDER BY id_bodega LIMIT 3");
  const [a, b, c] = bodegas.map((x) => x.id_bodega);
  const ver = async () => (await s.http("GET", `/bode/bodegas-usuario/${u.id_usuario}`)).json.data.map((x) => x.id_bodega).sort((x, y) => x - y);
  const asignar = (ids, quien) => s.http("POST", "/bode/asignar", { id_usuario: u.id_usuario, bodegas: ids }, quien);
  const quitar = (id, quien) => s.http("DELETE", "/bode/eliminar-permiso", { id_usuario: u.id_usuario, id_bodega: id }, quien);
  assert.deepEqual(await ver(), []);
  assert.equal((await asignar([a, b])).status, 200);
  assert.equal((await asignar([b, c])).status, 200);
  assert.deepEqual(await ver(), [a, b, c]);
  assert.equal((await quitar(b)).status, 200);
  assert.deepEqual(await ver(), [a, c]);
  assert.equal((await asignar([b], "operario")).status, 403);
  assert.equal((await quitar(a, "operario")).status, 403);
  assert.deepEqual(await ver(), [a, c]);
});
