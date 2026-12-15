/* Gian Carlos ADSO */
import test, { before, after } from "node:test";
import assert from "node:assert/strict";
import ExcelJS from "exceljs";
import { iniciar, crearBase } from "./servidor.js";

let s, b;
const A = "1020100403234", B = "1020100403235";
before(async () => { s = await iniciar(); b = await crearBase(s, "Admin validador"); });
after(() => s?.cerrar());

const exp = async (z, n) => (await s.api("GET", `/zonas/${z}/exportar?conteo=${n}`)).buffer;
const cargar = (z, n, buf) => s.api("POST", `/zonas/${z}/conteos/${n}`, buf);
const post = (z, r, c) => s.api("POST", `/zonas/${z}/${r}`, c);
const ver = async (z) => (await s.api("GET", `/zonas/${z}/validacion`)).body;
const reactivar = (z, nota) => s.api("POST", `/admin/zonas/${z}/reactivar`, nota ? { nota } : {});
const estado = (inv, cuerpo) => s.api("PUT", `/admin/inventarios/${inv}/estado`, cuerpo);
const zonasAdmin = async (inv) => (await s.api("GET", `/admin/inventarios/${inv}/zonas`)).body.zonas;
const contar = async (tabla, z) =>
  (await s.pool.query(`SELECT COUNT(*) AS n FROM ${tabla} WHERE id_zona = ?`, [z]))[0][0].n;

async function cargarYComparar(z) {
  assert.equal((await cargar(z, 1, await exp(z, 1))).status, 200);
  assert.equal((await cargar(z, 2, await exp(z, 2))).status, 200);
  const r = await post(z, "comparar");
  assert.equal(r.status, 200, r.message);
  return r.body;
}

test("solo el administrador entra; lista inventarios con zonas validadas y pendientes", async () => {
  assert.equal((await s.api("GET", "/admin/inventarios", undefined, "operario")).status, 403);
  assert.equal((await s.api("GET", "/admin/inventarios", undefined, null)).status, 401);
  const lista = (await s.api("GET", "/admin/inventarios")).body;
  const inv = lista.find((i) => i.id === b.inv);
  assert.equal(inv.estado, "ABIERTO");
  assert.equal(inv.zonas, 12); // 4 TERMINADA + 8 normales
  assert.equal(inv.pendientes, 12);
  assert.ok("nota" in inv && "fecha" in inv);
});

test("cerrar pide nota, bloquea captura y validador; reabrir conserva la nota", async () => {
  const z = b.zonas[0].id;
  await b.leer(z, 1, A, 1);
  assert.match((await estado(b.inv, { estado: "CERRADO" })).message, /motivo del cierre/);
  assert.equal((await estado(b.inv, { estado: "OTRO", nota: "xxxxx" })).status, 400);
  const nota = "Inventario cerrado porque se finalizaron las validaciones de todas las zonas";
  assert.equal((await estado(b.inv, { estado: "CERRADO", nota })).status, 200);
  assert.equal((await estado(b.inv, { estado: "CERRADO", nota })).status, 409);

  const leida = await b.leer(z, 1, A, 1);
  assert.equal(leida.status, 409);
  assert.match(leida.message, /está cerrado/);
  assert.match((await cargar(z, 1, await exp(z, 1))).message, /está cerrado/);
  assert.match((await post(z, "comparar")).message, /está cerrado/);
  assert.match((await reactivar(z)).message, /está cerrado/);

  const inv = (await s.api("GET", "/admin/inventarios")).body.find((i) => i.id === b.inv);
  assert.deepEqual([inv.estado, inv.nota], ["CERRADO", nota]);
  assert.equal((await estado(b.inv, { estado: "ABIERTO" })).status, 200);
  const otra = (await s.api("GET", "/admin/inventarios")).body.find((i) => i.id === b.inv);
  assert.deepEqual([otra.estado, otra.nota], ["ABIERTO", nota]);
  assert.equal((await b.leer(z, 1, A, 1)).status, 200);

  const h = (await s.api("GET", `/admin/inventarios/${b.inv}/historial`)).body;
  assert.deepEqual(h.map((c) => [c.accion, c.estado_antes, c.estado_despues]),
    [["ABRIR", "CERRADO", "ABIERTO"], ["CERRAR", "ABIERTO", "CERRADO"]]);
  assert.equal(h[1].nota, nota);
  assert.ok(h[1].fecha);
});

test("reactivar una zona validada: misma zona, sin borrar nada, se valida otra vez", async () => {
  const [z, otra] = [b.zonas[1].id, b.zonas[2].id];
  await b.leer(z, 1, A, 2);
  await b.leer(z, 2, A, 2, b.parejas[1].id);
  await b.leer(otra, 1, B, 1);
  const viejo = await exp(z, 1);
  assert.equal((await cargarYComparar(z)).estado, "Validado correctamente");

  assert.match((await reactivar(otra)).message, /pendiente/);
  const antes = { lecturas: await contar("invprod_lectura", z), archivos: await contar("invprod_archivo", z),
    resultados: await contar("invprod_resultado", z) };
  const r = await reactivar(z, "Se compararon archivos equivocados");
  assert.equal(r.status, 200, r.message);
  assert.equal((await reactivar(z)).status, 409); // ya quedó pendiente

  // Nada se borra y la otra zona no cambia.
  assert.equal(await contar("invprod_lectura", z), antes.lecturas);
  assert.equal(await contar("invprod_archivo", z), antes.archivos);
  assert.equal(await contar("invprod_resultado", z), antes.resultados);
  const zonas = await zonasAdmin(b.inv);
  const fila = zonas.find((x) => x.id === z);
  assert.deepEqual([fila.estado, fila.detalle, fila.reactivaciones], ["PENDIENTE", "Pendiente de conteos", 1]);
  assert.equal(zonas.find((x) => x.id === otra).detalle, "Pendiente de conteos");
  const v = await ver(z);
  assert.deepEqual(v.cargados, { conteo1: false, conteo2: false, reconteo: false });
  assert.deepEqual(v.diferencias, []);

  // Un Excel exportado antes de reactivar ya no sirve; se exporta de nuevo.
  assert.match((await cargar(z, 1, viejo)).message, /ronda anterior/);
  await b.leer(z, 2, A, 1, b.parejas[1].id); // ahora el Conteo 2 tiene 3
  assert.equal((await cargarYComparar(z)).estado, "Con diferencias");

  // Reconteo en la nueva ronda y validado otra vez.
  const l = new ExcelJS.Workbook();
  await l.xlsx.load((await s.api("GET", `/zonas/${z}/diferencias.xlsx`)).buffer);
  l.worksheets[0].getRow(2).getCell(5).value = 3;
  assert.equal((await post(z, "reconteo", Buffer.from(await l.xlsx.writeBuffer()))).status, 200);
  assert.equal((await post(z, "validar-reconteo")).body.estado, "Validado correctamente");
  assert.equal((await s.api("GET", `/zonas/${z}/final.xlsx`)).status, 200);

  // Se puede reactivar de nuevo; el historial queda con quién, cuándo y el motivo.
  assert.equal((await reactivar(z)).status, 200);
  const h = (await s.api("GET", `/admin/inventarios/${b.inv}/historial`)).body.filter((c) => c.accion === "REACTIVAR_ZONA");
  assert.equal(h.length, 2);
  assert.equal(h[1].nota, "Se compararon archivos equivocados");
  assert.equal(h[1].estado_antes, "Validado correctamente");
  assert.ok(h.every((c) => c.zona === b.zonas[1].nombre && c.fecha));
  const [[aud]] = await s.pool.query(
    "SELECT COUNT(*) AS n FROM auditoria WHERE tabla = 'invprod_zona' AND accion = 'REACTIVAR_ZONA' AND id_registro = ?", [z]);
  assert.equal(aud.n, 2);
});

test("la nota de cierre tiene límite", async () => {
  assert.match((await estado(b.inv, { estado: "CERRADO", nota: "x".repeat(501) })).message, /máximo 500/);
  assert.equal((await s.api("PUT", "/admin/inventarios/999999/estado", { estado: "CERRADO", nota: "motivo largo" })).status, 404);
});
