-- Gian Carlos ADSO
-- Inventario Materia Prima sobre las tablas de Inventario Produccion.
-- Se puede correr varias veces. Sirve en MySQL y en MariaDB. No borra datos.

-- 1. Tipo de inventario: PRODUCCION (lo que ya existe) o MATERIA_PRIMA.
SET @falta_tipo = (
  SELECT COUNT(*) = 0 FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'invprod_inventario' AND COLUMN_NAME = 'tipo');

SET @sql_tipo = IF(@falta_tipo,
  'ALTER TABLE invprod_inventario ADD COLUMN tipo ENUM(''PRODUCCION'',''MATERIA_PRIMA'') NOT NULL DEFAULT ''PRODUCCION'' COMMENT ''MATERIA_PRIMA: unidad en sku, talla libre, 3 decimales'' AFTER nombre',
  'SELECT ''La columna tipo de invprod_inventario ya existe'' AS aviso');

PREPARE paso_tipo FROM @sql_tipo;
EXECUTE paso_tipo;
DEALLOCATE PREPARE paso_tipo;

-- 2. Cantidades con hasta 3 decimales (12,345 KILO). Los valores actuales no cambian.
ALTER TABLE invprod_lectura MODIFY cantidad DECIMAL(12,3) NOT NULL;
