-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 26, 2025 at 07:12 PM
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
-- Database: `barangay_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `barangay_profile`
--

CREATE TABLE `barangay_profile` (
  `id` int(11) NOT NULL,
  `barangay_name` varchar(150) NOT NULL,
  `municipality` varchar(150) NOT NULL,
  `province` varchar(150) NOT NULL,
  `place_issued` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `certificate_templates`
--

CREATE TABLE `certificate_templates` (
  `template_id` int(11) NOT NULL,
  `template_code` varchar(50) NOT NULL,
  `template_name` varchar(100) NOT NULL,
  `body_html` longtext NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `certificate_templates`
--

INSERT INTO `certificate_templates` (`template_id`, `template_code`, `template_name`, `body_html`, `created_at`, `updated_at`) VALUES
(3, 'INDIGENCY', 'Certificate of Indigency', '\n<p style=\"margin-bottom:16px;font-size:20px;\">\n  To Whom It May Concern:\n</p>\n\n<p style=\"text-align:justify;margin-bottom:16px;font-size:20px;text-indent:45px;\">\n  This is to certify that\n  <b><u>{{FULL_NAME}}</u></b>,\n  of legal age, is a bona fide resident of this Barangay with an actual residential\n  address located at\n  <b><u>{{ADDRESS}}</u></b>,\n  is known to be an indigent member of this Barangay.\n</p>\n\n<p style=\"text-align:justify;margin-bottom:16px;font-size:20px;text-indent:45px;\">\n  The aforementioned person requested this certificate in order to fulfill his/her\n  need for\n  <b><u>{{PURPOSE}}</u></b>.\n</p>\n\n<p style=\"text-align:justify;margin-bottom:16px;font-size:20px;text-indent:45px;\">\n  Issued this\n  <b><u>{{ISSUE_DATE}}</u></b>\n  at Barangay {{BARANGAY}}, {{MUNICIPALITY}}, {{PROVINCE}}.\n</p>\n', '2025-12-25 18:56:09', '2025-12-26 16:37:06');

-- --------------------------------------------------------

--
-- Table structure for table `company_settings`
--

CREATE TABLE `company_settings` (
  `id` int(11) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `header_color` varchar(20) NOT NULL,
  `footer_text` text NOT NULL,
  `footer_color` varchar(20) NOT NULL,
  `logo_url` varchar(255) NOT NULL,
  `bg_image` varchar(255) NOT NULL,
  `main_button_color` varchar(20) NOT NULL,
  `sidebar_button_color` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `company_settings`
--

INSERT INTO `company_settings` (`id`, `company_name`, `address`, `header_color`, `footer_text`, `footer_color`, `logo_url`, `bg_image`, `main_button_color`, `sidebar_button_color`) VALUES
(1, 'BARANGAY 369', 'BARANGAY 369, ZONE 37, DISTRICT III, Sta Cruz', '#000000', 'Barangay Information System — All Rights Reserved', '#000000', '/uploads/company_asset/1765724665089-cropped_circle_image (1).png', '/uploads/company_asset/1765726775433-kulet1.jpg', '#000000', '#2e75d1');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `start_date` varchar(255) NOT NULL,
  `end_date` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `start_time` varchar(10) DEFAULT NULL,
  `end_time` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `description`, `start_date`, `end_date`, `created_at`, `start_time`, `end_time`) VALUES
(7, 'Lakbay Aral', '3days ', '2025-12-15', '2025-12-15', '2025-12-14 11:35:50', '10:00', '12:00');

-- --------------------------------------------------------

--
-- Table structure for table `event_images`
--

CREATE TABLE `event_images` (
  `id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_images`
--

INSERT INTO `event_images` (`id`, `event_id`, `image_path`, `uploaded_at`) VALUES
(7, 7, '/uploads/events/1765712150856-ARDEN 1x1.jpg', '2025-12-14 11:35:50'),
(8, 7, '/uploads/events/1765712150857-BIRTHCERT.jpg', '2025-12-14 11:35:50'),
(9, 7, '/uploads/events/1765712150862-CERT GOOD MORAL.png', '2025-12-14 11:35:50'),
(10, 7, '/uploads/events/1765712150879-CIRUELA 1x1.jpg', '2025-12-14 11:35:50'),
(11, 7, '/uploads/events/1765712150880-DE LA CRUZ 1x1.jpg', '2025-12-14 11:35:50'),
(12, 7, '/uploads/events/1765712150882-Form138.webp', '2025-12-14 11:35:50'),
(13, 7, '/uploads/events/1765712150886-GRADUATING CERT.jpg', '2025-12-14 11:35:50'),
(14, 7, '/uploads/events/1765712150888-VACCINE CARD.jpg', '2025-12-14 11:35:50');

-- --------------------------------------------------------

--
-- Table structure for table `households`
--

CREATE TABLE `households` (
  `id` int(11) NOT NULL,
  `household_name` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `purok` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `households`
--

INSERT INTO `households` (`id`, `household_name`, `address`, `purok`, `created_at`) VALUES
(1, 'San Jose Resident', 'Blk 44', 'Sta Cruz', '2025-11-13 03:29:25'),
(2, 'hELLO', 'ASD', 'ASD', '2025-12-13 09:49:18'),
(3, 'hELLO121231', 'Lot1 Blk7 Salmon Alley, Mannunggal St. Brgy. Tatalon', 'ASD', '2025-12-21 08:21:32'),
(4, 'hELLO12231', '1828 CAVITE STREET STA CRUZ MANILA, PHILIPPINES', 'ASD', '2025-12-21 10:41:18');

-- --------------------------------------------------------

--
-- Table structure for table `household_members`
--

CREATE TABLE `household_members` (
  `id` int(11) NOT NULL,
  `household_id` int(11) NOT NULL,
  `resident_id` int(11) NOT NULL,
  `relation_to_head` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `household_members`
--

INSERT INTO `household_members` (`id`, `household_id`, `resident_id`, `relation_to_head`, `created_at`) VALUES
(1, 1, 2, NULL, '2025-11-13 03:29:39'),
(2, 1, 1, 'Head of the Family', '2025-11-13 03:30:05'),
(3, 1, 2, NULL, '2025-12-10 09:03:35'),
(4, 1, 7, NULL, '2025-12-21 08:21:22'),
(5, 3, 3, 'hEAD', '2025-12-21 08:21:54'),
(6, 4, 3, 'asda', '2025-12-21 10:41:42');

-- --------------------------------------------------------

--
-- Table structure for table `incidents`
--

CREATE TABLE `incidents` (
  `id` int(11) NOT NULL,
  `incident_date` datetime NOT NULL,
  `incident_type` varchar(100) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `complainant_id` int(11) DEFAULT NULL,
  `respondent_id` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `incidents`
--

INSERT INTO `incidents` (`id`, `incident_date`, `incident_type`, `location`, `description`, `complainant_id`, `respondent_id`, `status`, `created_at`) VALUES
(1, '2025-11-13 02:30:00', 'Complaint', 'Malabon', 'Suntukan', 2, 1, 'Under Investigation', '2025-11-13 03:31:33'),
(2, '2005-02-10 02:00:00', 'Domestic Violence', 'Bato12', 'Nothing', 7, 1, 'Open', '2025-12-21 08:22:43'),
(3, '2025-12-21 20:15:00', 'Complaint', 'Barangay 369', 'asdasd', 3, 8, 'Open', '2025-12-21 12:16:14');

-- --------------------------------------------------------

--
-- Table structure for table `officials`
--

CREATE TABLE `officials` (
  `id` int(11) NOT NULL,
  `profile_img` varchar(255) DEFAULT NULL,
  `full_name` varchar(150) NOT NULL,
  `position` varchar(100) NOT NULL,
  `order_no` int(11) DEFAULT 0,
  `is_captain` tinyint(1) DEFAULT 0,
  `is_secretary` tinyint(1) DEFAULT 0,
  `signature_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `officials`
--

INSERT INTO `officials` (`id`, `profile_img`, `full_name`, `position`, `order_no`, `is_captain`, `is_secretary`, `signature_path`) VALUES
(1, '/uploads/profile_pictures/1766424719366-barangaychairman.png', 'Engr. Manolito R. Callanta', 'Punong Barangay', 1, 0, 0, '/uploads/signatures/1765435266321-sign.png'),
(2, '/uploads/profile_pictures/1765343113752-matabang.png', 'Fregilda P. Matabang', 'Barangay Secretary', 10, 0, 1, '/uploads/signatures/1765435258769-sign1.png'),
(3, '/uploads/profile_pictures/1765342951031-Rrichard.jpg', 'Richard U. Benitez', 'Barangay Kagawad', 2, 0, 0, NULL),
(4, '/uploads/profile_pictures/1765342968700-Romolou.jpg', 'Romulo O. Enrica', 'Barangay Kagawad', 3, 0, 0, NULL),
(5, '/uploads/profile_pictures/1765342989468-kim.jpg', 'Kim Louise M. Descuatan', 'Barangay Kagawad', 4, 0, 0, NULL),
(6, '/uploads/profile_pictures/1765343022794-runas.jpg', 'Mercileta A. Runas', 'Barangay Kagawad', 5, 0, 0, NULL),
(7, '/uploads/profile_pictures/1765342895273-RamonM.png', 'Ramon M. Marcellana', 'Barangay Kagawad', 6, 0, 0, NULL),
(8, '/uploads/profile_pictures/1765343003076-AngelitoV.png', 'Angelito P. Velasco', 'Barangay Kagawad', 8, 0, 0, NULL),
(9, '/uploads/profile_pictures/1765343352523-JoelM.png', 'Joel M. Figueroa', 'Barangay Kagawad', 7, 0, 0, NULL),
(10, NULL, 'Norbie F. Salud', 'Sangguniang Kabataan Chairperson', 12, 0, 0, NULL),
(11, '/uploads/profile_pictures/1765342917549-Marilou.png', 'Marilou M. Congco', 'Barangay Treasurer', 11, 0, 0, NULL),
(12, '/uploads/profile_pictures/1765435605912-JessicaM.jpg', 'Jessica C. Morit', 'Barangay Kagawad', 9, 0, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `page_access`
--

CREATE TABLE `page_access` (
  `id` int(11) NOT NULL,
  `page_key` varchar(100) NOT NULL,
  `page_label` varchar(255) NOT NULL,
  `official_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `page_access`
--

INSERT INTO `page_access` (`id`, `page_key`, `page_label`, `official_id`) VALUES
(7, 'residentidcard', 'Resident ID Card', 15),
(8, 'dashboard', 'dashboard', 15),
(9, 'residents', 'Residents', 15),
(10, 'households', 'Households', 15),
(11, 'incidents', 'Incidents', 15),
(12, 'services', 'Services', 15),
(13, 'certificates', 'Certificates', 15),
(14, 'officials', 'Officials', 15),
(15, 'calendarpage', 'Calendar', 15),
(16, 'settings', 'Settings', 15),
(17, 'adminsecuritysettings', 'adminsecuritysettings', 15),
(27, 'dashboard', 'Dashboard', 12),
(28, 'residents', 'Residents', 12),
(29, 'households', 'Households', 12),
(30, 'incidents', 'Incidents', 12),
(31, 'services', 'Services', 12),
(32, 'certificates', 'Certificates', 12),
(33, 'adminsecuritysettings', 'Settings', 12),
(34, 'residentidcard', 'Resident ID Card', 12),
(35, 'dashboard', 'Dashboard', 8),
(36, 'residents', 'Residents', 8),
(37, 'households', 'Households', 8),
(38, 'incidents', 'Incidents', 8),
(39, 'services', 'Services', 8),
(40, 'certificates', 'Certificates', 8),
(41, 'officials', 'Officials', 8),
(42, 'adminsecuritysettings', 'Settings', 8),
(43, 'residentidcard', 'Resident ID Card', 8),
(44, 'dashboard', 'Dashboard', 3),
(45, 'residents', 'Residents', 3),
(46, 'households', 'Households', 3),
(47, 'incidents', 'Incidents', 3),
(48, 'services', 'Services', 3),
(49, 'certificates', 'Certificates', 3),
(50, 'officials', 'Officials', 3),
(51, 'adminsecuritysettings', 'Settings', 3),
(52, 'residentidcard', 'Resident ID Card', 3),
(53, 'dashboard', 'Dashboard', 2),
(54, 'residents', 'Residents', 2),
(55, 'households', 'Households', 2),
(56, 'incidents', 'Incidents', 2),
(57, 'services', 'Services', 2),
(58, 'certificates', 'Certificates', 2),
(59, 'officials', 'Officials', 2),
(60, 'calendarpage', 'Calendar', 2),
(61, 'settings', 'Barangay Profile', 2),
(62, 'requestpanel', 'requestpanel', 2),
(63, 'adminsecuritysettings', 'Settings', 2),
(64, 'residentidcard', 'Resident ID Card', 2);

-- --------------------------------------------------------

--
-- Table structure for table `print_requests`
--

CREATE TABLE `print_requests` (
  `id` int(11) NOT NULL,
  `resident_id` int(11) NOT NULL,
  `request_type` varchar(100) NOT NULL,
  `requested_by` int(11) NOT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `approved_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `printed_at` datetime DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `print_requests`
--

INSERT INTO `print_requests` (`id`, `resident_id`, `request_type`, `requested_by`, `status`, `created_at`, `approved_at`, `expires_at`, `printed_at`, `reason`) VALUES
(20, 2, 'barangay_id', 11, 'approved', '2025-12-26 18:10:08', '2025-12-27 02:10:16', '2026-01-03 02:10:16', NULL, NULL),
(21, 3, 'barangay_id', 11, 'approved', '2025-12-26 18:11:45', '2025-12-27 02:11:49', '2026-01-03 02:11:49', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `request_id_table`
--

CREATE TABLE `request_id_table` (
  `requestID_id` int(11) NOT NULL,
  `resident_id` int(11) NOT NULL,
  `precint_no` varchar(255) NOT NULL,
  `id_number` varchar(255) NOT NULL,
  `date_issue` varchar(255) NOT NULL,
  `valid_until` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request_id_table`
--

INSERT INTO `request_id_table` (`requestID_id`, `resident_id`, `precint_no`, `id_number`, `date_issue`, `valid_until`) VALUES
(1, 2, '', 'ID-2-1765550537583', '2025-12-12', 'end of term'),
(2, 1, '', 'ID-1-1765550833164', '2025-12-12', 'END OF TERM');

-- --------------------------------------------------------

--
-- Table structure for table `residents`
--

CREATE TABLE `residents` (
  `id` int(11) NOT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `suffix` varchar(20) DEFAULT NULL,
  `sex` enum('Male','Female','Other') NOT NULL,
  `age` int(11) DEFAULT NULL,
  `birthdate` varchar(255) DEFAULT NULL,
  `civil_status` varchar(50) DEFAULT NULL,
  `work` varchar(255) NOT NULL,
  `monthly_income` int(11) DEFAULT NULL,
  `contact_no` varchar(50) DEFAULT NULL,
  `purok` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `is_voters` int(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `precint_no` varchar(60) DEFAULT NULL,
  `fullname_emergency` varchar(255) DEFAULT NULL,
  `contact_no_emergency` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `residents`
--

INSERT INTO `residents` (`id`, `profile_picture`, `last_name`, `first_name`, `middle_name`, `suffix`, `sex`, `age`, `birthdate`, `civil_status`, `work`, `monthly_income`, `contact_no`, `purok`, `address`, `is_voters`, `created_at`, `precint_no`, `fullname_emergency`, `contact_no_emergency`, `status`) VALUES
(1, NULL, 'San Jose', 'Dhani', 'Ignacio', NULL, 'Male', NULL, '1982-01-06', 'Single', '', NULL, '09112345678', NULL, 'Blk 14 Lot 19', 0, '2025-11-13 03:28:13', NULL, NULL, NULL, 1),
(2, '/uploads/profile_pictures/1765711263002-formalpic.jpg', 'Montano', 'Mark Anthony', 'Placido', '', 'Male', 22, '2003-06-26', 'Single', '', 0, '09948183681', 'Dona Yayang', '19 G Dona yayang Street Libis', 1, '2025-11-13 03:28:54', '4033A', 'Mario A. Montano', '09666287280', 1),
(3, '/uploads/profile_pictures/1766305161811-f2dbcf37-7231-4c55-8d65-0c5ffe4ee60f.jfif', 'Mecasio', 'Arden', 'Bandoja', 'Jr', 'Male', 21, '2003-04-10', 'Single', 'Computer Shops', 2, '9079787', 'Bato', 'Lot1 Blk7 Salmon Alley, Mannunggal St. Brgy. Tatalon', 1, '2025-12-14 03:43:16', '4658A', 'Hello World', '20250001231', 1),
(7, 'null', 'Dela Cruz', 'Cedrick Llyod', 'P.', '', 'Male', 22, '2003-01-10', 'Single', 'Computer Shops', 1, '9079787', 'ASD', 'Lot1 Blk7 Salmon Alley, Mannunggal St. Brgy. Tatalon', 1, '2025-12-21 08:20:49', '1213B', 'Arden Mecasio', '0962791313', 1),
(8, '/uploads/profile_pictures/1766313632716-f2dbcf37-7231-4c55-8d65-0c5ffe4ee60f.jfif', 'Ciruela', 'Genny', 'D.', 'as', 'Female', 22, '2003-12-26', 'Single', 'Parlor', 2, '8296183', 'DASDADAS', 'sadasdasd', 1, '2025-12-21 10:40:14', 'asdasd', 'asdas', '21312482681', 0);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `service_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `service_date` date DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `service_name`, `description`, `service_date`, `location`, `created_at`) VALUES
(6, 'AKAP Certification', NULL, '2025-12-21', 'Barangay 369', '2025-12-21 11:07:39'),
(7, 'asd', NULL, '2025-12-21', 'Barangay 369', '2025-12-21 12:15:52');

-- --------------------------------------------------------

--
-- Table structure for table `service_beneficiaries`
--

CREATE TABLE `service_beneficiaries` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `resident_id` int(11) NOT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `birthdate` varchar(60) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `civil_status` varchar(60) DEFAULT NULL,
  `work` varchar(60) DEFAULT NULL,
  `monthly_income` int(11) DEFAULT NULL,
  `is_voters` int(1) DEFAULT 0,
  `contact_no` varchar(60) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_beneficiaries`
--

INSERT INTO `service_beneficiaries` (`id`, `service_id`, `resident_id`, `fullname`, `address`, `birthdate`, `age`, `civil_status`, `work`, `monthly_income`, `is_voters`, `contact_no`, `notes`, `created_at`) VALUES
(20, 6, 8, 'asdasd, asda asdas as', 'sadasdasd', '2000-01-10', 25, 'Single', 'Parlor', 2, 0, '8296183', NULL, '2025-12-21 11:07:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `official_id` int(11) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `role` enum('SuperAdmin','Admin','User') DEFAULT 'User',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `require_otp` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `official_id`, `profile_image`, `username`, `password_hash`, `full_name`, `role`, `created_at`, `require_otp`) VALUES
(1, 15, '/uploads/profile_pictures/1766425189230-sisec.jpg', 'markmontano522@gmail.com', '$2b$10$y8F/HV2qD2sbZPzdjZZjOOMty0YniMgVVtnrkHo2BXqm2EQRxMkIS', 'Fregilda P. Matabang', 'SuperAdmin', '2025-11-13 07:06:01', 0),
(9, 12, NULL, '4rdenmecasi0@gmail.com', '$2b$10$qb8ULyvxbdk31tiQb7ohYuw2XvRSeglc1amH8NbST/W2r/aofRwqa', 'Jessica C. Morit', 'User', '2025-12-21 12:18:44', 0),
(10, 8, NULL, 'mecasio.a.bsinfotech@gmail.com', '$2b$10$ZaWU8uEz3EXv9zjuzj20ael0.LJ120k0JWfMiIe40OG79N5i3mqma', 'Angelito P. Velasco', 'Admin', '2025-12-21 12:21:05', 0),
(11, 3, NULL, 'markmontano999@gmail.com', '$2b$10$zFGTApAt3yQ8QPYMbH6jPOYvzTaKHqUCewM80gyEojRlVbUcpLCsa', 'Richard U. Benitez', 'User', '2025-12-24 16:27:23', 0),
(12, 2, NULL, 'markmontao2671@gmail.com', '$2b$10$puTeVCdUdJ65CYqEqGBk8erK9MN.g3EusANQolxYskfSdEwWFwXHm', 'Fregilda P. Matabang', 'SuperAdmin', '2025-12-24 16:51:18', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barangay_profile`
--
ALTER TABLE `barangay_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `certificate_templates`
--
ALTER TABLE `certificate_templates`
  ADD PRIMARY KEY (`template_id`),
  ADD UNIQUE KEY `template_code` (`template_code`);

--
-- Indexes for table `company_settings`
--
ALTER TABLE `company_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_images`
--
ALTER TABLE `event_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `households`
--
ALTER TABLE `households`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `household_members`
--
ALTER TABLE `household_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `household_id` (`household_id`),
  ADD KEY `resident_id` (`resident_id`);

--
-- Indexes for table `incidents`
--
ALTER TABLE `incidents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `complainant_id` (`complainant_id`),
  ADD KEY `respondent_id` (`respondent_id`);

--
-- Indexes for table `officials`
--
ALTER TABLE `officials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `page_access`
--
ALTER TABLE `page_access`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `print_requests`
--
ALTER TABLE `print_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `request_id_table`
--
ALTER TABLE `request_id_table`
  ADD PRIMARY KEY (`requestID_id`);

--
-- Indexes for table `residents`
--
ALTER TABLE `residents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_beneficiaries`
--
ALTER TABLE `service_beneficiaries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `resident_id` (`resident_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barangay_profile`
--
ALTER TABLE `barangay_profile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `certificate_templates`
--
ALTER TABLE `certificate_templates`
  MODIFY `template_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `company_settings`
--
ALTER TABLE `company_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `event_images`
--
ALTER TABLE `event_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `households`
--
ALTER TABLE `households`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `household_members`
--
ALTER TABLE `household_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `incidents`
--
ALTER TABLE `incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `officials`
--
ALTER TABLE `officials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `page_access`
--
ALTER TABLE `page_access`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `print_requests`
--
ALTER TABLE `print_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `request_id_table`
--
ALTER TABLE `request_id_table`
  MODIFY `requestID_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `service_beneficiaries`
--
ALTER TABLE `service_beneficiaries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `event_images`
--
ALTER TABLE `event_images`
  ADD CONSTRAINT `event_images_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `household_members`
--
ALTER TABLE `household_members`
  ADD CONSTRAINT `household_members_ibfk_1` FOREIGN KEY (`household_id`) REFERENCES `households` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `household_members_ibfk_2` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `incidents`
--
ALTER TABLE `incidents`
  ADD CONSTRAINT `incidents_ibfk_1` FOREIGN KEY (`complainant_id`) REFERENCES `residents` (`id`),
  ADD CONSTRAINT `incidents_ibfk_2` FOREIGN KEY (`respondent_id`) REFERENCES `residents` (`id`);

--
-- Constraints for table `service_beneficiaries`
--
ALTER TABLE `service_beneficiaries`
  ADD CONSTRAINT `service_beneficiaries_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `service_beneficiaries_ibfk_2` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
