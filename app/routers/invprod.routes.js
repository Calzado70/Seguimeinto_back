/* Gian Carlos ADSO */
import { Router, raw } from "express";
import jwt from "jsonwebtoken";
import { verifyToken, verifyAdministrador } from "../middleware/oauth.js";
import * as captura from "../controllers/controller.invprod.captura.js";
import * as validador from "../controllers/controller.invprod.validador.js";
import * as materia from "../controllers/controller.invprod.materia.js";
import * as administrador from "../controllers/controller.invprod.admin.js";

const rutaInvprod = Router();
const admin = [verifyToken, verifyAdministrador];

// Contar no pide credenciales. Si llega un token válido, se registra quién fue.
// Un token vencido no estorba: se trata como captura sin usuario.
function usuarioOpcional(req, res, next) {
  const token = req.headers.authorization?.split(" ")[1];
  try {
    req.user = token ? jwt.verify(token, process.env.TOKEN_PRIVATEKEY) : undefined;
  } catch {
    req.user = undefined;
  }
  next();
}
rutaInvprod.use(usuarioOpcional);

rutaInvprod.get("/inventarios", captura.listarInventarios);
rutaInvprod.post("/inventarios", admin, captura.crearInventario);

for (const tipo of ["zonas", "parejas"]) {
  const base = `/inventarios/:id/${tipo}`;
  rutaInvprod.get(base, captura.listar(tipo));
  rutaInvprod.post(base, admin, captura.crear(tipo));
  rutaInvprod.put(`${base}/:idItem`, admin, captura.renombrar(tipo));
  rutaInvprod.delete(`${base}/:idItem`, admin, captura.borrar(tipo));
}

// Zonas TERMINADA: el SKU digitado se busca en el catálogo existente.
rutaInvprod.get("/catalogo/sku/:sku", captura.consultarSku);
rutaInvprod.get("/zonas/:id/lecturas", captura.listarLecturas);
rutaInvprod.post("/zonas/:id/lecturas", captura.agregarLectura);
rutaInvprod.put("/zonas/:id/lecturas", captura.editarLectura);
rutaInvprod.put("/zonas/:id/lecturas/sku", captura.cambiarSku);
rutaInvprod.put("/zonas/:id/lecturas/talla", captura.cambiarTalla);
// Borrar un registro es como editarlo: no pide sesión y queda en auditoría.
rutaInvprod.delete("/zonas/:id/lecturas", captura.borrarLectura);
rutaInvprod.get("/zonas/:id/exportar", captura.exportarConteo);

const excel = raw({ type: captura.MIME_XLSX, limit: "5mb" });

// Materia Prima: escanear y corregir la UM no piden sesión, como el resto de
// la captura. Importar el catálogo sí, y solo el administrador.
rutaInvprod.get("/materia/unidades", materia.listarUnidades);
rutaInvprod.get("/materia/productos/:codigo", materia.consultarCodigo);
rutaInvprod.put("/zonas/:id/lecturas/unidad", materia.cambiarUnidad);
rutaInvprod.put("/zonas/:id/lecturas/producto", materia.cambiarProducto);
rutaInvprod.get("/materia/catalogo", admin, materia.resumenCatalogo);
rutaInvprod.post("/materia/catalogo", admin, excel, materia.importarCatalogo);

// Validador: solo administradores.
rutaInvprod.get("/zonas/:id/validacion", admin, validador.verValidacion);
rutaInvprod.post("/zonas/:id/conteos/:n", admin, excel, validador.cargarConteo);
rutaInvprod.post("/zonas/:id/comparar", admin, validador.compararConteos);
rutaInvprod.get("/zonas/:id/diferencias.xlsx", admin, validador.descargarDiferencias);
rutaInvprod.post("/zonas/:id/reconteo", admin, excel, validador.cargarReconteo);
rutaInvprod.post("/zonas/:id/validar-reconteo", admin, validador.validarReconteo);
rutaInvprod.get("/zonas/:id/final.xlsx", admin, validador.descargarFinal);

// Administrador del Validador: solo administradores.
rutaInvprod.get("/admin/inventarios", admin, administrador.listarInventarios);
rutaInvprod.get("/admin/inventarios/:id/zonas", admin, administrador.listarZonas);
rutaInvprod.get("/admin/inventarios/:id/historial", admin, administrador.historial);
rutaInvprod.put("/admin/inventarios/:id/estado", admin, administrador.cambiarEstadoInventario);
rutaInvprod.post("/admin/zonas/:id/reactivar", admin, administrador.reactivarZona);

export default rutaInvprod;
