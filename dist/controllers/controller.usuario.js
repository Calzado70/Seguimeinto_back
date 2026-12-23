"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
var _typeof = require("@babel/runtime/helpers/typeof");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.obtenerUsuarioPorId = exports.mostar = exports.modificar = exports.login = exports.insertarusuario = exports.eliminar = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _mysql = _interopRequireDefault(require("../config/mysql.db"));
var _bcrypt = _interopRequireWildcard(require("bcrypt"));
var _browser = require("../messages/browser");
var _dotenv = require("dotenv");
var _jsonwebtoken = _interopRequireDefault(require("jsonwebtoken"));
var _validar = require("../utils/validar");
function _interopRequireWildcard(e, t) { if ("function" == typeof WeakMap) var r = new WeakMap(), n = new WeakMap(); return (_interopRequireWildcard = function _interopRequireWildcard(e, t) { if (!t && e && e.__esModule) return e; var o, i, f = { __proto__: null, "default": e }; if (null === e || "object" != _typeof(e) && "function" != typeof e) return f; if (o = t ? n : r) { if (o.has(e)) return o.get(e); o.set(e, f); } for (var _t8 in e) "default" !== _t8 && {}.hasOwnProperty.call(e, _t8) && ((i = (o = Object.defineProperty) && Object.getOwnPropertyDescriptor(e, _t8)) && (i.get || i.set) ? o(f, _t8, i) : f[_t8] = e[_t8]); return f; })(e, t); }
/* Gian ADSO */

(0, _dotenv.config)();

//-----------------------------------   BASE DE DATOS DE BETROST    --------------------------------------------
//  ESTA BASE DE DATOS ES LA NUEVA ESTRUCTURA PARA MANEJAR QUE LAS BODEGAS PUEDAN CONCUMIR DE UNA A OTRA

var mostar = exports.mostar = /*#__PURE__*/function () {
  var _ref = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
    var _yield$poolBetrost$qu, _yield$poolBetrost$qu2, respuesta, _t;
    return _regenerator["default"].wrap(function (_context) {
      while (1) switch (_context.prev = _context.next) {
        case 0:
          _context.prev = 0;
          _context.next = 1;
          return _mysql["default"].query("CALL sp_consulta_usuarios();");
        case 1:
          _yield$poolBetrost$qu = _context.sent;
          _yield$poolBetrost$qu2 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu, 1);
          respuesta = _yield$poolBetrost$qu2[0];
          (0, _browser.success)(req, res, 200, respuesta[0]);
          _context.next = 3;
          break;
        case 2:
          _context.prev = 2;
          _t = _context["catch"](0);
          (0, _browser.error)(req, res, 500, _t);
        case 3:
        case "end":
          return _context.stop();
      }
    }, _callee, null, [[0, 2]]);
  }));
  return function mostar(_x, _x2) {
    return _ref.apply(this, arguments);
  };
}();
var obtenerUsuarioPorId = exports.obtenerUsuarioPorId = /*#__PURE__*/function () {
  var _ref2 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(req, res) {
    var id_usuario, rows, _t2;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          id_usuario = req.params.id;
          _context2.prev = 1;
          _context2.next = 2;
          return _mysql["default"].query("CALL sp_mostrar_usuario_id(?);", [id_usuario]);
        case 2:
          rows = _context2.sent;
          (0, _browser.success)(req, res, 200, rows[0][0]);
          _context2.next = 4;
          break;
        case 3:
          _context2.prev = 3;
          _t2 = _context2["catch"](1);
          console.error("Error al buscar usuario:", _t2);
          (0, _browser.error)(req, res, 500, "Error al buscar usuario");
        case 4:
        case "end":
          return _context2.stop();
      }
    }, _callee2, null, [[1, 3]]);
  }));
  return function obtenerUsuarioPorId(_x3, _x4) {
    return _ref2.apply(this, arguments);
  };
}();
var eliminar = exports.eliminar = /*#__PURE__*/function () {
  var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(req, res) {
    var id_usuario, respuesta, _t3;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          id_usuario = req.body.id_usuario;
          _context3.prev = 1;
          _context3.next = 2;
          return _mysql["default"].query("CALL sp_eliminar_usuario(?);", [id_usuario]);
        case 2:
          respuesta = _context3.sent;
          if (respuesta[0].affectedRows == 1) {
            (0, _browser.success)(req, res, 200, "Usuario eliminado correctamente");
          } else {
            (0, _browser.error)(req, res, 400, "No se pudo eliminar el usuario");
          }
          _context3.next = 4;
          break;
        case 3:
          _context3.prev = 3;
          _t3 = _context3["catch"](1);
          (0, _browser.error)(req, res, 400, _t3);
        case 4:
        case "end":
          return _context3.stop();
      }
    }, _callee3, null, [[1, 3]]);
  }));
  return function eliminar(_x5, _x6) {
    return _ref3.apply(this, arguments);
  };
}();
function existeBodega(_x7) {
  return _existeBodega.apply(this, arguments);
}
function _existeBodega() {
  _existeBodega = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee7(id_bodega) {
    var _yield$poolBetrost$qu13, _yield$poolBetrost$qu14, _yield$poolBetrost$qu15, fila;
    return _regenerator["default"].wrap(function (_context7) {
      while (1) switch (_context7.prev = _context7.next) {
        case 0:
          _context7.next = 1;
          return _mysql["default"].query("SELECT id_bodega FROM bodegas WHERE id_bodega = ?", [id_bodega]);
        case 1:
          _yield$poolBetrost$qu13 = _context7.sent;
          _yield$poolBetrost$qu14 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu13, 1);
          _yield$poolBetrost$qu15 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu14[0], 1);
          fila = _yield$poolBetrost$qu15[0];
          return _context7.abrupt("return", Boolean(fila));
        case 2:
        case "end":
          return _context7.stop();
      }
    }, _callee7);
  }));
  return _existeBodega.apply(this, arguments);
}
var modificar = exports.modificar = /*#__PURE__*/function () {
  var _ref4 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(req, res) {
    var contrasena, id_usuario, id_bodega, cambiaContrasena, campos, valores, _yield$poolBetrost$qu3, _yield$poolBetrost$qu4, r, _t4, _t5;
    return _regenerator["default"].wrap(function (_context4) {
      while (1) switch (_context4.prev = _context4.next) {
        case 0:
          contrasena = req.body.contrasena;
          id_usuario = (0, _validar.enteroPositivo)(req.body.id_usuario);
          id_bodega = (0, _validar.enteroPositivo)(req.body.id_bodega);
          if (id_usuario) {
            _context4.next = 1;
            break;
          }
          return _context4.abrupt("return", (0, _browser.error)(req, res, 400, "Falta el usuario a modificar."));
        case 1:
          if (id_bodega) {
            _context4.next = 2;
            break;
          }
          return _context4.abrupt("return", (0, _browser.error)(req, res, 400, "Selecciona la bodega."));
        case 2:
          // La contraseña es opcional: vacía no se cambia.
          cambiaContrasena = typeof contrasena === "string" && contrasena.trim() !== "";
          if (!(cambiaContrasena && (0, _validar.errorContrasena)(contrasena))) {
            _context4.next = 3;
            break;
          }
          return _context4.abrupt("return", (0, _browser.error)(req, res, 400, (0, _validar.errorContrasena)(contrasena)));
        case 3:
          _context4.prev = 3;
          _context4.next = 4;
          return existeBodega(id_bodega);
        case 4:
          if (_context4.sent) {
            _context4.next = 5;
            break;
          }
          return _context4.abrupt("return", (0, _browser.error)(req, res, 400, "La bodega seleccionada no existe."));
        case 5:
          // Se actualiza por id. sp_modificar_usuario recibe 3 datos y buscaba por
          // nombre: la llamada con 4 fallaba y, sin contraseña, dejaba NULL.
          campos = ["id_bodega = ?"];
          valores = [id_bodega];
          if (!cambiaContrasena) {
            _context4.next = 7;
            break;
          }
          campos.push("contrasena = ?");
          _t4 = valores;
          _context4.next = 6;
          return _bcrypt["default"].hash(contrasena, 10);
        case 6:
          _t4.push.call(_t4, _context4.sent);
        case 7:
          _context4.next = 8;
          return _mysql["default"].query("UPDATE usuarios SET ".concat(campos.join(", "), " WHERE id_usuario = ?"), [].concat(valores, [id_usuario]));
        case 8:
          _yield$poolBetrost$qu3 = _context4.sent;
          _yield$poolBetrost$qu4 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu3, 1);
          r = _yield$poolBetrost$qu4[0];
          if (r.affectedRows) {
            _context4.next = 9;
            break;
          }
          return _context4.abrupt("return", (0, _browser.error)(req, res, 404, "El usuario no existe."));
        case 9:
          return _context4.abrupt("return", (0, _browser.success)(req, res, 200, "Usuario modificado correctamente"));
        case 10:
          _context4.prev = 10;
          _t5 = _context4["catch"](3);
          console.error("Error al modificar:", _t5);
          return _context4.abrupt("return", (0, _browser.error)(req, res, 500, _t5.message));
        case 11:
        case "end":
          return _context4.stop();
      }
    }, _callee4, null, [[3, 10]]);
  }));
  return function modificar(_x8, _x9) {
    return _ref4.apply(this, arguments);
  };
}();

// Un solo mensaje para usuario inexistente y clave errada: no revela qué usuarios existen.
var CREDENCIALES_INVALIDAS = "Usuario o contraseña incorrectos.";
// Hash ficticio: si el usuario no existe se compara igual, para que el tiempo
// de respuesta tampoco delate si el nombre existe.
var HASH_FICTICIO = _bcrypt["default"].hashSync("clave-ficticia-sin-uso", 10);
var login = exports.login = /*#__PURE__*/function () {
  var _ref5 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(req, res) {
    var _req$body, nombre, contrasena, _yield$poolBetrost$qu5, _yield$poolBetrost$qu6, rows, usuario, match, token, _t6;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          _req$body = req.body, nombre = _req$body.nombre, contrasena = _req$body.contrasena;
          if (!(typeof nombre !== "string" || !nombre.trim() || typeof contrasena !== "string" || !contrasena)) {
            _context5.next = 1;
            break;
          }
          return _context5.abrupt("return", (0, _browser.error)(req, res, 400, "Escribe el usuario y la contraseña."));
        case 1:
          _context5.prev = 1;
          _context5.next = 2;
          return _mysql["default"].query("CALL sp_login(?);", [nombre]);
        case 2:
          _yield$poolBetrost$qu5 = _context5.sent;
          _yield$poolBetrost$qu6 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu5, 1);
          rows = _yield$poolBetrost$qu6[0];
          usuario = rows[0][0]; // undefined si el usuario no existe
          // Comparar la contraseña proporcionada con la contraseña cifrada
          _context5.next = 3;
          return _bcrypt["default"].compare(contrasena, usuario ? usuario.contrasena : HASH_FICTICIO);
        case 3:
          match = _context5.sent;
          if (!(!usuario || !match)) {
            _context5.next = 4;
            break;
          }
          return _context5.abrupt("return", (0, _browser.error)(req, res, 401, CREDENCIALES_INVALIDAS));
        case 4:
          // Generar un token JWT con la información del usuario y la bodega
          token = _jsonwebtoken["default"].sign({
            id_usuario: usuario.id_usuario,
            id_bodega: usuario.id_bodega,
            nombre_bodega: usuario.nombre_bodega,
            nombre: usuario.nombre,
            rol: usuario.rol
          }, process.env.TOKEN_PRIVATEKEY,
          // Clave secreta
          {
            expiresIn: process.env.TOKEN_EXPIRES_IN
          } // Expiración del token
          ); // Devolver una respuesta exitosa con el token y la información del usuario
          res.status(200).json({
            message: "Bienvenido",
            token: token,
            usuario: {
              id_usuario: usuario.id_usuario,
              id_bodega: usuario.id_bodega,
              nombre_bodega: usuario.nombre_bodega,
              nombre: usuario.nombre,
              rol: usuario.rol
            }
          });
          _context5.next = 6;
          break;
        case 5:
          _context5.prev = 5;
          _t6 = _context5["catch"](1);
          console.error("Error en loginusuario:", _t6);
          (0, _browser.error)(req, res, 500, "Error en el servidor, por favor intente de nuevo.");
        case 6:
        case "end":
          return _context5.stop();
      }
    }, _callee5, null, [[1, 5]]);
  }));
  return function login(_x0, _x1) {
    return _ref5.apply(this, arguments);
  };
}();
var insertarusuario = exports.insertarusuario = /*#__PURE__*/function () {
  var _ref6 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6(req, res) {
    var contrasena, id_bodega, nombre, correo, rol, estado, falla, errNombre, _yield$poolBetrost$qu7, _yield$poolBetrost$qu8, _yield$poolBetrost$qu9, repetido, _yield$poolBetrost$qu0, _yield$poolBetrost$qu1, _yield$poolBetrost$qu10, correoUsado, _hash, _yield$poolBetrost$qu11, _yield$poolBetrost$qu12, result, _t7;
    return _regenerator["default"].wrap(function (_context6) {
      while (1) switch (_context6.prev = _context6.next) {
        case 0:
          contrasena = req.body.contrasena;
          id_bodega = (0, _validar.enteroPositivo)(req.body.id_bodega);
          nombre = (0, _validar.texto)(req.body.nombre);
          correo = (0, _validar.texto)(req.body.correo);
          rol = (0, _validar.texto)(req.body.rol);
          estado = (0, _validar.texto)(req.body.estado) || "ACTIVO";
          falla = function falla(message) {
            return res.status(400).json({
              success: false,
              message: message
            });
          };
          if (id_bodega) {
            _context6.next = 1;
            break;
          }
          return _context6.abrupt("return", falla("Selecciona la bodega."));
        case 1:
          errNombre = (0, _validar.largo)(nombre, "El nombre", 3, 100);
          if (!errNombre) {
            _context6.next = 2;
            break;
          }
          return _context6.abrupt("return", falla(errNombre));
        case 2:
          if (!(!_validar.CORREO.test(correo) || correo.length > 150)) {
            _context6.next = 3;
            break;
          }
          return _context6.abrupt("return", falla("Escribe un correo válido, por ejemplo usuario@empresa.com."));
        case 3:
          if (!(0, _validar.errorContrasena)(contrasena)) {
            _context6.next = 4;
            break;
          }
          return _context6.abrupt("return", falla((0, _validar.errorContrasena)(contrasena)));
        case 4:
          if (_validar.ROLES.includes(rol)) {
            _context6.next = 5;
            break;
          }
          return _context6.abrupt("return", falla("Selecciona un rol válido."));
        case 5:
          if (["ACTIVO", "INACTIVO"].includes(estado)) {
            _context6.next = 6;
            break;
          }
          return _context6.abrupt("return", falla("Selecciona un estado válido."));
        case 6:
          _context6.prev = 6;
          _context6.next = 7;
          return existeBodega(id_bodega);
        case 7:
          if (_context6.sent) {
            _context6.next = 8;
            break;
          }
          return _context6.abrupt("return", falla("La bodega seleccionada no existe."));
        case 8:
          _context6.next = 9;
          return _mysql["default"].query("SELECT id_usuario FROM usuarios WHERE nombre = ? LIMIT 1", [nombre]);
        case 9:
          _yield$poolBetrost$qu7 = _context6.sent;
          _yield$poolBetrost$qu8 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu7, 1);
          _yield$poolBetrost$qu9 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu8[0], 1);
          repetido = _yield$poolBetrost$qu9[0];
          if (!repetido) {
            _context6.next = 10;
            break;
          }
          return _context6.abrupt("return", res.status(409).json({
            success: false,
            message: "Ya existe un usuario con ese nombre."
          }));
        case 10:
          _context6.next = 11;
          return _mysql["default"].query("SELECT id_usuario FROM usuarios WHERE correo = ? LIMIT 1", [correo]);
        case 11:
          _yield$poolBetrost$qu0 = _context6.sent;
          _yield$poolBetrost$qu1 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu0, 1);
          _yield$poolBetrost$qu10 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu1[0], 1);
          correoUsado = _yield$poolBetrost$qu10[0];
          if (!correoUsado) {
            _context6.next = 12;
            break;
          }
          return _context6.abrupt("return", res.status(409).json({
            success: false,
            message: "El correo ya está registrado."
          }));
        case 12:
          _context6.next = 13;
          return _bcrypt["default"].hash(contrasena, 10);
        case 13:
          _hash = _context6.sent;
          _context6.next = 14;
          return _mysql["default"].query("CALL sp_insertar_usuario(?, ?, ?, ?, ?, ?)", [id_bodega, nombre, correo, _hash, rol, estado]);
        case 14:
          _yield$poolBetrost$qu11 = _context6.sent;
          _yield$poolBetrost$qu12 = (0, _slicedToArray2["default"])(_yield$poolBetrost$qu11, 1);
          result = _yield$poolBetrost$qu12[0];
          if (!(result && result[0] && result[0][0] && result[0][0].affected_rows > 0)) {
            _context6.next = 15;
            break;
          }
          return _context6.abrupt("return", res.status(201).json({
            success: true,
            message: "Usuario creado correctamente",
            body: result[0][0] // Envía información adicional si es necesario
          }));
        case 15:
          return _context6.abrupt("return", res.status(400).json({
            success: false,
            message: "No se pudo crear el usuario",
            details: result // Para depuración
          }));
        case 16:
          _context6.prev = 16;
          _t7 = _context6["catch"](6);
          console.error("Error en insertarusuario:", _t7);
          if (!(_t7.errno === 1062)) {
            _context6.next = 17;
            break;
          }
          return _context6.abrupt("return", res.status(409).json({
            success: false,
            message: "El correo ya está registrado."
          }));
        case 17:
          return _context6.abrupt("return", res.status(500).json({
            success: false,
            message: "Error en el servidor",
            error: _t7.message
          }));
        case 18:
        case "end":
          return _context6.stop();
      }
    }, _callee6, null, [[6, 16]]);
  }));
  return function insertarusuario(_x10, _x11) {
    return _ref6.apply(this, arguments);
  };
}();