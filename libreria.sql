-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 06-11-2025 a las 00:31:11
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
-- Base de datos: `libreria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `articulos`
--

CREATE TABLE `articulos` (
  `Codigo_Articulo` varchar(8) COLLATE utf8mb4_spanish_ci NOT NULL,
  `Articulo` varchar(100) COLLATE utf8mb4_spanish_ci NOT NULL,
  `Precio` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `articulos`
--

INSERT INTO `articulos` (`Codigo_Articulo`, `Articulo`, `Precio`) VALUES
('1-0023 D', 'AURICULARES', 175),
('2-0023 D', 'TECLADO', 245);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `Numero_Cliente` int NOT NULL,
  `Apellido_Cliente` varchar(60) COLLATE utf8mb4_spanish_ci NOT NULL,
  `Nombre_Cliente` varchar(120) COLLATE utf8mb4_spanish_ci NOT NULL,
  `Calle` varchar(60) COLLATE utf8mb4_spanish_ci NOT NULL,
  `Numero_Calle` int NOT NULL,
  `Codigo_Postal` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`Numero_Cliente`, `Apellido_Cliente`, `Nombre_Cliente`, `Calle`, `Numero_Calle`, `Codigo_Postal`) VALUES
(7, 'RODRIGUEZ', 'LUIS', 'CASEROS', 21, 2900),
(8, 'BENITEZ', 'MARÍA SOLEDAD', 'STRAUSS', 1205, 2700);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_factura`
--

CREATE TABLE `detalle_factura` (
  `Numero_Factura` int NOT NULL,
  `Item_Factura` int NOT NULL,
  `Codigo_Articulo` varchar(8) COLLATE utf8mb4_spanish_ci NOT NULL,
  `Unidades` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `detalle_factura`
--

INSERT INTO `detalle_factura` (`Numero_Factura`, `Item_Factura`, `Codigo_Articulo`, `Unidades`) VALUES
(597, 7, '1-0023 D', 2),
(598, 22, '2-0023 D', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturas`
--

CREATE TABLE `facturas` (
  `Numero_Factura` int NOT NULL,
  `Fecha` date NOT NULL,
  `Numero_Cliente` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `facturas`
--

INSERT INTO `facturas` (`Numero_Factura`, `Fecha`, `Numero_Cliente`) VALUES
(597, '2025-11-04', 8),
(598, '2025-11-05', 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `localidades`
--

CREATE TABLE `localidades` (
  `Codigo_postal` int NOT NULL,
  `Localidad` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `localidades`
--

INSERT INTO `localidades` (`Codigo_postal`, `Localidad`) VALUES
(2700, 'PERGAMINO'),
(2900, 'SAN NICOLÁS');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `articulos`
--
ALTER TABLE `articulos`
  ADD PRIMARY KEY (`Codigo_Articulo`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`Numero_Cliente`),
  ADD KEY `fk_cp` (`Codigo_Postal`);

--
-- Indices de la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  ADD PRIMARY KEY (`Numero_Factura`,`Item_Factura`),
  ADD KEY `fk_articulo` (`Codigo_Articulo`);

--
-- Indices de la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD PRIMARY KEY (`Numero_Factura`),
  ADD KEY `fk_cliente` (`Numero_Cliente`);

--
-- Indices de la tabla `localidades`
--
ALTER TABLE `localidades`
  ADD PRIMARY KEY (`Codigo_postal`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD CONSTRAINT `fk_cp` FOREIGN KEY (`Codigo_Postal`) REFERENCES `localidades` (`Codigo_postal`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Filtros para la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  ADD CONSTRAINT `fk_articulo` FOREIGN KEY (`Codigo_Articulo`) REFERENCES `articulos` (`Codigo_Articulo`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_factura` FOREIGN KEY (`Numero_Factura`) REFERENCES `facturas` (`Numero_Factura`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Filtros para la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD CONSTRAINT `fk_cliente` FOREIGN KEY (`Numero_Cliente`) REFERENCES `clientes` (`Numero_Cliente`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
