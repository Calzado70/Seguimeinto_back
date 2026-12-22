/* Gian ADSO */
import { Router } from "express";
import { activar_catalogo, 
    listar_catalogo, 
    crear_catalogo, 
    actualizar_catalogo, 
    inhabilitar_catalogo} from "../controllers/controller.producto";
import { verifyToken, verifyAdministrador } from "../middleware/oauth";



const rutaCatalogo = Router();


rutaCatalogo.get("/listar",  listar_catalogo);

// Cambiar el catálogo exige sesión: antes cualquiera en la red podía hacerlo.
// No se exige administrador porque la pantalla /catalogo la usan todos los roles.
rutaCatalogo.post("/crear", verifyToken, crear_catalogo);

rutaCatalogo.put("/actualizar", verifyToken, actualizar_catalogo);

rutaCatalogo.put("/inhabilitar", verifyToken, inhabilitar_catalogo);

rutaCatalogo.put("/activar", verifyToken, activar_catalogo);


export default rutaCatalogo;