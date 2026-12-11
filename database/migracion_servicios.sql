-- ============================================================
-- WO-Fisio-Stetic - Módulo de Servicios (catálogo)
-- Base de datos: mias_store
-- Idempotente.
-- ============================================================

SET NAMES utf8mb4;
-- Ejecutar sobre la base de datos configurada en backend/config/Database.php
-- (ej: wo_fisio_stetic / mias_store)

CREATE TABLE IF NOT EXISTS `servicio_categorias` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `servicios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `idcategoria` int(11) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `duracion_min` int(11) DEFAULT NULL,
  `precio` decimal(12,2) NOT NULL DEFAULT 0.00,
  `precio_desde` tinyint(1) NOT NULL DEFAULT 0,
  `imagen` varchar(150) DEFAULT NULL,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `orden` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_servicios_categoria` (`idcategoria`),
  KEY `idx_servicios_estatus` (`idestatus`),
  CONSTRAINT `fk_servicios_categoria` FOREIGN KEY (`idcategoria`) REFERENCES `servicio_categorias` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Permisos
INSERT IGNORE INTO permissions (code, module, description) VALUES
('servicios.ver',      'servicios', 'Ver el catálogo de servicios'),
('servicios.crear',    'servicios', 'Crear servicios'),
('servicios.editar',   'servicios', 'Editar servicios y su estado'),
('servicios.eliminar', 'servicios', 'Eliminar o desactivar servicios');

-- ADMIN: todos los permisos (la regla por INSERT IGNORE + cross join ya lo cubre en instalaciones nuevas,
-- pero aseguramos para BD existentes)
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p ON p.module = 'servicios'
WHERE r.name = 'ADMIN';

-- OPERADOR: gestion operativa (igual que otros módulos operativos)
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p ON p.module = 'servicios'
WHERE r.name = 'OPERADOR';

-- VENTAS: solo ver
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p ON p.code = 'servicios.ver'
WHERE r.name = 'VENTAS';

-- LECTOR: solo ver
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
JOIN permissions p ON p.code = 'servicios.ver'
WHERE r.name = 'LECTOR';

-- Categorías iniciales (solo si la tabla está vacía)
INSERT INTO servicio_categorias (idestatus, nombre, descripcion)
SELECT 1, 'Fisioterapia', 'Servicios de fisioterapia y rehabilitación'
WHERE NOT EXISTS (SELECT 1 FROM servicio_categorias LIMIT 1);
INSERT INTO servicio_categorias (idestatus, nombre, descripcion)
SELECT 1, 'Estética', 'Servicios de estética y cuidado personal'
WHERE NOT EXISTS (SELECT 1 FROM servicio_categorias WHERE nombre = 'Estética' LIMIT 1);

SELECT 'ok' AS resultado;
