-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 06-11-2025 a las 03:57:23
-- Versión del servidor: 8.0.44
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `aerolinea`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `avion`
--

CREATE TABLE `avion` (
  `codigo` int NOT NULL,
  `marca` varchar(50) COLLATE utf8mb4_spanish_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `avion`
--

INSERT INTO `avion` (`codigo`, `marca`, `estado`) VALUES
(101, 'Boeing 737', 'Operativo\''),
(102, 'Airbus A320', 'Mantenimiento'),
(103, 'Embraer E190', 'Operativo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `codigo` int NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_spanish_ci NOT NULL,
  `apellido` varchar(50) COLLATE utf8mb4_spanish_ci NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `tipo` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `usuario` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`codigo`, `nombre`, `apellido`, `fecha_nacimiento`, `tipo`, `usuario`) VALUES
(1, 'Juan', 'Perez', '2018-11-02', 'Frecuente', 'jperez'),
(2, 'Maria', 'Gomez', '2017-11-14', 'Ocasional', 'mgomez'),
(3, 'Luis', 'Sosa', '2016-11-07', 'Frecuente', 'lsosa'),
(4, 'Ana', 'Torres', '2018-11-19', 'Ocasional', 'atorres'),
(5, 'Luciano', 'Mendez', '2021-11-07', 'Frecuente', 'lumendez');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `clientes_ordenados`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `clientes_ordenados` (
`apellido` varchar(50)
,`codigo` int
,`fecha_nacimiento` date
,`nombre` varchar(50)
,`tipo` varchar(20)
,`usuario` varchar(20)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `destinos`
--

CREATE TABLE `destinos` (
  `id_destino` int NOT NULL,
  `id_horario` int NOT NULL,
  `nombre` varchar(60) COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `destinos`
--

INSERT INTO `destinos` (`id_destino`, `id_horario`, `nombre`) VALUES
(501, 1, 'Buenos Aires'),
(502, 2, 'Santiago de Chile'),
(503, 3, 'Madrid'),
(504, 4, 'Miami');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios`
--

CREATE TABLE `horarios` (
  `id_horario` int NOT NULL,
  `hora_vuelo` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `horarios`
--

INSERT INTO `horarios` (`id_horario`, `hora_vuelo`) VALUES
(1, '08:00:00'),
(2, '14:30:00'),
(3, '20:45:00'),
(4, '06:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas`
--

CREATE TABLE `reservas` (
  `id_reserva` int NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `id_vuelo` int NOT NULL,
  `codigo_cliente` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `reservas`
--

INSERT INTO `reservas` (`id_reserva`, `estado`, `id_vuelo`, `codigo_cliente`) VALUES
(20001, 'Confirmada', 1001, 1),
(20002, 'Pendiente', 1002, 2),
(20003, 'Confirmada', 1003, 3),
(20004, 'Confirmada', 1004, 4),
(20005, 'Confirmada', 1001, 5),
(20006, 'Cancelada', 1002, 1),
(20007, 'Confirmada', 1004, 3),
(20008, 'Pendiente', 1005, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vuelos`
--

CREATE TABLE `vuelos` (
  `id_vuelo` int NOT NULL,
  `disponibilidad` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `tipo_vuelo` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `codigo_avion` int NOT NULL,
  `id_destino` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `vuelos`
--

INSERT INTO `vuelos` (`id_vuelo`, `disponibilidad`, `tipo_vuelo`, `codigo_avion`, `id_destino`) VALUES
(1001, 'Disponible', 'Nacional', 101, 501),
(1002, 'Disponible', 'Internacional', 102, 502),
(1003, 'Agotado', 'Internacional', 103, 503),
(1004, 'Disponible', 'Internacional', 101, 504),
(1005, 'Disponible', 'Nacional', 103, 501);

-- --------------------------------------------------------

--
-- Estructura para la vista `clientes_ordenados`
--
DROP TABLE IF EXISTS `clientes_ordenados`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `clientes_ordenados`  AS SELECT `clientes`.`codigo` AS `codigo`, `clientes`.`nombre` AS `nombre`, `clientes`.`apellido` AS `apellido`, `clientes`.`fecha_nacimiento` AS `fecha_nacimiento`, `clientes`.`tipo` AS `tipo`, `clientes`.`usuario` AS `usuario` FROM `clientes` ORDER BY `clientes`.`apellido` ASC, `clientes`.`nombre` ASC ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `avion`
--
ALTER TABLE `avion`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`codigo`),
  ADD UNIQUE KEY `idx_apellido_nombre` (`apellido`,`nombre`),
  ADD KEY `nombre` (`nombre`,`apellido`);

--
-- Indices de la tabla `destinos`
--
ALTER TABLE `destinos`
  ADD PRIMARY KEY (`id_destino`,`id_horario`),
  ADD KEY `fk_destinos_horarios` (`id_horario`);

--
-- Indices de la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD PRIMARY KEY (`id_horario`);

--
-- Indices de la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id_reserva`),
  ADD KEY `fk_reservas_vuelos` (`id_vuelo`),
  ADD KEY `fk_reservas_clientes` (`codigo_cliente`);

--
-- Indices de la tabla `vuelos`
--
ALTER TABLE `vuelos`
  ADD PRIMARY KEY (`id_vuelo`),
  ADD KEY `fk-m` (`codigo_avion`),
  ADD KEY `fk_vuelos_destinos` (`id_destino`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `destinos`
--
ALTER TABLE `destinos`
  ADD CONSTRAINT `fk_destinos_horarios` FOREIGN KEY (`id_horario`) REFERENCES `horarios` (`id_horario`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Filtros para la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `fk_reservas_clientes` FOREIGN KEY (`codigo_cliente`) REFERENCES `clientes` (`codigo`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_reservas_vuelos` FOREIGN KEY (`id_vuelo`) REFERENCES `vuelos` (`id_vuelo`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Filtros para la tabla `vuelos`
--
ALTER TABLE `vuelos`
  ADD CONSTRAINT `fk_vuelos_avion` FOREIGN KEY (`codigo_avion`) REFERENCES `avion` (`codigo`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_vuelos_destinos` FOREIGN KEY (`id_destino`) REFERENCES `destinos` (`id_destino`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
