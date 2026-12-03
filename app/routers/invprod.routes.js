/* Gian Carlos ADSO */
import { Router, raw } from "express";
import { verifyToken, verifyAdministrador } from "../middleware/oauth.js";
import * as captura from "../controllers/controller.invprod.captura.js";
import * as validador from "../controllers/controller.invprod.validador.js";

const rutaInvprod = Router();
rutaInvprod.use(verifyToken);

rutaInvprod.get("/inventarios", captura.listarInventarios);
rutaInvprod.post("/inventarios", verifyAdministrador, captura.crearInventario);

for (const tipo of ["zonas", "parejas"]) {
  const base = `/inventarios/:id/${tipo}`;
  rutaInvprod.get(base, captura.listar(tipo));
  rutaInvprod.post(base, verifyAdministrador, captura.crear(tipo));
  rutaInvprod.put(`${base}/:idItem`, verifyAdministrador, captura.renombrar(tipo));
  rutaInvprod.delete(`${base}/:idItem`, verifyAdministrador, captura.borrar(tipo));
}

rutaInvprod.get("/zonas/:id/lecturas", captura.listarLecturas);
rutaInvprod.post("/zonas/:id/lecturas", captura.agregarLectura);
rutaInvprod.put("/zonas/:id/lecturas", captura.editarLectura);
rutaInvprod.delete("/zonas/:id/lecturas", verifyAdministrador, captura.borrarLectura);
rutaInvprod.get("/zonas/:id/exportar", captura.exportarConteo);

// Validador: solo administradores.
const excel = raw({ type: captura.MIME_XLSX, limit: "5mb" });
const admin = verifyAdministrador;
rutaInvprod.get("/zonas/:id/validacion", admin, validador.verValidacion);
rutaInvprod.post("/zonas/:id/conteos/:n", admin, excel, validador.cargarConteo);
rutaInvprod.post("/zonas/:id/comparar", admin, validador.compararConteos);
rutaInvprod.get("/zonas/:id/diferencias.xlsx", admin, validador.descargarDiferencias);
rutaInvprod.post("/zonas/:id/reconteo", admin, excel, validador.cargarReconteo);
rutaInvprod.post("/zonas/:id/validar-reconteo", admin, validador.validarReconteo);
rutaInvprod.get("/zonas/:id/final.xlsx", admin, validador.descargarFinal);

export default rutaInvprod;
