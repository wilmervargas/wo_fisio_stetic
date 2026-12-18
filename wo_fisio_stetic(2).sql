-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-12-2026 a las 13:17:01
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `wo_fisio_stetic`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `almacenes`
--

CREATE TABLE `almacenes` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `almacenes`
--

INSERT INTO `almacenes` (`id`, `codigo`, `nombre`, `direccion`, `telefono`, `idestatus`, `created_at`, `updated_at`) VALUES
(1, 'ALM01', 'Almacen Principal', 'Sede principal', '', 1, '2026-10-29 22:22:09', '2026-11-12 00:01:19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `backup_items_carrito_v1`
--

CREATE TABLE `backup_items_carrito_v1` (
  `id` int(11) NOT NULL DEFAULT 0,
  `carrito_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `variante_id` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `added_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carritos`
--

CREATE TABLE `carritos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrusel_imagenes`
--

CREATE TABLE `carrusel_imagenes` (
  `id` int(11) NOT NULL,
  `tipo` varchar(20) NOT NULL DEFAULT 'image',
  `archivo` varchar(255) NOT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `enlace` varchar(500) DEFAULT NULL,
  `orden` int(11) NOT NULL DEFAULT 0,
  `idestatus` tinyint(4) NOT NULL DEFAULT 1,
  `creado_en` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `carrusel_imagenes`
--

INSERT INTO `carrusel_imagenes` (`id`, `tipo`, `archivo`, `titulo`, `enlace`, `orden`, `idestatus`, `creado_en`) VALUES
(5, 'image', 'carrusel/carrusel_20261214_173024_80c5fe89.jpg', NULL, NULL, 0, 1, '2026-12-14 17:30:24'),
(6, 'image', 'carrusel/carrusel_20261214_173028_9e286f92.jpg', NULL, NULL, 0, 1, '2026-12-14 17:30:28'),
(8, 'image', 'carrusel/carrusel_20261214_173050_55927bb6.jpg', NULL, NULL, 0, 1, '2026-12-14 17:30:50'),
(9, 'image', 'carrusel/carrusel_20261214_173522_508e6164.jpg', NULL, NULL, 0, 1, '2026-12-14 17:35:22'),
(11, 'image', 'carrusel/carrusel_20261214_173656_51bba314.jpg', NULL, NULL, 0, 1, '2026-12-14 17:36:56'),
(15, 'video', 'carrusel/carrusel_20261214_181334_7e725afc.mp4', NULL, NULL, 0, 1, '2026-12-14 18:13:34');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `idestatus` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `idestatus`, `nombre`, `descripcion`) VALUES
(15, 1, 'ROPA-DAMAS', 'Ropa para Damas'),
(16, 1, 'CARTERAS-DAMAS', 'Cartera para Damas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE `citas` (
  `id` int(11) NOT NULL,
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
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `citas`
--

INSERT INTO `citas` (`id`, `cliente_id`, `servicio_id`, `nombre_cliente`, `telefono`, `email`, `fecha`, `hora`, `duracion_min`, `estado`, `notas`, `origen`, `created_at`, `updated_at`) VALUES
(1, NULL, 2, 'wimer vargas', '04244032682', NULL, '2026-12-16', '10:00:00', NULL, 'pendiente', 'para relajarme', 'web', '2026-12-11 16:11:34', '2026-12-11 16:11:34'),
(2, NULL, 1, 'wilmer', 'Wilmer E Vargas', 'wilmere.vargas@gmail.com', '2026-12-17', '14:59:00', NULL, 'pendiente', 'xsx', 'web', '2026-12-11 16:59:18', '2026-12-11 16:59:18'),
(3, NULL, 3, 'Wilmer E Vargas', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-15', '09:00:00', NULL, 'pendiente', 'cita de wilmer', 'web', '2026-12-11 18:47:42', '2026-12-11 18:47:42'),
(4, NULL, 1, 'Wilmer E Vargas', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-10', '08:00:00', NULL, 'pendiente', 'dfwdfed', 'web', '2026-12-11 18:52:18', '2026-12-11 18:52:18'),
(5, NULL, 3, 'Wilmer E Vargas', '45345345', 'wilmere.vargas@gmail.com', '2026-12-15', '10:00:00', NULL, 'pendiente', 'asdasdasd', 'web', '2026-12-11 18:57:05', '2026-12-11 18:57:05'),
(6, NULL, 4, 'dffgdfgdf', 'dfgdf', 'wilmere.vargas@gmail.com', '2026-12-15', '13:00:00', 30, 'pendiente', 'gdfgdf', 'web', '2026-12-11 19:09:06', '2026-12-11 19:09:06'),
(7, NULL, 3, 'safsadf', 'asdas', 'wilmere.vargas@gmail.com', '2026-12-15', '16:00:00', 60, 'pendiente', 'asdasdas', 'web', '2026-12-14 18:27:56', '2026-12-14 18:27:56'),
(8, NULL, 1, 'WILMER VARGAS', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-20', '09:30:00', 60, 'pendiente', '[Solicitada para domingo - requiere confirmación previa] cita para el domingo\n\n--- Historia Clínica ---\nAlergias: Penicilina.\nTratamientos anteriores: Ninguno\nPatologías/condiciones: Hipertension controlada\n--- Consentimiento (digital) ---\nAceptado: Sí\nFirma (nombre): WILMER VARGAS\nTexto: Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).', 'web', '2026-12-15 17:37:04', '2026-12-15 17:37:04'),
(9, NULL, 1, '<zcxzxc', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-20', '10:30:00', 60, 'pendiente', '[Solicitada para domingo - requiere confirmación previa] gfdfgsdfg\n\n--- Historia Clínica ---\nAlergias: dfsdaf\nTratamientos anteriores: sdf\nPatologías/condiciones: sdfsd\n--- Consentimiento (digital) ---\nAceptado: Sí\nFirma (nombre): PERSONAL\nTexto: Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).', 'web', '2026-12-15 17:43:12', '2026-12-15 17:43:12'),
(10, NULL, 1, 'fgsdfg', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-20', '11:30:00', 60, 'pendiente', '[Solicitada para domingo - requiere confirmación previa] gdfg\n\n--- Historia Clínica ---\nAlergias: dfg\nTratamientos anteriores: dfg\nPatologías/condiciones: sdfg\n--- Consentimiento (digital) ---\nAceptado: Sí\nFirma (nombre): wilmer vargas\nTexto: Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).', 'web', '2026-12-15 17:45:23', '2026-12-15 17:45:23'),
(11, NULL, 1, 'WILMER', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-20', '12:30:00', 60, 'pendiente', '[Solicitada para domingo - requiere confirmación previa] SDFSDFSDFSD\n\n--- Historia Clínica ---\nAlergias: SDFSD\nTratamientos anteriores: SDAF\nPatologías/condiciones: SDFSD\n--- Consentimiento (digital) ---\nAceptado: Sí\nFirma (nombre): WILMER VARGAS\nTexto: Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).', 'web', '2026-12-15 17:53:32', '2026-12-15 17:53:32'),
(12, NULL, 3, 'uiyi', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-20', '08:00:00', 60, 'pendiente', '[Solicitada para domingo - requiere confirmación previa] fghfg\n\n--- Historia Clínica ---\nAlergias: fghfg\nTratamientos anteriores: fghfg\nPatologías/condiciones: fgh\n--- Consentimiento (digital) ---\nAceptado: Sí\nFirma (nombre): wilmer\nTexto: Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).', 'web', '2026-12-15 20:01:14', '2026-12-15 20:01:14'),
(13, NULL, 1, 'uiyi', '04244032682', 'wilmere.vargas@gmail.com', '2026-12-20', '13:30:00', 60, 'pendiente', '[Solicitada para domingo - requiere confirmación previa] gh\n\n--- Historia Clínica ---\nAlergias: gh\nTratamientos anteriores: gh\nPatologías/condiciones: gh\n--- Consentimiento (digital) ---\nAceptado: Sí\nFirma (nombre): PERSONAL\nTexto: Declaro información veraz y acepto realizarme los servicios bajo mi propia responsabilidad (asumo riesgos).', 'web', '2026-12-15 20:02:06', '2026-12-15 20:02:06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `codigo` varchar(30) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `rif` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` mediumtext DEFAULT NULL,
  `contacto` varchar(120) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `limite_credito` decimal(18,2) NOT NULL DEFAULT 0.00,
  `tiene_giftcard` tinyint(1) NOT NULL DEFAULT 0,
  `descuento_giftcard` decimal(5,2) NOT NULL DEFAULT 0.00,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `origen` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `pregunta_seguridad` varchar(255) DEFAULT NULL,
  `respuesta_seguridad_hash` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `credito_aprobado` tinyint(1) NOT NULL DEFAULT 0,
  `max_cuotas_credito` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `codigo`, `nombre`, `rif`, `email`, `telefono`, `direccion`, `contacto`, `observaciones`, `limite_credito`, `tiene_giftcard`, `descuento_giftcard`, `idestatus`, `usuario_id`, `origen`, `password_hash`, `pregunta_seguridad`, `respuesta_seguridad_hash`, `created_at`, `credito_aprobado`, `max_cuotas_credito`) VALUES
(41, 'CLI-919566', 'VANESSA DIAZ', NULL, 'vanessadiaz@gmail.com', '04144979139', NULL, NULL, NULL, 0.00, 0, 0.00, 1, 34, 'CLIENTEWEB', NULL, NULL, NULL, '2026-12-15 17:26:32', 0, 1),
(42, 'CLI-060444', 'WILMER VARGAS PACIENTE', NULL, 'wilmere.vargas@yahoo.com', '04244032682', NULL, NULL, NULL, 0.00, 0, 0.00, 1, 36, 'CLIENTEWEB', NULL, NULL, NULL, '2026-12-15 17:39:06', 0, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente_verificaciones`
--

CREATE TABLE `cliente_verificaciones` (
  `id` int(11) NOT NULL,
  `email` varchar(190) NOT NULL,
  `nombre` varchar(190) DEFAULT NULL,
  `codigo_hash` varchar(255) NOT NULL,
  `expira_at` datetime NOT NULL,
  `verificado_at` datetime DEFAULT NULL,
  `intentos` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colores`
--

CREATE TABLE `colores` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `codigo_hex` char(7) DEFAULT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colores`
--

INSERT INTO `colores` (`id`, `nombre`, `codigo_hex`, `idestatus`, `created_at`) VALUES
(1, 'Sin color', NULL, 1, '2026-10-29 22:22:07'),
(2, 'Negro', '#000000', 1, '2026-10-29 22:22:07'),
(3, 'Blanco', '#FFFFFF', 1, '2026-10-29 22:22:07'),
(4, 'Azul', '#1E40AF', 1, '2026-10-29 22:22:07'),
(5, 'Verde', '#16A34A', 1, '2026-10-29 22:22:07'),
(6, 'Gris', '#6B7280', 1, '2026-10-29 22:22:07'),
(7, 'Plateado', '#C0C0C0', 1, '2026-10-29 22:22:07'),
(8, 'Dorado', '#D4AF37', 1, '2026-10-29 22:22:07'),
(9, 'Rosado', '#F472B6', 1, '2026-10-29 22:22:07'),
(10, 'Purpura', '#7E22CE', 1, '2026-10-29 22:22:07'),
(11, 'Morado', '#6B21A8', 1, '2026-10-29 22:22:07'),
(12, 'Celeste', '#38BDF8', 1, '2026-10-29 22:22:07'),
(13, 'Amarillo', '#FACC15', 1, '2026-10-29 22:22:07'),
(14, 'Marron', '#78350F', 1, '2026-10-29 22:22:07'),
(15, 'Beige', '#D6C7A1', 1, '2026-10-29 22:22:07'),
(16, 'Rojo', '#DC2626', 1, '2026-10-29 22:22:07'),
(17, 'Naranja', '#F97316', 1, '2026-10-29 22:22:07'),
(18, 'Transparente', NULL, 1, '2026-10-29 22:22:07'),
(19, 'Titanio', '#8A8D8F', 1, '2026-10-29 22:22:07'),
(20, 'Verde Claro', '#86EFAC', 1, '2026-10-29 22:22:07'),
(21, 'Azul Oscuro', '#1E3A8A', 1, '2026-10-29 22:22:07'),
(22, 'Rosa', '#FB7185', 1, '2026-10-29 22:22:07'),
(23, 'Crema', '#F5F0DC', 1, '2026-10-29 22:22:07'),
(24, 'Vinotinto', '#7F1D1D', 1, '2026-10-29 22:22:07'),
(25, 'Turquesa', '#14B8A6', 1, '2026-10-29 22:22:07');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `combos`
--

CREATE TABLE `combos` (
  `id` int(11) NOT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `sku` varchar(64) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `precio` decimal(12,2) NOT NULL DEFAULT 0.00,
  `imagen` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `combo_detalle`
--

CREATE TABLE `combo_detalle` (
  `id` int(11) NOT NULL,
  `combo_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` decimal(12,3) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compras`
--

CREATE TABLE `compras` (
  `id` int(11) NOT NULL,
  `numero_compra` varchar(30) NOT NULL,
  `proveedor_id` int(11) NOT NULL,
  `factura_numero` varchar(60) DEFAULT NULL,
  `fecha_compra` date NOT NULL,
  `fecha_recepcion` datetime DEFAULT NULL,
  `almacen_id` int(11) DEFAULT NULL,
  `ubicacion_id` int(11) DEFAULT NULL,
  `subtotal` decimal(18,2) NOT NULL DEFAULT 0.00,
  `descuento` decimal(18,2) NOT NULL DEFAULT 0.00,
  `iva_tasa` decimal(5,2) NOT NULL DEFAULT 0.00,
  `iva_monto` decimal(18,2) NOT NULL DEFAULT 0.00,
  `igtf_tasa` decimal(5,2) NOT NULL DEFAULT 0.00,
  `igtf_monto` decimal(18,2) NOT NULL DEFAULT 0.00,
  `total` decimal(18,2) NOT NULL DEFAULT 0.00,
  `estado` enum('borrador','procesada','anulada') NOT NULL DEFAULT 'borrador',
  `observaciones` text DEFAULT NULL,
  `motivo_anulacion` text DEFAULT NULL,
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `procesado_por` int(10) UNSIGNED DEFAULT NULL,
  `procesado_at` datetime DEFAULT NULL,
  `anulado_por` int(10) UNSIGNED DEFAULT NULL,
  `anulado_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra_detalle`
--

CREATE TABLE `compra_detalle` (
  `id` int(11) NOT NULL,
  `compra_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `almacen_id` int(11) DEFAULT NULL,
  `ubicacion_id` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `costo_unitario` decimal(18,2) NOT NULL DEFAULT 0.00,
  `precio` decimal(18,2) DEFAULT NULL,
  `descuento` decimal(18,2) NOT NULL DEFAULT 0.00,
  `importe` decimal(18,2) NOT NULL DEFAULT 0.00,
  `lote` varchar(60) DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `deudas_cobros`
--

CREATE TABLE `deudas_cobros` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `tipo_pago` varchar(20) NOT NULL DEFAULT 'credito',
  `cuota_id` int(11) DEFAULT NULL,
  `numero_cuota` int(11) DEFAULT NULL,
  `monto` decimal(12,2) NOT NULL DEFAULT 0.00,
  `monto_pagado` decimal(18,2) NOT NULL DEFAULT 0.00,
  `fecha_vencimiento` date DEFAULT NULL,
  `fecha_pago` date DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'pendiente',
  `forma_pago` varchar(50) DEFAULT NULL,
  `banco` varchar(100) DEFAULT NULL,
  `cedula` varchar(30) DEFAULT NULL,
  `titular` varchar(150) DEFAULT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `referencia` varchar(100) DEFAULT NULL,
  `notas` text DEFAULT NULL,
  `comprobante` varchar(255) DEFAULT NULL,
  `moneda` varchar(10) NOT NULL DEFAULT 'USD',
  `tasa_cambio` decimal(18,6) NOT NULL DEFAULT 1.000000,
  `registrado_por` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `dolar`
--

CREATE TABLE `dolar` (
  `id` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `monto` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `dolar`
--

INSERT INTO `dolar` (`id`, `fecha`, `monto`) VALUES
(1, '2025-11-26', 243.57),
(2, '2023-03-19', 607.39),
(3, '2026-07-02', 639.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id` int(11) NOT NULL DEFAULT 1,
  `razon_social` varchar(200) NOT NULL DEFAULT '',
  `nombre_comercial` varchar(200) NOT NULL DEFAULT '',
  `rif` varchar(30) NOT NULL DEFAULT '',
  `representante` varchar(150) NOT NULL DEFAULT '',
  `direccion` text DEFAULT NULL,
  `telefono` varchar(30) NOT NULL DEFAULT '',
  `telefonos` text DEFAULT NULL,
  `email` varchar(190) NOT NULL DEFAULT '',
  `eslogan` varchar(200) NOT NULL DEFAULT '',
  `logo` varchar(255) NOT NULL DEFAULT '',
  `moneda_base` varchar(3) NOT NULL DEFAULT 'USD',
  `tasa_cobro` varchar(10) NOT NULL DEFAULT 'EUR',
  `banco_nombre` varchar(120) DEFAULT NULL,
  `banco_tipo_cuenta` varchar(30) DEFAULT NULL,
  `banco_numero_cuenta` varchar(60) DEFAULT NULL,
  `banco_titular` varchar(160) DEFAULT NULL,
  `banco_rif` varchar(40) DEFAULT NULL,
  `pago_movil_banco` varchar(120) DEFAULT NULL,
  `pago_movil_telefono` varchar(30) DEFAULT NULL,
  `pago_movil_cedula` varchar(40) DEFAULT NULL,
  `zelle` varchar(160) DEFAULT NULL,
  `paypal` varchar(160) DEFAULT NULL,
  `binance` varchar(160) DEFAULT NULL,
  `iva_rate` decimal(5,2) NOT NULL DEFAULT 16.00,
  `igtf_rate` decimal(5,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id`, `razon_social`, `nombre_comercial`, `rif`, `representante`, `direccion`, `telefono`, `telefonos`, `email`, `eslogan`, `logo`, `moneda_base`, `tasa_cobro`, `banco_nombre`, `banco_tipo_cuenta`, `banco_numero_cuenta`, `banco_titular`, `banco_rif`, `pago_movil_banco`, `pago_movil_telefono`, `pago_movil_cedula`, `zelle`, `paypal`, `binance`, `iva_rate`, `igtf_rate`, `created_at`, `updated_at`) VALUES
(1, 'WO-Fisioterapía y Estética', 'Fisioterapia y Estética', 'V-07144090-3', 'WILLIANA OBSPO', 'URB. APAMATES II, TINAQUILLO', '584144979139', '[\"584144979139\",\"584244032682\"]', 'willianaobispodiaz@gmail.com', 'TU SITIO DE SPA', 'empresa_logo_75f35413c7fe.jpg', 'USD', 'EUR', 'Banco de Venezuela (BDV)', 'Ahorro', '0102-0000-00-000000000000', 'WILLIANA OBISPO', '--', 'Banco de Venezuela (BDV)', '584244032682', '--', 'willianaobispodiaz@gmail.com', 'willianaobispodiaz@gmail.com', 'willianaobispodiaz@gmail.com', 16.00, 0.00, '2026-11-27 12:45:19', '2026-12-15 17:34:26');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa_documentos`
--

CREATE TABLE `empresa_documentos` (
  `id` int(11) NOT NULL,
  `tipo` enum('registro_mercantil','rif') NOT NULL DEFAULT 'registro_mercantil',
  `registro_id` int(11) DEFAULT NULL,
  `nombre_original` varchar(255) NOT NULL DEFAULT '',
  `archivo` varchar(255) NOT NULL DEFAULT '',
  `mime` varchar(120) NOT NULL DEFAULT '',
  `tamano` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa_registros_mercantiles`
--

CREATE TABLE `empresa_registros_mercantiles` (
  `id` int(11) NOT NULL,
  `registro_mercantil` varchar(255) NOT NULL DEFAULT '',
  `fecha_auto` date DEFAULT NULL,
  `numero` varchar(100) NOT NULL DEFAULT '',
  `tomo` varchar(100) NOT NULL DEFAULT '',
  `protocolo` varchar(100) NOT NULL DEFAULT '',
  `concepto` varchar(255) NOT NULL DEFAULT '',
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estatus`
--

CREATE TABLE `estatus` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estatus`
--

INSERT INTO `estatus` (`id`, `nombre`) VALUES
(1, 'Activo'),
(2, 'Inactivo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `hero_media`
--

CREATE TABLE `hero_media` (
  `id` int(11) NOT NULL,
  `tipo` varchar(10) NOT NULL DEFAULT 'image',
  `archivo` varchar(255) NOT NULL,
  `titulo` varchar(150) DEFAULT NULL,
  `orden` int(11) NOT NULL DEFAULT 0,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `hero_media`
--

INSERT INTO `hero_media` (`id`, `tipo`, `archivo`, `titulo`, `orden`, `idestatus`, `created_at`, `updated_at`) VALUES
(4, 'image', 'hero/hero_20261214_154124_d3354bbd.jpg', NULL, 0, 1, '2026-12-14 15:41:24', '2026-12-14 15:41:24'),
(5, 'image', 'hero/hero_20261214_173147_4f478d95.jpg', NULL, 0, 1, '2026-12-14 17:31:47', '2026-12-14 17:31:47'),
(6, 'image', 'hero/hero_20261214_173152_918fb065.jpg', NULL, 0, 1, '2026-12-14 17:31:52', '2026-12-14 17:31:52'),
(7, 'image', 'hero/hero_20261214_173156_728af40e.jpg', NULL, 0, 1, '2026-12-14 17:31:56', '2026-12-14 17:31:56'),
(8, 'image', 'hero/hero_20261214_173709_2686b503.jpg', NULL, 0, 1, '2026-12-14 17:37:09', '2026-12-14 17:37:09'),
(10, 'image', 'hero/hero_20261214_173733_6fdb9a71.jpg', NULL, 0, 1, '2026-12-14 17:37:33', '2026-12-14 17:37:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario`
--

CREATE TABLE `inventario` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `ubicacion_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 0,
  `lote` varchar(50) DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario`
--

INSERT INTO `inventario` (`id`, `producto_id`, `ubicacion_id`, `cantidad`, `lote`, `fecha_vencimiento`, `updated_at`) VALUES
(619, 757, 1, 21, NULL, NULL, '2026-12-15 19:46:59');

--
-- Disparadores `inventario`
--
DELIMITER $$
CREATE TRIGGER `trg_inventario_ad` AFTER DELETE ON `inventario` FOR EACH ROW BEGIN
  UPDATE productos
  SET stock = (SELECT COALESCE(SUM(cantidad), 0) FROM inventario WHERE producto_id = OLD.producto_id)
  WHERE id = OLD.producto_id;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_inventario_ai` AFTER INSERT ON `inventario` FOR EACH ROW BEGIN
  UPDATE productos
  SET stock = (SELECT COALESCE(SUM(cantidad), 0) FROM inventario WHERE producto_id = NEW.producto_id)
  WHERE id = NEW.producto_id;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_inventario_au` AFTER UPDATE ON `inventario` FOR EACH ROW BEGIN
  UPDATE productos
  SET stock = (SELECT COALESCE(SUM(cantidad), 0) FROM inventario WHERE producto_id = OLD.producto_id)
  WHERE id = OLD.producto_id;

  IF NEW.producto_id <> OLD.producto_id THEN
    UPDATE productos
    SET stock = (SELECT COALESCE(SUM(cantidad), 0) FROM inventario WHERE producto_id = NEW.producto_id)
    WHERE id = NEW.producto_id;
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `items_carrito`
--

CREATE TABLE `items_carrito` (
  `id` int(11) NOT NULL,
  `carrito_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `added_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `items_pedido`
--

CREATE TABLE `items_pedido` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcas`
--

CREATE TABLE `marcas` (
  `id` int(11) NOT NULL,
  `idestatus` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marcas`
--

INSERT INTO `marcas` (`id`, `idestatus`, `nombre`) VALUES
(1, 1, 'Variadas'),
(66, 1, 'Nike'),
(68, 1, 'Coach'),
(69, 1, 'Lacoste'),
(70, 1, 'Adidas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modelos`
--

CREATE TABLE `modelos` (
  `id` int(11) NOT NULL,
  `idmarca` int(11) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `modelos`
--

INSERT INTO `modelos` (`id`, `idmarca`, `nombre`, `idestatus`, `created_at`) VALUES
(8, 68, 'CLASICO', 1, '2026-12-08 16:52:45');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientos_inventario`
--

CREATE TABLE `movimientos_inventario` (
  `id` bigint(20) NOT NULL,
  `tipo` enum('entrada','salida','ajuste','transferencia','devolucion','venta','compra','migracion') NOT NULL,
  `producto_id` int(11) NOT NULL,
  `almacen_origen_id` int(11) DEFAULT NULL,
  `almacen_destino_id` int(11) DEFAULT NULL,
  `ubicacion_origen_id` int(11) DEFAULT NULL,
  `ubicacion_destino_id` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `costo_unitario` decimal(12,2) DEFAULT NULL,
  `referencia` varchar(100) DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `concepto` varchar(50) DEFAULT NULL,
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `origen_tipo` varchar(30) DEFAULT NULL,
  `origen_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `movimientos_inventario`
--

INSERT INTO `movimientos_inventario` (`id`, `tipo`, `producto_id`, `almacen_origen_id`, `almacen_destino_id`, `ubicacion_origen_id`, `ubicacion_destino_id`, `cantidad`, `costo_unitario`, `referencia`, `motivo`, `concepto`, `usuario_id`, `created_at`, `origen_tipo`, `origen_id`) VALUES
(848, 'entrada', 757, NULL, 1, NULL, 1, 1, 25.00, 'Stock inicial', 'Registro de producto', NULL, NULL, '2026-12-11 15:11:50', NULL, NULL),
(849, 'entrada', 757, NULL, 1, NULL, 1, 20, NULL, 'Ajuste manual', 'wsedqweqwe', 'compra', NULL, '2026-12-15 19:46:59', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones_cliente`
--

CREATE TABLE `notificaciones_cliente` (
  `id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `cliente_id` int(10) UNSIGNED NOT NULL,
  `pedido_id` int(10) UNSIGNED DEFAULT NULL,
  `tipo` varchar(40) NOT NULL DEFAULT 'pago',
  `titulo` varchar(160) NOT NULL DEFAULT '',
  `mensaje` text NOT NULL,
  `leida` tinyint(1) NOT NULL DEFAULT 0,
  `leida_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones_panel`
--

CREATE TABLE `notificaciones_panel` (
  `id` int(10) UNSIGNED NOT NULL,
  `tipo` varchar(40) NOT NULL DEFAULT 'info',
  `titulo` varchar(160) NOT NULL DEFAULT '',
  `mensaje` text NOT NULL,
  `data_json` text DEFAULT NULL,
  `pedido_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notificaciones_panel`
--

INSERT INTO `notificaciones_panel` (`id`, `tipo`, `titulo`, `mensaje`, `data_json`, `pedido_id`, `created_at`) VALUES
(77, 'cliente_nuevo', 'Nuevo cliente registrado', 'Nombre: VANESSA DIAZ | Correo: vanessadiaz@gmail.com | Teléfono: 04144979139 | Acceso a crédito: pendiente (solo contado).', '{\"cliente_id\":41,\"nombre\":\"VANESSA DIAZ\",\"email\":\"vanessadiaz@gmail.com\",\"telefono\":\"04144979139\",\"origen\":\"web\",\"credito_aprobado\":0}', NULL, '2026-12-15 17:26:32'),
(78, 'cliente_nuevo', 'Nuevo cliente registrado', 'Nombre: WILMER VARGAS PACIENTE | Correo: wilmere.vargas@yahoo.com | Teléfono: 04244032682 | Acceso a crédito: pendiente (solo contado).', '{\"cliente_id\":42,\"nombre\":\"WILMER VARGAS PACIENTE\",\"email\":\"wilmere.vargas@yahoo.com\",\"telefono\":\"04244032682\",\"origen\":\"web\",\"credito_aprobado\":0}', NULL, '2026-12-15 17:39:06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones_panel_lecturas`
--

CREATE TABLE `notificaciones_panel_lecturas` (
  `notificacion_id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `leida_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `numero_pedido` varchar(30) DEFAULT NULL,
  `cliente_id` int(11) NOT NULL,
  `factura_numero` varchar(60) DEFAULT NULL,
  `fecha_factura` date DEFAULT NULL,
  `fecha_pedido` timestamp NULL DEFAULT current_timestamp(),
  `almacen_id` int(11) DEFAULT NULL,
  `ubicacion_id` int(11) DEFAULT NULL,
  `subtotal` decimal(18,2) NOT NULL DEFAULT 0.00,
  `descuento` decimal(18,2) NOT NULL DEFAULT 0.00,
  `descuento_giftcard` decimal(5,2) NOT NULL DEFAULT 0.00,
  `iva_tasa` decimal(8,2) NOT NULL DEFAULT 0.00,
  `iva_monto` decimal(18,2) NOT NULL DEFAULT 0.00,
  `igtf_tasa` decimal(8,2) NOT NULL DEFAULT 0.00,
  `igtf_monto` decimal(18,2) NOT NULL DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL,
  `observaciones` text DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `procesado_por` int(11) DEFAULT NULL,
  `procesado_at` datetime DEFAULT NULL,
  `entregado_at` datetime DEFAULT NULL,
  `entregado_por` int(11) DEFAULT NULL,
  `fecha_despacho` datetime DEFAULT NULL,
  `es_delivery` tinyint(1) NOT NULL DEFAULT 0,
  `tipo_entrega` varchar(30) NOT NULL DEFAULT 'Local',
  `motivo_anulacion` text DEFAULT NULL,
  `anulado_por` int(11) DEFAULT NULL,
  `anulado_at` datetime DEFAULT NULL,
  `estado` enum('borrador','procesada','anulada') NOT NULL DEFAULT 'borrador',
  `moneda` varchar(10) NOT NULL DEFAULT 'USD',
  `tasa_cambio` decimal(18,6) NOT NULL DEFAULT 1.000000,
  `modo_tasa` varchar(20) NOT NULL DEFAULT 'ajuste',
  `tipo_pago` enum('contado','credito') NOT NULL DEFAULT 'contado',
  `num_cuotas` int(11) DEFAULT NULL,
  `periodo_dias` int(11) DEFAULT NULL,
  `direccion_envio` mediumtext DEFAULT NULL,
  `tasa_dolar_usada` decimal(10,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos_pagos_legado`
--

CREATE TABLE `pedidos_pagos_legado` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `forma_pago` varchar(50) DEFAULT NULL,
  `pago_estado` varchar(20) DEFAULT NULL,
  `pago_detalle` text DEFAULT NULL,
  `metodo_pago` varchar(50) DEFAULT NULL,
  `numero_referencia` varchar(100) DEFAULT NULL,
  `respaldado_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_cuotas_legado`
--

CREATE TABLE `pedido_cuotas_legado` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `numero_cuota` int(11) NOT NULL,
  `fecha_vencimiento` date NOT NULL,
  `monto` decimal(18,2) NOT NULL DEFAULT 0.00,
  `estado` enum('pendiente','pagado') NOT NULL DEFAULT 'pendiente',
  `forma_pago` varchar(50) DEFAULT NULL,
  `referencia` varchar(120) DEFAULT NULL,
  `fecha_pago` date DEFAULT NULL,
  `notas` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_detalle`
--

CREATE TABLE `pedido_detalle` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) DEFAULT NULL,
  `tipo_linea` varchar(12) NOT NULL DEFAULT 'producto',
  `combo_id` int(11) DEFAULT NULL,
  `almacen_id` int(11) DEFAULT NULL,
  `ubicacion_id` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL,
  `costo_unitario` decimal(18,2) NOT NULL DEFAULT 0.00,
  `precio` decimal(18,2) DEFAULT NULL,
  `descuento` decimal(18,2) NOT NULL DEFAULT 0.00,
  `importe` decimal(18,2) NOT NULL DEFAULT 0.00,
  `lote` varchar(60) DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permissions`
--

CREATE TABLE `permissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(80) NOT NULL,
  `module` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `permissions`
--

INSERT INTO `permissions` (`id`, `code`, `module`, `description`) VALUES
(1, 'productos.ver', 'productos', 'Ver el catalogo de productos y variantes'),
(2, 'productos.crear', 'productos', 'Crear productos y variantes'),
(3, 'productos.editar', 'productos', 'Editar productos, precios y estado'),
(4, 'productos.eliminar', 'productos', 'Eliminar o desactivar productos'),
(5, 'inventario.ver', 'inventario', 'Ver existencias por almacen y ubicacion'),
(6, 'inventario.editar', 'inventario', 'Ajustar existencias de inventario'),
(7, 'movimientos.ver', 'movimientos', 'Ver el historial de movimientos'),
(8, 'movimientos.crear', 'movimientos', 'Registrar entradas, salidas, traslados y ajustes'),
(9, 'almacenes.ver', 'almacenes', 'Ver almacenes'),
(10, 'almacenes.crear', 'almacenes', 'Crear almacenes'),
(11, 'almacenes.editar', 'almacenes', 'Editar almacenes'),
(12, 'almacenes.eliminar', 'almacenes', 'Eliminar o desactivar almacenes'),
(13, 'ubicaciones.ver', 'ubicaciones', 'Ver ubicaciones fisicas'),
(14, 'ubicaciones.crear', 'ubicaciones', 'Crear ubicaciones'),
(15, 'ubicaciones.editar', 'ubicaciones', 'Editar ubicaciones'),
(16, 'ubicaciones.eliminar', 'ubicaciones', 'Eliminar o desactivar ubicaciones'),
(17, 'categorias.ver', 'categorias', 'Ver categorias'),
(18, 'categorias.crear', 'categorias', 'Crear categorias'),
(19, 'categorias.editar', 'categorias', 'Editar categorias'),
(20, 'categorias.eliminar', 'categorias', 'Eliminar o desactivar categorias'),
(21, 'marcas.ver', 'marcas', 'Ver marcas'),
(22, 'marcas.crear', 'marcas', 'Crear marcas'),
(23, 'marcas.editar', 'marcas', 'Editar marcas'),
(24, 'marcas.eliminar', 'marcas', 'Eliminar o desactivar marcas'),
(25, 'catalogos.ver', 'catalogos', 'Ver modelos, colores y tallas'),
(26, 'catalogos.crear', 'catalogos', 'Crear modelos, colores y tallas'),
(27, 'catalogos.editar', 'catalogos', 'Editar modelos, colores y tallas'),
(28, 'catalogos.eliminar', 'catalogos', 'Eliminar modelos, colores y tallas'),
(29, 'reportes.ver', 'reportes', 'Ver reportes e indicadores'),
(30, 'whatsapp.ver', 'whatsapp', 'Ver el estado de la conexion de WhatsApp'),
(31, 'whatsapp.crear', 'whatsapp', 'Enviar mensajes por WhatsApp'),
(32, 'whatsapp.editar', 'whatsapp', 'Conectar, reiniciar o cerrar sesion de WhatsApp'),
(33, 'usuarios.ver', 'usuarios', 'Ver usuarios y cuentas'),
(34, 'usuarios.crear', 'usuarios', 'Crear usuarios'),
(35, 'usuarios.editar', 'usuarios', 'Editar usuarios y asignar roles'),
(36, 'usuarios.eliminar', 'usuarios', 'Eliminar usuarios'),
(37, 'roles.ver', 'roles', 'Ver roles y sus permisos'),
(38, 'roles.crear', 'roles', 'Crear roles'),
(39, 'roles.editar', 'roles', 'Editar nombre y descripcion de roles'),
(40, 'roles.eliminar', 'roles', 'Eliminar roles sin usuarios asignados'),
(41, 'roles.gestionar', 'roles', 'Gestionar la matriz de permisos de los roles'),
(42, 'seguridad.ver', 'seguridad', 'Ver el centro de claves y seguridad'),
(43, 'seguridad.claves', 'seguridad', 'Restablecer claves de otros usuarios'),
(44, 'unidades.ver', 'unidades', 'Ver unidades de medida'),
(45, 'unidades.crear', 'unidades', 'Crear unidades de medida'),
(46, 'unidades.editar', 'unidades', 'Editar unidades de medida'),
(47, 'unidades.eliminar', 'unidades', 'Eliminar o desactivar unidades de medida'),
(48, 'combos.ver', 'combos', 'Ver combos y su disponibilidad'),
(49, 'combos.crear', 'combos', 'Crear combos'),
(50, 'combos.editar', 'combos', 'Editar combos y sus componentes'),
(51, 'combos.eliminar', 'combos', 'Eliminar o desactivar combos'),
(52, 'empresa.ver', 'empresa', 'Ver la configuracion de la empresa'),
(53, 'empresa.editar', 'empresa', 'Editar la configuracion de la empresa'),
(76, 'proveedores.ver', 'proveedores', 'Ver proveedores'),
(77, 'proveedores.crear', 'proveedores', 'Crear proveedores'),
(78, 'proveedores.editar', 'proveedores', 'Editar proveedores'),
(79, 'proveedores.eliminar', 'proveedores', 'Eliminar o desactivar proveedores'),
(80, 'compras.ver', 'compras', 'Ver compras'),
(81, 'compras.crear', 'compras', 'Crear compras en borrador'),
(82, 'compras.editar', 'compras', 'Editar compras en borrador'),
(83, 'compras.eliminar', 'compras', 'Eliminar compras en borrador'),
(84, 'compras.procesar', 'compras', 'Procesar compras y afectar inventario'),
(85, 'compras.revertir', 'compras', 'Revertir compras en borrador o procesadas'),
(79004, 'clientes.ver', 'clientes', 'Ver clientes'),
(79005, 'clientes.crear', 'clientes', 'Crear clientes'),
(79006, 'clientes.editar', 'clientes', 'Editar clientes'),
(79007, 'clientes.eliminar', 'clientes', 'Eliminar o desactivar clientes'),
(79008, 'pedidos.ver', 'pedidos', 'Ver pedidos'),
(79009, 'pedidos.crear', 'pedidos', 'Crear pedidos en borrador'),
(79010, 'pedidos.editar', 'pedidos', 'Editar pedidos en borrador'),
(79011, 'pedidos.eliminar', 'pedidos', 'Eliminar pedidos en borrador'),
(79012, 'pedidos.procesar', 'pedidos', 'Procesar pedidos y afectar inventario'),
(79013, 'pedidos.revertir', 'pedidos', 'Revertir pedidos en borrador o procesadas'),
(191198, 'servicios.ver', 'servicios', 'Ver el cat?logo de servicios'),
(191199, 'servicios.crear', 'servicios', 'Crear servicios'),
(191200, 'servicios.editar', 'servicios', 'Editar servicios y su estado'),
(191201, 'servicios.eliminar', 'servicios', 'Eliminar o desactivar servicios'),
(191202, 'citas.ver', 'citas', 'Ver citas y agenda'),
(191203, 'citas.crear', 'citas', 'Crear citas'),
(191204, 'citas.editar', 'citas', 'Editar citas y cambiar estado'),
(191205, 'citas.eliminar', 'citas', 'Eliminar citas'),
(191206, 'contenido.ver', 'contenido', 'Ver contenido multimedia del sitio'),
(191207, 'contenido.crear', 'contenido', 'Subir contenido multimedia del sitio'),
(191208, 'contenido.editar', 'contenido', 'Editar contenido multimedia del sitio'),
(191209, 'contenido.eliminar', 'contenido', 'Eliminar contenido multimedia del sitio');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `producto_base_id` int(11) DEFAULT NULL,
  `es_base` tinyint(1) NOT NULL DEFAULT 0,
  `idestatus` int(11) NOT NULL,
  `idcategoria` int(11) DEFAULT NULL,
  `idsubcategoria` int(11) NOT NULL,
  `idmarca` int(11) NOT NULL,
  `idmodelo` int(11) NOT NULL DEFAULT 1,
  `idcolor` int(11) NOT NULL DEFAULT 1,
  `idtalla` int(11) NOT NULL DEFAULT 1,
  `idunidad` int(11) NOT NULL DEFAULT 1,
  `nombre` varchar(100) NOT NULL,
  `descripcion` mediumtext DEFAULT NULL,
  `sku_base` varchar(64) NOT NULL,
  `codigo_producto` varchar(64) DEFAULT NULL,
  `codigo_detalle` varchar(64) DEFAULT NULL,
  `codigo_barras` varchar(64) DEFAULT NULL,
  `tipo` varchar(9) DEFAULT NULL,
  `estrellas` varchar(100) NOT NULL,
  `costo` decimal(12,2) NOT NULL DEFAULT 0.00,
  `precio` decimal(12,2) NOT NULL,
  `preciofull` decimal(12,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `stock_inicial` int(11) NOT NULL DEFAULT 0,
  `stock_minimo` int(11) NOT NULL DEFAULT 0,
  `stock_maximo` int(11) DEFAULT NULL,
  `unidad_medida` varchar(20) NOT NULL DEFAULT 'UND',
  `imagen` varchar(150) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `producto_base_id`, `es_base`, `idestatus`, `idcategoria`, `idsubcategoria`, `idmarca`, `idmodelo`, `idcolor`, `idtalla`, `idunidad`, `nombre`, `descripcion`, `sku_base`, `codigo_producto`, `codigo_detalle`, `codigo_barras`, `tipo`, `estrellas`, `costo`, `precio`, `preciofull`, `stock`, `stock_inicial`, `stock_minimo`, `stock_maximo`, `unidad_medida`, `imagen`, `created_at`, `updated_at`) VALUES
(648, NULL, 1, 1, 16, 44, 69, 8, 1, 1, 1, 'CARTERAS', 'CARTERAS', 'P-00648', 'P-00648', NULL, NULL, NULL, '5', 20.00, 30.00, 25.00, 0, 0, 1, 100, 'UND', 'prod_648_a7c5d518.jpg', '2026-12-11 15:11:50', '2026-12-11 15:11:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto_almacen`
--

CREATE TABLE `producto_almacen` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `almacen_id` int(11) NOT NULL,
  `sku_almacen` varchar(80) NOT NULL,
  `ubicacion_preferida_id` int(11) DEFAULT NULL,
  `stock_minimo` int(11) NOT NULL DEFAULT 0,
  `stock_maximo` int(11) DEFAULT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto_almacen`
--

INSERT INTO `producto_almacen` (`id`, `producto_id`, `almacen_id`, `sku_almacen`, `ubicacion_preferida_id`, `stock_minimo`, `stock_maximo`, `idestatus`, `created_at`, `updated_at`) VALUES
(832, 757, 1, 'ALM01-', 1, 0, NULL, 1, '2026-12-11 15:11:50', '2026-12-11 15:11:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto_detalles`
--

CREATE TABLE `producto_detalles` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `sku` varchar(64) DEFAULT NULL,
  `codigo_detalle` varchar(64) DEFAULT NULL,
  `codigo_barras` varchar(64) DEFAULT NULL,
  `idcolor` int(11) DEFAULT 1,
  `idtalla` int(11) DEFAULT 1,
  `costo` decimal(12,2) NOT NULL DEFAULT 0.00,
  `precio` decimal(12,2) NOT NULL DEFAULT 0.00,
  `preciofull` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stock` int(11) NOT NULL DEFAULT 0,
  `stock_inicial` int(11) NOT NULL DEFAULT 0,
  `stock_minimo` int(11) NOT NULL DEFAULT 0,
  `stock_maximo` int(11) DEFAULT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `legacy_producto_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto_detalles`
--

INSERT INTO `producto_detalles` (`id`, `producto_id`, `sku`, `codigo_detalle`, `codigo_barras`, `idcolor`, `idtalla`, `costo`, `precio`, `preciofull`, `stock`, `stock_inicial`, `stock_minimo`, `stock_maximo`, `idestatus`, `legacy_producto_id`, `created_at`, `updated_at`) VALUES
(757, 648, 'TMP-BA56C750-1', 'P-00648-D757', NULL, 16, 1, 25.00, 35.00, 40.00, 21, 1, 1, 100, 1, NULL, '2026-12-11 15:11:50', '2026-12-15 19:46:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto_imagenes`
--

CREATE TABLE `producto_imagenes` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `imagen` varchar(150) NOT NULL,
  `orden` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto_imagenes`
--

INSERT INTO `producto_imagenes` (`id`, `producto_id`, `imagen`, `orden`, `created_at`) VALUES
(33, 648, 'prod_648_a7c5d518.jpg', 0, '2026-12-11 15:11:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto_resenas`
--

CREATE TABLE `producto_resenas` (
  `id` int(10) UNSIGNED NOT NULL,
  `producto_id` int(10) UNSIGNED NOT NULL,
  `cliente_id` int(10) UNSIGNED DEFAULT NULL,
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `nombre_autor` varchar(120) NOT NULL DEFAULT '',
  `calificacion` tinyint(3) UNSIGNED DEFAULT NULL,
  `tipo` varchar(20) NOT NULL DEFAULT 'resena',
  `comentario` text NOT NULL,
  `respuesta` text DEFAULT NULL,
  `respuesta_nombre` varchar(120) DEFAULT NULL,
  `respuesta_at` datetime DEFAULT NULL,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL,
  `codigo` varchar(30) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `rif` varchar(30) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `contacto` varchar(120) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(60) NOT NULL,
  `description` varchar(255) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'ADMIN', 'Acceso total al panel administrativo, usuarios y seguridad.', '2026-11-23 10:42:59'),
(2, 'OPERADOR', 'Gestion operativa completa: catalogo, almacenes, inventario y movimientos.', '2026-11-23 10:42:59'),
(3, 'VENTAS', 'Lectura operativa para consulta de catalogo, inventario y reportes.', '2026-11-23 10:42:59'),
(4, 'LECTOR', 'Consulta general del sistema sin acceso al centro de claves.', '2026-11-23 10:42:59'),
(7, 'CLIENTEWEB', 'Cliente registrado desde la tienda web. No accede al panel administrativo.', '2026-12-07 14:28:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_id` int(10) UNSIGNED NOT NULL,
  `permission_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `role_permissions`
--

INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(1, 23),
(1, 24),
(1, 25),
(1, 26),
(1, 27),
(1, 28),
(1, 29),
(1, 30),
(1, 31),
(1, 32),
(1, 33),
(1, 34),
(1, 35),
(1, 36),
(1, 37),
(1, 38),
(1, 39),
(1, 40),
(1, 41),
(1, 42),
(1, 43),
(1, 44),
(1, 45),
(1, 46),
(1, 47),
(1, 48),
(1, 49),
(1, 50),
(1, 51),
(1, 52),
(1, 53),
(1, 76),
(1, 77),
(1, 78),
(1, 79),
(1, 80),
(1, 81),
(1, 82),
(1, 83),
(1, 84),
(1, 85),
(1, 79004),
(1, 79005),
(1, 79006),
(1, 79007),
(1, 79008),
(1, 79009),
(1, 79010),
(1, 79011),
(1, 79012),
(1, 79013),
(1, 191198),
(1, 191199),
(1, 191200),
(1, 191201),
(1, 191202),
(1, 191203),
(1, 191204),
(1, 191205),
(1, 191206),
(1, 191207),
(1, 191208),
(1, 191209),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(2, 15),
(2, 16),
(2, 17),
(2, 18),
(2, 19),
(2, 20),
(2, 21),
(2, 22),
(2, 23),
(2, 24),
(2, 25),
(2, 26),
(2, 27),
(2, 28),
(2, 29),
(2, 30),
(2, 31),
(2, 32),
(2, 44),
(2, 45),
(2, 46),
(2, 47),
(2, 76),
(2, 77),
(2, 78),
(2, 80),
(2, 81),
(2, 82),
(2, 84),
(2, 85),
(2, 79004),
(2, 79005),
(2, 79006),
(2, 79008),
(2, 79009),
(2, 79010),
(2, 79012),
(2, 79013),
(2, 191198),
(2, 191199),
(2, 191200),
(2, 191201),
(2, 191202),
(2, 191203),
(2, 191204),
(2, 191205),
(2, 191206),
(2, 191207),
(2, 191208),
(2, 191209),
(3, 1),
(3, 5),
(3, 7),
(3, 9),
(3, 13),
(3, 17),
(3, 21),
(3, 25),
(3, 29),
(3, 30),
(3, 44),
(3, 76),
(3, 80),
(3, 79004),
(3, 79008),
(3, 191198),
(3, 191202),
(3, 191206),
(3, 191207),
(3, 191208),
(4, 1),
(4, 5),
(4, 7),
(4, 9),
(4, 13),
(4, 17),
(4, 21),
(4, 25),
(4, 29),
(4, 30),
(4, 33),
(4, 37),
(4, 44),
(4, 76),
(4, 80),
(4, 79004),
(4, 79008),
(4, 191198),
(4, 191202),
(4, 191206);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id` int(11) NOT NULL,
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
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id`, `idcategoria`, `nombre`, `descripcion`, `duracion_min`, `precio`, `precio_desde`, `imagen`, `idestatus`, `orden`, `created_at`, `updated_at`) VALUES
(1, 1, 'Fisioterapia', 'La fisioterapia es una disciplina de las ciencias de la salud centrada en el diagnóstico funcional, la prevención, el tratamiento y la rehabilitación de alteraciones del movimiento, la función neuromuscular, musculoesquelética, cardiorrespiratoria e integumentaria. Utiliza el movimiento terapéutico, la terapia manual y los agentes físicos como herramientas primarias respaldadas por la biomecánica, la neurofisiología y la biología tisular.\n\n1. Fundamentos Biomecánicos y Neurofisiológicos\nLa intervención fisioterapéutica actúa sobre la relación dinámica entre las estructuras anatómicas, las fuerzas mecánicas y el control motor del sistema nervioso central y periférico:\n\nBiomecánica y Mecanotransducción: Las cargas mecánicas controladas (tracción, compresión, cizallamiento y tensión) deforman la matriz extracelular y activan receptores de membrana (como las integrinas y canales iónicos mecanosensibles). Este proceso —denominado mecanotransducción— convierte estímulos físicos en señales bioquímicas que regulan la síntesis de colágeno tipo I, la alineación de fibras tendinosas y el remodelado óseo conforme a la ley de Wolff y el principio de adaptación tisular.\n\nNeuroplasticidad y Control Motor: El movimiento repetitivo, orientado a tareas y con retroalimentación sensorial induce reorganización sináptica en la corteza motora, los ganglios basales y el cerebelo. Facilita el reclutamiento de unidades motoras, la corrección de patrones motores compensatorios y la recuperación funcional tras lesiones neurológicas o dolor persistente.\n\nModulación del Dolor: El movimiento graduado y la terapia manual modulan la transmisión nociceptiva en el asta dorsal de la médula espinal y en centros supraespinales (como la sustancia gris periacueductal), activando mecanismos inhibitorios descendentes y reduciendo la sensibilización periférica y central.\n\n2. Modalidades Terapéuticas Principales\nEjercicio Terapéutico y Readaptación Funcional:\nPrescripción dosificada de fuerza, control neuromuscular, resistencia, flexibilidad y propiocepción. Es el núcleo con mayor respaldo clínico para restaurar la capacidad funcional y prevenir recidivas.\n\nTerapia Manual:\nAplicación de técnicas pasivas o asistidas de movilización articular, manipulación, estiramiento miofascial y liberación de tejido blando para mejorar el rango articular, reducir la rigidez y modular el dolor a corto plazo.\n\nAgentes Físicos:\nIncluyen modalidades térmicas (crioterapia o termoterapia), electroterapia analgésica o de estimulación neuromuscular, ultrasonido terapéutico y ondas de choque extracorpóreas. Su uso es complementario y debe supeditarse a objetivos funcionales y ventanas terapéuticas específicas.\n\n3. Áreas de Intervención y Evidencia Clínica\nEspecialidad / Campo\nA.- Musculoesquelética y Ortopédica\n   Población y Condiciones Habituales\n      Tendinopatías, lumbalgias, osteoartritis, fracturas, postoperatorios articulares. Su Objetivo Fisioterapéutico Central es Restaurar movilidad, capacidad de carga tisular, fuerza y función sin dolor limitante.\n\nB.- Neurológica\n   Población y Condiciones Habituales\n      Accidente cerebrovascular, lesión medular, enfermedad de Parkinson, esclerosis múltiple. Su objetivo es Promover neuroplasticidad, equilibrio, marcha, tono funcional e independencia en actividades de la vida diaria.\n\nC.- Cardiorrespiratoria\n   Población y Condiciones Habituales\n      EPOC, asma, insuficiencia cardíaca, postcirugía torácica o cuidados críticos. Su objetivo es Optimizar ventilación/perfusión, limpieza de secreciones, tolerancia al esfuerzo y capacidad aeróbica.\n\nD.- Geriátrica y Preventiva\n   Población y Condiciones Habituales\n      Adultos mayores, fragilidad, sarcopenia, riesgo de caídas. Su objetivo es Preservar masa muscular, densidad funcional, marcha segura y autonomía.\n\n4. Evaluación Clínica y Contraindicaciones / Precauciones\nToda intervención exige una valoración fisioterapéutica estructurada (anamnesis, cribado de señales de alarma o red flags, pruebas ortopédicas/neurológicas y escalas funcionales) para descartar patología médica no diagnosticada y ajustar la dosificación.\n\nContraindicaciones Absolutas (según zona o modalidad): Trombosis venosa profunda o tromboembolismo no controlado, infecciones agudas no tratadas o fiebre sistémica en el área de intervención, fracturas inestables sin fijación o tumores malignos en el sitio de aplicación directa de agentes físicos.\n\nPrecauciones Relevantes: Osteoporosis avanzada (requiere control de cargas compresivas/rotacionales), neuropatías sensitivas o insuficiencia vascular periférica (precaución con temperaturas extremas y electroterapia), coagulopatías o terapia anticoagulante (precaución con técnicas invasivas o presión intensa).', 60, 12.00, 0, 'servicio_1_20261211_153732_ea8a54.jpg', 1, 10, '2026-12-11 15:10:05', '2026-12-15 19:12:21'),
(2, 2, 'Limpieza Facial sencilla', 'La Limpieza Facial Sencilla (higienización cutánea básica o protocolo de mantenimiento epidérmico) es un procedimiento dermatológico y cosmetológico no invasivo diseñado para preservar la homeostasis de la barrera cutánea, remover impurezas exógenas y secreciones fisiológicas acumuladas, y restablecer el pH fisiológico sin recurrir a maniobras de extracción profunda ni a dispositivos de exfoliación mecánica o química agresiva.\n\nA diferencia de la limpieza facial profunda (que incluye desincrustación comedolítica y evacuación manual o instrumental de lesiones retencionales), su alcance biológico se limita estrictamente al estrato córneo y al manto hidrolipídico superficial.\n\n1. Anatomía y Fisiología de la Superficie Cutánea Implicada\nManto Hidrolipídico: Emulsión epicutánea compuesta por secreciones sebáceas (triglicéridos, escualeno, ésteres de cera), secreciones sudoríparas (agua, urea, ácido láctico, electrolitos) y lípidos intercelulares epidérmicos (ceramidas, colesterol, ácidos grasos libres). Su pH fisiológico oscila entre 4,5 y 5,5 (\"manto ácido\"), valor indispensable para inhibir la colonización de patógenos y mantener la actividad óptima de las enzimas encargadas de la descamación natural.\n\nEstrato Córneo: Capa más externa de la epidermis formada por corneocitos anucleados embebidos en una matriz lipídica lamelar (\"modelo de ladrillo y cemento\"), responsable de regular la pérdida transepidérmica de agua (TEWL) y proteger frente a xenobióticos y radiación ambiental.\n\nMicrobiota Cutánea Residente: Ecosistema equilibrado de bacterias (Staphylococcus epidermidis, Cutibacterium acnes), hongos (Malassezia spp.) y ácaros comensales que interactúan con la inmunidad innata del queratinocito.\n\n2. Fases del Protocolo y Mecanismos Bioquímicos\nEmulsificación y Remoción de Detritos (Higienización):\nMediante limpiadores syndet (detergentes sintéticos suaves con pH balanceado) o soluciones micelares, las moléculas anfifílicas forman micelas que encapsulan lípidos oxidados, partículas contaminantes (material particulado atmosférico), restos de cosméticos y exceso de sebo. A diferencia de los jabones alcalinos tradicionales, los syndet minimizan la extracción de ceramidas estructurales y evitan la desnaturalización de la queratina.\n\nExfoliación Superficial Controlada (Renovación Corneocitaria):\nSe emplean agentes queratolíticos suaves —como enzimas proteolíticas (papaína, bromelina) o bajas concentraciones de polihidroxiácidos (gluconolactona) o alfa-hidroxiácidos (ácido láctico)— o exfoliantes mecánicos de granulometría esférica muy fina. Su acción debilita selectivamente los corneodesmosomas más superficiales, acelerando el desprendimiento de corneocitos senescentes y uniformando la refracción óptica de la superficie cutánea.\n\nTonificación y Reequilibrio del pH:\nAplicación de soluciones acuosas con agentes humectantes y calmantes (pantenol, alantoína, agua termal, niacinamida) que neutralizan cualquier desviación alcalina producida por el agua corriente, restaurando rápidamente el rango ácido fisiológico del estrato córneo.\n\nHidratación, Oclusión y Fotoprotección:\nReposición de factores naturales de hidratación (NMF) mediante moléculas higroscópicas (ácido hialurónico de alto peso molecular, glicerina) combinadas con emolientes lipídicos ligeros para reducir la TEWL, finalizando con filtros solares de amplio espectro (UVA/UVB) que previenen el estrés oxidativo fotoinducido.\n\n3. Contraindicaciones y Precauciones Clínicas\nAunque presenta un perfil de seguridad elevado por su carácter superficial, existen situaciones que requieren ajuste o posposición:\n\nAlteración aguda de la barrera epidérmica: Quemaduras solares recientes, dermatitis de contacto aguda, eccema exudativo o erosiones cutáneas activas.\n\nInfecciones cutáneas activas: Herpes simple labial o facial en fase vesicular, impétigo o infecciones fúngicas activas (riesgo de autoinoculación por arrastre mecánico).\n\nHipersensibilidad conocida: Alergia o intolerancia a conservantes, fragancias o enzimas incluidas en los preparados tópicos.\n\nSensibilización farmacológica: Pacientes bajo tratamiento tópico intenso con retinoides (tretinoína, adapaleno) o peróxido de benzoilo deben omitir la fase exfoliante para evitar dermatitis irritativa.', 60, 20.00, 0, 'servicio_2_20261211_153633_94cd27.jpg', 1, 10, '2026-12-11 15:22:09', '2026-12-15 19:22:01'),
(3, 3, 'Limpieza + Dermapen', 'Una combinación de Limpieza Facial Profunda y Dermapen (terapia de inducción de colágeno percutánea o microneedling) constituye un protocolo dermatológico y médico-estético sinérgico. Su objetivo es preparar la barrera epidérmica para optimizar la penetración transepidérmica y maximizar la respuesta regenerativa de la dermis.\n\nDesde una perspectiva clínica y fisiopatológica, el procedimiento se divide en dos fases secuenciales:\nFase 1: Higienización Profunda y Preparación Epidérmica. El propósito clínico de esta etapa es eliminar detritos celulares, exceso de sebo, comedones y flora bacteriana superficial para garantizar un campo aséptico y reducir la impedancia del estrato córneo antes de la punción.\n\nFase 2: Terapia de Inducción de Colágeno (Dermapen / Microneedling)El Dermapen es un dispositivo electrónico automatizado dotado de un cabezal estéril desechable con múltiples microagujas (generalmente entre 12 y 36 agujas de acero quirúrgico o titanio) que oscilan verticalmente a alta frecuencia, generando miles de microcanales verticales controlados a profundidades ajustables (típicamente entre 0,25 mm y 2,5 mm según el área anatómica y la patología).\n\n\nContraindicaciones Clínicas Absolutas y RelativasInfecciones cutáneas activas: \n\nHerpes simple en fase aguda, impétigo, foliculitis bacteriana o acné inflamatorio severo/quístico en el área a tratar (riesgo de diseminación bacteriana o viral).\n\nAlteraciones de la cicatrización: Antecedentes de cicatrización queloidea o hipertrófica severa.\n\nTrastornos de la hemostasia: Uso de anticoagulantes orales o coagulopatías no controladas.\n\nPatologías dermatológicas activas: Rosácea inflamatoria en brote, psoriasis, dermatitis atópica aguda o neoplasias cutáneas en la zona.Fármacos: \n\nTratamiento reciente (últimos 6 meses) con isotretinoína oral (requiere valoración médica individualizada por alteración en la reepitelización).', 60, 35.00, 0, 'servicio_3_20261211_165200_20df7a.jpg', 1, 0, '2026-12-11 16:51:34', '2026-12-15 18:54:11'),
(5, 5, 'PPR', 'El Plasma Rico en Plaquetas (PRP) es un preparado biológico autólogo (obtenido de la propia sangre del paciente) que consiste en una fracción de plasma con una concentración de plaquetas superior al valor basal de la sangre periférica (típicamente entre 3 y 5 veces el recuento normal, situándose alrededor de $1.000.000\\text{ plaquetas}/\\mu\\text{L}$).\n\nDesde la medicina regenerativa, la dermatología, la traumatología y la medicina estética, el PRP actúa como un concentrado bioactivo capaz de modular la inflamación y acelerar los procesos fisiológicos de reparación y regeneración tisular sin riesgo de rechazo inmunológico ni transmisión de enfermedades infecciosas.\n\n1. Fundamentos Hematológicos y Mecanismo de Acción BioquímicoLas plaquetas (trombocitos) son fragmentos citoplasmáticos anucleados derivados de los megacariocitos de la médula ósea. Además de su función hemostática, contienen tres tipos de gránulos secretores: gránulos alfa ($\\alpha$), gránulos densos ($\\delta$) y lisosomas ($\\lambda$).Cuando las plaquetas entran en contacto con el colágeno subendotelial expuesto en un tejido o se activan ex vivo (mediante cloruro de calcio, gluconato de calcio o trombina autóloga), experimentan una degranulación masiva. Aproximadamente el 70 % de los factores de crecimiento almacenados en los gránulos alfa se liberan en los primeros 10 minutos tras la activación, y casi el 100 % dentro de la primera hora, manteniendo una síntesis residual adicional durante unos 7 a 10 días.\n\nPrincipales Factores de Crecimiento y Citocinas Liberadas\nPDGF (Factor de Crecimiento Derivado de Plaquetas - isoformas AA, BB, AB): Quimiotáctico y mitógeno potente para fibroblastos, células musculares lisas y macrófagos; estimula la síntesis de colágeno y glucosaminoglicanos.\n\nTGF-$\\beta$ (Factor de Crecimiento Transformante Beta - $\\beta_1$ y $\\beta_2$): Regula la proliferación y diferenciación de células madre mesenquimales, estimula la producción de matriz extracelular y modula la respuesta inflamatoria local.\n\nVEGF (Factor de Crecimiento Endotelial Vascular): Induce la angiogénesis (proliferación y migración de células endoteliales para formar nuevos capilares sanguíneos), mejorando la oxigenación y nutrición tisular.\n\nEGF (Factor de Crecimiento Epidérmico): Estimula la proliferación y diferenciación de queratinocitos y fibroblastos, acelerando la reepitelización.\n\nIGF-1 (Factor de Crecimiento Insulínico tipo 1): Promueve el crecimiento celular, la síntesis proteica y la reparación en tejidos musculoesqueléticos y dérmicos.\n\nFGF (Factor de Crecimiento de Fibroblastos): Favorece la angiogénesis y el crecimiento de fibroblastos y osteoblastos.\n\n2. Protocolo de Obtención y Preparación (Centrifugación Diferencial)\nLa obtención del PRP se fundamenta en la separación por densidad de los componentes sanguíneos mediante fuerza centrífuga:\n\nVenopunción y Anticoagulación: Extracción de sangre venosa periférica (10–60 mL según el área clínica) en tubos estériles con anticoagulante, generalmente citrato de sodio al 3,2 % o 3,8 %, el cual quela los iones de calcio ($\\text{Ca}^{2+}$) para evitar la coagulación prematura y preservar la integridad de la membrana plaquetaria.\n\nCentrifugación (Simple o Doble):\nLos eritrocitos (mayor densidad, $\\approx 1,095\\text{ g/mL}$) sedimentan en el fondo del tubo.\n\nEn la interfase intermedia se forma la capa leucoplaquetaria (buffy coat, $\\approx 1,060\\text{ g/mL}$).\n\nEn el sobrenadante superior queda el plasma ($\\approx 1,025\\text{ g/mL}$), dividido en una fracción superior pobre en plaquetas (PPP) y una fracción inferior inmediatamente sobre la serie roja rica en plaquetas (PRP).\n\nClasificación Biológica (Dohan Ehrenfest / PAW): Según la presencia o ausencia de leucocitos y la arquitectura de la fibrina, se clasifica principalmente en P-PRP (PRP puro, pobre en leucocitos, ideal para articulaciones y estética facial por generar menor inflamación aguda) y L-PRP (PRP rico en leucocitos, útil en tendinopatías crónicas o heridas complejas).\n\nActivación y Administración: Se aplica mediante mesoterapia intradérmica, infiltración intraarticular/peritendinosa (frecuentemente ecoguiada) o aplicación tópica asistida por micropunción (microneedling).\n\n4. Contraindicaciones Clínicas\nContraindicaciones Absolutas\nAlteraciones plaquetarias: Trombocitopenia crítica (recuento plaquetario $< 50.000/\\mu\\text{L}$) o disfunción plaquetaria grave (trombastenia de Glanzmann, síndrome de Bernard-Soulier).\n\nInfección activa o sepsis: Bacteriemia sistémica o infección cutánea/articular activa en el sitio de punción o infiltración.\n\nNeoplasias malignas activas: Especialmente tumores hematológicos o neoplasias locales en el área a tratar (debido a la liberación de factores angiogénicos y mitogénicos).Inestabilidad hemodinámica.\n\nContraindicaciones Relativas\nFármacos antiagregantes o AINEs: Uso de ácido acetilsalicílico, clopidogrel o antiinflamatorios no esteroideos en los 5–7 días previos (inhiben la ciclooxigenasa y bloquean la agregación y degranulación plaquetaria, reduciendo la eficacia del preparado).\n\nUso de corticosteroides: Infiltración local reciente (menos de 2–4 semanas) o corticoterapia sistémica prolongada.\n\nEnfermedades autoinmunes sistémicas en fase de brote activo o coagulopatías no controladas.\n\nEmbarazo y lactancia (por precaución clínica estándar ante ausencia de estudios controlados en esta población).', 60, 30.00, 0, 'servicio_5_20261211_182827_40ec95.jpg', 1, 10, '2026-12-11 16:56:30', '2026-12-15 19:28:29'),
(6, 4, 'Pestañas Punto', 'La aplicación de pestañas punto a punto (también denominadas extensiones de pestañas en grupo o cluster lashes) es un procedimiento estético periocular semipermanente cuyo objetivo es incrementar la densidad, longitud y curvatura de la línea ciliar mediante la adhesión de pequeños abanicos o ramilletes de fibras sintéticas sobre las pestañas naturales.\n\nDesde una perspectiva anatómica, oftalmológica y toxicológica, el procedimiento involucra la interacción directa de materiales sintéticos y compuestos químicos con el complejo pilosebáceo palpebral y la superficie ocular.\n\n1. Anatomía y Fisiología de la Unidad Pilosebácea CiliarLas pestañas (cilia) son pelos terminales especializados dispuestos en 2 a 3 filas en el borde libre de los párpados superior (100–150 pestañas) e inferior (50–75 pestañas). \n\nFunción Protectora y Sensorial: Actúan como barrera física frente a partículas en suspensión, radiación ultravioleta y corrientes de aire (reduciendo la evaporación de la película lagrimal), además de desencadenar el reflejo palpebral protector ante estímulos táctiles.\n\nAnexos Glandulares: Cada folículo ciliar está asociado a glándulas sebáceas (glándulas de Zeis) y glándulas sudoríparas apocrinas modificadas (glándulas de Moll). Asimismo, en el tarso palpebral desembocan las glándulas de Meibomio, responsables de secretar la capa lipídica externa de la película lagrimal.\n\nCiclo Folicular: El ciclo de crecimiento de las pestañas es más corto que el del cuero cabelludo (entre 4 y 11 meses), dividido en fase anágena (crecimiento activo, ~30–45 días), catágena (regresión, ~2–3 semanas) y telógena (reposo y caída fisiológica, ~3–4 meses).\n\n2. Biomateriales y Composición Química del AdhesivoFibras Sintéticas: Los ramilletes o \"puntos\" suelen fabricarse con polímeros termoplásticos como el tereftalato de polibutileno (PBT) o fibras acrílicas/poliéster de baja porosidad. A diferencia de la técnica \"pelo a pelo\" (donde se aísla una sola pestaña natural), el sistema \"punto a punto\" emplea ramilletes de 3 a 10 fibras unidas en su base (con o sin nudo) que se apoyan sobre múltiples pestañas naturales simultáneamente.\n\nQuímica del Adhesivo (Cianoacrilatos): La fijación se realiza mediante resinas acrílicas monoméricas, principalmente etil-cianoacrilato, butil-cianoacrilato o alcoxi-cianoacrilato (de menor volatilidad), combinadas con estabilizadores (hidroquinona), espesantes (polimetilmetacrilato - PMMA) y pigmentos (negro de carbón).\n\nMecanismo de Polimerización: El cianoacrilato experimenta una polimerización aniónica rápida al entrar en contacto con grupos hidroxilo ($\\text{OH}^-$) presentes en la humedad ambiental o en la superficie de la queratina ciliar. Durante este proceso exotérmico se liberan vapores volátiles (monómeros residuales y trazas de formaldehído producto de la degradación lenta del polímero), los cuales pueden irritar el epitelio conjuntival y corneal.\n\n3. Implicaciones Clínicas, Biomecánicas y OftalmológicasSobrecarga Biomecánica y Alopecia por Tracción: Al adherir un ramillete sobre varias pestañas naturales que se encuentran en distintas fases del ciclo folicular (unas en fase anágena de crecimiento rápido y otras en fase telógena), el crecimiento diferencial genera tensión mecánica continua sobre el folículo piloso. Esto puede provocar madarosis (pérdida de pestañas) por alopecia de tracción o daño folicular prematuro.Alteración de la Película Lagrimal y Disfunción de Glándulas de Meibomio (DGM):La acumulación de adhesivo en el margen palpebral puede obstruir mecánica o químicamente los orificios de las glándulas de Meibomio, alterando la fase lipídica de la lágrima, aumentando la osmolaridad lagrimal e induciendo síndrome de ojo seco evaporativo.\n\nBlefaritis y Sobrecrecimiento Microbiológico:La presencia de microcavidades en la base de los ramilletes y el temor del paciente a realizar una higiene palpebral vigorosa favorecen la acumulación de detritos lipídicos, células descamadas y biopelículas bacterianas (Staphylococcus epidermidis, Staphylococcus aureus), así como la proliferación del ácaro comensal Demodex folliculorum, desencadenando blefaritis anterior o mixta.\n\nReacciones de Hipersensibilidad y Toxicidad Ocular:Dermatitis de contacto alérgica: Mediada por linfocitos T (hipersensibilidad tipo IV) frente a los monómeros de cianoacrilato o el negro de carbón, manifestándose con edema palpebral, eritema y prurito.\n\nQueratoconjuntivitis química: Causada por la exposición directa de la córnea o conjuntiva a los vapores durante la polimerización o por contacto accidental con el adhesivo líquido.\n\n4. Contraindicaciones ClínicasPatologías infecciosas o inflamatorias activas: Blefaritis severa, conjuntivitis (bacteriana, viral o alérgica), orzuelos o chalazión activos.Alteraciones estructurales o foliculares: Madarosis preexistente, triquiasis o alopecia areata ciliar.\n\nPatología de superficie ocular: Síndrome de ojo seco severo o queratitis reciente.Hipersensibilidad conocida: Antecedentes de alergia a cianoacrilatos, látex o acrilatos cosméticos.', 30, 20.00, 0, 'servicio_6_20261214_184553_b92635.jpg', 1, 0, '2026-12-14 18:45:45', '2026-12-15 19:00:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio_categorias`
--

CREATE TABLE `servicio_categorias` (
  `id` int(11) NOT NULL,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicio_categorias`
--

INSERT INTO `servicio_categorias` (`id`, `idestatus`, `nombre`, `descripcion`) VALUES
(1, 1, 'Fisioterapia', 'Servicios de fisioterapia y rehabilitación'),
(2, 1, 'Limpieza Facial Sencila', 'Servicios de estética y cuidado personal'),
(3, 1, 'Limpieza + Dermapen', 'Limpieza + Dermapen'),
(4, 1, 'Pestañas Punto', 'Pestañas por Punto'),
(5, 1, 'PPR', 'PPR');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `subcategorias`
--

CREATE TABLE `subcategorias` (
  `id` int(11) NOT NULL,
  `idcategoria` int(11) NOT NULL,
  `idestatus` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `subcategorias`
--

INSERT INTO `subcategorias` (`id`, `idcategoria`, `idestatus`, `nombre`) VALUES
(42, 15, 1, 'BODYS'),
(43, 15, 1, 'BLUSAS'),
(44, 16, 1, 'BOLSO CLASICO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tallas`
--

CREATE TABLE `tallas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(20) NOT NULL,
  `tipo` enum('letra','numero','libre') NOT NULL DEFAULT 'libre',
  `orden` int(11) NOT NULL DEFAULT 0,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tallas`
--

INSERT INTO `tallas` (`id`, `nombre`, `tipo`, `orden`, `idestatus`, `created_at`) VALUES
(1, 'Sin talla', 'libre', 0, 1, '2026-10-29 22:22:07'),
(2, 'XS', 'letra', 10, 1, '2026-10-29 22:22:07'),
(3, 'S', 'letra', 20, 1, '2026-10-29 22:22:07'),
(4, 'M', 'letra', 30, 1, '2026-10-29 22:22:07'),
(5, 'L', 'letra', 40, 1, '2026-10-29 22:22:07'),
(6, 'XL', 'letra', 50, 1, '2026-10-29 22:22:07'),
(7, 'XXL', 'letra', 60, 1, '2026-10-29 22:22:07'),
(8, 'XXXL', 'letra', 70, 1, '2026-10-29 22:22:07'),
(9, '36', 'numero', 36, 1, '2026-10-29 22:22:07'),
(10, '37', 'numero', 37, 1, '2026-10-29 22:22:07'),
(11, '38', 'numero', 38, 1, '2026-10-29 22:22:07'),
(12, '39', 'numero', 39, 1, '2026-10-29 22:22:07'),
(13, '40', 'numero', 40, 1, '2026-10-29 22:22:07'),
(14, '41', 'numero', 41, 1, '2026-10-29 22:22:07'),
(15, '42', 'numero', 42, 1, '2026-10-29 22:22:07'),
(16, '43', 'numero', 43, 1, '2026-10-29 22:22:07'),
(17, '44', 'numero', 44, 1, '2026-10-29 22:22:07');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tasas_cambio`
--

CREATE TABLE `tasas_cambio` (
  `id` int(11) NOT NULL,
  `moneda` varchar(4) NOT NULL DEFAULT 'VES',
  `moneda_base` varchar(4) NOT NULL,
  `tasa` decimal(18,2) NOT NULL,
  `fuente` enum('bcv','usdt','manual','ajustada') NOT NULL DEFAULT 'manual',
  `vigente_desde` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tasas_cambio`
--

INSERT INTO `tasas_cambio` (`id`, `moneda`, `moneda_base`, `tasa`, `fuente`, `vigente_desde`, `created_at`, `updated_at`) VALUES
(0, 'VES', 'USD', 930.00, 'bcv', '2026-12-01 00:00:00', '2026-11-30 23:13:32', '2026-11-30 23:13:32'),
(30, 'VES', 'USD', 924.35, 'bcv', '2026-11-26 00:00:00', '2026-11-26 16:18:55', '2026-11-26 16:18:55'),
(31, 'VES', 'EUR', 1011.73, 'bcv', '2026-11-26 00:00:00', '2026-11-26 16:18:55', '2026-11-26 16:18:55'),
(32, 'VES', 'USDT', 1093.98, 'usdt', '2026-11-26 00:00:00', '2026-11-26 16:18:55', '2026-11-26 16:18:55'),
(36, 'VES', 'USD', 926.36, 'bcv', '2026-11-27 00:00:00', '2026-11-27 12:15:43', '2026-11-27 12:15:43'),
(37, 'VES', 'EUR', 1016.86, 'bcv', '2026-11-27 00:00:00', '2026-11-27 12:15:43', '2026-11-27 12:15:43'),
(41, 'VES', 'AJU', 1020.00, 'ajustada', '2026-11-26 13:40:00', '2026-11-27 13:40:42', '2026-11-27 13:40:42'),
(43, 'VES', 'AJU', 1025.00, 'ajustada', '2026-11-27 14:10:00', '2026-11-27 14:10:44', '2026-11-27 14:10:44'),
(44, 'VES', 'USDT', 1084.57, 'usdt', '2026-11-27 00:00:00', '2026-11-27 14:10:50', '2026-11-27 14:10:50'),
(46, 'VES', 'EUR', 1016.30, 'bcv', '2026-11-30 00:00:00', '2026-11-30 11:52:49', '2026-11-30 11:52:49'),
(66, 'VES', 'USDT', 1076.00, 'usdt', '2026-11-30 14:34:00', '2026-11-30 14:34:53', '2026-11-30 14:34:53'),
(69, 'VES', 'AJU', 1025.00, 'ajustada', '2026-11-30 00:00:00', '2026-11-30 14:40:22', '2026-11-30 14:40:22'),
(70, 'VES', 'USD', 928.55, 'bcv', '2026-11-30 00:00:00', '2026-11-30 14:40:34', '2026-11-30 14:40:34'),
(71, 'VES', 'EUR', 1012.51, 'bcv', '2026-12-01 00:00:00', '2026-11-30 23:13:38', '2026-11-30 23:13:38'),
(72, 'VES', 'AJU', 1025.00, 'ajustada', '2026-12-01 00:00:00', '2026-11-30 23:13:39', '2026-11-30 23:13:39'),
(73, 'VES', 'USDT', 1056.38, 'usdt', '2026-12-01 00:00:00', '2026-12-01 12:12:56', '2026-12-01 12:12:56'),
(74, 'VES', 'AJU', 1030.00, 'ajustada', '2026-12-01 12:14:00', '2026-12-01 12:14:51', '2026-12-01 12:14:51'),
(75, 'VES', 'USD', 932.09, 'bcv', '2026-12-02 00:00:00', '2026-12-02 12:20:20', '2026-12-02 12:20:20'),
(76, 'VES', 'EUR', 1012.29, 'bcv', '2026-12-02 00:00:00', '2026-12-02 12:20:20', '2026-12-02 12:20:20'),
(77, 'VES', 'USDT', 1063.00, 'usdt', '2026-12-02 00:00:00', '2026-12-02 12:20:20', '2026-12-02 12:20:20'),
(78, 'VES', 'AJU', 1030.00, 'ajustada', '2026-12-02 00:00:00', '2026-12-02 12:20:20', '2026-12-02 12:20:20'),
(79, 'VES', 'AJU', 1050.00, 'ajustada', '2026-12-02 12:20:00', '2026-12-02 12:20:41', '2026-12-02 12:20:41'),
(80, 'VES', 'USDT', 1078.37, 'usdt', '2026-12-03 00:00:00', '2026-12-03 12:20:12', '2026-12-03 12:20:12'),
(81, 'VES', 'USD', 934.30, 'bcv', '2026-12-03 00:00:00', '2026-12-03 12:20:12', '2026-12-03 12:20:12'),
(82, 'VES', 'EUR', 1014.66, 'bcv', '2026-12-03 00:00:00', '2026-12-03 12:20:12', '2026-12-03 12:20:12'),
(83, 'VES', 'AJU', 1050.00, 'ajustada', '2026-12-03 00:00:00', '2026-12-03 12:20:12', '2026-12-03 12:20:12'),
(85, 'VES', 'EUR', 1012.07, 'bcv', '2026-12-04 00:00:00', '2026-12-04 13:08:03', '2026-12-04 13:08:03'),
(86, 'VES', 'USDT', 1085.00, 'usdt', '2026-12-04 00:00:00', '2026-12-04 13:08:04', '2026-12-04 13:08:04'),
(87, 'VES', 'AJU', 1050.00, 'ajustada', '2026-12-04 00:00:00', '2026-12-04 13:08:04', '2026-12-04 13:08:04'),
(88, 'VES', 'USD', 935.48, 'bcv', '2026-12-04 00:00:00', '2026-12-04 14:54:28', '2026-12-04 14:54:28'),
(89, 'VES', 'AJU', 1050.00, 'ajustada', '2026-12-04 19:49:00', '2026-12-04 19:50:01', '2026-12-04 19:50:01'),
(90, 'VES', 'USDT', 1095.93, 'usdt', '2026-12-05 00:00:00', '2026-12-05 01:28:32', '2026-12-05 01:28:32'),
(91, 'VES', 'USD', 936.35, 'bcv', '2026-12-05 00:00:00', '2026-12-05 01:28:33', '2026-12-05 01:28:33'),
(92, 'VES', 'EUR', 1013.25, 'bcv', '2026-12-05 00:00:00', '2026-12-05 01:28:33', '2026-12-05 01:28:33'),
(93, 'VES', 'AJU', 1050.00, 'ajustada', '2026-12-05 00:00:00', '2026-12-05 01:28:33', '2026-12-05 01:28:33'),
(94, 'VES', 'USDT', 1093.00, 'usdt', '2026-12-06 00:00:00', '2026-12-06 03:59:25', '2026-12-06 03:59:25'),
(95, 'VES', 'USD', 936.35, 'bcv', '2026-12-06 00:00:00', '2026-12-06 03:59:26', '2026-12-06 03:59:26'),
(96, 'VES', 'EUR', 1013.25, 'bcv', '2026-12-06 00:00:00', '2026-12-06 03:59:26', '2026-12-06 03:59:26'),
(97, 'VES', 'AJU', 1050.00, 'ajustada', '2026-12-06 00:00:00', '2026-12-06 03:59:26', '2026-12-06 03:59:26'),
(98, 'VES', 'USD', 936.35, 'bcv', '2026-12-07 00:00:00', '2026-12-06 23:16:31', '2026-12-06 23:16:31'),
(99, 'VES', 'EUR', 1013.25, 'bcv', '2026-12-07 00:00:00', '2026-12-06 23:16:32', '2026-12-06 23:16:32'),
(100, 'VES', 'AJU', 1050.00, 'ajustada', '2026-12-07 00:00:00', '2026-12-06 23:16:32', '2026-12-06 23:16:32'),
(101, 'VES', 'AJU', 1014.00, 'ajustada', '2026-12-07 00:56:00', '2026-12-07 00:57:00', '2026-12-07 00:57:00'),
(102, 'VES', 'USDT', 1076.30, 'usdt', '2026-12-07 00:00:00', '2026-12-07 12:19:48', '2026-12-07 12:19:48'),
(103, 'VES', 'AJU', 1020.00, 'ajustada', '2026-12-07 12:28:00', '2026-12-07 12:29:04', '2026-12-07 12:29:04'),
(104, 'VES', 'USDT', 1087.83, 'usdt', '2026-12-08 00:00:00', '2026-12-08 12:20:09', '2026-12-08 12:20:09'),
(105, 'VES', 'USD', 936.96, 'bcv', '2026-12-08 00:00:00', '2026-12-08 12:20:09', '2026-12-08 12:20:09'),
(106, 'VES', 'EUR', 1017.40, 'bcv', '2026-12-08 00:00:00', '2026-12-08 12:20:09', '2026-12-08 12:20:09'),
(107, 'VES', 'AJU', 1020.00, 'ajustada', '2026-12-08 00:00:00', '2026-12-08 12:20:09', '2026-12-08 12:20:09'),
(108, 'VES', 'AJU', 1040.00, 'ajustada', '2026-12-08 15:24:00', '2026-12-08 15:25:04', '2026-12-08 15:25:04'),
(109, 'VES', 'USDT', 1099.97, 'usdt', '2026-12-09 00:00:00', '2026-12-09 12:03:36', '2026-12-09 12:03:36'),
(110, 'VES', 'USD', 937.35, 'bcv', '2026-12-09 00:00:00', '2026-12-09 12:03:37', '2026-12-09 12:03:37'),
(111, 'VES', 'EUR', 1017.34, 'bcv', '2026-12-09 00:00:00', '2026-12-09 12:03:37', '2026-12-09 12:03:37'),
(112, 'VES', 'AJU', 1040.00, 'ajustada', '2026-12-09 00:00:00', '2026-12-09 12:03:37', '2026-12-09 12:03:37'),
(113, 'VES', 'USD', 938.40, 'bcv', '2026-12-10 00:00:00', '2026-12-09 23:07:11', '2026-12-09 23:07:11'),
(114, 'VES', 'EUR', 1021.45, 'bcv', '2026-12-10 00:00:00', '2026-12-09 23:07:11', '2026-12-09 23:07:11'),
(115, 'VES', 'AJU', 1040.00, 'ajustada', '2026-12-10 00:00:00', '2026-12-09 23:07:12', '2026-12-09 23:07:12'),
(116, 'VES', 'USD', 939.32, 'bcv', '2026-12-11 00:00:00', '2026-12-11 12:34:22', '2026-12-11 12:34:22'),
(117, 'VES', 'EUR', 1014.04, 'bcv', '2026-12-11 00:00:00', '2026-12-11 12:34:22', '2026-12-11 12:34:22'),
(118, 'VES', 'USDT', 1098.22, 'usdt', '2026-12-11 00:00:00', '2026-12-11 12:34:23', '2026-12-11 12:34:23'),
(119, 'VES', 'AJU', 1040.00, 'ajustada', '2026-12-11 00:00:00', '2026-12-11 12:34:23', '2026-12-11 12:34:23'),
(120, 'VES', 'USDT', 1089.70, 'usdt', '2026-12-14 00:00:00', '2026-12-14 14:50:39', '2026-12-14 14:50:39'),
(121, 'VES', 'USD', 939.56, 'bcv', '2026-12-14 00:00:00', '2026-12-14 14:50:40', '2026-12-14 14:50:40'),
(122, 'VES', 'EUR', 1013.59, 'bcv', '2026-12-14 00:00:00', '2026-12-14 14:50:40', '2026-12-14 14:50:40'),
(123, 'VES', 'AJU', 1040.00, 'ajustada', '2026-12-14 00:00:00', '2026-12-14 14:50:40', '2026-12-14 14:50:40'),
(124, 'VES', 'AJU', 1040.00, 'ajustada', '2026-12-15 00:00:00', '2026-12-15 17:04:19', '2026-12-15 17:04:19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `testimonios_clientes`
--

CREATE TABLE `testimonios_clientes` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre_cliente` varchar(120) NOT NULL DEFAULT '',
  `opinion` text NOT NULL,
  `calificacion` tinyint(3) UNSIGNED DEFAULT NULL,
  `tipo_media` varchar(10) NOT NULL DEFAULT 'imagen',
  `archivo` varchar(255) DEFAULT NULL,
  `idestatus` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `testimonios_clientes`
--

INSERT INTO `testimonios_clientes` (`id`, `nombre_cliente`, `opinion`, `calificacion`, `tipo_media`, `archivo`, `idestatus`, `created_at`, `updated_at`) VALUES
(3, 'Maria Diaz', 'Hermoso producto', 5, 'imagen', 'testimonio_20261215_193249_cf918e7d.jpg', 1, '2026-12-15 19:32:49', '2026-12-15 19:32:49'),
(4, 'Wilmer Vargas', 'Excelente servicio', 5, 'imagen', 'testimonio_20261215_193322_efcd7aac.jpg', 1, '2026-12-15 19:33:22', '2026-12-15 19:33:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipos_ubicacion`
--

CREATE TABLE `tipos_ubicacion` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `orden` int(11) NOT NULL DEFAULT 0,
  `prefijo` varchar(5) DEFAULT NULL,
  `descripcion` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipos_ubicacion`
--

INSERT INTO `tipos_ubicacion` (`id`, `nombre`, `idestatus`, `orden`, `prefijo`, `descripcion`) VALUES
(1, 'General', 1, 0, 'GEN', 'Cajon por defecto del almacen'),
(2, 'Zona', 1, 2, 'ZON', 'Zona dentro del area'),
(3, 'Sector', 1, 3, 'SEC', 'Subdivision de la zona'),
(4, 'Pasillo', 1, 4, 'PAS', 'Pasillo de circulacion'),
(5, 'Estante', 1, 5, 'EST', 'Estanteria o mueble'),
(6, 'Nivel', 1, 6, 'NIV', 'Nivel o repisa'),
(7, 'Posicion', 1, 7, 'POS', 'Posicion exacta'),
(8, 'Caja', 1, 8, 'CAJ', 'Caja o contenedor'),
(9, 'Vitrina', 1, 9, 'VIT', 'Vitrina o exhibicion'),
(10, 'Area', 1, 1, 'ARE', 'Area o departamento');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ubicaciones`
--

CREATE TABLE `ubicaciones` (
  `id` int(11) NOT NULL,
  `almacen_id` int(11) NOT NULL,
  `vitrina` varchar(60) NOT NULL DEFAULT '',
  `caja` varchar(60) NOT NULL DEFAULT '',
  `posicion` varchar(60) NOT NULL DEFAULT '',
  `nivel` varchar(60) NOT NULL DEFAULT '',
  `estante` varchar(60) NOT NULL DEFAULT '',
  `pasillo` varchar(60) NOT NULL DEFAULT '',
  `sector` varchar(60) NOT NULL DEFAULT '',
  `zona` varchar(60) NOT NULL DEFAULT '',
  `area` varchar(60) NOT NULL DEFAULT '',
  `general` varchar(60) NOT NULL DEFAULT '',
  `idtipo_ubicacion` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `ruta` varchar(600) NOT NULL,
  `ruta_nombre` varchar(600) DEFAULT NULL,
  `profundidad` tinyint(4) NOT NULL DEFAULT 0,
  `es_default` tinyint(1) NOT NULL DEFAULT 0,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ubicaciones`
--

INSERT INTO `ubicaciones` (`id`, `almacen_id`, `vitrina`, `caja`, `posicion`, `nivel`, `estante`, `pasillo`, `sector`, `zona`, `area`, `general`, `idtipo_ubicacion`, `codigo`, `nombre`, `ruta`, `ruta_nombre`, `profundidad`, `es_default`, `idestatus`, `created_at`, `updated_at`) VALUES
(1, 1, '', '', '', '', '', '', '', '', '', 'General', 1, 'GEN', 'General', 'General', 'General', 0, 1, 1, '2026-10-29 22:22:09', '2026-12-01 00:09:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidades`
--

CREATE TABLE `unidades` (
  `id` int(11) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `abreviatura` varchar(20) NOT NULL,
  `idestatus` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `unidades`
--

INSERT INTO `unidades` (`id`, `nombre`, `abreviatura`, `idestatus`, `created_at`, `updated_at`) VALUES
(1, 'Unidad', 'UND', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(2, 'Pieza', 'PZA', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(3, 'Docena', 'DOC', 1, '2026-11-24 18:44:59', '2026-11-30 15:34:02'),
(4, 'Paquete', 'PAQ', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(5, 'Caja', 'CAJ', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(6, 'Kilogramo', 'KG', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(7, 'Gramo', 'G', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(8, 'Litro', 'L', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(9, 'Mililitro', 'ML', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(10, 'Metro', 'M', 1, '2026-11-24 18:44:59', '2026-11-24 18:44:59'),
(11, 'Bulto', 'BLT', 1, '2026-11-30 12:14:34', '2026-11-30 12:14:34'),
(20, 'Pies', 'PIES', 1, '2026-12-08 16:34:28', '2026-12-08 16:34:40'),
(21, 'Pulgadas', 'PLGS', 1, '2026-12-08 16:35:07', '2026-12-08 16:35:07');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `pregunta_seguridad` varchar(255) DEFAULT NULL,
  `respuesta_seguridad_hash` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_staff` tinyint(1) NOT NULL DEFAULT 0,
  `is_superuser` tinyint(1) NOT NULL DEFAULT 0,
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password_hash`, `telefono`, `pregunta_seguridad`, `respuesta_seguridad_hash`, `is_active`, `is_staff`, `is_superuser`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'Wilmer Vargas', 'wilmere.vargas@gmail.com', '$argon2id$v=19$m=65536,t=4,p=1$WlNoV3kyUGVqZUJJUklCVg$3YBsArJK1BF3jprph0L2qcXEBy5FHFhmjyOr8pDDlAM', NULL, NULL, NULL, 1, 1, 1, '2026-12-15 13:34:53', '2026-11-23 10:42:59', '2026-12-15 13:34:53'),
(33, 'María Diaz', 'mariavida22@gmail.com', '$argon2id$v=19$m=65536,t=4,p=1$Z3hlTHdsQVhOTENLb200Rg$KBu7Z6uPrYUxQC+VkLltV8uuUN0YmjXUutM9uoVVCbI', NULL, NULL, NULL, 1, 1, 0, '2026-12-15 13:19:47', '2026-12-15 13:13:31', '2026-12-15 13:19:47'),
(34, 'VANESSA DIAZ', 'vanessadiaz@gmail.com', '$2y$10$RgF3cOnR61Y7OXygCQjh6uuNju9suEIjcKxIr55esivbjqm5h2Zmm', '04144979139', '¿En qué ciudad naciste?', '$2y$10$N3eMEgRrAIZxkj0B7V7ic.qACVQ5l8/PPjL60pzkFN8sLRqYUFk8m', 1, 0, 0, NULL, '2026-12-15 13:26:32', '2026-12-15 13:26:32'),
(35, 'Williana Obispo Diaz', 'willianaobispodiaz@gmail.com', '$argon2id$v=19$m=65536,t=4,p=1$TkoycWlpYXJzOEFpVkFFTA$CJSK3wgTWQ4l7u/MFgOBmbipwcQarxUwEUyT880/w0U', NULL, NULL, NULL, 1, 1, 0, '2026-12-15 15:32:20', '2026-12-15 13:28:52', '2026-12-15 15:32:20'),
(36, 'WILMER VARGAS PACIENTE', 'wilmere.vargas@yahoo.com', '$2y$10$OkjsKsetHf9fnYCnFmDZt.pNQOsm3wwGMra/PsgSZw22HaQs5/Wxm', '04244032682', '¿En qué ciudad naciste?', '$2y$10$aFMduitGsCxbvEsUeP9MzujV5h0fR5GXevac7FIL6Hx6o5eG9Sqra', 1, 0, 0, NULL, '2026-12-15 13:39:06', '2026-12-15 13:39:06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user_permissions`
--

CREATE TABLE `user_permissions` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `permission_id` int(10) UNSIGNED NOT NULL,
  `allowed` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user_roles`
--

CREATE TABLE `user_roles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `user_roles`
--

INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES
(1, 1),
(7, 2),
(7, 3),
(11, 7),
(12, 1),
(13, 1),
(14, 7),
(15, 7),
(16, 7),
(17, 7),
(18, 1),
(19, 7),
(20, 7),
(21, 7),
(22, 7),
(23, 7),
(24, 7),
(25, 7),
(27, 7),
(28, 7),
(29, 7),
(30, 7),
(31, 7),
(32, 1),
(33, 1),
(34, 7),
(35, 1),
(36, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` enum('admin','superadmin','operador') DEFAULT 'admin',
  `telefono` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `email`, `password_hash`, `rol`, `telefono`, `created_at`) VALUES
(9, 'Wilmer Vargas', 'wilmere.vargas@gmail.com', 'Kg*1902*', 'admin', NULL, '2026-10-29 01:49:50');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `v_stock_almacen`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `v_stock_almacen` (
`producto_id` int(11)
,`almacen_id` int(11)
,`almacen` varchar(100)
,`stock` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `v_stock_producto`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `v_stock_producto` (
`producto_id` int(11)
,`nombre` varchar(100)
,`sku_base` varchar(64)
,`stock_total` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `v_stock_ubicacion`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `v_stock_ubicacion` (
`producto_id` int(11)
,`ubicacion_id` int(11)
,`almacen_id` int(11)
,`ubicacion_codigo` varchar(50)
,`ruta` varchar(600)
,`cantidad` int(11)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `v_valor_inventario`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `v_valor_inventario` (
`producto_id` int(11)
,`nombre` varchar(100)
,`sku_base` varchar(64)
,`costo` decimal(12,2)
,`precio` decimal(12,2)
,`stock_total` decimal(32,0)
,`valor_costo` decimal(44,2)
,`valor_venta` decimal(44,2)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `v_stock_almacen`
--
DROP TABLE IF EXISTS `v_stock_almacen`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_stock_almacen`  AS SELECT `i`.`producto_id` AS `producto_id`, `u`.`almacen_id` AS `almacen_id`, `a`.`nombre` AS `almacen`, coalesce(sum(`i`.`cantidad`),0) AS `stock` FROM ((`mias_store`.`inventario` `i` join `mias_store`.`ubicaciones` `u` on(`u`.`id` = `i`.`ubicacion_id`)) join `mias_store`.`almacenes` `a` on(`a`.`id` = `u`.`almacen_id`)) GROUP BY `i`.`producto_id`, `u`.`almacen_id`, `a`.`nombre` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `v_stock_producto`
--
DROP TABLE IF EXISTS `v_stock_producto`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_stock_producto`  AS SELECT `p`.`id` AS `producto_id`, `p`.`nombre` AS `nombre`, `p`.`sku_base` AS `sku_base`, coalesce(sum(`i`.`cantidad`),0) AS `stock_total` FROM (`mias_store`.`productos` `p` left join `mias_store`.`inventario` `i` on(`i`.`producto_id` = `p`.`id`)) GROUP BY `p`.`id`, `p`.`nombre`, `p`.`sku_base` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `v_stock_ubicacion`
--
DROP TABLE IF EXISTS `v_stock_ubicacion`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_stock_ubicacion`  AS SELECT `i`.`producto_id` AS `producto_id`, `i`.`ubicacion_id` AS `ubicacion_id`, `u`.`almacen_id` AS `almacen_id`, `u`.`codigo` AS `ubicacion_codigo`, `u`.`ruta` AS `ruta`, `i`.`cantidad` AS `cantidad` FROM (`mias_store`.`inventario` `i` join `mias_store`.`ubicaciones` `u` on(`u`.`id` = `i`.`ubicacion_id`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `v_valor_inventario`
--
DROP TABLE IF EXISTS `v_valor_inventario`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_valor_inventario`  AS SELECT `p`.`id` AS `producto_id`, `p`.`nombre` AS `nombre`, `p`.`sku_base` AS `sku_base`, `p`.`costo` AS `costo`, `p`.`precio` AS `precio`, coalesce(sum(`i`.`cantidad`),0) AS `stock_total`, coalesce(sum(`i`.`cantidad`),0) * `p`.`costo` AS `valor_costo`, coalesce(sum(`i`.`cantidad`),0) * `p`.`precio` AS `valor_venta` FROM (`mias_store`.`productos` `p` left join `mias_store`.`inventario` `i` on(`i`.`producto_id` = `p`.`id`)) GROUP BY `p`.`id`, `p`.`nombre`, `p`.`sku_base`, `p`.`costo`, `p`.`precio` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `almacenes`
--
ALTER TABLE `almacenes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_almacen_codigo` (`codigo`),
  ADD KEY `idx_almacen_estatus` (`idestatus`);

--
-- Indices de la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `carrusel_imagenes`
--
ALTER TABLE `carrusel_imagenes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categorias_ibfk_1` (`idestatus`);

--
-- Indices de la tabla `citas`
--
ALTER TABLE `citas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_citas_fecha` (`fecha`,`hora`),
  ADD KEY `idx_citas_estado` (`estado`),
  ADD KEY `idx_citas_servicio` (`servicio_id`),
  ADD KEY `idx_citas_cliente` (`cliente_id`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `uq_clientes_codigo` (`codigo`),
  ADD KEY `idx_clientes_nombre` (`nombre`),
  ADD KEY `idx_clientes_usuario` (`usuario_id`),
  ADD KEY `idx_clientes_origen` (`origen`);

--
-- Indices de la tabla `cliente_verificaciones`
--
ALTER TABLE `cliente_verificaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cv_email` (`email`),
  ADD KEY `idx_cv_expira` (`expira_at`);

--
-- Indices de la tabla `colores`
--
ALTER TABLE `colores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_color_nombre` (`nombre`),
  ADD KEY `idx_color_estatus` (`idestatus`);

--
-- Indices de la tabla `combos`
--
ALTER TABLE `combos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_combo_sku` (`sku`),
  ADD KEY `idx_combo_estatus` (`idestatus`),
  ADD KEY `idx_combo_nombre` (`nombre`);

--
-- Indices de la tabla `combo_detalle`
--
ALTER TABLE `combo_detalle`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_combo_producto` (`combo_id`,`producto_id`),
  ADD KEY `idx_combo_detalle_combo` (`combo_id`),
  ADD KEY `idx_combo_detalle_producto` (`producto_id`);

--
-- Indices de la tabla `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_compra_numero` (`numero_compra`),
  ADD KEY `idx_compra_proveedor` (`proveedor_id`),
  ADD KEY `idx_compra_almacen` (`almacen_id`),
  ADD KEY `idx_compra_ubicacion` (`ubicacion_id`),
  ADD KEY `idx_compra_estado` (`estado`),
  ADD KEY `idx_compra_fecha` (`fecha_compra`),
  ADD KEY `idx_compra_usuario` (`usuario_id`),
  ADD KEY `fk_compra_procesado_por` (`procesado_por`),
  ADD KEY `fk_compra_anulado_por` (`anulado_por`);

--
-- Indices de la tabla `compra_detalle`
--
ALTER TABLE `compra_detalle`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_compra_detalle_compra` (`compra_id`),
  ADD KEY `idx_compra_detalle_producto` (`producto_id`);

--
-- Indices de la tabla `deudas_cobros`
--
ALTER TABLE `deudas_cobros`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_dc_pedido` (`pedido_id`),
  ADD KEY `idx_dc_cliente` (`cliente_id`),
  ADD KEY `idx_dc_estado` (`estado`),
  ADD KEY `idx_dc_tipo` (`tipo_pago`),
  ADD KEY `idx_dc_vencimiento` (`fecha_vencimiento`);

--
-- Indices de la tabla `dolar`
--
ALTER TABLE `dolar`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empresa_documentos`
--
ALTER TABLE `empresa_documentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_empresa_documentos_tipo` (`tipo`),
  ADD KEY `idx_empresa_documentos_registro` (`registro_id`);

--
-- Indices de la tabla `empresa_registros_mercantiles`
--
ALTER TABLE `empresa_registros_mercantiles`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `estatus`
--
ALTER TABLE `estatus`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `hero_media`
--
ALTER TABLE `hero_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_hero_media_estado` (`idestatus`,`orden`);

--
-- Indices de la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_inventario_producto_ubicacion` (`producto_id`,`ubicacion_id`),
  ADD KEY `idx_inventario_ubicacion` (`ubicacion_id`);

--
-- Indices de la tabla `items_carrito`
--
ALTER TABLE `items_carrito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producto_id` (`producto_id`),
  ADD KEY `items_carrito_ibfk_3` (`carrito_id`);

--
-- Indices de la tabla `items_pedido`
--
ALTER TABLE `items_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `marcas_ibfk_1` (`idestatus`);

--
-- Indices de la tabla `modelos`
--
ALTER TABLE `modelos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_modelo_marca_nombre` (`idmarca`,`nombre`),
  ADD KEY `idx_modelo_estatus` (`idestatus`);

--
-- Indices de la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_mov_producto` (`producto_id`,`created_at`),
  ADD KEY `idx_mov_almacen_origen` (`almacen_origen_id`),
  ADD KEY `idx_mov_almacen_destino` (`almacen_destino_id`),
  ADD KEY `idx_mov_tipo` (`tipo`,`created_at`),
  ADD KEY `fk_mov_ubicacion_origen` (`ubicacion_origen_id`),
  ADD KEY `fk_mov_ubicacion_destino` (`ubicacion_destino_id`),
  ADD KEY `fk_mov_usuario` (`usuario_id`),
  ADD KEY `idx_mov_origen` (`origen_tipo`,`origen_id`);

--
-- Indices de la tabla `notificaciones_cliente`
--
ALTER TABLE `notificaciones_cliente`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notif_usuario` (`usuario_id`,`leida`),
  ADD KEY `idx_notif_pedido` (`pedido_id`);

--
-- Indices de la tabla `notificaciones_panel`
--
ALTER TABLE `notificaciones_panel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_np_tipo` (`tipo`),
  ADD KEY `idx_np_created` (`created_at`),
  ADD KEY `idx_np_pedido` (`pedido_id`);

--
-- Indices de la tabla `notificaciones_panel_lecturas`
--
ALTER TABLE `notificaciones_panel_lecturas`
  ADD PRIMARY KEY (`notificacion_id`,`usuario_id`),
  ADD KEY `idx_npl_usuario` (`usuario_id`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_pedidos_numero` (`numero_pedido`),
  ADD KEY `idx_pedidos_cliente` (`cliente_id`),
  ADD KEY `idx_pedidos_estado` (`estado`),
  ADD KEY `idx_pedidos_fecha` (`fecha_pedido`);

--
-- Indices de la tabla `pedidos_pagos_legado`
--
ALTER TABLE `pedidos_pagos_legado`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ppl_pedido` (`pedido_id`);

--
-- Indices de la tabla `pedido_cuotas_legado`
--
ALTER TABLE `pedido_cuotas_legado`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pedido_cuotas_pedido` (`pedido_id`);

--
-- Indices de la tabla `pedido_detalle`
--
ALTER TABLE `pedido_detalle`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pdet_pedido` (`pedido_id`),
  ADD KEY `idx_pdet_producto` (`producto_id`),
  ADD KEY `fk_pdet_almacen` (`almacen_id`),
  ADD KEY `fk_pdet_ubicacion` (`ubicacion_id`);

--
-- Indices de la tabla `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_permissions_code` (`code`),
  ADD KEY `idx_permissions_module` (`module`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_producto_sku_base` (`sku_base`),
  ADD UNIQUE KEY `uq_producto_codigo_barras` (`codigo_barras`),
  ADD UNIQUE KEY `uq_producto_codigo_detalle` (`codigo_detalle`),
  ADD KEY `productos_ibfk_1` (`idcategoria`),
  ADD KEY `productos_ibfk_2` (`idsubcategoria`),
  ADD KEY `productos_ibfk_3` (`idmarca`),
  ADD KEY `productos_ibfk_4` (`idestatus`),
  ADD KEY `idx_producto_modelo` (`idmodelo`),
  ADD KEY `idx_producto_color` (`idcolor`),
  ADD KEY `idx_producto_talla` (`idtalla`),
  ADD KEY `idx_producto_base` (`producto_base_id`),
  ADD KEY `idx_productos_idunidad` (`idunidad`),
  ADD KEY `idx_producto_es_base` (`es_base`),
  ADD KEY `idx_producto_codigo_producto` (`codigo_producto`);

--
-- Indices de la tabla `producto_almacen`
--
ALTER TABLE `producto_almacen`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_producto_almacen` (`producto_id`,`almacen_id`),
  ADD UNIQUE KEY `uq_sku_almacen` (`sku_almacen`),
  ADD KEY `idx_pa_almacen` (`almacen_id`),
  ADD KEY `idx_pa_ubicacion` (`ubicacion_preferida_id`),
  ADD KEY `idx_pa_estatus` (`idestatus`);

--
-- Indices de la tabla `producto_detalles`
--
ALTER TABLE `producto_detalles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pd_producto` (`producto_id`),
  ADD KEY `idx_pd_sku` (`sku`),
  ADD KEY `idx_pd_estatus` (`idestatus`),
  ADD KEY `idx_pd_legacy` (`legacy_producto_id`);

--
-- Indices de la tabla `producto_imagenes`
--
ALTER TABLE `producto_imagenes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pi_producto` (`producto_id`,`orden`);

--
-- Indices de la tabla `producto_resenas`
--
ALTER TABLE `producto_resenas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_resena_producto` (`producto_id`,`idestatus`),
  ADD KEY `idx_resena_cliente` (`cliente_id`),
  ADD KEY `idx_resena_tipo` (`tipo`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_proveedor_codigo` (`codigo`),
  ADD KEY `idx_proveedor_nombre` (`nombre`),
  ADD KEY `idx_proveedor_rif` (`rif`),
  ADD KEY `idx_proveedor_estatus` (`idestatus`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_roles_name` (`name`);

--
-- Indices de la tabla `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `idx_role_permissions_permission` (`permission_id`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_servicios_categoria` (`idcategoria`),
  ADD KEY `idx_servicios_estatus` (`idestatus`);

--
-- Indices de la tabla `servicio_categorias`
--
ALTER TABLE `servicio_categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `subcategorias`
--
ALTER TABLE `subcategorias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subcategorias_ibfk_1` (`idcategoria`),
  ADD KEY `subcategorias_ibfk_2` (`idestatus`);

--
-- Indices de la tabla `tallas`
--
ALTER TABLE `tallas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_talla_tipo_nombre` (`tipo`,`nombre`),
  ADD KEY `idx_talla_estatus` (`idestatus`);

--
-- Indices de la tabla `tasas_cambio`
--
ALTER TABLE `tasas_cambio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tasa_moneda_base` (`moneda_base`),
  ADD KEY `idx_tasa_vigente` (`vigente_desde`),
  ADD KEY `idx_tasa_par_fecha` (`moneda`,`moneda_base`,`vigente_desde`);

--
-- Indices de la tabla `testimonios_clientes`
--
ALTER TABLE `testimonios_clientes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_testimonio_estatus` (`idestatus`);

--
-- Indices de la tabla `tipos_ubicacion`
--
ALTER TABLE `tipos_ubicacion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_tipo_ubicacion_nombre` (`nombre`),
  ADD KEY `fk_tipo_ubicacion_estatus` (`idestatus`),
  ADD KEY `idx_tipo_ubicacion_orden` (`orden`);

--
-- Indices de la tabla `ubicaciones`
--
ALTER TABLE `ubicaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ubicacion_almacen_codigo` (`almacen_id`,`codigo`),
  ADD UNIQUE KEY `uq_ubicacion_ruta` (`almacen_id`,`general`,`area`,`zona`,`sector`,`pasillo`,`estante`,`nivel`,`posicion`,`caja`,`vitrina`),
  ADD KEY `idx_ubicacion_tipo` (`idtipo_ubicacion`),
  ADD KEY `idx_ubicacion_estatus` (`idestatus`),
  ADD KEY `idx_ubicacion_ruta` (`ruta`);

--
-- Indices de la tabla `unidades`
--
ALTER TABLE `unidades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_unidades_nombre` (`nombre`),
  ADD UNIQUE KEY `uq_unidades_abreviatura` (`abreviatura`),
  ADD KEY `idx_unidades_estatus` (`idestatus`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD KEY `idx_users_active` (`is_active`),
  ADD KEY `idx_users_superuser` (`is_superuser`);

--
-- Indices de la tabla `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`user_id`,`permission_id`),
  ADD KEY `idx_user_permissions_permission` (`permission_id`);

--
-- Indices de la tabla `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`user_id`,`role_id`),
  ADD KEY `idx_user_roles_role` (`role_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `almacenes`
--
ALTER TABLE `almacenes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de la tabla `carritos`
--
ALTER TABLE `carritos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `carrusel_imagenes`
--
ALTER TABLE `carrusel_imagenes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `citas`
--
ALTER TABLE `citas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT de la tabla `cliente_verificaciones`
--
ALTER TABLE `cliente_verificaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de la tabla `combos`
--
ALTER TABLE `combos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `combo_detalle`
--
ALTER TABLE `combo_detalle`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT de la tabla `compras`
--
ALTER TABLE `compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT de la tabla `compra_detalle`
--
ALTER TABLE `compra_detalle`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT de la tabla `deudas_cobros`
--
ALTER TABLE `deudas_cobros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=172;

--
-- AUTO_INCREMENT de la tabla `dolar`
--
ALTER TABLE `dolar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `empresa_documentos`
--
ALTER TABLE `empresa_documentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `empresa_registros_mercantiles`
--
ALTER TABLE `empresa_registros_mercantiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `estatus`
--
ALTER TABLE `estatus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `hero_media`
--
ALTER TABLE `hero_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `inventario`
--
ALTER TABLE `inventario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=620;

--
-- AUTO_INCREMENT de la tabla `items_carrito`
--
ALTER TABLE `items_carrito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `items_pedido`
--
ALTER TABLE `items_pedido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de la tabla `marcas`
--
ALTER TABLE `marcas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT de la tabla `modelos`
--
ALTER TABLE `modelos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=850;

--
-- AUTO_INCREMENT de la tabla `notificaciones_cliente`
--
ALTER TABLE `notificaciones_cliente`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `notificaciones_panel`
--
ALTER TABLE `notificaciones_panel`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=221;

--
-- AUTO_INCREMENT de la tabla `pedidos_pagos_legado`
--
ALTER TABLE `pedidos_pagos_legado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `pedido_cuotas_legado`
--
ALTER TABLE `pedido_cuotas_legado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de la tabla `pedido_detalle`
--
ALTER TABLE `pedido_detalle`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT de la tabla `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=191210;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=649;

--
-- AUTO_INCREMENT de la tabla `producto_almacen`
--
ALTER TABLE `producto_almacen`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=833;

--
-- AUTO_INCREMENT de la tabla `producto_detalles`
--
ALTER TABLE `producto_detalles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=758;

--
-- AUTO_INCREMENT de la tabla `producto_imagenes`
--
ALTER TABLE `producto_imagenes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `producto_resenas`
--
ALTER TABLE `producto_resenas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10005;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `servicio_categorias`
--
ALTER TABLE `servicio_categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `subcategorias`
--
ALTER TABLE `subcategorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de la tabla `tallas`
--
ALTER TABLE `tallas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `tasas_cambio`
--
ALTER TABLE `tasas_cambio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- AUTO_INCREMENT de la tabla `testimonios_clientes`
--
ALTER TABLE `testimonios_clientes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tipos_ubicacion`
--
ALTER TABLE `tipos_ubicacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=711;

--
-- AUTO_INCREMENT de la tabla `ubicaciones`
--
ALTER TABLE `ubicaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `almacenes`
--
ALTER TABLE `almacenes`
  ADD CONSTRAINT `fk_almacen_estatus` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`);

--
-- Filtros para la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD CONSTRAINT `categorias_ibfk_1` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`);

--
-- Filtros para la tabla `colores`
--
ALTER TABLE `colores`
  ADD CONSTRAINT `fk_color_estatus` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`);

--
-- Filtros para la tabla `combos`
--
ALTER TABLE `combos`
  ADD CONSTRAINT `fk_combo_estatus` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`);

--
-- Filtros para la tabla `combo_detalle`
--
ALTER TABLE `combo_detalle`
  ADD CONSTRAINT `fk_combo_detalle_combo` FOREIGN KEY (`combo_id`) REFERENCES `combos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_combo_detalle_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `fk_compra_almacen` FOREIGN KEY (`almacen_id`) REFERENCES `almacenes` (`id`),
  ADD CONSTRAINT `fk_compra_anulado_por` FOREIGN KEY (`anulado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_compra_procesado_por` FOREIGN KEY (`procesado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_compra_proveedor` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`),
  ADD CONSTRAINT `fk_compra_ubicacion` FOREIGN KEY (`ubicacion_id`) REFERENCES `ubicaciones` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `compra_detalle`
--
ALTER TABLE `compra_detalle`
  ADD CONSTRAINT `fk_cdet_detalle` FOREIGN KEY (`producto_id`) REFERENCES `producto_detalles` (`id`),
  ADD CONSTRAINT `fk_compra_detalle_compra` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD CONSTRAINT `fk_inv_detalle` FOREIGN KEY (`producto_id`) REFERENCES `producto_detalles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_inventario_ubicacion` FOREIGN KEY (`ubicacion_id`) REFERENCES `ubicaciones` (`id`);

--
-- Filtros para la tabla `items_carrito`
--
ALTER TABLE `items_carrito`
  ADD CONSTRAINT `items_carrito_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `items_carrito_ibfk_3` FOREIGN KEY (`carrito_id`) REFERENCES `carritos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `items_pedido`
--
ALTER TABLE `items_pedido`
  ADD CONSTRAINT `items_pedido_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `items_pedido_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD CONSTRAINT `marcas_ibfk_1` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`);

--
-- Filtros para la tabla `modelos`
--
ALTER TABLE `modelos`
  ADD CONSTRAINT `fk_modelo_estatus` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`),
  ADD CONSTRAINT `fk_modelo_marca` FOREIGN KEY (`idmarca`) REFERENCES `marcas` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  ADD CONSTRAINT `fk_mov_almacen_destino` FOREIGN KEY (`almacen_destino_id`) REFERENCES `almacenes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_mov_almacen_origen` FOREIGN KEY (`almacen_origen_id`) REFERENCES `almacenes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_mov_detalle` FOREIGN KEY (`producto_id`) REFERENCES `producto_detalles` (`id`),
  ADD CONSTRAINT `fk_mov_ubicacion_destino` FOREIGN KEY (`ubicacion_destino_id`) REFERENCES `ubicaciones` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_mov_ubicacion_origen` FOREIGN KEY (`ubicacion_origen_id`) REFERENCES `ubicaciones` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_mov_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `pedido_cuotas_legado`
--
ALTER TABLE `pedido_cuotas_legado`
  ADD CONSTRAINT `fk_pedido_cuotas_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pedido_detalle`
--
ALTER TABLE `pedido_detalle`
  ADD CONSTRAINT `fk_pdet_almacen` FOREIGN KEY (`almacen_id`) REFERENCES `almacenes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pdet_detalle` FOREIGN KEY (`producto_id`) REFERENCES `producto_detalles` (`id`),
  ADD CONSTRAINT `fk_pdet_pedido` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pdet_ubicacion` FOREIGN KEY (`ubicacion_id`) REFERENCES `ubicaciones` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_base` FOREIGN KEY (`producto_base_id`) REFERENCES `productos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_producto_color` FOREIGN KEY (`idcolor`) REFERENCES `colores` (`id`),
  ADD CONSTRAINT `fk_producto_modelo` FOREIGN KEY (`idmodelo`) REFERENCES `modelos` (`id`),
  ADD CONSTRAINT `fk_producto_talla` FOREIGN KEY (`idtalla`) REFERENCES `tallas` (`id`),
  ADD CONSTRAINT `fk_productos_unidad` FOREIGN KEY (`idunidad`) REFERENCES `unidades` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`idcategoria`) REFERENCES `categorias` (`id`),
  ADD CONSTRAINT `productos_ibfk_2` FOREIGN KEY (`idsubcategoria`) REFERENCES `subcategorias` (`id`),
  ADD CONSTRAINT `productos_ibfk_3` FOREIGN KEY (`idmarca`) REFERENCES `marcas` (`id`),
  ADD CONSTRAINT `productos_ibfk_4` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`);

--
-- Filtros para la tabla `producto_almacen`
--
ALTER TABLE `producto_almacen`
  ADD CONSTRAINT `fk_pa_almacen` FOREIGN KEY (`almacen_id`) REFERENCES `almacenes` (`id`),
  ADD CONSTRAINT `fk_pa_detalle` FOREIGN KEY (`producto_id`) REFERENCES `producto_detalles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pa_estatus` FOREIGN KEY (`idestatus`) REFERENCES `estatus` (`id`),
  ADD CONSTRAINT `fk_pa_ubicacion` FOREIGN KEY (`ubicacion_preferida_id`) REFERENCES `ubicaciones` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD CONSTRAINT `fk_servicios_categoria` FOREIGN KEY (`idcategoria`) REFERENCES `servicio_categorias` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
