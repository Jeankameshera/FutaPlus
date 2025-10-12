-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 12, 2025 at 07:32 PM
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
-- Database: `futaplusapp`
--

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `meter_number` varchar(100) DEFAULT NULL,
  `month` varchar(50) DEFAULT NULL,
  `amount` float NOT NULL,
  `status` enum('unpaid','paid') DEFAULT 'unpaid',
  `user_id` int(11) DEFAULT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `created_at` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `service_id`, `meter_number`, `month`, `amount`, `status`, `user_id`, `payment_id`, `created_at`) VALUES
(9, 2, '123456789', 'Janvier 2025', 300, 'paid', 2, 1, '2025-10-11'),
(10, 2, '078945612', 'Juillet 2025', 142000, 'paid', 2, 3, '2025-10-11'),
(11, 2, '078945612', 'Août 2025', 120000, 'unpaid', 2, NULL, '2025-10-11');

-- --------------------------------------------------------

--
-- Table structure for table `meters`
--

CREATE TABLE `meters` (
  `id` int(11) NOT NULL,
  `number` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `status` enum('Actif','Inactif','Maintenance') DEFAULT 'Actif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meters`
--

INSERT INTO `meters` (`id`, `number`, `user_id`, `service_id`, `status`, `created_at`, `updated_at`) VALUES
(1, '123456789', 2, 2, 'Actif', '2025-10-11 09:22:26', '2025-10-11 09:22:26');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `invoice_number` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('Airtel Money','Orange Money','Lumicash','Cashtel','Autre') NOT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `status` enum('pending','completed','failed') DEFAULT 'pending',
  `token` text NOT NULL,
  `plan` varchar(255) NOT NULL,
  `pin` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `user_id`, `service_id`, `invoice_number`, `amount`, `payment_method`, `phone_number`, `status`, `token`, `plan`, `pin`, `created_at`) VALUES
(1, 2, 2, '9', 300.00, 'Airtel Money', '61167928', 'completed', 'FVBJSWI4O0PK', 'Facture', 1234, '2025-10-11 07:35:24'),
(2, 2, 3, 'CP-1760169038', 10000.00, 'Airtel Money', '61167928', 'completed', 'SUCV18G7IYNM', 'Recharge', 1234, '2025-10-11 07:50:38'),
(3, 2, 2, '10', 142000.00, 'Airtel Money', '61167928', 'completed', '9BDSCFQAYENI', 'Facture', 1234, '2025-10-11 08:09:29'),
(4, 2, 3, 'CP-1760170416', 12000.00, 'Lumicash', '61167928', 'completed', 'AY5SBEKF90WX', 'Recharge', 1234, '2025-10-11 08:13:36'),
(5, 2, 4, 'CP-1760170626', 5000.00, 'Lumicash', '61167928', 'completed', 'D7QGVJO4NYXF', '2 Go', 1234, '2025-10-11 08:17:06'),
(6, 2, 5, 'CP-1760170781', 7000.00, 'Lumicash', '61167928', 'completed', 'D0J3KLSBF5VY', 'Basic', 1234, '2025-10-11 08:19:41'),
(7, 2, 6, 'CP-1760171013', 55000.00, 'Lumicash', '61167928', 'completed', 'OC47ZVA0FI1X', 'Recharge', 1234, '2025-10-11 08:23:33');

-- --------------------------------------------------------

--
-- Table structure for table `reset_tokens`
--

CREATE TABLE `reset_tokens` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expires_at` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `category` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `slug` varchar(100) DEFAULT NULL,
  `type` enum('prepaid','postpaid') DEFAULT 'postpaid',
  `plans` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`plans`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `name`, `description`, `created_at`, `category`, `image`, `slug`, `type`, `plans`) VALUES
(2, 'EAU', 'Paiement des factures d’eau.', '2025-10-09 15:12:56', 'Eau', '/PhotosServices/Eau.jpg', 'regideso', 'postpaid', NULL),
(3, 'CASH POWER (Electricité)', 'Achat de crédit d’électricité prépayée (Cash Power).', '2025-10-09 15:12:56', 'Électricité', '/PhotosServices/Elec.jpg', 'cashpower', 'postpaid', NULL),
(4, 'Internet', 'Paiement de vos connexion internet.', '2025-10-09 15:12:56', 'Connexion internet', '/PhotosServices/Wifi.jpg', 'internet', 'prepaid', '[\r\n            {\"name\": \"5 Go\", \"price\": 10000},\r\n            {\"name\": \"10 Go\", \"price\": 18000},\r\n            {\"name\": \"Illimité\", \"price\": 30000},\r\n            {\"name\": \"2 Go\", \"price\": 5000},\r\n            {\"name\": \"3 Go\", \"price\": 8000},\r\n            {\"name\": \"50 Mbps illimité\", \"price\": 60000},\r\n            {\"name\": \"100 Mbps illimité\", \"price\": 100000}\r\n        ]'),
(5, 'Tv', 'paiement de l abonnement canal.', '2025-10-09 15:12:56', 'Divertissement', '/PhotosServices/Tv2.jpg', 'tv', 'prepaid', '[\r\n            {\"name\": \"Access\", \"price\": 40000},\r\n            {\"name\": \"Evasion\", \"price\": 60000},\r\n            {\"name\": \"Evasion+\", \"price\": 80000},\r\n            {\"name\": \"Access+\", \"price\": 30000},\r\n            {\"name\": \"Tout Canal\", \"price\": 50000},\r\n            {\"name\": \"Basic\", \"price\": 7000},\r\n            {\"name\": \"Smart\", \"price\": 15000},\r\n            {\"name\": \"Super\", \"price\": 30000}\r\n        ]'),
(6, 'IMPOTS', 'Paiement des impôts divers.', '2025-10-09 15:12:56', 'Impôts', '/PhotosServices/jambo.jpg', 'impots', 'postpaid', NULL),
(7, 'Vignette Auto', 'Paiement de la Vignette annuelle.', '2025-10-09 15:12:56', 'Taxes', '/PhotosServices/car3.jpg', 'vignette', 'postpaid', NULL),
(8, 'TRANSPORT', 'Paiement des droits de transport et enregistrement et autres', '2025-10-09 15:12:56', 'Transport', NULL, 'amotrans', 'postpaid', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `role` enum('client','admin','agent') DEFAULT 'client',
  `is_blocked` tinyint(1) DEFAULT 0,
  `preferences` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`preferences`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `first_name`, `last_name`, `address`, `phone`, `profile_image`, `role`, `is_blocked`, `preferences`, `created_at`, `updated_at`) VALUES
(2, 'devtechkarhagomba@gmail.com', '$2y$10$qdCBVT7K954amu9oSYXwEexMolsJ/KeHd3BZnEvFcVi1pn0EKzmrK', 'Baraka', 'Alain', 'Bujumbura, Kinama Gitega 13th street nº14', '+25768050645', '/Uploads/profiles/user_2_1760169554.jpg', 'admin', 0, NULL, '2025-10-09 15:51:31', '2025-10-11 08:50:29'),
(3, 'kamesherajean@gmail.com', '$2y$10$DYVAoTdciu2JLxdBPiKc6uHf/n6vM9tbDkv.fjp889vUX0.4ReB7u', 'Jean', 'Kameshera', 'Carama', '62213951', NULL, 'admin', 0, NULL, '2025-10-11 11:45:15', '2025-10-11 11:48:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `fk_invoices_payment` (`payment_id`);

--
-- Indexes for table `meters`
--
ALTER TABLE `meters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_meter_service` (`number`,`service_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `reset_tokens`
--
ALTER TABLE `reset_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `meters`
--
ALTER TABLE `meters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `reset_tokens`
--
ALTER TABLE `reset_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `fk_invoices_payment` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `meters`
--
ALTER TABLE `meters`
  ADD CONSTRAINT `meters_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `meters_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reset_tokens`
--
ALTER TABLE `reset_tokens`
  ADD CONSTRAINT `reset_tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
