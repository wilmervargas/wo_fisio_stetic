SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `hero_media` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(10) NOT NULL DEFAULT 'image',
  `archivo` varchar(255) NOT NULL,
  `titulo` varchar(150) DEFAULT NULL,
  `orden` int(11) NOT NULL DEFAULT 0,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_hero_media_estado` (`idestatus`,`orden`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT IGNORE INTO permissions (code, module, description) VALUES
('contenido.ver',      'contenido', 'Ver contenido multimedia del sitio'),
('contenido.crear',    'contenido', 'Subir contenido multimedia del sitio'),
('contenido.editar',   'contenido', 'Editar contenido multimedia del sitio'),
('contenido.eliminar', 'contenido', 'Eliminar contenido multimedia del sitio');

INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.module='contenido' WHERE r.name IN ('ADMIN','OPERADOR');
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.code IN ('contenido.ver','contenido.crear','contenido.editar') WHERE r.name='VENTAS';
INSERT IGNORE INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id FROM roles r JOIN permissions p ON p.code='contenido.ver' WHERE r.name='LECTOR';

SELECT 'ok' resultado;
