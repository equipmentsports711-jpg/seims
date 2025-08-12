-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 07, 2025 at 04:03 PM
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
-- Database: `seims_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categories_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`categories_id`, `category_name`) VALUES
(13, 'Basketball'),
(14, 'Volleyball'),
(15, 'ML'),
(16, 'Swimming'),
(18, 'Chess'),
(19, 'Football'),
(20, 'Archery'),
(21, 'Badminton'),
(22, 'Baseball'),
(24, 'Taekwondo'),
(25, 'Karate-do	'),
(26, 'addawd');

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `equipment_id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `categories_id` int(10) NOT NULL,
  `status` enum('available','unavailable') NOT NULL DEFAULT 'available',
  `quantity` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`equipment_id`, `image`, `name`, `categories_id`, `status`, `quantity`) VALUES
(19, '1745842824_ff97fd811b05ea0417f6.jpg', 'Volleyball Net', 14, 'available', 7),
(20, '1745842947_5a967451bf89a437e0aa.webp', 'Chess Board', 18, 'available', 3),
(21, '1745843017_98fd28f1b01f652a3936.jpg', 'Spalding Ball', 13, 'unavailable', 0),
(22, '1745843039_f1b2ab753b5026a6b462.jpg', 'Mikasa Ball', 14, 'available', 6);

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `reservation_id` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  `time_of_use` time NOT NULL,
  `status` enum('pending','approved','rejected','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reservation_date` datetime DEFAULT current_timestamp(),
  `quantity_returned` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`reservation_id`, `id`, `time_of_use`, `status`, `created_at`, `reservation_date`, `quantity_returned`) VALUES
(58, 2022100143, '15:48:00', 'approved', '2025-04-28 07:48:33', '2025-04-28 07:48:33', 0),
(59, 2022100143, '20:28:00', 'approved', '2025-04-28 12:28:04', '2025-04-28 12:28:04', 0),
(60, 2022100143, '09:42:00', 'pending', '2025-04-29 01:42:40', '2025-04-29 01:42:40', 0);

-- --------------------------------------------------------

--
-- Table structure for table `reservation_items`
--

CREATE TABLE `reservation_items` (
  `item_id` int(11) NOT NULL,
  `reservation_id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservation_items`
--

INSERT INTO `reservation_items` (`item_id`, `reservation_id`, `equipment_id`, `quantity`) VALUES
(20, 58, 19, 1),
(21, 59, 19, 1),
(22, 59, 20, 1),
(23, 59, 21, 1),
(24, 59, 22, 1),
(25, 60, 19, 1),
(26, 60, 20, 1),
(27, 60, 21, 1);

-- --------------------------------------------------------

--
-- Table structure for table `reservation_logs`
--

CREATE TABLE `reservation_logs` (
  `log_id` int(11) NOT NULL,
  `reservation_id` int(11) DEFAULT NULL,
  `id` int(11) DEFAULT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `reservation_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservation_logs`
--

INSERT INTO `reservation_logs` (`log_id`, `reservation_id`, `id`, `equipment_id`, `quantity`, `reservation_date`, `status`) VALUES
(51, 58, 2022100143, 19, 1, '2025-04-28 07:48:33', 'pending'),
(52, 59, 2022100143, 19, 1, '2025-04-28 12:28:04', 'pending'),
(53, 59, 2022100143, 20, 1, '2025-04-28 12:28:04', 'pending'),
(54, 59, 2022100143, 21, 1, '2025-04-28 12:28:04', 'pending'),
(55, 59, 2022100143, 22, 1, '2025-04-28 12:28:04', 'pending'),
(56, 60, 2022100143, 19, 1, '2025-04-29 01:42:40', 'pending'),
(57, 60, 2022100143, 20, 1, '2025-04-29 01:42:40', 'pending'),
(58, 60, 2022100143, 21, 1, '2025-04-29 01:42:40', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `studentoremployee_no` int(11) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `middle_initial` char(1) DEFAULT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `age` int(3) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL,
  `status` enum('active','disabled') NOT NULL DEFAULT 'active',
  `permissions` text DEFAULT NULL,
  `tau_account` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `studentoremployee_no`, `last_name`, `first_name`, `middle_initial`, `gender`, `age`, `password`, `role`, `status`, `permissions`, `tau_account`) VALUES
(2022100139, 0, 'admin', 'admin', 'a', 'Male', 20, '$2y$10$6/.PgeK9Y5vh37jwccrbTuX93pJSSeQ/u44IBlnykoYsb5VsQEFOa', 'admin', 'active', '{\"profile\":\"1\",\"equipment\":\"1\",\"reservations\":\"1\"}', 'pmdelacruz@tau.edu.ph'),
(2022100140, 2022100016, 'Tabilisma', 'Shienary', 'M', 'Female', 20, '$2y$10$J/booVgY41plOOsfC/s.M.q/2ZX.JFZ57Io98NT4k3KQNlZc9O3gG', 'user', 'active', '{\"profile\":\"1\",\"equipment\":\"1\",\"reservations\":\"1\"}', 'shienary@tau.edu.ph'),
(2022100141, 2022100141, 'Dancel', 'Joanna', 'B', 'Female', 20, '$2y$10$gf/BCnhAPBNHHxiPHs3Slu2lR8uYSFm6NnnYf8MoEvVAWC4j22bTK', 'user', 'active', '{\"profile\":\"1\",\"equipment\":\"1\",\"reservations\":\"1\"}', 'jmbdancel@tau.edu.ph'),
(2022100142, 2021100100, 'Dinong', 'Angelo', '', 'Male', 22, '$2y$10$0xjXWevtc7v/bPrHz7KwyOjMTx0RA/2XLum9vow/IjKLYqYz14EVm', 'user', 'active', '{\"profile\":\"1\",\"equipment\":\"1\",\"reservations\":\"1\"}', 'adinong2022@tau.edu.ph'),
(2022100143, 2022100110, 'Dela Cruz', 'Mac Rhon', 'B', 'Male', 21, '$2y$10$3vzzy5GHHnWZu6xO5Uxt3OLkSZv2VGdZalchbGB5LZWVQ/ERuT9Fm', 'user', 'active', '{\"profile\":\"1\",\"equipment\":\"1\",\"reservations\":\"1\"}', 'mrbdelacruz@tau.edu.ph');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categories_id`);

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_id`),
  ADD KEY `fk_equipment_category` (`categories_id`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`reservation_id`),
  ADD KEY `fk_reservations_user` (`id`);

--
-- Indexes for table `reservation_items`
--
ALTER TABLE `reservation_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `fk_reservation_items_reservation` (`reservation_id`),
  ADD KEY `fk_reservation_items_equipment` (`equipment_id`);

--
-- Indexes for table `reservation_logs`
--
ALTER TABLE `reservation_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `fk_logs_reservation` (`reservation_id`),
  ADD KEY `fk_logs_user` (`id`),
  ADD KEY `fk_logs_equipment` (`equipment_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `categories_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `equipment`
--
ALTER TABLE `equipment`
  MODIFY `equipment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `reservation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `reservation_items`
--
ALTER TABLE `reservation_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `reservation_logs`
--
ALTER TABLE `reservation_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2022100145;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `equipment`
--
ALTER TABLE `equipment`
  ADD CONSTRAINT `fk_equipment_category` FOREIGN KEY (`categories_id`) REFERENCES `categories` (`categories_id`) ON DELETE CASCADE;

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `fk_reservations_user` FOREIGN KEY (`id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservation_items`
--
ALTER TABLE `reservation_items`
  ADD CONSTRAINT `fk_reservation_items_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  ADD CONSTRAINT `fk_reservation_items_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservation_items_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservation_items_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`);

--
-- Constraints for table `reservation_logs`
--
ALTER TABLE `reservation_logs`
  ADD CONSTRAINT `fk_logs_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_logs_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_logs_user` FOREIGN KEY (`id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
