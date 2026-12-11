USE mias_store;

UPDATE empresa
SET nombre_comercial = 'WO-Fisio-Stetic'
WHERE nombre_comercial IN ('Mia''s Store', 'Mia’s Store', 'Mias Store');

UPDATE empresa
SET razon_social = 'WO-Fisio-Stetic'
WHERE razon_social IN ('Mia''s Store', 'Mia’s Store', 'Mias Store');

UPDATE marcas
SET nombre = 'Variadas WO-Fisio-Stetic'
WHERE nombre IN ('Variadas Mia''s Store', 'Variadas Mia’s Store');

SELECT id, nombre_comercial, razon_social FROM empresa;
SELECT id, nombre FROM marcas WHERE nombre LIKE '%WO-Fisio%' OR nombre LIKE '%Mia%';
