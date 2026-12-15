-- Gian Carlos ADSO
-- Administrador del Validador: abrir y cerrar inventarios con nota, y reactivar zonas.
-- Se puede correr varias veces. Sirve en MySQL y en MariaDB. No borra ni cambia datos existentes.

-- 1. Nota de cierre del inventario. Se conserva al reabrirlo.
SET @falta_nota = (
  SELECT COUNT(*) = 0 FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'invprod_inventario' AND COLUMN_NAME = 'nota');

SET @sql_nota = IF(@falta_nota,
  'ALTER TABLE invprod_inventario ADD COLUMN nota VARCHAR(500) NULL COMMENT ''Motivo del ultimo cierre'' AFTER estado',
  'SELECT ''La columna nota de invprod_inventario ya existe'' AS aviso');

PREPARE paso_nota FROM @sql_nota;
EXECUTE paso_nota;
DEALLOCATE PREPARE paso_nota;

-- 2. Ronda donde empieza la validacion actual de la zona. Al reactivar una zona
--    se empieza en una ronda nueva: los archivos y resultados anteriores se conservan.
SET @falta_base = (
  SELECT COUNT(*) = 0 FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'invprod_zona' AND COLUMN_NAME = 'ronda_base');

SET @sql_base = IF(@falta_base,
  'ALTER TABLE invprod_zona ADD COLUMN ronda_base INT NOT NULL DEFAULT 0 COMMENT ''Ronda donde empieza la validacion actual'' AFTER ronda',
  'SELECT ''La columna ronda_base de invprod_zona ya existe'' AS aviso');

PREPARE paso_base FROM @sql_base;
EXECUTE paso_base;
DEALLOCATE PREPARE paso_base;

-- 3. Historial de cambios del administrador: quien, cuando y por que.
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
