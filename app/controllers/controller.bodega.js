/* Gian ADSO */
import poolBetrost from "../config/mysql.db";
import {success, error} from "../messages/browser";
import { config } from "dotenv";
import { texto, enteroPositivo, largo } from "../utils/validar";
import { transaccion } from "../invprod/comun.js";
config();


const mostrar = async (req, res) => {
    try {
        const { id } = req.query;
        
        let query;
        let params = [];
        
        if (id) {
            query = `CALL sp_mostrar_bodega_por_id(?)`;
            params = [id];
        } else {
            query = `CALL sp_mostrar_bodega()`;
        }

        const [respuesta] = await poolBetrost.query(query, params);
        
        // Verificar si se obtuvieron resultados
        if (!respuesta || !respuesta[0]) {
            return res.status(404).json({
                success: false,
                message: id ? 'Bodega no encontrada' : 'No hay bodegas registradas'
            });
        }

        res.status(200).json({
            success: true,
            data: respuesta[0]
        });
        
    } catch (err) {
        console.error("Error en mostrar bodegas:", err);
        res.status(500).json({
            success: false,
            message: "Error al obtener bodegas",
            error: err.message,
            sqlMessage: err.sqlMessage // Para depuración
        });
    }
};

/**
 * Revisa nombre, capacidad y estado. Devuelve { datos } o { mensaje }.
 * La capacidad es INT en la base: con decimales se redondeaba sin avisar.
 */
function datosBodega(body, estadoPorDefecto) {
    const nombre = texto(body.nombre);
    const estado = texto(body.estado) || estadoPorDefecto;
    if (!nombre || body.capacidad === undefined || body.capacidad === null || body.capacidad === "") {
        return { mensaje: "Nombre y capacidad son obligatorios" };
    }
    const errNombre = largo(nombre, "El nombre", 3, 100);
    if (errNombre) return { mensaje: errNombre };
    const capacidad = enteroPositivo(body.capacidad);
    if (!capacidad) return { mensaje: "La capacidad debe ser un número entero mayor a 0" };
    if (!["ACTIVA", "INACTIVA"].includes(estado)) return { mensaje: "El estado debe ser ACTIVA o INACTIVA" };
    return { datos: { nombre, capacidad, estado } };
}

/** true si otra bodega ya usa ese nombre (sin distinguir mayúsculas). */
async function nombreOcupado(nombre, idPropio = 0) {
    const [[otra]] = await poolBetrost.query(
        "SELECT id_bodega FROM bodegas WHERE nombre = ? AND id_bodega <> ? LIMIT 1", [nombre, idPropio]);
    return Boolean(otra);
}

const crear = async (req, res) => {
    const revision = datosBodega(req.body, "ACTIVA");
    if (revision.mensaje) return res.status(400).json({ success: false, message: revision.mensaje });
    const { nombre, capacidad, estado } = revision.datos;

    try {
        if (await nombreOcupado(nombre)) {
            return res.status(400).json({ success: false, message: "Ya existe una bodega con ese nombre" });
        }
        const [respuesta] = await poolBetrost.query(
            `CALL sp_crear_bodegas(?, ?, ?)`, 
            [nombre, capacidad, estado]
        );

        // Ajuste para manejar correctamente la respuesta del procedimiento
        if (respuesta.affectedRows === 1) {
            return res.status(201).json({
                success: true,
                message: "Bodega creada correctamente",
                data: {
                    id_bodega: respuesta.insertId,
                    nombre,
                    capacidad,
                    estado
                }
            });
        }
        
        return res.status(400).json({
            success: false,
            message: "No se pudo crear la bodega"
        });
    } catch (err) {
        console.error("Error al crear bodega:", err);
        
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(400).json({
                success: false,
                message: "Ya existe una bodega con ese nombre"
            });
        }
        
        return res.status(500).json({
            success: false,
            message: "Error en el servidor",
            error: err.message
        });
    }
};

const modificar = async (req, res) => {
    const id_bodega = enteroPositivo(req.body.id_bodega);
    if (!id_bodega || !texto(req.body.estado)) {
        return res.status(400).json({ success: false, message: "Todos los campos son obligatorios" });
    }
    const revision = datosBodega(req.body);
    if (revision.mensaje) return res.status(400).json({ success: false, message: revision.mensaje });
    const { nombre, capacidad, estado } = revision.datos;

    try {
        const [[actual]] = await poolBetrost.query("SELECT nombre FROM bodegas WHERE id_bodega = ?", [id_bodega]);
        if (!actual) return res.status(404).json({ success: false, message: "La bodega no existe" });
        // Solo si cambia el nombre: bodegas repetidas de antes se pueden seguir editando.
        if (nombre.toLowerCase() !== String(actual.nombre).trim().toLowerCase() && await nombreOcupado(nombre, id_bodega)) {
            return res.status(400).json({ success: false, message: "Ya existe una bodega con ese nombre" });
        }
        const [respuesta] = await poolBetrost.query(
            `CALL sp_modificar_bodega(?, ?, ?, ?)`, 
            [id_bodega, nombre, capacidad, estado]
        );

        // La bodega existe: 0 filas cambiadas solo significa que se guardó igual.
        if (respuesta.affectedRows <= 1) {
            return res.status(200).json({
                success: true,
                message: "Bodega modificada correctamente",
                data: {
                    id_bodega,
                    nombre,
                    capacidad,
                    estado
                }
            });
        }
        
        return res.status(400).json({
            success: false,
            message: "No se pudo modificar la bodega"
        });
    } catch (err) {
        console.error("Error al modificar bodega:", err);
        
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(400).json({
                success: false,
                message: "Ya existe una bodega con ese nombre"
            });
        }
        
        return res.status(500).json({
            success: false,
            message: "Error en el servidor",
            error: err.message
        });
    }
}

/** Lo que la bodega tiene registrado, en texto ("2 usuarios"). Vacío si no tiene nada. */
async function datosDeBodega(con, id) {
    const [[n]] = await con.query(
        `SELECT (SELECT COUNT(*) FROM inventario WHERE id_bodega = ?) AS inventario,
                (SELECT COUNT(*) FROM usuarios WHERE id_bodega = ?) AS usuarios,
                (SELECT COUNT(*) FROM movimientos WHERE id_bodega_origen = ? OR id_bodega_destino = ?) AS movimientos,
                (SELECT COUNT(*) FROM sesiones_escaneo WHERE id_bodega = ?) AS sesiones,
                (SELECT COUNT(*) FROM historial WHERE id_bodega = ?) AS historial`,
        [id, id, id, id, id, id]);
    const nombres = {
        inventario: ["producto en inventario", "productos en inventario"],
        usuarios: ["usuario", "usuarios"],
        movimientos: ["movimiento", "movimientos"],
        sesiones: ["sesión de escaneo", "sesiones de escaneo"],
        historial: ["registro de historial", "registros de historial"],
    };
    return Object.entries(nombres).filter(([k]) => n[k] > 0).map(([k, [uno, varios]]) => `${n[k]} ${n[k] === 1 ? uno : varios}`);
}

const eliminar = async (req, res) => {
    const id_bodega = enteroPositivo(req.body.id_bodega);
    if (!id_bodega) return error(req, res, 400, "La bodega no es válida");

    try {
        // Eliminar borra la fila: con datos asociados quedarían sin bodega.
        const falla = await transaccion(poolBetrost, async (con) => {
            const [[bodega]] = await con.query("SELECT nombre FROM bodegas WHERE id_bodega = ? FOR UPDATE", [id_bodega]);
            if (!bodega) return { estado: 404, mensaje: "La bodega ya no existe. Recarga la página." };
            const datos = await datosDeBodega(con, id_bodega);
            if (datos.length) {
                return { estado: 409, mensaje: `No se puede eliminar ${bodega.nombre}: tiene ${datos.join(", ")}. ` +
                    "Si ya no se usa, edítala y ponla INACTIVA." };
            }
            await con.query("CALL sp_eliminar_bodega(?)", [id_bodega]);
            return null;
        });
        if (falla) return error(req, res, falla.estado, falla.mensaje);
        success(req, res, 201, "Bodega eliminada correctamente");
    } catch (err) {
        console.error("Error al eliminar bodega:", err);
        error(req, res, 500, "Error en el servidor");
    }
}

const bodegasPorUsuario = async (req,res) => {

const { id_usuario } = req.params;

  try {
    const [rows] = await poolBetrost.query(
      `
      SELECT b.id_bodega, b.nombre
      FROM bodegas b
      INNER JOIN permisos_bodegas bu 
        ON bu.id_bodega = b.id_bodega
      WHERE bu.id_usuario = ?
      `,
      [id_usuario]
    );

    res.json({
      success: true,
      data: rows
    });

  } catch (error) {
    console.error("Error obteniendo bodegas del usuario:", error);
    res.status(500).json({
      success: false,
      message: "Error al obtener bodegas"
    });
  }

}

const asignarBodegaUsuario = async (req, res) => {

  const { id_usuario, bodegas } = req.body;

  try {

    for (const id_bodega of bodegas) {

      await poolBetrost.query(
        "CALL sp_asignar_bodega_usuario(?,?)",
        [id_usuario, id_bodega]
      );

    }

    res.json({
      success: true,
      message: "Bodegas asignadas correctamente"
    });

  } catch (error) {

    console.error("Error asignando bodega:", error);

    res.status(500).json({
      success: false,
      message: "Error asignando bodegas"
    });

  }

};

const eliminarPermisoBodega = async (req,res) => {

  const { id_usuario, id_bodega } = req.body;

  try {

    await poolBetrost.query(
      "CALL sp_eliminar_permiso_bodega(?,?)",
      [id_usuario,id_bodega]
    );

    res.json({
      success:true,
      message:"Permiso eliminado"
    });

  } catch (error) {

    console.error("Error eliminando permiso:",error);

    res.status(500).json({
      success:false,
      message:"Error eliminando permiso"
    });

  }

};



export {
    mostrar,
    crear,
    modificar,
    eliminar,
    bodegasPorUsuario,
    asignarBodegaUsuario,
    eliminarPermisoBodega
};