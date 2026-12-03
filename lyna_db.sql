-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 03, 2026 at 05:55 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.32

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lyna_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int NOT NULL,
  `property_id` int NOT NULL,
  `client_id` int NOT NULL,
  `date_visit` date NOT NULL,
  `time_visit` time NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `updated_at` timestamp NOT NULL,
  `craeted_at` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `property_id`, `client_id`, `date_visit`, `time_visit`, `status`, `updated_at`, `craeted_at`) VALUES
(3, 1, 4, '2026-12-05', '15:30:00', 'confirmed', '2026-12-03 08:18:05', '2026-12-03 11:15:44');

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `country_id` int NOT NULL,
  `supervisor_id` int DEFAULT NULL,
  `secretary_id` int DEFAULT NULL,
  `address` varchar(150) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`id`, `name`, `phone`, `email`, `country_id`, `supervisor_id`, `secretary_id`, `address`, `active`, `created_at`) VALUES
(1, 'Main Branch', '0700112233', 'main@lynaconsults.com', 1, 1, NULL, 'Kampala, Central', 1, '2026-12-03 02:13:48'),
(2, 'Entebbe Branch', '0777221133', 'entebbe@lynaconsults.com', 1, NULL, NULL, 'Entebbe Opposite Abaita Mall', 1, '2026-12-03 02:14:35');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `job` varchar(255) DEFAULT NULL,
  `nationality` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `craeted_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `name`, `phone`, `email`, `password`, `job`, `nationality`, `age`, `gender`, `dob`, `status`, `updated_at`, `craeted_at`) VALUES
(4, 'Lutaaya John', '0700118877', 'john@gmail.com', '$2y$12$bXYmCaYk8/8KYaXViyiP9Oqm1zUt.imXkDljnrVCBrlpkDR7eIw3y', NULL, NULL, NULL, NULL, NULL, 'active', '2026-12-03 11:15:44', '2026-12-03 11:15:44');

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int NOT NULL,
  `url` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'image',
  `property_id` int NOT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `url`, `type`, `property_id`, `featured`, `created_at`) VALUES
(1, '/uploads/properties/fdd923d4cc299a67ca625bf0923e663aedda.png', 'image', 1, 0, '2026-12-03 10:06:04'),
(2, '/uploads/properties/2dbd9a783998feb179dfb4ca4eea43d2b1da.png', 'image', 1, 1, '2026-12-03 10:06:04'),
(3, '/uploads/properties/8a9f7e18310d4c0a25c56be61cb373028bb1.png', 'image', 1, 0, '2026-12-03 10:06:04'),
(4, '/uploads/properties/16fb6018edcffd9e6370bfa0aa962d61b2ee.jpg', 'image', 1, 0, '2026-12-03 10:06:04'),
(5, '/uploads/properties/fd33b92ccc5ee07eb7d97158cae1ace62f22.jpg', 'image', 1, 0, '2026-12-03 10:06:04'),
(6, '/uploads/properties/c0a2d6082c15d83d4a9a8ecbc4cd3fa3d0cb.webp', 'image', 2, 0, '2026-12-03 14:41:40'),
(7, '/uploads/properties/84dbc9a68c3d6d2faecdf3eb7a2b3450cc43.jpg', 'image', 2, 0, '2026-12-03 14:41:40'),
(8, '/uploads/properties/f3c4c548c45afbdd9c99edb4603072f7d165.jpg', 'image', 2, 0, '2026-12-03 14:41:40'),
(9, '/uploads/properties/6085d31f36d01a8bf355d9dee622633e35bb.jpg', 'image', 2, 0, '2026-12-03 14:41:40');

-- --------------------------------------------------------

--
-- Table structure for table `leases`
--

CREATE TABLE `leases` (
  `id` int NOT NULL,
  `property_id` int NOT NULL,
  `payment_id` int NOT NULL,
  `months` int NOT NULL,
  `amount_per_month` double NOT NULL,
  `payment_regular_date` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `client_id` int NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loc_countries`
--

CREATE TABLE `loc_countries` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `currency` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loc_countries`
--

INSERT INTO `loc_countries` (`id`, `name`, `currency`) VALUES
(1, 'Uganda', 'UGX'),
(2, 'Kenya', 'USD');

-- --------------------------------------------------------

--
-- Table structure for table `loc_districts`
--

CREATE TABLE `loc_districts` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `country_id` int NOT NULL,
  `region_id` int NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loc_districts`
--

INSERT INTO `loc_districts` (`id`, `name`, `country_id`, `region_id`, `active`) VALUES
(1, 'Wakiso', 1, 1, 1),
(2, 'Kampala', 1, 1, 1),
(3, 'Mbarara', 1, 4, 1),
(4, 'Gulu', 1, 3, 1),
(5, 'Lira', 1, 3, 1),
(6, 'Jinja', 1, 2, 1),
(7, 'Iganga', 1, 2, 1),
(8, 'Kasese', 1, 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_regions`
--

CREATE TABLE `loc_regions` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `country_id` int NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loc_regions`
--

INSERT INTO `loc_regions` (`id`, `name`, `country_id`, `active`) VALUES
(1, 'Central', 1, 1),
(2, 'Eastern', 1, 1),
(3, 'Northern', 1, 1),
(4, 'Western', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_subcounties`
--

CREATE TABLE `loc_subcounties` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `country_id` int NOT NULL,
  `region_id` int NOT NULL,
  `district_id` int NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loc_subcounties`
--

INSERT INTO `loc_subcounties` (`id`, `name`, `country_id`, `region_id`, `district_id`, `active`) VALUES
(1, 'Katabi', 1, 1, 1, 1),
(2, 'Kajjansi', 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `loc_villages`
--

CREATE TABLE `loc_villages` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `country_id` int NOT NULL,
  `region_id` int NOT NULL,
  `district_id` int NOT NULL,
  `subcounty_id` int NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loc_villages`
--

INSERT INTO `loc_villages` (`id`, `name`, `country_id`, `region_id`, `district_id`, `subcounty_id`, `active`) VALUES
(1, 'Kabale', 1, 1, 1, 1, 1),
(2, 'Abaita Ababiri', 1, 1, 1, 1, 1),
(3, 'Kitubulu', 1, 1, 1, 1, 1),
(4, 'Kitala', 1, 1, 1, 1, 1),
(5, 'Mpala', 1, 1, 1, 1, 1),
(6, 'Nkumba', 1, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `owners`
--

CREATE TABLE `owners` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(25) NOT NULL,
  `email` varchar(100) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `address` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `owners`
--

INSERT INTO `owners` (`id`, `name`, `phone`, `email`, `gender`, `address`, `created_at`) VALUES
(1, 'Job Lutwama', '0700993388', 'job@gmail.com', 'male', 'Kitala, Entebbe', '2026-12-03 10:02:06'),
(2, 'Caroline Namusisi', '0775229944', 'carol@gmail.com', 'female', 'Kabale, Entebbe', '2026-12-03 10:02:57');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int NOT NULL,
  `client_id` int NOT NULL,
  `amount` double NOT NULL,
  `currency` varchar(10) NOT NULL,
  `status` varchar(10) NOT NULL,
  `method` varchar(100) NOT NULL,
  `account` varchar(100) NOT NULL,
  `transaction_id` varchar(100) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `property_id` int DEFAULT NULL,
  `balance` double DEFAULT NULL,
  `no_months` int DEFAULT NULL,
  `months` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `properties`
--

CREATE TABLE `properties` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL DEFAULT 'residential' COMMENT 'residential or business',
  `country_id` int NOT NULL,
  `region_id` int NOT NULL,
  `district_id` int NOT NULL,
  `subcounty_id` int NOT NULL,
  `village_id` int NOT NULL,
  `address` varchar(150) NOT NULL,
  `currency` varchar(10) NOT NULL,
  `amount` int NOT NULL,
  `branch_id` int DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  `owner_id` int NOT NULL,
  `client_id` int DEFAULT NULL,
  `description` text,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(100) NOT NULL DEFAULT 'available' COMMENT 'available, taken, suspended, closed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `properties`
--

INSERT INTO `properties` (`id`, `title`, `category`, `country_id`, `region_id`, `district_id`, `subcounty_id`, `village_id`, `address`, `currency`, `amount`, `branch_id`, `staff_id`, `owner_id`, `client_id`, `description`, `updated_at`, `created_at`, `status`) VALUES
(1, 'Double House in Kitala', 'residential', 1, 1, 1, 1, 4, 'Just opposite Broadway', 'UGX', 400000, 2, NULL, 1, NULL, 'A beautiful and quiet place of residence, to live in and to do homework', '2026-12-03 08:27:55', '2026-12-03 10:04:56', 'available'),
(2, 'Bangaroo for rent', 'residential', 1, 1, 1, 1, 1, 'Kabale ku Bbiri', 'UGX', 450000, 2, NULL, 2, NULL, 'Come and take this spacious house for yourself', '2026-12-03 14:41:40', '2026-12-03 14:41:40', 'available');

-- --------------------------------------------------------

--
-- Table structure for table `property_specs`
--

CREATE TABLE `property_specs` (
  `id` int NOT NULL,
  `property_id` int NOT NULL,
  `specification_id` int NOT NULL,
  `value` text NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `property_specs`
--

INSERT INTO `property_specs` (`id`, `property_id`, `specification_id`, `value`, `active`) VALUES
(11, 1, 4, 'Yes', 1),
(12, 1, 1, '1', 1),
(13, 1, 3, 'Yes (Own Meter - YAKA)', 1),
(14, 1, 5, 'Yes', 1),
(15, 1, 2, 'Yes (Own Meter)', 1),
(16, 2, 4, 'Yes', 1),
(17, 2, 1, '2', 1),
(18, 2, 7, 'Yes', 1),
(19, 2, 3, 'Yes - Own Meater', 1),
(20, 2, 5, 'Yes', 1),
(21, 2, 6, 'Yes', 1),
(22, 2, 2, 'Yes - Own Meter', 1);

-- --------------------------------------------------------

--
-- Table structure for table `specifications`
--

CREATE TABLE `specifications` (
  `id` int NOT NULL,
  `specification` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `specifications`
--

INSERT INTO `specifications` (`id`, `specification`, `active`) VALUES
(1, 'Bedrooms', 1),
(2, 'Water', 1),
(3, 'Electricity', 1),
(4, 'Bathroom', 1),
(5, 'Kitchen', 1),
(6, 'Sitting Room', 1),
(7, 'Dining Room', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `role` varchar(25) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `password` varchar(255) NOT NULL,
  `craeted_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `phone`, `gender`, `role`, `active`, `password`, `craeted_at`) VALUES
(1, 'System Administrator', 'admin', 'admin@lyna.local', NULL, NULL, 'admin', 1, '$2y$10$bJr0l0RZQRizgIa3RAs7DuIbAnLzUMD4OAy.3u8WW/sf/qcSLrR5e', '2026-12-03 01:20:43'),
(2, 'Grace Nakanjako', 'secretary@entebbe', 'secretary.entebbe@lynaconsults.com', NULL, 'Female', 'secretary', 1, '$2y$12$LYPaplMjS0bL1CWqbBarHeTBDRfQAHph4dOBMF./te5QYRtKLV7yu', '2026-12-03 05:15:33'),
(3, 'James Sempa', 'supervisor@entebbe', 'supervisor.entebbe@lynaconsults.com', NULL, 'Male', 'supervisor', 1, '$2y$12$EnUfNKjfoq7NGKWfr9cHOuluNod4a2DB5exNMwmGk1ZFZPrYg3QeO', '2026-12-03 05:16:54');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_bookings_property_id` (`property_id`),
  ADD KEY `idx_bookings_client_id` (`client_id`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `branch_name_unique` (`phone`),
  ADD KEY `idx_branches_country_id` (`country_id`),
  ADD KEY `idx_branches_supervisor_id` (`supervisor_id`),
  ADD KEY `idx_branches_secretary_id` (`secretary_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_files_property_id` (`property_id`);

--
-- Indexes for table `leases`
--
ALTER TABLE `leases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_leases_property_id` (`property_id`),
  ADD KEY `idx_leases_payment_id` (`payment_id`),
  ADD KEY `idx_leases_client_id` (`client_id`);

--
-- Indexes for table `loc_countries`
--
ALTER TABLE `loc_countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `country_name_index` (`name`);

--
-- Indexes for table `loc_districts`
--
ALTER TABLE `loc_districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_loc_districts_country_id` (`country_id`),
  ADD KEY `idx_loc_districts_region_id` (`region_id`);

--
-- Indexes for table `loc_regions`
--
ALTER TABLE `loc_regions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_loc_regions_country_id` (`country_id`);

--
-- Indexes for table `loc_subcounties`
--
ALTER TABLE `loc_subcounties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_loc_subcounties_country_id` (`country_id`),
  ADD KEY `idx_loc_subcounties_region_id` (`region_id`),
  ADD KEY `idx_loc_subcounties_district_id` (`district_id`);

--
-- Indexes for table `loc_villages`
--
ALTER TABLE `loc_villages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_loc_villages_country_id` (`country_id`),
  ADD KEY `idx_loc_villages_region_id` (`region_id`),
  ADD KEY `idx_loc_villages_district_id` (`district_id`),
  ADD KEY `idx_loc_villages_subcounty_id` (`subcounty_id`);

--
-- Indexes for table `owners`
--
ALTER TABLE `owners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `owner_major_index` (`phone`,`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_payments_client_id` (`client_id`),
  ADD KEY `idx_payments_property_id` (`property_id`);

--
-- Indexes for table `properties`
--
ALTER TABLE `properties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_property_title` (`title`),
  ADD KEY `idx_properties_country_id` (`country_id`),
  ADD KEY `idx_properties_region_id` (`region_id`),
  ADD KEY `idx_properties_district_id` (`district_id`),
  ADD KEY `idx_properties_subcounty_id` (`subcounty_id`),
  ADD KEY `idx_properties_village_id` (`village_id`),
  ADD KEY `idx_properties_branch_id` (`branch_id`),
  ADD KEY `idx_properties_staff_id` (`staff_id`),
  ADD KEY `idx_properties_owner_id` (`owner_id`),
  ADD KEY `idx_properties_client_id` (`client_id`);

--
-- Indexes for table `property_specs`
--
ALTER TABLE `property_specs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_property_specs_property_id` (`property_id`),
  ADD KEY `idx_property_specs_specification_id` (`specification_id`);

--
-- Indexes for table `specifications`
--
ALTER TABLE `specifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_users_username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `leases`
--
ALTER TABLE `leases`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loc_countries`
--
ALTER TABLE `loc_countries`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `loc_districts`
--
ALTER TABLE `loc_districts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `loc_regions`
--
ALTER TABLE `loc_regions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `loc_subcounties`
--
ALTER TABLE `loc_subcounties`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `loc_villages`
--
ALTER TABLE `loc_villages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `owners`
--
ALTER TABLE `owners`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `properties`
--
ALTER TABLE `properties`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `property_specs`
--
ALTER TABLE `property_specs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `specifications`
--
ALTER TABLE `specifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_bookings_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bookings_property` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `branches`
--
ALTER TABLE `branches`
  ADD CONSTRAINT `fk_branches_country` FOREIGN KEY (`country_id`) REFERENCES `loc_countries` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_branches_secretary` FOREIGN KEY (`secretary_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_branches_supervisor` FOREIGN KEY (`supervisor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `files`
--
ALTER TABLE `files`
  ADD CONSTRAINT `fk_files_property` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leases`
--
ALTER TABLE `leases`
  ADD CONSTRAINT `fk_leases_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_leases_payment` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_leases_property` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `loc_districts`
--
ALTER TABLE `loc_districts`
  ADD CONSTRAINT `fk_loc_districts_country` FOREIGN KEY (`country_id`) REFERENCES `loc_countries` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loc_districts_region` FOREIGN KEY (`region_id`) REFERENCES `loc_regions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `loc_regions`
--
ALTER TABLE `loc_regions`
  ADD CONSTRAINT `fk_loc_regions_country` FOREIGN KEY (`country_id`) REFERENCES `loc_countries` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `loc_subcounties`
--
ALTER TABLE `loc_subcounties`
  ADD CONSTRAINT `fk_loc_subcounties_country` FOREIGN KEY (`country_id`) REFERENCES `loc_countries` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loc_subcounties_district` FOREIGN KEY (`district_id`) REFERENCES `loc_districts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loc_subcounties_region` FOREIGN KEY (`region_id`) REFERENCES `loc_regions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `loc_villages`
--
ALTER TABLE `loc_villages`
  ADD CONSTRAINT `fk_loc_villages_country` FOREIGN KEY (`country_id`) REFERENCES `loc_countries` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loc_villages_district` FOREIGN KEY (`district_id`) REFERENCES `loc_districts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loc_villages_region` FOREIGN KEY (`region_id`) REFERENCES `loc_regions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_loc_villages_subcounty` FOREIGN KEY (`subcounty_id`) REFERENCES `loc_subcounties` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_payments_property` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `properties`
--
ALTER TABLE `properties`
  ADD CONSTRAINT `fk_properties_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_country` FOREIGN KEY (`country_id`) REFERENCES `loc_countries` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_district` FOREIGN KEY (`district_id`) REFERENCES `loc_districts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_owner` FOREIGN KEY (`owner_id`) REFERENCES `owners` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_region` FOREIGN KEY (`region_id`) REFERENCES `loc_regions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_staff` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_subcounty` FOREIGN KEY (`subcounty_id`) REFERENCES `loc_subcounties` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_properties_village` FOREIGN KEY (`village_id`) REFERENCES `loc_villages` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `property_specs`
--
ALTER TABLE `property_specs`
  ADD CONSTRAINT `fk_property_specs_property` FOREIGN KEY (`property_id`) REFERENCES `properties` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_property_specs_specification` FOREIGN KEY (`specification_id`) REFERENCES `specifications` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
