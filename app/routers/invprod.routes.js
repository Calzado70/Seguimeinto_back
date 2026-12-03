/* Gian Carlos ADSO */
import { Router } from "express";
import { verifyToken, verifyAdministrador } from "../middleware/oauth.js";
import * as captura from "../controllers/controller.invprod.captura.js";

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

export default rutaInvprod;
