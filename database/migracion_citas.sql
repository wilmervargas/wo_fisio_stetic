SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `citas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cliente_id` int(11) DEFAULT NULL,
  `servicio_id` int(11) DEFAULT NULL,
  `nombre_cliente` varchar(150) NOT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `duracion_min` int(11) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'pendiente',
  `notas` text DEFAULT NULL,
  `origen` varchar(20) NOT NULL DEFAULT 'web',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_citas_fecha` (`fecha`,`hora`),
  KEY `idx_citas_estado` (`estado`),
  KEY `idx_citas_servicio` (`servicio_id`),
  KEY `idx_citas_cliente` (`cliente_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO permissions (code, module, description) VALUES
('citas.ver',      'citas', 'Ver citas y agenda'),
('citas.crear',    'citas', 'Crear citas'),
('citas.editar',   'citas', 'Editar citas y cambiar estado'),
('citas.eliminar', 'citas', 'Eliminar citas');

INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.module='citas' WHERE r.name='ADMIN';
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.module='citas' WHERE r.name='OPERADOR';
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.code='citas.ver' WHERE r.name='VENTAS';
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.code='citas.ver' WHERE r.name='LECTOR';

SELECT 'ok' AS resultado;
