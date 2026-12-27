/* Gian ADSO */
import { Router } from "express";
import { actualizarCaracteristica, 
    agregar_producto_sesion, 
    ajustarInventario, 
    ajustarInventarioLote,
    cancelar_sesion_escaneo, 
    consultar_inventario, 
    consultar_movimientos, 
    consultar_stock, 
    consultarCodigo, 
    consultarSku,
    consultarConsumoLogistica,
    crear_producto, 
    ejecutarConsumoLogistica,
    finalizarSesionEscaneo, 
    iniciar_sesion_escaneo, 
    listar_productos,
    obtener_detalle_sesion } from "../controllers/controller.producto";
import { consultarConsumoTerminadaProceso,
    consultarFlujo,
    ejecutarConsumoTerminadaProceso,
    finalizarProductoTerminada,
    transferirProducto } from "../controllers/controller.transferencias";
import { verifyToken, verifyAdministrador } from "../middleware/oauth";


const rutaProducto = Router();


// METODO GET -- CONSULTAS
rutaProducto.get("/listar", verifyToken, listar_productos);
rutaProducto.get("/inventario", verifyToken, consultar_inventario);
// Qué puede mover el usuario desde su bodega (bodegas/reglas.js).
rutaProducto.get("/flujo", verifyToken, consultarFlujo);
rutaProducto.get("/stock", verifyToken, consultar_stock);
rutaProducto.get("/movi", verifyToken, consultar_movimientos);
rutaProducto.get("/detalle", verifyToken, obtener_detalle_sesion);
rutaProducto.get("/consumo-logistica", verifyToken, consultarConsumoLogistica);
rutaProducto.get("/consumo-terminada-proceso", verifyToken, consultarConsumoTerminadaProceso);


// METODO POST -- CREAR
rutaProducto.post("/inicio", verifyToken, iniciar_sesion_escaneo);
rutaProducto.post("/agregar", verifyToken, agregar_producto_sesion);
rutaProducto.post("/crear", verifyToken, crear_producto);
// Consulta informativa de SKU (tabla sku_productos) para la transferencia.
rutaProducto.post("/sku", verifyToken, consultarSku);
rutaProducto.post("/consultar", consultarCodigo);


// METODO PUT -- ACTUALIZAR
rutaProducto.put("/finalizar", verifyToken, finalizarSesionEscaneo);
rutaProducto.put("/transferencia", verifyToken, transferirProducto);
rutaProducto.put("/finalizar-terminada", verifyToken, finalizarProductoTerminada);
rutaProducto.put('/ajustar', verifyToken, ajustarInventario);
rutaProducto.put('/ajustar-lote', verifyToken, verifyAdministrador, ajustarInventarioLote);
rutaProducto.put('/actualizar', verifyToken, actualizarCaracteristica);
rutaProducto.put("/consumo-logistica", verifyToken, ejecutarConsumoLogistica);
rutaProducto.put("/consumo-terminada-proceso", verifyToken, ejecutarConsumoTerminadaProceso);


// METODO DELETE -- ELIMINAR
rutaProducto.delete("/cancelar", verifyToken, cancelar_sesion_escaneo);


export default rutaProducto;