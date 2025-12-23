-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2025 at 11:10 AM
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
(1, 'BARANGAY 369', 'BARANGAY 369, ZONE 37, DISTRICT III', '#b85656', 'Barangay Information System — All Rights Reserved', '#bf5f5f', '/uploads/company_asset/1765724665089-cropped_circle_image (1).png', '/uploads/company_asset/1765726775433-kulet1.jpg', '#000000', '#000000');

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
(2, 'hELLO', 'ASD', 'ASD', '2025-12-13 09:49:18');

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
(3, 1, 2, NULL, '2025-12-10 09:03:35');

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
(1, '2025-11-13 02:30:00', 'Complaint', 'Malabon', 'Suntukan', 2, 1, 'Under Investigation', '2025-11-13 03:31:33');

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
(1, '/uploads/profile_pictures/1765594222015-download.png', 'Engr. Manolito R. Callanta', 'Punong Barangay', 1, 0, 0, '/uploads/signatures/1765435266321-sign.png'),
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
  `contact_no` varchar(50) DEFAULT NULL,
  `purok` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `is_voters` int(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `precint_no` varchar(60) DEFAULT NULL,
  `fullname_emergency` varchar(255) DEFAULT NULL,
  `contact_no_emergency` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `residents`
--

INSERT INTO `residents` (`id`, `profile_picture`, `last_name`, `first_name`, `middle_name`, `suffix`, `sex`, `age`, `birthdate`, `civil_status`, `contact_no`, `purok`, `address`, `is_voters`, `created_at`, `precint_no`, `fullname_emergency`, `contact_no_emergency`) VALUES
(1, NULL, 'San Jose', 'Dhani', 'Ignacio', NULL, 'Male', NULL, '1982-01-06', 'Single', '09112345678', NULL, 'Blk 14 Lot 19', 0, '2025-11-13 03:28:13', NULL, NULL, NULL),
(2, '/uploads/profile_pictures/1765711263002-formalpic.jpg', 'Montano', 'Mark Anthony', 'Placido', 'null', 'Male', 22, '2003-06-26', 'Single', '09948183681', 'Dona Yayang', '19 G Dona yayang Street Libis', 1, '2025-11-13 03:28:54', '4033A', 'Mario A. Montano', '09666287280'),
(3, '/uploads/profile_pictures/1765683876517-594352948_2047754289358911_3768414028815520180_n.jpg', 'Mecasio', 'Arden', 'Bandoja', 'null', 'Male', NULL, '2003-04-10', 'Single', '9079787', NULL, 'Lot1 Blk7 Salmon Alley, Mannunggal St. Brgy. Tatalon', 0, '2025-12-14 03:43:16', NULL, NULL, NULL);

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
(1, 'Medical Mission', 'Dental', '2025-11-14', 'Malabon', '2025-11-13 03:32:07'),
(2, 'Tupad ', 'Happening tomorrow', '2025-12-15', 'Libis', '2025-12-15 08:31:02');

-- --------------------------------------------------------

--
-- Table structure for table `service_beneficiaries`
--

CREATE TABLE `service_beneficiaries` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `resident_id` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_beneficiaries`
--

INSERT INTO `service_beneficiaries` (`id`, `service_id`, `resident_id`, `notes`, `created_at`) VALUES
(1, 1, 2, '1', '2025-11-13 03:32:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `role` enum('Admin','Staff') DEFAULT 'Staff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `require_otp` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `full_name`, `role`, `created_at`, `require_otp`) VALUES
(1, 'markmontano522@gmail.com', '$2b$10$y8F/HV2qD2sbZPzdjZZjOOMty0YniMgVVtnrkHo2BXqm2EQRxMkIS', 'dhani', 'Admin', '2025-11-13 07:06:01', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barangay_profile`
--
ALTER TABLE `barangay_profile`
  ADD PRIMARY KEY (`id`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `household_members`
--
ALTER TABLE `household_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `incidents`
--
ALTER TABLE `incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `officials`
--
ALTER TABLE `officials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `request_id_table`
--
ALTER TABLE `request_id_table`
  MODIFY `requestID_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `service_beneficiaries`
--
ALTER TABLE `service_beneficiaries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
