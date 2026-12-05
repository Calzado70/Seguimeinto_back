-- Gian Carlos ADSO
-- Inventario Produccion: zonas fijas TERMINADA 1 a 4.
-- Se puede correr varias veces. Solo agrega; no borra zonas ni lecturas.
ALTER TABLE invprod_zona
  ADD COLUMN IF NOT EXISTS tipo ENUM('NORMAL','TERMINADA') NOT NULL DEFAULT 'NORMAL'
  COMMENT "TERMINADA: fija, se digita el SKU" AFTER nombre;

-- Cada inventario existente recibe sus cuatro zonas fijas.
INSERT INTO invprod_zona (id_inventario, nombre, tipo)
SELECT i.id, t.nombre, 'TERMINADA'
FROM invprod_inventario i
CROSS JOIN (SELECT 'TERMINADA 1' AS nombre UNION ALL SELECT 'TERMINADA 2'
            UNION ALL SELECT 'TERMINADA 3' UNION ALL SELECT 'TERMINADA 4') t
WHERE NOT EXISTS (
  SELECT 1 FROM invprod_zona z WHERE z.id_inventario = i.id AND z.nombre = t.nombre);
