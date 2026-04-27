-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 27, 2026 at 06:21 PM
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
-- Database: `deneb`
--

-- --------------------------------------------------------

--
-- Table structure for table `celestial_bodies`
--

CREATE TABLE `celestial_bodies` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `type` enum('sistema','estrella','planeta','asteroide','cometa','sin_identificar') DEFAULT NULL,
  `nature` enum('gas','liquido','solido','rocoso') DEFAULT NULL,
  `size_km` float DEFAULT NULL,
  `distance_earth` float DEFAULT NULL,
  `image_url` text DEFAULT NULL,
  `system_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `celestial_bodies`
--

INSERT INTO `celestial_bodies` (`id`, `name`, `description`, `type`, `nature`, `size_km`, `distance_earth`, `image_url`, `system_id`) VALUES
(1, 'Jupiter', 'El planeta más grande', 'planeta', 'gas', 142984, 778000000, 'https://via.placeholder.com/150', 1),
(2, 'Marte', 'Planeta rojo', 'planeta', 'rocoso', 6779, 225000000, 'https://via.placeholder.com/150', 1),
(6, 'Urano', 'Test', 'estrella', 'gas', 65835, 35993, 'file:///data/user/0/host.exp.exponent/cache/ImagePicker/48c96fcc-c01a-4136-af2d-a4800a5f62e5.png', 1);

-- --------------------------------------------------------

--
-- Table structure for table `systems`
--

CREATE TABLE `systems` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `systems`
--

INSERT INTO `systems` (`id`, `name`) VALUES
(1, 'Sistema Solar');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `celestial_bodies`
--
ALTER TABLE `celestial_bodies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `system_id` (`system_id`);

--
-- Indexes for table `systems`
--
ALTER TABLE `systems`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `celestial_bodies`
--
ALTER TABLE `celestial_bodies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `systems`
--
ALTER TABLE `systems`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `celestial_bodies`
--
ALTER TABLE `celestial_bodies`
  ADD CONSTRAINT `celestial_bodies_ibfk_1` FOREIGN KEY (`system_id`) REFERENCES `systems` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
