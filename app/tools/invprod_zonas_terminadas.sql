-- Gian Carlos ADSO
-- Inventario Produccion: zonas fijas TERMINADA 1 a 4.
-- Se puede correr varias veces. Solo agrega; no borra zonas ni lecturas.
-- Sirve en MySQL y en MariaDB (no usa ADD COLUMN IF NOT EXISTS).

-- 1. Columna tipo, solo si todavia no existe.
SET @falta_tipo = (
  SELECT COUNT(*) = 0 FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'invprod_zona' AND COLUMN_NAME = 'tipo');

SET @sql_tipo = IF(@falta_tipo,
  'ALTER TABLE invprod_zona ADD COLUMN tipo ENUM(''NORMAL'',''TERMINADA'') NOT NULL DEFAULT ''NORMAL'' COMMENT ''TERMINADA: fija, se digita el SKU'' AFTER nombre',
  'SELECT ''La columna tipo ya existe'' AS aviso');

PREPARE paso_tipo FROM @sql_tipo;
EXECUTE paso_tipo;
DEALLOCATE PREPARE paso_tipo;

-- 2. Cada inventario existente recibe sus cuatro zonas fijas.
INSERT INTO invprod_zona (id_inventario, nombre, tipo)
SELECT i.id, t.nombre, 'TERMINADA'
FROM invprod_inventario i
CROSS JOIN (SELECT 'TERMINADA 1' AS nombre UNION ALL SELECT 'TERMINADA 2'
            UNION ALL SELECT 'TERMINADA 3' UNION ALL SELECT 'TERMINADA 4') t
WHERE NOT EXISTS (
  SELECT 1 FROM invprod_zona z WHERE z.id_inventario = i.id AND z.nombre = t.nombre);

-- 3. Si ya existian zonas llamadas TERMINADA 1 a 4 creadas a mano, quedan como fijas.
UPDATE invprod_zona SET tipo = 'TERMINADA'
WHERE nombre IN ('TERMINADA 1','TERMINADA 2','TERMINADA 3','TERMINADA 4') AND tipo <> 'TERMINADA';
