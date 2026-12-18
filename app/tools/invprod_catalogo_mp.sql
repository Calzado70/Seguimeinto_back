-- Gian Carlos ADSO
-- Catalogo de Materia Prima: referencia, descripcion, talla y UM salen del codigo de barras.
-- Se puede correr varias veces. Sirve en MySQL y en MariaDB. No borra ni cambia registros existentes.

-- 1. Catalogo que se carga desde Excel. Un codigo de barras aparece una sola vez.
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

-- 2. UM corregida en la tabla de registros. Vale para ese codigo en ese inventario; no toca el catalogo.
CREATE TABLE IF NOT EXISTS invprod_um (
  id_inventario INT NOT NULL,
  codigo VARCHAR(50) NOT NULL,
  um VARCHAR(20) NOT NULL,
  id_usuario INT NULL COMMENT "vacio: captura sin credenciales",
  fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id_inventario, codigo),
  FOREIGN KEY (id_inventario) REFERENCES invprod_inventario(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 3. Descripcion del articulo en cada lectura. Las lecturas anteriores quedan vacias.
SET @falta_desc = (
  SELECT COUNT(*) = 0 FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'invprod_lectura' AND COLUMN_NAME = 'descripcion');

SET @sql_desc = IF(@falta_desc,
  'ALTER TABLE invprod_lectura ADD COLUMN descripcion VARCHAR(200) NULL COMMENT ''Solo Materia Prima'' AFTER referencia',
  'SELECT ''La columna descripcion de invprod_lectura ya existe'' AS aviso');

PREPARE paso_desc FROM @sql_desc;
EXECUTE paso_desc;
DEALLOCATE PREPARE paso_desc;

-- 4. Zonas A1 a A4 en los inventarios de Materia Prima abiertos que no las tengan.
INSERT INTO invprod_zona (id_inventario, nombre)
SELECT i.id, n.nombre
FROM invprod_inventario i
JOIN (SELECT 'A1' AS nombre UNION ALL SELECT 'A2' UNION ALL SELECT 'A3' UNION ALL SELECT 'A4') n
LEFT JOIN invprod_zona z ON z.id_inventario = i.id AND z.nombre = n.nombre
WHERE i.tipo = 'MATERIA_PRIMA' AND i.estado = 'ABIERTO' AND z.id IS NULL
ORDER BY i.id, n.nombre;

-- 5. Referencia y descripcion escritas a mano cuando el producto no las tiene. Por inventario; no toca el catalogo.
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
