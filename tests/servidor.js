/* Gian Carlos ADSO */
// Levanta el backend contra betrost_test en un puerto propio.
import { spawn, spawnSync } from "node:child_process";
import { createRequire } from "node:module";
import { randomUUID } from "node:crypto";
import { mkdtempSync, rmSync } from "node:fs";
const require = createRequire(import.meta.url);
const jwt = require("jsonwebtoken");
const mysql = require("mysql2/promise");

const SECRETO = randomUUID();
const PUERTO = 4999;
export const XLSX = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";

export async function iniciar() {
  const env = {
    ...process.env, PORT: String(PUERTO), MYSQL_HOST: "127.0.0.1", MYSQL_PORT: "3306",
    MYSQL_USER: "root", MYSQL_PASSWORD: "", MYSQL_DATABASE_BETROST: "betrost_test",
    TOKEN_PRIVATEKEY: SECRETO, NODE_ENV: "test",
  };
  const bd = spawnSync(process.execPath, ["tests/preparar_bd.js"], { env, encoding: "utf8" });
  if (bd.status !== 0) throw new Error(bd.stderr);
  const dir = mkdtempSync(".tmp-test-");
  const b = spawnSync(process.execPath,
    ["node_modules/@babel/cli/bin/babel.js", "app", "--out-dir", dir], { encoding: "utf8" });
  if (b.status !== 0) throw new Error(b.stderr);
  const hijo = spawn(process.execPath, [`${dir}/index.js`], { env });
  let log = "";
  hijo.stderr.on("data", (d) => (log += d));
  hijo.stdout.on("data", () => {});
  const url = `http://127.0.0.1:${PUERTO}`;
  for (let i = 0; ; i++) {
    try { await fetch(url + "/health"); break; } catch {
      if (i > 60 || hijo.exitCode !== null) throw new Error("No inició: " + log);
      await new Promise((r) => setTimeout(r, 200));
    }
  }
  const pool = mysql.createPool({ host: "127.0.0.1", user: "root", database: "betrost_test" });
  const token = (rol, id) => jwt.sign({ id_usuario: id, nombre: rol, rol }, SECRETO);
  const tokens = { admin: token("ADMINISTRADOR", 1), operario: token("OPERARIO", 5) };

  // Ruta completa del backend (/user/..., /bode/...); api() es la de /invprod.
  async function http(metodo, ruta, cuerpo, quien = "admin") {
    const headers = {};
    if (quien) headers.Authorization = "Bearer " + tokens[quien];
    const archivo = Buffer.isBuffer(cuerpo);
    if (cuerpo !== undefined) headers["Content-Type"] = archivo ? XLSX : "application/json";
    const r = await fetch(url + ruta, {
      method: metodo, headers,
      body: cuerpo === undefined ? undefined : archivo ? cuerpo : JSON.stringify(cuerpo),
    });
    const tipo = r.headers.get("content-type") || "";
    if (tipo.includes("spreadsheet")) {
      return { status: r.status, buffer: Buffer.from(await r.arrayBuffer()) };
    }
    const json = await r.json();
    return { status: r.status, body: json.body, message: json.message, json };
  }
  const api = (metodo, ruta, cuerpo, quien) => http(metodo, "/invprod" + ruta, cuerpo, quien);
  async function cerrar() {
    await pool.end();
    const fin = new Promise((r) => hijo.once("exit", r));
    hijo.kill();
    await fin;
    rmSync(dir, { recursive: true, force: true });
  }
  return { api, http, pool, cerrar, uuid: randomUUID };
}

/** Crea inventario y devuelve ids útiles. */
export async function crearBase(s, nombre) {
  const inv = (await s.api("POST", "/inventarios", { nombre })).body.id;
  // Nace con las 4 TERMINADA; las pruebas de siempre usan 8 zonas normales.
  for (let i = 1; i <= 8; i++) await s.api("POST", `/inventarios/${inv}/zonas`, { nombre: `Zona ${i}` });
  const todas = (await s.api("GET", `/inventarios/${inv}/zonas`)).body;
  const terminadas = todas.filter((z) => z.tipo === "TERMINADA");
  const zonas = todas.filter((z) => z.tipo === "NORMAL");
  const parejas = (await s.api("GET", `/inventarios/${inv}/parejas`)).body;
  const leer = (zona, conteo, codigo, cantidad, pareja = parejas[0].id, uuid = s.uuid()) =>
    s.api("POST", `/zonas/${zona}/lecturas`,
      { uuid, id_pareja: pareja, conteo, codigo, cantidad }, "operario");
  return { inv, zonas, terminadas, parejas, leer };
}
