-- Gian Carlos ADSO
-- Inventario Produccion: tablas propias. No modifica tablas existentes.
CREATE TABLE IF NOT EXISTS invprod_inventario (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL UNIQUE,
  tipo ENUM('PRODUCCION','MATERIA_PRIMA') NOT NULL DEFAULT 'PRODUCCION' COMMENT "MATERIA_PRIMA: unidad en sku, talla libre, 3 decimales",
  estado ENUM('ABIERTO','CERRADO') NOT NULL DEFAULT 'ABIERTO',
  nota VARCHAR(500) NULL COMMENT "Motivo del ultimo cierre",
  id_usuario INT NOT NULL,
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS invprod_zona (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_inventario INT NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  tipo ENUM('NORMAL','TERMINADA') NOT NULL DEFAULT 'NORMAL' COMMENT "TERMINADA: fija, se digita el SKU",
  estado VARCHAR(40) NOT NULL DEFAULT 'Pendiente de conteos',
  ronda INT NOT NULL DEFAULT 0,
  ronda_base INT NOT NULL DEFAULT 0 COMMENT "Ronda donde empieza la validacion actual",
  UNIQUE KEY uq_zona (id_inventario, nombre),
  FOREIGN KEY (id_inventario) REFERENCES invprod_inventario(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS invprod_pareja (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_inventario INT NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  UNIQUE KEY uq_pareja (id_inventario, nombre),
  FOREIGN KEY (id_inventario) REFERENCES invprod_inventario(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Solo se agregan filas: una correccion es una fila con la diferencia.
CREATE TABLE IF NOT EXISTS invprod_lectura (
  id INT AUTO_INCREMENT PRIMARY KEY,
  uuid CHAR(36) NOT NULL UNIQUE,
  id_zona INT NOT NULL,
  id_pareja INT NOT NULL,
  conteo TINYINT NOT NULL,
  codigo VARCHAR(50) NOT NULL,
  sku VARCHAR(100) NOT NULL,
  referencia VARCHAR(150) NOT NULL,
  descripcion VARCHAR(200) NULL COMMENT "Solo Materia Prima",
  talla VARCHAR(10) NOT NULL,
  cantidad DECIMAL(12,3) NOT NULL,
  id_usuario INT NULL COMMENT "vacio: captura sin credenciales",
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_lectura (id_zona, conteo, id_pareja, codigo),
  FOREIGN KEY (id_zona) REFERENCES invprod_zona(id),
  FOREIGN KEY (id_pareja) REFERENCES invprod_pareja(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS invprod_archivo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  token CHAR(36) NULL UNIQUE,
  id_origen INT NULL,
  id_zona INT NOT NULL,
  tipo ENUM('CONTEO_1','CONTEO_2','DIFERENCIAS','RECONTEO','FINAL') NOT NULL,
  ronda INT NOT NULL DEFAULT 0,
  sentido ENUM('EXPORTADO','CARGADO') NOT NULL,
  sha256 CHAR(64) NOT NULL,
  nombre VARCHAR(200) NOT NULL,
  filas LONGTEXT NOT NULL,
  id_usuario INT NULL COMMENT "vacio: exportado sin credenciales",
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_archivo (id_zona, tipo, sentido),
  FOREIGN KEY (id_zona) REFERENCES invprod_zona(id),
  FOREIGN KEY (id_origen) REFERENCES invprod_archivo(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS invprod_resultado (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_zona INT NOT NULL,
  ronda INT NOT NULL,
  detalle LONGTEXT NOT NULL,
  id_usuario INT NOT NULL,
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_resultado (id_zona, ronda),
  FOREIGN KEY (id_zona) REFERENCES invprod_zona(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Historial del Administrador del Validador: cierres, reaperturas y zonas reactivadas.
CREATE TABLE IF NOT EXISTS invprod_cambio (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_inventario INT NOT NULL,
  id_zona INT NULL,
  accion ENUM('CERRAR','ABRIR','REACTIVAR_ZONA') NOT NULL,
  estado_antes VARCHAR(40) NOT NULL,
  estado_despues VARCHAR(40) NOT NULL,
  nota VARCHAR(500) NULL,
  id_usuario INT NOT NULL,
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_cambio (id_inventario, fecha),
  FOREIGN KEY (id_inventario) REFERENCES invprod_inventario(id),
  FOREIGN KEY (id_zona) REFERENCES invprod_zona(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Materia Prima: Catalogo que se carga desde Excel. Un codigo de barras aparece una sola vez.
CREATE TABLE IF NOT EXISTS invprod_catalogo_mp (
  id INT AUTO_INCREMENT PRIMARY KEY,
  codigo VARCHAR(50) NOT NULL COMMENT "Codigo de barras como texto: conserva los ceros iniciales",
  referencia VARCHAR(150) NOT NULL DEFAULT 'N/A',
  descripcion VARCHAR(200) NOT NULL DEFAULT 'N/A',
  talla VARCHAR(10) NOT NULL DEFAULT 'N/A',
  um VARCHAR(20) NOT NULL DEFAULT 'N/A' COMMENT "UM Compra",
  id_usuario INT NOT NULL,
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_catalogo_mp (codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Materia Prima: UM corregida en la tabla de registros. Vale para ese codigo en ese inventario; no toca el catalogo.
CREATE TABLE IF NOT EXISTS invprod_um (
  id_inventario INT NOT NULL,
  codigo VARCHAR(50) NOT NULL,
  um VARCHAR(20) NOT NULL,
  id_usuario INT NULL COMMENT "vacio: captura sin credenciales",
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id_inventario, codigo),
  FOREIGN KEY (id_inventario) REFERENCES invprod_inventario(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Materia Prima: referencia y descripcion escritas a mano cuando el producto no las tiene.
CREATE TABLE IF NOT EXISTS invprod_producto_mp (
  id_inventario INT NOT NULL,
  codigo VARCHAR(50) NOT NULL,
  referencia VARCHAR(150) NULL,
  descripcion VARCHAR(200) NULL,
  id_usuario INT NULL COMMENT "vacio: captura sin credenciales",
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id_inventario, codigo),
  FOREIGN KEY (id_inventario) REFERENCES invprod_inventario(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
