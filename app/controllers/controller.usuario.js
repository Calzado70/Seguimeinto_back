/* Gian ADSO */
import poolBetrost from "../config/mysql.db";
import bcrypt, {hash} from "bcrypt";
import {success, error} from "../messages/browser";
import { config } from "dotenv";
import jwt from "jsonwebtoken"; 
import { texto, enteroPositivo, CORREO, ROLES, largo, errorContrasena } from "../utils/validar";

config();

//-----------------------------------   BASE DE DATOS DE BETROST    --------------------------------------------
//  ESTA BASE DE DATOS ES LA NUEVA ESTRUCTURA PARA MANEJAR QUE LAS BODEGAS PUEDAN CONCUMIR DE UNA A OTRA

const mostar = async (req, res) => {
    try{
        const [respuesta] = await poolBetrost.query(`CALL sp_consulta_usuarios();`);
        success(req, res, 200, respuesta[0]);
        
    } catch (err){
        error(req, res, 500, err);
    }
};

const obtenerUsuarioPorId = async (req, res) => {
  const { id: id_usuario } = req.params;

  try {
    const rows = await poolBetrost.query(`CALL sp_mostrar_usuario_id(?);`,
      [id_usuario]
    );
    success(req, res, 200, rows[0][0]);
  } catch (error) {
    console.error("Error al buscar usuario:", error);
    error(req, res, 500, "Error al buscar usuario");
    }
};


const eliminar = async (req, res) => {
    const {id_usuario} = req.body;
    try {
        const respuesta = await poolBetrost.query(`CALL sp_eliminar_usuario(?);`, [id_usuario]);
        if (respuesta[0].affectedRows == 1){
            success(req, res, 200, "Usuario eliminado correctamente");
        } else {
            error(req, res, 400, "No se pudo eliminar el usuario");
        }
    } catch (err) {
        error(req, res, 400, err);
    }
};

async function existeBodega(id_bodega) {
    const [[fila]] = await poolBetrost.query("SELECT id_bodega FROM bodegas WHERE id_bodega = ?", [id_bodega]);
    return Boolean(fila);
}

const modificar = async (req, res) => {
    const { contrasena } = req.body;
    const id_usuario = enteroPositivo(req.body.id_usuario);
    const id_bodega = enteroPositivo(req.body.id_bodega);

    if (!id_usuario) return error(req, res, 400, "Falta el usuario a modificar.");
    if (!id_bodega) return error(req, res, 400, "Selecciona la bodega.");
    // La contraseña es opcional: vacía no se cambia.
    const cambiaContrasena = typeof contrasena === "string" && contrasena.trim() !== "";
    if (cambiaContrasena && errorContrasena(contrasena)) return error(req, res, 400, errorContrasena(contrasena));

    try {
        if (!(await existeBodega(id_bodega))) return error(req, res, 400, "La bodega seleccionada no existe.");

        // Se actualiza por id. sp_modificar_usuario recibe 3 datos y buscaba por
        // nombre: la llamada con 4 fallaba y, sin contraseña, dejaba NULL.
        const campos = ["id_bodega = ?"];
        const valores = [id_bodega];
        if (cambiaContrasena) {
            campos.push("contrasena = ?");
            valores.push(await bcrypt.hash(contrasena, 10));
        }
        const [r] = await poolBetrost.query(
            `UPDATE usuarios SET ${campos.join(", ")} WHERE id_usuario = ?`, [...valores, id_usuario]);
        if (!r.affectedRows) return error(req, res, 404, "El usuario no existe.");

        return success(req, res, 200, "Usuario modificado correctamente");

    } catch (err) {
        console.error("Error al modificar:", err);
        return error(req, res, 500, err.message);
    }
};

// Un solo mensaje para usuario inexistente y clave errada: no revela qué usuarios existen.
const CREDENCIALES_INVALIDAS = "Usuario o contraseña incorrectos.";
// Hash ficticio: si el usuario no existe se compara igual, para que el tiempo
// de respuesta tampoco delate si el nombre existe.
const HASH_FICTICIO = bcrypt.hashSync("clave-ficticia-sin-uso", 10);

const login = async (req, res) => {
    const { nombre, contrasena } = req.body;

    if (typeof nombre !== "string" || !nombre.trim() || typeof contrasena !== "string" || !contrasena) {
        return error(req, res, 400, "Escribe el usuario y la contraseña.");
    }

    try {
        // Llamar al procedimiento almacenado
        const [rows] = await poolBetrost.query(`CALL sp_login(?);`, [nombre]);

        const usuario = rows[0][0]; // undefined si el usuario no existe

        // Comparar la contraseña proporcionada con la contraseña cifrada
        const match = await bcrypt.compare(contrasena, usuario ? usuario.contrasena : HASH_FICTICIO);
        if (!usuario || !match) {
            return error(req, res, 401, CREDENCIALES_INVALIDAS);
        }

        // Generar un token JWT con la información del usuario y la bodega
        const token = jwt.sign(
            {
                id_usuario: usuario.id_usuario,
                id_bodega: usuario.id_bodega,
                nombre_bodega: usuario.nombre_bodega,
                nombre: usuario.nombre,
                rol: usuario.rol,
            },
            process.env.TOKEN_PRIVATEKEY, // Clave secreta
            { expiresIn: process.env.TOKEN_EXPIRES_IN } // Expiración del token
        );

        // Devolver una respuesta exitosa con el token y la información del usuario
        res.status(200).json({
            message: "Bienvenido",
            token: token,
            usuario: {
                id_usuario: usuario.id_usuario,
                id_bodega: usuario.id_bodega,
                nombre_bodega: usuario.nombre_bodega,
                nombre: usuario.nombre,
                rol: usuario.rol,
            },
        });
    } catch (e) {
        console.error("Error en loginusuario:", e);
        error(req, res, 500, "Error en el servidor, por favor intente de nuevo.");
    }
};

const insertarusuario = async (req, res) => {
    const { contrasena } = req.body;
    const id_bodega = enteroPositivo(req.body.id_bodega);
    const nombre = texto(req.body.nombre);
    const correo = texto(req.body.correo);
    const rol = texto(req.body.rol);
    const estado = texto(req.body.estado) || "ACTIVO";
    const falla = (message) => res.status(400).json({ success: false, message });

    if (!id_bodega) return falla("Selecciona la bodega.");
    const errNombre = largo(nombre, "El nombre", 3, 100);
    if (errNombre) return falla(errNombre);
    if (!CORREO.test(correo) || correo.length > 150) return falla("Escribe un correo válido, por ejemplo usuario@empresa.com.");
    if (errorContrasena(contrasena)) return falla(errorContrasena(contrasena));
    if (!ROLES.includes(rol)) return falla("Selecciona un rol válido.");
    if (!["ACTIVO", "INACTIVO"].includes(estado)) return falla("Selecciona un estado válido.");

    try {
        if (!(await existeBodega(id_bodega))) return falla("La bodega seleccionada no existe.");
        // El inicio de sesión busca por nombre: dos usuarios con el mismo nombre no se distinguen.
        const [[repetido]] = await poolBetrost.query("SELECT id_usuario FROM usuarios WHERE nombre = ? LIMIT 1", [nombre]);
        if (repetido) return res.status(409).json({ success: false, message: "Ya existe un usuario con ese nombre." });
        const [[correoUsado]] = await poolBetrost.query("SELECT id_usuario FROM usuarios WHERE correo = ? LIMIT 1", [correo]);
        if (correoUsado) return res.status(409).json({ success: false, message: "El correo ya está registrado." });

        const hash = await bcrypt.hash(contrasena, 10);

        // Llamada al procedimiento almacenado
        const [result] = await poolBetrost.query(
            `CALL sp_insertar_usuario(?, ?, ?, ?, ?, ?)`, 
            [id_bodega, nombre, correo, hash, rol, estado]
        );

        // Verificación mejorada del resultado
        if (result && result[0] && result[0][0] && result[0][0].affected_rows > 0) {
            return res.status(201).json({
                success: true,
                message: "Usuario creado correctamente",
                body: result[0][0] // Envía información adicional si es necesario
            });
        }

        return res.status(400).json({
            success: false,
            message: "No se pudo crear el usuario",
            details: result // Para depuración
        });
        
    } catch (err) {
        console.error("Error en insertarusuario:", err);
        if (err.errno === 1062) return res.status(409).json({ success: false, message: "El correo ya está registrado." });
        return res.status(500).json({
            success: false,
            message: "Error en el servidor",
            error: err.message
        });
    }
};




export {
    insertarusuario, 
    login, 
    modificar,
    eliminar,
    mostar,
    obtenerUsuarioPorId
};