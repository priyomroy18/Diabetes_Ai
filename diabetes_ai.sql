-- phpMyAdmin SQL Dump
-- Fresh schema for diabetes_ai
-- Includes users -> accounts foreign key from the start
-- No sample/dummy data - clean tables ready for real use

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- --------------------------------------------------------

--
-- Database: `diabetes_ai`
--

DROP DATABASE IF EXISTS `diabetes_ai`;
CREATE DATABASE `diabetes_ai` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `diabetes_ai`;

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `user_id` varchar(20) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(30) DEFAULT NULL,
  `diabetes_type` varchar(50) DEFAULT NULL,
  `diabetes_status` varchar(30) DEFAULT NULL,
  `weight_kg` decimal(5,2) DEFAULT NULL,
  `height_cm` decimal(5,2) DEFAULT NULL,
  `waist_cm` decimal(5,2) DEFAULT NULL,
  `bmi` decimal(4,2) DEFAULT NULL,
  `hba1c` decimal(4,2) DEFAULT NULL,
  `fasting_glucose` decimal(5,2) DEFAULT NULL,
  `post_meal_glucose` decimal(5,2) DEFAULT NULL,
  `blood_pressure` varchar(20) DEFAULT NULL,
  `family_history` varchar(30) DEFAULT NULL,
  `family_members` varchar(50) DEFAULT NULL,
  `activity` varchar(30) DEFAULT NULL,
  `exercise_minutes` varchar(30) DEFAULT NULL,
  `sitting_hours` varchar(30) DEFAULT NULL,
  `sleep_hours_avg` decimal(3,1) DEFAULT NULL,
  `sleep_quality` varchar(30) DEFAULT NULL,
  `stress_level` varchar(30) DEFAULT NULL,
  `diet` varchar(30) DEFAULT NULL,
  `sugary_drinks` varchar(30) DEFAULT NULL,
  `sugary_food` varchar(30) DEFAULT NULL,
  `refined_carbs` varchar(30) DEFAULT NULL,
  `fibre_foods` varchar(30) DEFAULT NULL,
  `high_bp` varchar(20) DEFAULT NULL,
  `high_cholesterol` varchar(20) DEFAULT NULL,
  `fatty_liver` varchar(20) DEFAULT NULL,
  `sleep_apnea` varchar(20) DEFAULT NULL,
  `pcos` varchar(20) DEFAULT NULL,
  `pancreatic_history` varchar(20) DEFAULT NULL,
  `steroid_use` varchar(20) DEFAULT NULL,
  `gestational_diabetes` varchar(20) DEFAULT NULL,
  `currently_pregnant` varchar(20) DEFAULT NULL,
  `smoking` varchar(30) DEFAULT NULL,
  `alcohol` varchar(30) DEFAULT NULL,
  `medication` varchar(255) DEFAULT NULL,
  `treatment_adherence` decimal(3,2) DEFAULT NULL,
  `diet_adherence_score` decimal(3,2) DEFAULT NULL,
  `symptoms` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `account_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assessment_results`
--

CREATE TABLE `assessment_results` (
  `id` int(11) NOT NULL,
  `user_id` varchar(30) NOT NULL,
  `overall_level` varchar(50) DEFAULT NULL,
  `risk_level` varchar(50) DEFAULT NULL,
  `risk_score` int(11) DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `main_factors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`main_factors`)),
  `modifiable_factors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`modifiable_factors`)),
  `non_modifiable_factors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`non_modifiable_factors`)),
  `positive_factors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`positive_factors`)),
  `medical_attention` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`medical_attention`)),
  `missing_information` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`missing_information`)),
  `disclaimer` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recommendations`
--

CREATE TABLE `recommendations` (
  `id` int(11) NOT NULL,
  `user_id` varchar(30) NOT NULL,
  `recommendation_text` text NOT NULL,
  `recommendation_type` varchar(50) DEFAULT NULL,
  `priority` int(11) DEFAULT 3,
  `category` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Primary keys / indexes
--

ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `account_id` (`account_id`);

ALTER TABLE `assessment_results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

ALTER TABLE `recommendations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT
--

ALTER TABLE `accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `assessment_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `recommendations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Foreign key constraints
--

ALTER TABLE `users`
  ADD CONSTRAINT `users_account_fk`
  FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`)
  ON DELETE CASCADE;

ALTER TABLE `assessment_results`
  ADD CONSTRAINT `assessment_results_ibfk_1`
  FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
  ON DELETE CASCADE;

ALTER TABLE `recommendations`
  ADD CONSTRAINT `recommendations_ibfk_1`
  FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
  ON DELETE CASCADE;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
