"use strict";

var _interopRequireDefault = require("@babel/runtime/helpers/interopRequireDefault");
Object.defineProperty(exports, "__esModule", {
  value: true
});
exports.transferirProducto = exports.finalizarProductoTerminada = exports.ejecutarConsumoTerminadaProceso = exports.consultarFlujo = exports.consultarConsumoTerminadaProceso = void 0;
var _regenerator = _interopRequireDefault(require("@babel/runtime/regenerator"));
var _defineProperty2 = _interopRequireDefault(require("@babel/runtime/helpers/defineProperty"));
var _slicedToArray2 = _interopRequireDefault(require("@babel/runtime/helpers/slicedToArray"));
var _asyncToGenerator2 = _interopRequireDefault(require("@babel/runtime/helpers/asyncToGenerator"));
var _mysql = _interopRequireDefault(require("../config/mysql.db"));
var _browser = require("../messages/browser");
var _identidad = require("../utils/identidad");
var _validar = require("../utils/validar");
var _controller = require("./controller.producto");
var _reglas = require("../bodegas/reglas");
function ownKeys(e, r) { var t = Object.keys(e); if (Object.getOwnPropertySymbols) { var o = Object.getOwnPropertySymbols(e); r && (o = o.filter(function (r) { return Object.getOwnPropertyDescriptor(e, r).enumerable; })), t.push.apply(t, o); } return t; }
function _objectSpread(e) { for (var r = 1; r < arguments.length; r++) { var t = null != arguments[r] ? arguments[r] : {}; r % 2 ? ownKeys(Object(t), !0).forEach(function (r) { (0, _defineProperty2["default"])(e, r, t[r]); }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : ownKeys(Object(t)).forEach(function (r) { Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r)); }); } return e; } /* Gian Carlos ADSO */ // Movimientos entre bodegas. Qué puede hacer cada una está en bodegas/reglas.js;
// aquí se comprueba eso, la bodega del usuario y su permiso antes de mover stock.
var falla = function falla(estado, mensaje) {
  return Object.assign(new Error(mensaje), {
    estado: estado
  });
};

// Se cuentan medias unidades (0.5 = una lengua; dos = 1 par): un decimal.
function leerCantidad(valor) {
  var n = Math.round(Number(valor) * 10) / 10;
  if (!Number.isFinite(n) || n <= 0) throw falla(400, "La cantidad debe ser mayor a 0");
  return n;
}
function leerCodigo(valor) {
  var codigo = (0, _validar.texto)(valor);
  if (!codigo) throw falla(400, "El código del producto es obligatorio");
  return codigo;
}
function usuarioDe(_x, _x2) {
  return _usuarioDe.apply(this, arguments);
}
/**
 * Comprueba que `propia` pueda moverse con `otra`. El administrador no
 * necesita estar en la bodega ni tener el permiso, pero sí cumplir la tabla.
 */
function _usuarioDe() {
  _usuarioDe = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee7(con, req) {
    var _yield$con$query7, _yield$con$query8, _yield$con$query8$, usuario;
    return _regenerator["default"].wrap(function (_context7) {
      while (1) switch (_context7.prev = _context7.next) {
        case 0:
          _context7.next = 1;
          return con.query("SELECT id_usuario, id_bodega, rol FROM usuarios WHERE id_usuario = ? LIMIT 1", [req.user.id_usuario]);
        case 1:
          _yield$con$query7 = _context7.sent;
          _yield$con$query8 = (0, _slicedToArray2["default"])(_yield$con$query7, 1);
          _yield$con$query8$ = (0, _slicedToArray2["default"])(_yield$con$query8[0], 1);
          usuario = _yield$con$query8$[0];
          if (usuario) {
            _context7.next = 2;
            break;
          }
          throw falla(404, "Usuario no existe");
        case 2:
          return _context7.abrupt("return", usuario);
        case 3:
        case "end":
          return _context7.stop();
      }
    }, _callee7);
  }));
  return _usuarioDe.apply(this, arguments);
}
function autorizar(_x3, _x4, _x5) {
  return _autorizar.apply(this, arguments);
}
function _autorizar() {
  _autorizar = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee8(con, req, _ref) {
    var propia, otra, tipo, _ref$devolucion, devolucion, usuario, _yield$con$query9, _yield$con$query0, filas, nombre, admin, flujo, verbo, correcto, _yield$con$query1, _yield$con$query10, _yield$con$query10$, permiso, consume;
    return _regenerator["default"].wrap(function (_context8) {
      while (1) switch (_context8.prev = _context8.next) {
        case 0:
          propia = _ref.propia, otra = _ref.otra, tipo = _ref.tipo, _ref$devolucion = _ref.devolucion, devolucion = _ref$devolucion === void 0 ? false : _ref$devolucion;
          if (!(!propia || !otra)) {
            _context8.next = 1;
            break;
          }
          throw falla(400, "Selecciona la bodega del movimiento");
        case 1:
          if (!(propia === otra)) {
            _context8.next = 2;
            break;
          }
          throw falla(400, "Las dos bodegas no pueden ser iguales");
        case 2:
          _context8.next = 3;
          return usuarioDe(con, req);
        case 3:
          usuario = _context8.sent;
          _context8.next = 4;
          return con.query("SELECT id_bodega, nombre FROM bodegas WHERE id_bodega IN (?)", [[propia, otra]]);
        case 4:
          _yield$con$query9 = _context8.sent;
          _yield$con$query0 = (0, _slicedToArray2["default"])(_yield$con$query9, 1);
          filas = _yield$con$query0[0];
          nombre = function nombre(id) {
            var _filas$find;
            return (_filas$find = filas.find(function (b) {
              return b.id_bodega === id;
            })) === null || _filas$find === void 0 ? void 0 : _filas$find.nombre;
          };
          if (!(!nombre(propia) || !nombre(otra))) {
            _context8.next = 5;
            break;
          }
          throw falla(404, "La bodega seleccionada no existe");
        case 5:
          admin = usuario.rol === "ADMINISTRADOR";
          if (!(!admin && usuario.id_bodega !== propia)) {
            _context8.next = 6;
            break;
          }
          throw falla(403, "Tu usuario no pertenece a la bodega ".concat(nombre(propia)));
        case 6:
          flujo = (0, _reglas.flujoDe)(propia);
          if (flujo) {
            _context8.next = 7;
            break;
          }
          throw falla(400, "".concat(nombre(propia), " no tiene movimientos configurados"));
        case 7:
          if (!(devolucion && !flujo.devuelve)) {
            _context8.next = 8;
            break;
          }
          throw falla(400, "".concat(nombre(propia), " no puede devolver producto"));
        case 8:
          if (flujo.bodegas.includes(otra)) {
            _context8.next = 9;
            break;
          }
          verbo = devolucion ? "devolver a" : flujo.accion === "CONSUME" ? "consumir de" : "transferir a";
          throw falla(400, "".concat(nombre(propia), " no puede ").concat(verbo, " ").concat(nombre(otra)));
        case 9:
          correcto = devolucion ? _reglas.TIPO_DEVOLUCION : flujo.tipo;
          if (!(tipo && tipo !== correcto)) {
            _context8.next = 10;
            break;
          }
          throw falla(400, "".concat(nombre(propia), " solo puede usar ").concat(correcto).concat(devolucion ? " para devolver" : ""));
        case 10:
          if (admin) {
            _context8.next = 12;
            break;
          }
          _context8.next = 11;
          return con.query("SELECT 1 AS si FROM permisos_bodegas WHERE id_usuario = ? AND id_bodega = ? LIMIT 1", [usuario.id_usuario, otra]);
        case 11:
          _yield$con$query1 = _context8.sent;
          _yield$con$query10 = (0, _slicedToArray2["default"])(_yield$con$query1, 1);
          _yield$con$query10$ = (0, _slicedToArray2["default"])(_yield$con$query10[0], 1);
          permiso = _yield$con$query10$[0];
          if (permiso) {
            _context8.next = 12;
            break;
          }
          throw falla(403, "No tienes permiso sobre la bodega ".concat(nombre(otra)));
        case 12:
          consume = flujo.accion === "CONSUME" && !devolucion;
          return _context8.abrupt("return", {
            usuario: usuario,
            tipo: correcto,
            sale: nombre(consume ? otra : propia)
          });
        case 13:
        case "end":
          return _context8.stop();
      }
    }, _callee8);
  }));
  return _autorizar.apply(this, arguments);
}
function productoActivo(_x6, _x7) {
  return _productoActivo.apply(this, arguments);
}
/** Ejecuta el procedimiento y convierte su mensaje en error si no movió nada. */
function _productoActivo() {
  _productoActivo = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee9(con, codigo) {
    var _yield$con$query11, _yield$con$query12, _yield$con$query12$, p;
    return _regenerator["default"].wrap(function (_context9) {
      while (1) switch (_context9.prev = _context9.next) {
        case 0:
          _context9.next = 1;
          return con.query("SELECT id_producto, codigo, IFNULL(caracteristica, '') AS caracteristica\n     FROM productos WHERE codigo = ? AND estado = 'ACTIVO' LIMIT 1", [codigo]);
        case 1:
          _yield$con$query11 = _context9.sent;
          _yield$con$query12 = (0, _slicedToArray2["default"])(_yield$con$query11, 1);
          _yield$con$query12$ = (0, _slicedToArray2["default"])(_yield$con$query12[0], 1);
          p = _yield$con$query12$[0];
          return _context9.abrupt("return", p || null);
        case 2:
        case "end":
          return _context9.stop();
      }
    }, _callee9);
  }));
  return _productoActivo.apply(this, arguments);
}
function llamar(_x8, _x9, _x0, _x1) {
  return _llamar.apply(this, arguments);
}
/**
 * El código de la caja (catálogo) trae la característica: CI0720010110P38. En
 * Corte Guarnecido el producto aún no la tiene: CI072001038. Devuelve ambas
 * partes, o null si el código no lleva una característica conocida.
 */
function _llamar() {
  _llamar = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee0(con, sp, datos, sale) {
    var _yield$con$query13, _yield$con$query14, _yield$con$query14$, mensaje;
    return _regenerator["default"].wrap(function (_context0) {
      while (1) switch (_context0.prev = _context0.next) {
        case 0:
          _context0.next = 1;
          return con.query("CALL ".concat(sp, "(").concat(datos.map(function () {
            return "?";
          }).join(", "), ", @mensaje);"), datos);
        case 1:
          _context0.next = 2;
          return con.query("SELECT @mensaje AS mensaje;");
        case 2:
          _yield$con$query13 = _context0.sent;
          _yield$con$query14 = (0, _slicedToArray2["default"])(_yield$con$query13, 1);
          _yield$con$query14$ = (0, _slicedToArray2["default"])(_yield$con$query14[0], 1);
          mensaje = _yield$con$query14$[0].mensaje;
          if (!/correctamente|^OK\b/i.test(mensaje || "")) {
            _context0.next = 3;
            break;
          }
          return _context0.abrupt("return", mensaje);
        case 3:
          if (!/insuficiente/i.test(mensaje || "")) {
            _context0.next = 4;
            break;
          }
          throw falla(400, "Stock insuficiente en ".concat(sale));
        case 4:
          throw falla(400, mensaje || "No se pudo mover el producto");
        case 5:
        case "end":
          return _context0.stop();
      }
    }, _callee0);
  }));
  return _llamar.apply(this, arguments);
}
function separarCaracteristica(_x10, _x11) {
  return _separarCaracteristica.apply(this, arguments);
}
function _separarCaracteristica() {
  _separarCaracteristica = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee1(con, codigo) {
    var caracteristica, _yield$con$query15, _yield$con$query16, _yield$con$query16$, existe;
    return _regenerator["default"].wrap(function (_context1) {
      while (1) switch (_context1.prev = _context1.next) {
        case 0:
          if (!(codigo.length < 7)) {
            _context1.next = 1;
            break;
          }
          return _context1.abrupt("return", null);
        case 1:
          caracteristica = codigo.slice(-6, -2);
          _context1.next = 2;
          return con.query("SELECT 1 AS si FROM caracteristicas WHERE LPAD(valor, GREATEST(4, CHAR_LENGTH(valor)), '0') = ? LIMIT 1", [caracteristica]);
        case 2:
          _yield$con$query15 = _context1.sent;
          _yield$con$query16 = (0, _slicedToArray2["default"])(_yield$con$query15, 1);
          _yield$con$query16$ = (0, _slicedToArray2["default"])(_yield$con$query16[0], 1);
          existe = _yield$con$query16$[0];
          return _context1.abrupt("return", existe ? {
            base: codigo.slice(0, -6) + codigo.slice(-2),
            caracteristica: caracteristica
          } : null);
        case 3:
        case "end":
          return _context1.stop();
      }
    }, _callee1);
  }));
  return _separarCaracteristica.apply(this, arguments);
}
function consumirEnEmpaque(_x12, _x13) {
  return _consumirEnEmpaque.apply(this, arguments);
}
/** Abre la conexión con identidad, responde y traduce los errores. */
function _consumirEnEmpaque() {
  _consumirEnEmpaque = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee10(con, _ref2) {
    var otra, codigo, cantidad, usuario, observaciones, sale, partes, base, _t1;
    return _regenerator["default"].wrap(function (_context10) {
      while (1) switch (_context10.prev = _context10.next) {
        case 0:
          otra = _ref2.otra, codigo = _ref2.codigo, cantidad = _ref2.cantidad, usuario = _ref2.usuario, observaciones = _ref2.observaciones, sale = _ref2.sale;
          if (!(otra === _reglas.CORTE_GUARNECIDO)) {
            _context10.next = 4;
            break;
          }
          _context10.next = 1;
          return separarCaracteristica(con, codigo);
        case 1:
          partes = _context10.sent;
          _t1 = partes;
          if (!_t1) {
            _context10.next = 3;
            break;
          }
          _context10.next = 2;
          return productoActivo(con, partes.base);
        case 2:
          _t1 = _context10.sent;
        case 3:
          base = _t1;
          if (!base) {
            _context10.next = 4;
            break;
          }
          return _context10.abrupt("return", llamar(con, "sp_finalizar_producto_terminada", [base.id_producto, codigo, partes.caracteristica, cantidad, otra, _reglas.EMPAQUE, usuario.id_usuario, "COMPLETO", "".concat(observaciones, " ").concat(codigo).trim(), 1], sale));
        case 4:
          _context10.next = 5;
          return productoActivo(con, codigo);
        case 5:
          if (_context10.sent) {
            _context10.next = 6;
            break;
          }
          throw falla(404, "Producto no encontrado");
        case 6:
          return _context10.abrupt("return", llamar(con, "sp_consumo_terminada_proceso", [otra, _reglas.EMPAQUE, codigo, cantidad, usuario.id_usuario, observaciones], sale));
        case 7:
        case "end":
          return _context10.stop();
      }
    }, _callee10);
  }));
  return _consumirEnEmpaque.apply(this, arguments);
}
var atender = function atender(accion, titulo) {
  return /*#__PURE__*/function () {
    var _ref3 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee(req, res) {
      var con, _con, _t, _t2, _t3, _t4;
      return _regenerator["default"].wrap(function (_context) {
        while (1) switch (_context.prev = _context.next) {
          case 0:
            _context.prev = 0;
            _context.next = 1;
            return (0, _identidad.conIdentidad)(_mysql["default"], req);
          case 1:
            con = _context.sent;
            _t = _browser.success;
            _t2 = req;
            _t3 = res;
            _context.next = 2;
            return accion(con, req);
          case 2:
            return _context.abrupt("return", _t(_t2, _t3, 200, _context.sent, titulo));
          case 3:
            _context.prev = 3;
            _t4 = _context["catch"](0);
            if (!_t4.estado) {
              _context.next = 4;
              break;
            }
            return _context.abrupt("return", (0, _browser.error)(req, res, _t4.estado, _t4.message));
          case 4:
            console.error("Error en movimiento de bodegas:", _t4);
            return _context.abrupt("return", (0, _browser.error)(req, res, 500, "Error interno del servidor al mover el producto"));
          case 5:
            _context.prev = 5;
            (_con = con) === null || _con === void 0 || _con.release();
            return _context.finish(5);
          case 6:
          case "end":
            return _context.stop();
        }
      }, _callee, null, [[0, 3, 5, 6]]);
    }));
    return function (_x14, _x15) {
      return _ref3.apply(this, arguments);
    };
  }();
};

/** GET /product/flujo: qué puede hacer el usuario desde su bodega. */
var consultarFlujo = exports.consultarFlujo = atender(/*#__PURE__*/function () {
  var _ref4 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee2(con, req) {
    var usuario, _yield$con$query, _yield$con$query2, _yield$con$query2$, bodega, flujo, base, _yield$con$query3, _yield$con$query4, bodegas;
    return _regenerator["default"].wrap(function (_context2) {
      while (1) switch (_context2.prev = _context2.next) {
        case 0:
          _context2.next = 1;
          return usuarioDe(con, req);
        case 1:
          usuario = _context2.sent;
          _context2.next = 2;
          return con.query("SELECT nombre FROM bodegas WHERE id_bodega = ?", [usuario.id_bodega]);
        case 2:
          _yield$con$query = _context2.sent;
          _yield$con$query2 = (0, _slicedToArray2["default"])(_yield$con$query, 1);
          _yield$con$query2$ = (0, _slicedToArray2["default"])(_yield$con$query2[0], 1);
          bodega = _yield$con$query2$[0];
          flujo = (0, _reglas.flujoDe)(usuario.id_bodega);
          base = {
            id_bodega: usuario.id_bodega,
            nombre_bodega: (bodega === null || bodega === void 0 ? void 0 : bodega.nombre) || ""
          };
          if (flujo) {
            _context2.next = 3;
            break;
          }
          return _context2.abrupt("return", _objectSpread(_objectSpread({}, base), {}, {
            accion: null,
            tipo: null,
            devuelve: false,
            bodegas: []
          }));
        case 3:
          _context2.next = 4;
          return con.query("SELECT b.id_bodega, b.nombre FROM bodegas b\n     INNER JOIN permisos_bodegas p ON p.id_bodega = b.id_bodega\n     WHERE p.id_usuario = ? AND b.id_bodega IN (?) ORDER BY b.nombre", [usuario.id_usuario, flujo.bodegas]);
        case 4:
          _yield$con$query3 = _context2.sent;
          _yield$con$query4 = (0, _slicedToArray2["default"])(_yield$con$query3, 1);
          bodegas = _yield$con$query4[0];
          return _context2.abrupt("return", _objectSpread(_objectSpread({}, base), {}, {
            accion: flujo.accion,
            tipo: flujo.tipo,
            devuelve: Boolean(flujo.devuelve),
            bodegas: bodegas
          }));
        case 5:
        case "end":
          return _context2.stop();
      }
    }, _callee2);
  }));
  return function (_x16, _x17) {
    return _ref4.apply(this, arguments);
  };
}());

/**
 * PUT /product/transferencia. id_bodega_origen es la bodega del usuario e
 * id_bodega_destino la otra, tanto si envía como si consume.
 */
var transferirProducto = exports.transferirProducto = atender(/*#__PURE__*/function () {
  var _ref5 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee3(con, req) {
    var _req$body, devolucion, observaciones, tipo_movimiento, propia, otra, codigo, cantidad, esDevolucion, _yield$autorizar, usuario, tipo, sale, nota, mal, producto, observacion, _ref6, _ref7, a, b, _t5, _t6;
    return _regenerator["default"].wrap(function (_context3) {
      while (1) switch (_context3.prev = _context3.next) {
        case 0:
          _req$body = req.body, devolucion = _req$body.devolucion, observaciones = _req$body.observaciones, tipo_movimiento = _req$body.tipo_movimiento;
          propia = (0, _validar.enteroPositivo)(req.body.id_bodega_origen);
          otra = (0, _validar.enteroPositivo)(req.body.id_bodega_destino);
          codigo = leerCodigo(req.body.codigo_producto);
          cantidad = leerCantidad(req.body.cantidad);
          esDevolucion = devolucion === true;
          _context3.next = 1;
          return autorizar(con, req, {
            propia: propia,
            otra: otra,
            tipo: (0, _validar.texto)(tipo_movimiento).toUpperCase(),
            devolucion: esDevolucion
          });
        case 1:
          _yield$autorizar = _context3.sent;
          usuario = _yield$autorizar.usuario;
          tipo = _yield$autorizar.tipo;
          sale = _yield$autorizar.sale;
          if (!(propia === _reglas.TERMINADA)) {
            _context3.next = 2;
            break;
          }
          throw falla(400, "En esta bodega la característica es obligatoria");
        case 2:
          nota = (0, _validar.texto)(observaciones);
          if (!esDevolucion) {
            _context3.next = 4;
            break;
          }
          mal = (0, _reglas.errorMotivo)(nota);
          if (!mal) {
            _context3.next = 3;
            break;
          }
          throw falla(400, mal);
        case 3:
          nota = "DEVOLUCI\xD3N POR DEFECTO: ".concat(nota);
        case 4:
          if (!(propia === _reglas.EMPAQUE)) {
            _context3.next = 6;
            break;
          }
          _context3.next = 5;
          return consumirEnEmpaque(con, {
            otra: otra,
            codigo: codigo,
            cantidad: cantidad,
            usuario: usuario,
            observaciones: nota,
            sale: sale
          });
        case 5:
          _t5 = _context3.sent;
          return _context3.abrupt("return", {
            mensaje: _t5
          });
        case 6:
          _context3.next = 7;
          return productoActivo(con, codigo);
        case 7:
          producto = _context3.sent;
          if (producto) {
            _context3.next = 8;
            break;
          }
          throw falla(404, "Producto no encontrado");
        case 8:
          observacion = (0, _controller.construirObservacionFinal)({
            observaciones: nota,
            idBodegaOrigen: propia,
            codigoProducto: codigo,
            caracteristica: producto.caracteristica
          }); // sp_transferir_productos solo sabe consumir desde 23, 2, 21, 6 y 25. Para
          // Guarnecida Interna se le pide el mismo movimiento por el lado físico.
          _ref6 = propia === _reglas.GUARNECIDA_INTERNA ? [otra, propia] : [propia, otra], _ref7 = (0, _slicedToArray2["default"])(_ref6, 2), a = _ref7[0], b = _ref7[1];
          _context3.next = 9;
          return llamar(con, "sp_transferir_productos", [a, b, codigo, cantidad, usuario.id_usuario, observacion, tipo], sale);
        case 9:
          _t6 = _context3.sent;
          return _context3.abrupt("return", {
            mensaje: _t6
          });
        case 10:
        case "end":
          return _context3.stop();
      }
    }, _callee3);
  }));
  return function (_x18, _x19) {
    return _ref5.apply(this, arguments);
  };
}(), "PRODUCTO TRANSFERIDO EXITOSAMENTE");

/** PUT /product/finalizar-terminada: Terminada consume y agrega la característica. */
var finalizarProductoTerminada = exports.finalizarProductoTerminada = atender(/*#__PURE__*/function () {
  var _ref8 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee4(con, req) {
    var cantidad, codigo, caracteristica, propia, otra, _yield$autorizar2, usuario, tipo, sale, producto, codigoFinal, mensaje;
    return _regenerator["default"].wrap(function (_context4) {
      while (1) switch (_context4.prev = _context4.next) {
        case 0:
          cantidad = leerCantidad(req.body.cantidad);
          codigo = leerCodigo(req.body.codigo_producto).replace(/^PP[CGMIVT]/, "");
          caracteristica = (0, _validar.texto)(req.body.caracteristica).padStart(4, "0");
          if ((0, _validar.texto)(req.body.caracteristica)) {
            _context4.next = 1;
            break;
          }
          throw falla(400, "La característica es obligatoria");
        case 1:
          if (!(codigo.length < 3)) {
            _context4.next = 2;
            break;
          }
          throw falla(400, "Código demasiado corto");
        case 2:
          propia = (0, _validar.enteroPositivo)(req.body.id_bodega_origen);
          if (!(propia !== _reglas.TERMINADA)) {
            _context4.next = 3;
            break;
          }
          throw falla(400, "Solo la bodega de Terminada agrega la característica");
        case 3:
          otra = (0, _validar.enteroPositivo)(req.body.id_bodega_destino);
          _context4.next = 4;
          return autorizar(con, req, {
            propia: propia,
            otra: otra,
            tipo: (0, _validar.texto)(req.body.tipo_movimiento).toUpperCase()
          });
        case 4:
          _yield$autorizar2 = _context4.sent;
          usuario = _yield$autorizar2.usuario;
          tipo = _yield$autorizar2.tipo;
          sale = _yield$autorizar2.sale;
          _context4.next = 5;
          return productoActivo(con, codigo);
        case 5:
          producto = _context4.sent;
          if (producto) {
            _context4.next = 6;
            break;
          }
          throw falla(404, "Producto no encontrado");
        case 6:
          codigoFinal = codigo.slice(0, -2) + caracteristica + codigo.slice(-2);
          _context4.next = 7;
          return llamar(con, "sp_finalizar_producto_terminada", [producto.id_producto, codigoFinal, caracteristica, cantidad, otra, propia, usuario.id_usuario, tipo, codigoFinal, 1], sale);
        case 7:
          mensaje = _context4.sent;
          return _context4.abrupt("return", {
            mensaje: mensaje,
            codigo: codigoFinal
          });
        case 8:
        case "end":
          return _context4.stop();
      }
    }, _callee4);
  }));
  return function (_x20, _x21) {
    return _ref8.apply(this, arguments);
  };
}(), "PRODUCTO FINALIZADO EN TERMINADA EXITOSAMENTE");

/** GET /product/consumo-terminada-proceso: código de barras → producto y stock. */
var consultarConsumoTerminadaProceso = exports.consultarConsumoTerminadaProceso = atender(/*#__PURE__*/function () {
  var _ref9 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee5(con, req) {
    var _producto$id_producto, _producto$caracterist, _stock$n;
    var barras, consumo, _yield$con$query5, _yield$con$query6, _yield$con$query6$, catalogo, talla, codigo, partes, producto, _ref0, _ref1, _ref1$, stock, _t7, _t8, _t9, _t0;
    return _regenerator["default"].wrap(function (_context5) {
      while (1) switch (_context5.prev = _context5.next) {
        case 0:
          barras = (0, _validar.texto)(req.query.codigo_barras);
          if (barras) {
            _context5.next = 1;
            break;
          }
          throw falla(400, "El código de barras es obligatorio");
        case 1:
          consumo = (0, _validar.enteroPositivo)(req.query.id_bodega_consumo) || _reglas.TERMINADA;
          if ((0, _reglas.flujoDe)(_reglas.EMPAQUE).bodegas.includes(consumo)) {
            _context5.next = 2;
            break;
          }
          throw falla(400, "Empaque no consume de esa bodega");
        case 2:
          _context5.next = 3;
          return con.query("SELECT referencia, sku FROM catalogo_productos WHERE codigo_barras = ? AND estado = 1 LIMIT 1", [barras]);
        case 3:
          _yield$con$query5 = _context5.sent;
          _yield$con$query6 = (0, _slicedToArray2["default"])(_yield$con$query5, 1);
          _yield$con$query6$ = (0, _slicedToArray2["default"])(_yield$con$query6[0], 1);
          catalogo = _yield$con$query6$[0];
          if (catalogo) {
            _context5.next = 4;
            break;
          }
          throw falla(404, "Código de barras no registrado en el catálogo");
        case 4:
          talla = barras.slice(-2);
          codigo = "".concat(catalogo.referencia).concat(talla);
          if (!(consumo === _reglas.CORTE_GUARNECIDO)) {
            _context5.next = 6;
            break;
          }
          _context5.next = 5;
          return separarCaracteristica(con, codigo);
        case 5:
          _t7 = _context5.sent;
          _context5.next = 7;
          break;
        case 6:
          _t7 = null;
        case 7:
          partes = _t7;
          _t9 = partes;
          if (!_t9) {
            _context5.next = 9;
            break;
          }
          _context5.next = 8;
          return productoActivo(con, partes.base);
        case 8:
          _t9 = _context5.sent;
        case 9:
          _t8 = _t9;
          if (_t8) {
            _context5.next = 11;
            break;
          }
          _context5.next = 10;
          return productoActivo(con, codigo);
        case 10:
          _t8 = _context5.sent;
        case 11:
          producto = _t8;
          if (!producto) {
            _context5.next = 13;
            break;
          }
          _context5.next = 12;
          return con.query("SELECT cantidad_disponible AS n FROM inventario WHERE id_producto = ? AND id_bodega = ?", [producto.id_producto, consumo]);
        case 12:
          _t0 = _context5.sent;
          _context5.next = 14;
          break;
        case 13:
          _t0 = [[]];
        case 14:
          _ref0 = _t0;
          _ref1 = (0, _slicedToArray2["default"])(_ref0, 1);
          _ref1$ = (0, _slicedToArray2["default"])(_ref1[0], 1);
          stock = _ref1$[0];
          return _context5.abrupt("return", {
            codigo_barras: barras,
            referencia: catalogo.referencia,
            sku: catalogo.sku,
            talla: talla,
            codigo_producto: codigo,
            id_producto: (_producto$id_producto = producto === null || producto === void 0 ? void 0 : producto.id_producto) !== null && _producto$id_producto !== void 0 ? _producto$id_producto : null,
            caracteristica: (_producto$caracterist = producto === null || producto === void 0 ? void 0 : producto.caracteristica) !== null && _producto$caracterist !== void 0 ? _producto$caracterist : "",
            stock_disponible: (_stock$n = stock === null || stock === void 0 ? void 0 : stock.n) !== null && _stock$n !== void 0 ? _stock$n : 0,
            bodega_terminada_proceso: consumo,
            bodega_terminada_completo: _reglas.EMPAQUE
          });
        case 15:
        case "end":
          return _context5.stop();
      }
    }, _callee5);
  }));
  return function (_x22, _x23) {
    return _ref9.apply(this, arguments);
  };
}());

/** PUT /product/consumo-terminada-proceso: vista de consumo Terminada → Empaque. */
var ejecutarConsumoTerminadaProceso = exports.ejecutarConsumoTerminadaProceso = atender(/*#__PURE__*/function () {
  var _ref10 = (0, _asyncToGenerator2["default"])(/*#__PURE__*/_regenerator["default"].mark(function _callee6(con, req) {
    var codigo, cantidad, _yield$autorizar3, usuario, sale, mensaje;
    return _regenerator["default"].wrap(function (_context6) {
      while (1) switch (_context6.prev = _context6.next) {
        case 0:
          codigo = leerCodigo(req.body.codigo_producto);
          cantidad = leerCantidad(req.body.cantidad);
          _context6.next = 1;
          return autorizar(con, req, {
            propia: _reglas.EMPAQUE,
            otra: _reglas.TERMINADA
          });
        case 1:
          _yield$autorizar3 = _context6.sent;
          usuario = _yield$autorizar3.usuario;
          sale = _yield$autorizar3.sale;
          _context6.next = 2;
          return consumirEnEmpaque(con, {
            otra: _reglas.TERMINADA,
            codigo: codigo,
            cantidad: cantidad,
            usuario: usuario,
            observaciones: (0, _validar.texto)(req.body.observaciones),
            sale: sale
          });
        case 2:
          mensaje = _context6.sent;
          return _context6.abrupt("return", {
            mensaje: mensaje,
            codigo_producto: codigo,
            cantidad: cantidad
          });
        case 3:
        case "end":
          return _context6.stop();
      }
    }, _callee6);
  }));
  return function (_x24, _x25) {
    return _ref10.apply(this, arguments);
  };
}(), "CONSUMO A EMPAQUE EXITOSO");