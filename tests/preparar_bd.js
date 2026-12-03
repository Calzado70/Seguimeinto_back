/* Gian Carlos ADSO */
// Borra y recrea SOLO betrost_test. Se niega a correr con otra base.
import { spawnSync } from "node:child_process";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";

const BASE = "betrost_test";
if (process.env.MYSQL_DATABASE_BETROST !== BASE) {
  console.error(`Abortado: MYSQL_DATABASE_BETROST debe ser ${BASE}.`);
  process.exit(1);
}

const mysql = process.env.MYSQL_BIN || "C:/xampp/mysql/bin/mysql.exe";
const leer = (ruta) => readFileSync(resolve("app/tools", ruta), "utf8");
// Los scripts del proyecto traen "USE betrost": se quita para no tocar la base real.
const seguro = (sql) =>
  sql.replace(/^\s*(\/\*![0-9]*\s*)?(USE|CREATE DATABASE|DROP DATABASE)\b.*$/gim, "");

function correr(sql, base) {
  const args = ["--default-character-set=utf8mb4", "-h127.0.0.1", "-uroot"];
  if (base) args.push(base);
  const r = spawnSync(mysql, args, { input: sql, encoding: "utf8" });
  if (r.status !== 0) {
    console.error(r.stderr || r.error);
    process.exit(1);
  }
}

correr(`DROP DATABASE IF EXISTS ${BASE}; CREATE DATABASE ${BASE} CHARACTER SET utf8mb4;`);
correr(
  seguro(leer("nueva_base_de_datos/betrost_backup_2026-10-19_decimal.sql")),
  BASE,
);
correr(seguro(leer("fase_decimal_transferencias.sql")), BASE);
correr(seguro(leer("sku_productos.sql")), BASE);
correr(seguro(leer("invprod_tablas.sql")), BASE);
console.log(`${BASE} lista.`);
