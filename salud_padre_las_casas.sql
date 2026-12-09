-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 07-12-2026 a las 23:14:38
-- Versión del servidor: 8.4.7
-- Versión de PHP: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `salud_padre_las_casas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE IF NOT EXISTS `audit_logs` (
  `id_log` int NOT NULL AUTO_INCREMENT,
  `id_solicitud` int DEFAULT NULL,
  `accion` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `detalles` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `origen` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT 'SISTEMA',
  `fecha_evento` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_log`),
  KEY `fk_audit_solicitud` (`id_solicitud`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `encuestas_satisfaccion`
--

DROP TABLE IF EXISTS `encuestas_satisfaccion`;
CREATE TABLE IF NOT EXISTS `encuestas_satisfaccion` (
  `id_encuesta` int NOT NULL AUTO_INCREMENT,
  `valoracion_csat` int NOT NULL,
  `comentario` text COLLATE utf8mb4_unicode_ci,
  `id_cesfam` int DEFAULT NULL,
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_encuesta`),
  KEY `fk_encuestas_cesfam` (`id_cesfam`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `encuestas_satisfaccion`
--

INSERT INTO `encuestas_satisfaccion` (`id_encuesta`, `valoracion_csat`, `comentario`, `id_cesfam`, `fecha_registro`) VALUES
(1, 5, 'Excelente atención en farmacia y toma de horas.', 1, '2026-12-06 22:26:00'),
(2, 4, 'Buena resolución, aunque hubo espera en admisión.', 2, '2026-12-06 22:26:00'),
(3, 5, 'Muy amables los profesionales del centro.', 3, '2026-12-06 22:26:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `establecimientos`
--

DROP TABLE IF EXISTS `establecimientos`;
CREATE TABLE IF NOT EXISTS `establecimientos` (
  `id_cesfam` int NOT NULL AUTO_INCREMENT,
  `nombre_cesfam` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_establecimiento` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT 'CESFAM',
  `comuna` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT 'Padre Las Casas',
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_cesfam`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `establecimientos`
--

INSERT INTO `establecimientos` (`id_cesfam`, `nombre_cesfam`, `tipo_establecimiento`, `comuna`, `activo`) VALUES
(1, 'CESFAM Eduardo Barroso', 'CESFAM', 'Padre Las Casas', 1),
(2, 'CESFAM Conunhueno', 'CESFAM', 'Padre Las Casas', 1),
(3, 'CESFAM Las Colinas', 'CESFAM', 'Padre Las Casas', 1),
(4, 'CECOSF Padre Las Casas', 'CECOSF', 'Padre Las Casas', 1),
(5, 'SAR Conunhueno', 'SAR', 'Padre Las Casas', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre_rol` (`nombre_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre_rol`, `descripcion`) VALUES
(1, 'Administrador', 'Acceso total al sistema, usuarios y auditoría'),
(2, 'Gestor OIRS', 'Gestión, seguimiento y respuesta a solicitudes OIRS'),
(3, 'Directivo Salud', 'Visualización de indicadores CSAT y reportes comunales');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitudes_oirs`
--

DROP TABLE IF EXISTS `solicitudes_oirs`;
CREATE TABLE IF NOT EXISTS `solicitudes_oirs` (
  `id_solicitud` int NOT NULL AUTO_INCREMENT,
  `codigo_seguimiento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_requerimiento` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Ingresada',
  `fecha_ingreso` datetime DEFAULT CURRENT_TIMESTAMP,
  `fecha_limite` datetime NOT NULL,
  `id_cesfam` int NOT NULL,
  `rut_solicitante_cifrado` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_solicitante` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo_solicitante` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `respuesta_oirs` text COLLATE utf8mb4_unicode_ci,
  `fecha_respuesta` datetime DEFAULT NULL,
  PRIMARY KEY (`id_solicitud`),
  UNIQUE KEY `codigo_seguimiento` (`codigo_seguimiento`),
  KEY `fk_oirs_cesfam` (`id_cesfam`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre_completo` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_rol` int NOT NULL,
  `id_cesfam` int DEFAULT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `creado_en` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo` (`correo`),
  KEY `fk_usuarios_rol` (`id_rol`),
  KEY `fk_usuarios_cesfam` (`id_cesfam`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre_completo`, `correo`, `password_hash`, `id_rol`, `id_cesfam`, `activo`, `creado_en`) VALUES
(1, 'Administrador DSM', 'admin@saludplc.cl', 'admin123', 1, 1, 1, '2026-12-06 22:26:00'),
(2, 'Encargada OIRS', 'oirs@saludplc.cl', 'oirs123', 2, 1, 1, '2026-12-06 22:26:00');

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_solicitud` FOREIGN KEY (`id_solicitud`) REFERENCES `solicitudes_oirs` (`id_solicitud`) ON DELETE SET NULL;

--
-- Filtros para la tabla `encuestas_satisfaccion`
--
ALTER TABLE `encuestas_satisfaccion`
  ADD CONSTRAINT `fk_encuestas_cesfam` FOREIGN KEY (`id_cesfam`) REFERENCES `establecimientos` (`id_cesfam`);

--
-- Filtros para la tabla `solicitudes_oirs`
--
ALTER TABLE `solicitudes_oirs`
  ADD CONSTRAINT `fk_oirs_cesfam` FOREIGN KEY (`id_cesfam`) REFERENCES `establecimientos` (`id_cesfam`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `fk_usuarios_cesfam` FOREIGN KEY (`id_cesfam`) REFERENCES `establecimientos` (`id_cesfam`),
  ADD CONSTRAINT `fk_usuarios_rol` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
