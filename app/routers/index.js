/* Gian Carlos ADSO */
import { Router } from "express";
import { messageBrowse } from "../messages/browser.js";
import rutausaurio from "./usuario.routes.js";
import rutaBodega from "./bodega.routes.js";
import rutaProducto from "./regproducto.routes.js";
import rutaHistorial from "./historial.routes.js";
import rutaCatalogo from "./catalogo.routes.js";
import rutaCaracteristica from "./regcaracteristica.routes.js";
import rutaImportacion from "./importacion.routes.js";
import rutaInvprod from "./invprod.routes.js";

const ruta = Router();


ruta.use("/user", rutausaurio);
ruta.use("/bode", rutaBodega);
ruta.use("/product", rutaProducto);
ruta.use("/hist", rutaHistorial);
ruta.use("/catalogo", rutaCatalogo);
ruta.use("/caracter", rutaCaracteristica);
ruta.use("/import", rutaImportacion);
ruta.use("/invprod", rutaInvprod);


ruta.use("/", (req, res) => {res.json({"respuesta": messageBrowse.principal})});


export default ruta;