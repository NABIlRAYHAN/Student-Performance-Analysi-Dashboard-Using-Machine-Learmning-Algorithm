-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2023 at 08:33 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ml`
--

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `student_name` varchar(100) NOT NULL,
  `course_mark` varchar(100) NOT NULL,
  `Upload Title` varchar(255) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `quiz_1` int(11) DEFAULT NULL,
  `midterm_1` int(11) DEFAULT NULL,
  `assignment_1` int(11) DEFAULT NULL,
  `midterm_2` int(11) DEFAULT NULL,
  `assignment_2` int(11) DEFAULT NULL,
  `assignment_3` int(11) DEFAULT NULL,
  `pro_10` int(11) DEFAULT NULL,
  `ad_10` int(11) DEFAULT NULL,
  `predicted` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`student_name`, `course_mark`, `Upload Title`, `student_id`, `quiz_1`, `midterm_1`, `assignment_1`, `midterm_2`, `assignment_2`, `assignment_3`, `pro_10`, `ad_10`, `predicted`) VALUES
('Nabil-1', '53.43', NULL, 1, 8, 8, 5, 4, 5, 5, 9, 10, 26.1097),
('Nabil-10', '51.01', NULL, 10, 7, 7, 5, 3, 5, 5, 9, 10, 23.1493),
('Nabil-11', '51.85', NULL, 11, 10, 6, 5, 2, 5, 5, 9, 10, 23.8066),
('Nabil-12', '40.07', NULL, 12, 6, 4, 5, 1, 5, 5, 9, 6, 13.4321),
('Nabil-13', '54.91', NULL, 13, 9, 9, 4, 3, 5, 5, 10, 10, 36.4952),
('Nabil-14', '53.34', NULL, 14, 8, 7, 4, 4, 5, 5, 10, 10, 32.1876),
('Nabil-15', '51.85', NULL, 15, 10, 5, 4, 3, 5, 5, 10, 10, 30.1207),
('Nabil-16', '55.02', NULL, 16, 9, 8, 4, 4, 5, 5, 10, 10, 34.9117),
('Nabil-17', '53.97', NULL, 17, 8, 9, 5, 3, 5, 5, 9, 10, 27.6932),
('Nabil-18', '53.98', NULL, 18, 8, 8, 5, 4, 5, 5, 9, 10, 26.1097),
('Nabil-19', '54.51', NULL, 19, 10, 7, 5, 4, 5, 5, 9, 10, 26.0987),
('Nabil-2', '52.48', NULL, 2, 8, 7, 5, 2, 5, 5, 9, 10, 23.8175),
('Nabil-20', '46.79', NULL, 20, 7, 5, 5, 2, 5, 5, 9, 8, 17.833),
('Nabil-21', '48.32', NULL, 21, 4, 6, 5, 4, 5, 5, 9, 10, 18.8526),
('Nabil-22', '51.95', NULL, 22, 6, 7, 5, 4, 5, 5, 9, 10, 22.4811),
('Nabil-23', '51.92', NULL, 23, 9, 6, 5, 2, 5, 5, 9, 10, 22.9022),
('Nabil-24', '48.86', NULL, 24, 7, 5, 5, 3, 5, 5, 9, 10, 19.5098),
('Nabil-25', '54.12', NULL, 25, 8, 8, 5, 4, 5, 5, 10, 10, 34.6464),
('Nabil-26', '52.78', NULL, 26, 6, 9, 5, 3, 5, 5, 10, 10, 34.4211),
('Nabil-27', '54.4', NULL, 27, 7, 8, 5, 5, 5, 5, 10, 10, 33.9782),
('Nabil-28', '50.27', NULL, 28, 4, 8, 5, 4, 5, 5, 10, 10, 31.0288),
('Nabil-29', '42.71', NULL, 29, 10, 2, 5, 0, 4, 5, 9, 8, 14.9405),
('Nabil-3', '55.29', NULL, 3, 9, 8, 5, 4, 5, 5, 9, 10, 27.0141),
('Nabil-30', '51.33', NULL, 30, 8, 6, 5, 4, 4, 5, 9, 10, 22.796),
('Nabil-31', '50.38', NULL, 31, 6, 7, 5, 4, 4, 5, 9, 10, 22.807),
('Nabil-32', '46.38', NULL, 32, 5, 5, 5, 3, 4, 5, 9, 10, 18.0269),
('Nabil-33', '40.47', NULL, 33, 3, 4, 5, 1, 5, 5, 9, 9, 12.8797),
('Nabil-34', '55', NULL, 34, 10, 8, 5, 3, 5, 5, 9, 10, 27.6823),
('Nabil-35', '47.92', NULL, 35, 5, 6, 5, 4, 5, 5, 9, 9, 19.0367),
('Nabil-36', '53.16', NULL, 36, 7, 8, 5, 4, 5, 5, 9, 10, 25.2053),
('Nabil-37', '54.19', NULL, 37, 10, 7, 5, 3, 5, 5, 10, 9, 33.679),
('Nabil-38', '36.5', NULL, 38, 4, 4, 5, 2, 5, 5, 8, 3, 1.1619),
('Nabil-39', '51.63', NULL, 39, 10, 5, 5, 3, 5, 5, 10, 9, 30.0395),
('Nabil-4', '51.51', NULL, 4, 8, 6, 5, 2, 5, 5, 9, 10, 21.9978),
('Nabil-40', '55.14', NULL, 40, 10, 8, 5, 3, 5, 5, 10, 10, 36.219),
('Nabil-41', '5.71', NULL, 41, 2, 3, 0, 1, 0, 0, 0, 0, 10.2745),
('Nabil-5', '49.16', NULL, 5, 8, 6, 5, 2, 4, 5, 9, 10, 22.3236),
('Nabil-6', '48.24', NULL, 6, 5, 7, 5, 3, 4, 5, 9, 10, 21.6663),
('Nabil-7', '48.14', NULL, 7, 7, 6, 5, 2, 4, 5, 9, 10, 21.4192),
('Nabil-8', '48.77', NULL, 8, 7, 6, 5, 3, 4, 5, 9, 10, 21.6554),
('Nabil-9', '47.31', NULL, 9, 6, 6, 5, 1, 5, 5, 9, 10, 19.9527);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
