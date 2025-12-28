-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Dec 28, 2025 at 02:27 PM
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
-- Database: `service_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `job_requests`
--
Create a Database service_db;
use service_db;


CREATE TABLE `job_requests` (
  `id` int(11) NOT NULL,
  `seeker_id` int(11) NOT NULL,
  `skill` varchar(50) NOT NULL,
  `district` varchar(50) DEFAULT NULL,
  `status` enum('open','assigned','closed') DEFAULT 'open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `assigned_provider_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--


CREATE TABLE `provider_notifications` (
  `id` int(11) NOT NULL,
  `provider_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `status` enum('unread','read','accepted','rejected') DEFAULT 'unread',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Table structure for table `service_provider`
--

CREATE TABLE `service_provider` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL CHECK (`age` >= 18),
  `gender` enum('male','female','other') NOT NULL,
  `contact` bigint(20) NOT NULL CHECK (`contact` between 1000000000 and 9999999999),
  `altcontact` bigint(20) DEFAULT NULL CHECK (`altcontact` between 1000000000 and 9999999999 or `altcontact` is null),
  `address` text NOT NULL,
  `govid` varchar(50) NOT NULL,
  `experience` int(11) NOT NULL DEFAULT 0 CHECK (`experience` >= 0),
  `shifts` enum('day','night') DEFAULT NULL,
  `skill` enum('painter','carpenter','electrician','plumber','mason','household','welder') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Table structure for table `service_seeker`
--

CREATE TABLE `service_seeker` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `contact` bigint(20) NOT NULL CHECK (`contact` between 1000000000 and 9999999999),
  `address` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- Indexes for table `job_requests`
--
ALTER TABLE `job_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_seeker_id` (`seeker_id`),
  ADD KEY `idx_skill` (`skill`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_job_created_at` (`created_at`),
  ADD KEY `assigned_provider_id` (`assigned_provider_id`);

--
-- Indexes for table `provider_notifications`
--
ALTER TABLE `provider_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_provider_id` (`provider_id`),
  ADD KEY `idx_job_id` (`job_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_notif_created_at` (`created_at`);

--
-- Indexes for table `service_provider`
--
ALTER TABLE `service_provider`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_skill` (`skill`),
  ADD KEY `idx_contact` (`contact`),
  ADD KEY `idx_provider_skill_contact` (`skill`,`contact`);

--
-- Indexes for table `service_seeker`
--
ALTER TABLE `service_seeker`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_contact` (`contact`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `job_requests`
--
ALTER TABLE `job_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `provider_notifications`
--
ALTER TABLE `provider_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `service_provider`
--
ALTER TABLE `service_provider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `service_seeker`
--
ALTER TABLE `service_seeker`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `job_requests`
--
ALTER TABLE `job_requests`
  ADD CONSTRAINT `job_requests_ibfk_1` FOREIGN KEY (`seeker_id`) REFERENCES `service_seeker` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `job_requests_ibfk_2` FOREIGN KEY (`assigned_provider_id`) REFERENCES `service_provider` (`id`);

--
-- Constraints for table `provider_notifications`
--
ALTER TABLE `provider_notifications`
  ADD CONSTRAINT `provider_notifications_ibfk_1` FOREIGN KEY (`provider_id`) REFERENCES `service_provider` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `provider_notifications_ibfk_2` FOREIGN KEY (`job_id`) REFERENCES `job_requests` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
