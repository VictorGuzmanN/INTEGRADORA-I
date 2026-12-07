-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 05:49 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sircra_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `administrador`
--

CREATE TABLE `administrador` (
  `id_admin` int(2) NOT NULL,
  `usuario` text NOT NULL,
  `contrasena` varchar(20) NOT NULL,
  `privilegios` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `administrador`
--

INSERT INTO `administrador` (`id_admin`, `usuario`, `contrasena`, `privilegios`) VALUES
(1, 'admin', '1234', 'Total'),
(16, 'LUIS', '123', 'Doctor'),
(17, 'VICTOR', '2807', 'Paciente'),
(18, 'LUIS1', '1', 'Doctor'),
(19, 'JAIME', '1', 'Doctor'),
(20, 'Bonnie', '1234', 'Total'),
(21, 'angel', '1234', 'Doctor'),
(22, 'yo', '12345', 'Total');

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `id_doctor` int(2) NOT NULL,
  `nombre` text NOT NULL,
  `apellido1` text NOT NULL,
  `apellido2` text DEFAULT NULL,
  `especialidad` text NOT NULL,
  `numero_cedula` varchar(30) NOT NULL,
  `telefono` varchar(12) DEFAULT NULL,
  `calle` text DEFAULT NULL,
  `numero` int(4) DEFAULT NULL,
  `colonia` text DEFAULT NULL,
  `ciudad` text DEFAULT NULL,
  `estado` text DEFAULT NULL,
  `codigo_postal` int(7) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctor`
--

INSERT INTO `doctor` (`id_doctor`, `nombre`, `apellido1`, `apellido2`, `especialidad`, `numero_cedula`, `telefono`, `calle`, `numero`, `colonia`, `ciudad`, `estado`, `codigo_postal`) VALUES
(4, 'LUIS', 'Por definir', 'None', 'General', 'CED-LUIS', 'None', '', 0, '', 'DURANGO', '', 0),
(5, 'LUIS', 'MARIN', 'LEON', 'X', 'CEDEIAM', '123456789', NULL, NULL, NULL, 'DURANGO', NULL, NULL),
(6, '1234', '234', '543', '23', 'JNS7', 'HOLA', NULL, NULL, NULL, '23', NULL, NULL),
(9, 'Bonnie', 'Padilla', '', 'no tengo', 'tampocotengo', '6771135467', '', 0, '', 'queti', '', 0),
(10, 'capi', 'franco', 'paez', 'neurocirujano', '12', '1234567890', '', 0, '', 'azul', '', 0),
(11, 'Saulo', 'Rios', 'Paez', 'neurocirugia', '12341789', '1234567890', '', 0, '', 'Durango', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `paciente`
--

CREATE TABLE `paciente` (
  `id_paciente` int(2) NOT NULL,
  `nombre` text NOT NULL,
  `apellido1` text NOT NULL,
  `apellido2` text DEFAULT NULL,
  `telefono` varchar(12) NOT NULL,
  `calle` text DEFAULT NULL,
  `numero` int(3) DEFAULT NULL,
  `colonia` text DEFAULT NULL,
  `ciudad` text DEFAULT NULL,
  `estado` text DEFAULT NULL,
  `codigo_postal` int(7) DEFAULT NULL,
  `tipo_sangre` varchar(3) NOT NULL,
  `alergias` text DEFAULT NULL,
  `estado_paciente` varchar(30) DEFAULT 'Registrado'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `paciente`
--

INSERT INTO `paciente` (`id_paciente`, `nombre`, `apellido1`, `apellido2`, `telefono`, `calle`, `numero`, `colonia`, `ciudad`, `estado`, `codigo_postal`, `tipo_sangre`, `alergias`, `estado_paciente`) VALUES
(9, 'ANA', 'RUIZ', 'SARABIA', '1234567890', '', 0, '', '', '', 0, 'A+', 'NINGUNA', 'En_Tratamiento'),
(11, 'Bonnie', 'Padilla', '', '6771135465', '', 0, '', '', '', 0, 'O+', 'quien sabe', 'En_Tratamiento'),
(12, 'angel', 'mendoza', 'lean', '1234567890', '', 0, '', '', '', 0, 'A-', 'vih', 'En_Tratamiento');

-- --------------------------------------------------------

--
-- Table structure for table `tratamiento`
--

CREATE TABLE `tratamiento` (
  `id_tratamiento` int(2) NOT NULL,
  `id_doctor` int(2) NOT NULL,
  `id_paciente` int(2) NOT NULL,
  `fecha` date NOT NULL,
  `hora` varchar(7) NOT NULL,
  `tratamiento` varchar(150) NOT NULL,
  `diagnostico_inicial` text NOT NULL,
  `fecha_entrada` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tratamiento`
--

INSERT INTO `tratamiento` (`id_tratamiento`, `id_doctor`, `id_paciente`, `fecha`, `hora`, `tratamiento`, `diagnostico_inicial`, `fecha_entrada`) VALUES
(4, 5, 9, '2026-11-23', '10:00', 'CTCYC', 'JNUI', '2026-11-23'),
(6, 9, 11, '2026-11-26', '13:00', 'inyeccion letal', 'loquisima', '2026-11-26'),
(7, 10, 12, '2026-11-27', '10:00', 'patracetamol', 'gripa', '2026-11-27'),
(8, 9, 12, '2026-11-27', '10:30', 'Medicamento Valsan', 'insuficiencia venosa', '2026-11-27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `administrador`
--
ALTER TABLE `administrador`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `usuario` (`usuario`) USING HASH;

--
-- Indexes for table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`id_doctor`),
  ADD UNIQUE KEY `numero_cedula` (`numero_cedula`);

--
-- Indexes for table `paciente`
--
ALTER TABLE `paciente`
  ADD PRIMARY KEY (`id_paciente`);

--
-- Indexes for table `tratamiento`
--
ALTER TABLE `tratamiento`
  ADD PRIMARY KEY (`id_tratamiento`),
  ADD KEY `id_doctor` (`id_doctor`),
  ADD KEY `id_paciente` (`id_paciente`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `administrador`
--
ALTER TABLE `administrador`
  MODIFY `id_admin` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `doctor`
--
ALTER TABLE `doctor`
  MODIFY `id_doctor` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `paciente`
--
ALTER TABLE `paciente`
  MODIFY `id_paciente` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tratamiento`
--
ALTER TABLE `tratamiento`
  MODIFY `id_tratamiento` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tratamiento`
--
ALTER TABLE `tratamiento`
  ADD CONSTRAINT `tratamiento_ibfk_1` FOREIGN KEY (`id_doctor`) REFERENCES `doctor` (`id_doctor`) ON DELETE CASCADE,
  ADD CONSTRAINT `tratamiento_ibfk_2` FOREIGN KEY (`id_paciente`) REFERENCES `paciente` (`id_paciente`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
