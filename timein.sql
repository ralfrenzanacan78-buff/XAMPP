-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 29, 2026 at 11:29 AM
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
-- Database: `timein`
--

-- --------------------------------------------------------

--
-- Table structure for table `intime`
--

CREATE TABLE `intime` (
  `username` varchar(100) NOT NULL,
  `DateAndTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `intime`
--

INSERT INTO `intime` (`username`, `DateAndTime`) VALUES
('admin', '2026-04-29 00:53:31'),
('kurt', '2026-04-29 01:49:24'),
('KURT35', '2026-04-29 02:46:24'),
('BUDANG17', '2026-04-29 03:46:54'),
('mark61', '2026-04-29 11:55:41'),
('vince123', '2026-04-29 12:16:50'),
('vince123', '2026-04-29 12:35:31'),
('vince123', '2026-04-29 12:51:01'),
('vince123', '2026-04-29 13:07:21'),
('vince123', '2026-04-29 13:10:53'),
('vince123', '2026-04-29 13:16:02'),
('vince123', '2026-04-29 14:18:02'),
('vince123', '2026-04-29 14:34:26'),
('mark61', '2026-04-29 14:35:07'),
('mark61', '2026-04-29 15:07:53'),
('mark61', '2026-04-29 15:26:02');

-- --------------------------------------------------------

--
-- Table structure for table `outime`
--

CREATE TABLE `outime` (
  `username` varchar(100) NOT NULL,
  `DateAndTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `outime`
--

INSERT INTO `outime` (`username`, `DateAndTime`) VALUES
('admin', '2026-04-29 01:42:26'),
('boy1', '2026-04-29 14:53:49'),
('BUDANG17', '2026-04-29 03:47:34'),
('kurt', '2026-04-29 01:47:39'),
('mark61', '2026-04-29 11:56:57'),
('vince123', '2026-04-29 13:11:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `name` varchar(100) NOT NULL,
  `age` int(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`name`, `age`, `username`, `password`) VALUES
('boy', 18, 'boy1', 'boy1'),
('BUDANG', 20, 'BUDANG17', 'KAKA'),
('KURT', 18, 'KURT35', 'ANACAN'),
('mark', 21, 'mark61', 'admin1234'),
('vincent', 19, 'vince123', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `outime`
--
ALTER TABLE `outime`
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `username` (`username`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
