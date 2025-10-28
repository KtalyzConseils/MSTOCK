-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : ven. 02 août 2024 à 16:05
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `homestead`
--

-- --------------------------------------------------------

--
-- Structure de la table `accounts`
--

CREATE TABLE `accounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `account_number` varchar(191) NOT NULL,
  `account_details` text DEFAULT NULL,
  `account_type_id` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `is_closed` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `account_transactions`
--

CREATE TABLE `account_transactions` (
  `id` int(10) UNSIGNED NOT NULL,
  `account_id` int(11) NOT NULL,
  `type` enum('debit','credit') NOT NULL,
  `sub_type` enum('opening_balance','fund_transfer','deposit') DEFAULT NULL,
  `amount` decimal(22,4) NOT NULL,
  `reff_no` varchar(191) DEFAULT NULL,
  `operation_date` datetime NOT NULL,
  `created_by` int(11) NOT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `transaction_payment_id` int(11) DEFAULT NULL,
  `transfer_transaction_id` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `account_types`
--

CREATE TABLE `account_types` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `parent_account_type_id` int(11) DEFAULT NULL,
  `business_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` int(10) UNSIGNED NOT NULL,
  `log_name` varchar(191) DEFAULT NULL,
  `description` text NOT NULL,
  `subject_id` int(11) DEFAULT NULL,
  `subject_type` varchar(191) DEFAULT NULL,
  `event` varchar(191) DEFAULT NULL,
  `business_id` int(11) DEFAULT NULL,
  `causer_id` int(11) DEFAULT NULL,
  `causer_type` varchar(191) DEFAULT NULL,
  `properties` text DEFAULT NULL,
  `batch_uuid` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `activity_log`
--

INSERT INTO `activity_log` (`id`, `log_name`, `description`, `subject_id`, `subject_type`, `event`, `business_id`, `causer_id`, `causer_type`, `properties`, `batch_uuid`, `created_at`, `updated_at`) VALUES
(1, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 07:19:26', '2024-05-28 07:19:26'),
(2, 'default', 'added', 2, 'App\\Contact', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 07:44:06', '2024-05-28 07:44:06'),
(3, 'default', 'added', 2, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":0}}', NULL, '2024-05-28 07:46:56', '2024-05-28 07:46:56'),
(4, 'default', 'added', 3, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":12500}}', NULL, '2024-05-28 08:28:43', '2024-05-28 08:28:43'),
(5, 'default', 'logout', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 12:45:26', '2024-05-28 12:45:26'),
(6, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 12:46:00', '2024-05-28 12:46:00'),
(7, 'default', 'logout', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 12:46:04', '2024-05-28 12:46:04'),
(8, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 12:46:31', '2024-05-28 12:46:31'),
(9, 'default', 'logout', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 12:47:32', '2024-05-28 12:47:32'),
(10, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-28 12:47:35', '2024-05-28 12:47:35'),
(11, 'default', 'logout', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-29 06:59:55', '2024-05-29 06:59:55'),
(12, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-29 07:00:13', '2024-05-29 07:00:13'),
(13, 'default', 'edited', 3, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":12500},\"old\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":\"12500.0000\"}}', NULL, '2024-05-29 08:41:31', '2024-05-29 08:41:31'),
(14, 'default', 'added', 4, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"shipping_status\":\"ordered\",\"final_total\":10625}}', NULL, '2024-05-29 11:38:23', '2024-05-29 11:38:23'),
(15, 'default', 'added', 5, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":6250}}', NULL, '2024-05-29 11:40:08', '2024-05-29 11:40:08'),
(16, 'default', 'edited', 3, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":12500},\"old\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":\"12500.0000\"}}', NULL, '2024-05-29 12:28:45', '2024-05-29 12:28:45'),
(17, 'default', 'added', 6, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":5937.5}}', NULL, '2024-05-29 12:29:43', '2024-05-29 12:29:43'),
(18, 'default', 'added', 7, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":6250}}', NULL, '2024-05-29 12:31:21', '2024-05-29 12:31:21'),
(19, 'default', 'edited', 7, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"payment_status\":\"due\",\"final_total\":6250},\"old\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":\"6250.0000\"}}', NULL, '2024-05-29 12:32:51', '2024-05-29 12:32:51'),
(20, 'default', 'added', 8, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-05-29 12:33:54', '2024-05-29 12:33:54'),
(21, 'default', 'added', 9, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":5500}}', NULL, '2024-05-29 13:00:03', '2024-05-29 13:00:03'),
(22, 'default', 'added', 10, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":5500}}', NULL, '2024-05-29 13:02:08', '2024-05-29 13:02:08'),
(23, 'default', 'added', 11, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":5500}}', NULL, '2024-05-29 13:03:55', '2024-05-29 13:03:55'),
(24, 'default', 'edited', 11, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":5500},\"old\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":\"5500.0000\"}}', NULL, '2024-05-29 13:11:46', '2024-05-29 13:11:46'),
(25, 'default', 'edited', 7, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"payment_status\":\"due\",\"final_total\":6250},\"old\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"payment_status\":\"due\",\"final_total\":\"6250.0000\"}}', NULL, '2024-05-29 13:12:56', '2024-05-29 13:12:56'),
(26, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-05-30 06:37:28', '2024-05-30 06:37:28'),
(27, 'default', 'added', 12, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":21250}}', NULL, '2024-05-30 08:57:25', '2024-05-30 08:57:25'),
(28, 'default', 'added', 13, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":6250}}', NULL, '2024-05-30 08:58:56', '2024-05-30 08:58:56'),
(29, 'default', 'sell_deleted', 9, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"id\":9,\"invoice_no\":\"2024\\/0006\",\"attributes\":{\"type\":\"sell\",\"status\":\"draft\",\"sub_status\":\"proforma\",\"final_total\":\"5500.0000\"}}', NULL, '2024-05-30 09:01:28', '2024-05-30 09:01:28'),
(30, 'default', 'edited', 12, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":21250},\"old\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":\"21250.0000\"}}', NULL, '2024-05-30 11:04:59', '2024-05-30 11:04:59'),
(31, 'default', 'added', 14, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-05-30 11:31:16', '2024-05-30 11:31:16'),
(32, 'default', 'added', 15, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-05-30 11:44:13', '2024-05-30 11:44:13'),
(33, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-06-12 06:36:21', '2024-06-12 06:36:21'),
(34, 'default', 'added', 16, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-06-12 07:34:49', '2024-06-12 07:34:49'),
(35, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-06-13 07:13:37', '2024-06-13 07:13:37'),
(36, 'default', 'added', 17, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-06-13 07:28:23', '2024-06-13 07:28:23'),
(37, 'default', 'added', 18, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-06-13 07:30:36', '2024-06-13 07:30:36'),
(38, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-06-14 12:17:00', '2024-06-14 12:17:00'),
(39, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-06-18 05:26:52', '2024-06-18 05:26:52'),
(40, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-06-20 05:31:49', '2024-06-20 05:31:49'),
(41, 'default', 'added', 19, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-06-20 05:32:59', '2024-06-20 05:32:59'),
(42, 'default', 'added', 20, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":12500}}', NULL, '2024-06-20 06:21:33', '2024-06-20 06:21:33'),
(43, 'default', 'added', 3, 'App\\Contact', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-06-20 07:00:40', '2024-06-20 07:00:40'),
(44, 'default', 'added', 21, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":6250}}', NULL, '2024-06-20 07:03:29', '2024-06-20 07:03:29'),
(45, 'default', 'added', 22, 'App\\Transaction', NULL, 2, 4, 'App\\User', '{\"attributes\":{\"type\":\"sell\",\"status\":\"final\",\"payment_status\":\"paid\",\"final_total\":11875}}', NULL, '2024-06-20 07:05:18', '2024-06-20 07:05:18'),
(46, 'default', 'logout', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-06-20 08:21:22', '2024-06-20 08:21:22'),
(47, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-07-17 08:25:02', '2024-07-17 08:25:02'),
(48, 'default', 'logout', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-07-17 08:58:48', '2024-07-17 08:58:48'),
(49, 'default', 'login', 4, 'App\\User', NULL, 2, 4, 'App\\User', '[]', NULL, '2024-07-18 08:06:55', '2024-07-18 08:06:55');

-- --------------------------------------------------------

--
-- Structure de la table `barcodes`
--

CREATE TABLE `barcodes` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `width` double(22,4) DEFAULT NULL,
  `height` double(22,4) DEFAULT NULL,
  `paper_width` double(22,4) DEFAULT NULL,
  `paper_height` double(22,4) DEFAULT NULL,
  `top_margin` double(22,4) DEFAULT NULL,
  `left_margin` double(22,4) DEFAULT NULL,
  `row_distance` double(22,4) DEFAULT NULL,
  `col_distance` double(22,4) DEFAULT NULL,
  `stickers_in_one_row` int(11) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_continuous` tinyint(1) NOT NULL DEFAULT 0,
  `stickers_in_one_sheet` int(11) DEFAULT NULL,
  `business_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `barcodes`
--

INSERT INTO `barcodes` (`id`, `name`, `description`, `width`, `height`, `paper_width`, `paper_height`, `top_margin`, `left_margin`, `row_distance`, `col_distance`, `stickers_in_one_row`, `is_default`, `is_continuous`, `stickers_in_one_sheet`, `business_id`, `created_at`, `updated_at`) VALUES
(1, '20 Labels per Sheet', 'Sheet Size: 8.5\" x 11\", Label Size: 4\" x 1\", Labels per sheet: 20', 4.0000, 1.0000, 8.5000, 11.0000, 0.5000, 0.1250, 0.0000, 0.1875, 2, 0, 0, 20, NULL, '2017-12-18 05:13:44', '2017-12-18 05:13:44'),
(2, '30 Labels per sheet', 'Sheet Size: 8.5\" x 11\", Label Size: 2.625\" x 1\", Labels per sheet: 30', 2.6250, 1.0000, 8.5000, 11.0000, 0.5000, 0.1880, 0.0000, 0.1250, 3, 0, 0, 30, NULL, '2017-12-18 05:04:39', '2017-12-18 05:10:40'),
(3, '32 Labels per sheet', 'Sheet Size: 8.5\" x 11\", Label Size: 2\" x 1.25\", Labels per sheet: 32', 2.0000, 1.2500, 8.5000, 11.0000, 0.5000, 0.2500, 0.0000, 0.0000, 4, 0, 0, 32, NULL, '2017-12-18 04:55:40', '2017-12-18 04:55:40'),
(4, '40 Labels per sheet', 'Sheet Size: 8.5\" x 11\", Label Size: 2\" x 1\", Labels per sheet: 40', 2.0000, 1.0000, 8.5000, 11.0000, 0.5000, 0.2500, 0.0000, 0.0000, 4, 0, 0, 40, NULL, '2017-12-18 04:58:40', '2017-12-18 04:58:40'),
(5, '50 Labels per Sheet', 'Sheet Size: 8.5\" x 11\", Label Size: 1.5\" x 1\", Labels per sheet: 50', 1.5000, 1.0000, 8.5000, 11.0000, 0.5000, 0.5000, 0.0000, 0.0000, 5, 0, 0, 50, NULL, '2017-12-18 04:51:10', '2017-12-18 04:51:10'),
(6, 'Continuous Rolls - 31.75mm x 25.4mm', 'Label Size: 31.75mm x 25.4mm, Gap: 3.18mm', 1.2500, 1.0000, 1.2500, 0.0000, 0.1250, 0.0000, 0.1250, 0.0000, 1, 0, 1, NULL, NULL, '2017-12-18 04:51:10', '2017-12-18 04:51:10'),
(7, 'Footer', 'Footer', 550.0000, 550.0000, 550.0000, NULL, 0.0000, 0.0000, 51.0000, 51.0000, 550, 1, 1, 28, 2, '2024-05-29 07:48:42', '2024-05-29 07:48:42');

-- --------------------------------------------------------

--
-- Structure de la table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(10) UNSIGNED NOT NULL,
  `contact_id` int(10) UNSIGNED NOT NULL,
  `waiter_id` int(10) UNSIGNED DEFAULT NULL,
  `table_id` int(10) UNSIGNED DEFAULT NULL,
  `correspondent_id` int(11) DEFAULT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `location_id` int(10) UNSIGNED NOT NULL,
  `booking_start` datetime NOT NULL,
  `booking_end` datetime NOT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `booking_status` varchar(191) NOT NULL,
  `booking_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `brands`
--

INSERT INTO `brands` (`id`, `business_id`, `name`, `description`, `created_by`, `deleted_at`, `created_at`, `updated_at`) VALUES
(15, 2, 'Made in Benin', 'Made in Benin', 4, NULL, '2024-05-28 07:31:38', '2024-05-28 07:31:38');

-- --------------------------------------------------------

--
-- Structure de la table `business`
--

CREATE TABLE `business` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `currency_id` int(10) UNSIGNED NOT NULL,
  `start_date` date DEFAULT NULL,
  `tax_number_1` varchar(100) DEFAULT NULL,
  `tax_label_1` varchar(10) DEFAULT NULL,
  `tax_number_2` varchar(100) DEFAULT NULL,
  `tax_label_2` varchar(10) DEFAULT NULL,
  `code_label_1` varchar(191) DEFAULT NULL,
  `code_1` varchar(191) DEFAULT NULL,
  `code_label_2` varchar(191) DEFAULT NULL,
  `code_2` varchar(191) DEFAULT NULL,
  `default_sales_tax` int(10) UNSIGNED DEFAULT NULL,
  `default_profit_percent` double(5,2) NOT NULL DEFAULT 0.00,
  `owner_id` int(10) UNSIGNED NOT NULL,
  `time_zone` varchar(191) NOT NULL DEFAULT 'Asia/Kolkata',
  `fy_start_month` tinyint(4) NOT NULL DEFAULT 1,
  `accounting_method` enum('fifo','lifo','avco') NOT NULL DEFAULT 'fifo',
  `default_sales_discount` decimal(5,2) DEFAULT NULL,
  `sell_price_tax` enum('includes','excludes') NOT NULL DEFAULT 'includes',
  `logo` varchar(191) DEFAULT NULL,
  `sku_prefix` varchar(191) DEFAULT NULL,
  `enable_product_expiry` tinyint(1) NOT NULL DEFAULT 0,
  `expiry_type` enum('add_expiry','add_manufacturing') NOT NULL DEFAULT 'add_expiry',
  `on_product_expiry` enum('keep_selling','stop_selling','auto_delete') NOT NULL DEFAULT 'keep_selling',
  `stop_selling_before` int(11) NOT NULL COMMENT 'Stop selling expied item n days before expiry',
  `enable_tooltip` tinyint(1) NOT NULL DEFAULT 1,
  `purchase_in_diff_currency` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Allow purchase to be in different currency then the business currency',
  `purchase_currency_id` int(10) UNSIGNED DEFAULT NULL,
  `p_exchange_rate` decimal(20,3) NOT NULL DEFAULT 1.000,
  `transaction_edit_days` int(10) UNSIGNED NOT NULL DEFAULT 30,
  `stock_expiry_alert_days` int(10) UNSIGNED NOT NULL DEFAULT 30,
  `keyboard_shortcuts` text DEFAULT NULL,
  `pos_settings` text DEFAULT NULL,
  `weighing_scale_setting` text NOT NULL COMMENT 'used to store the configuration of weighing scale',
  `enable_brand` tinyint(1) NOT NULL DEFAULT 1,
  `enable_category` tinyint(1) NOT NULL DEFAULT 1,
  `enable_sub_category` tinyint(1) NOT NULL DEFAULT 1,
  `enable_price_tax` tinyint(1) NOT NULL DEFAULT 1,
  `enable_purchase_status` tinyint(1) DEFAULT 1,
  `enable_lot_number` tinyint(1) NOT NULL DEFAULT 0,
  `default_unit` int(11) DEFAULT NULL,
  `enable_sub_units` tinyint(1) NOT NULL DEFAULT 0,
  `enable_racks` tinyint(1) NOT NULL DEFAULT 0,
  `enable_row` tinyint(1) NOT NULL DEFAULT 0,
  `enable_position` tinyint(1) NOT NULL DEFAULT 0,
  `enable_editing_product_from_purchase` tinyint(1) NOT NULL DEFAULT 1,
  `sales_cmsn_agnt` enum('logged_in_user','user','cmsn_agnt') DEFAULT NULL,
  `item_addition_method` tinyint(1) NOT NULL DEFAULT 1,
  `enable_inline_tax` tinyint(1) NOT NULL DEFAULT 1,
  `currency_symbol_placement` enum('before','after') NOT NULL DEFAULT 'before',
  `enabled_modules` text DEFAULT NULL,
  `date_format` varchar(191) NOT NULL DEFAULT 'm/d/Y',
  `time_format` enum('12','24') NOT NULL DEFAULT '24',
  `currency_precision` tinyint(4) NOT NULL DEFAULT 2,
  `quantity_precision` tinyint(4) NOT NULL DEFAULT 2,
  `ref_no_prefixes` text DEFAULT NULL,
  `theme_color` char(20) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `enable_rp` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'rp is the short form of reward points',
  `rp_name` varchar(191) DEFAULT NULL COMMENT 'rp is the short form of reward points',
  `amount_for_unit_rp` decimal(22,4) NOT NULL DEFAULT 1.0000 COMMENT 'rp is the short form of reward points',
  `min_order_total_for_rp` decimal(22,4) NOT NULL DEFAULT 1.0000 COMMENT 'rp is the short form of reward points',
  `max_rp_per_order` int(11) DEFAULT NULL COMMENT 'rp is the short form of reward points',
  `redeem_amount_per_unit_rp` decimal(22,4) NOT NULL DEFAULT 1.0000 COMMENT 'rp is the short form of reward points',
  `min_order_total_for_redeem` decimal(22,4) NOT NULL DEFAULT 1.0000 COMMENT 'rp is the short form of reward points',
  `min_redeem_point` int(11) DEFAULT NULL COMMENT 'rp is the short form of reward points',
  `max_redeem_point` int(11) DEFAULT NULL COMMENT 'rp is the short form of reward points',
  `rp_expiry_period` int(11) DEFAULT NULL COMMENT 'rp is the short form of reward points',
  `rp_expiry_type` enum('month','year') NOT NULL DEFAULT 'year' COMMENT 'rp is the short form of reward points',
  `email_settings` text DEFAULT NULL,
  `sms_settings` text DEFAULT NULL,
  `custom_labels` text DEFAULT NULL,
  `common_settings` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `num_ifu` varchar(191) DEFAULT NULL,
  `emecef_token` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `business`
--

INSERT INTO `business` (`id`, `name`, `currency_id`, `start_date`, `tax_number_1`, `tax_label_1`, `tax_number_2`, `tax_label_2`, `code_label_1`, `code_1`, `code_label_2`, `code_2`, `default_sales_tax`, `default_profit_percent`, `owner_id`, `time_zone`, `fy_start_month`, `accounting_method`, `default_sales_discount`, `sell_price_tax`, `logo`, `sku_prefix`, `enable_product_expiry`, `expiry_type`, `on_product_expiry`, `stop_selling_before`, `enable_tooltip`, `purchase_in_diff_currency`, `purchase_currency_id`, `p_exchange_rate`, `transaction_edit_days`, `stock_expiry_alert_days`, `keyboard_shortcuts`, `pos_settings`, `weighing_scale_setting`, `enable_brand`, `enable_category`, `enable_sub_category`, `enable_price_tax`, `enable_purchase_status`, `enable_lot_number`, `default_unit`, `enable_sub_units`, `enable_racks`, `enable_row`, `enable_position`, `enable_editing_product_from_purchase`, `sales_cmsn_agnt`, `item_addition_method`, `enable_inline_tax`, `currency_symbol_placement`, `enabled_modules`, `date_format`, `time_format`, `currency_precision`, `quantity_precision`, `ref_no_prefixes`, `theme_color`, `created_by`, `enable_rp`, `rp_name`, `amount_for_unit_rp`, `min_order_total_for_rp`, `max_rp_per_order`, `redeem_amount_per_unit_rp`, `min_order_total_for_redeem`, `min_redeem_point`, `max_redeem_point`, `rp_expiry_period`, `rp_expiry_type`, `email_settings`, `sms_settings`, `custom_labels`, `common_settings`, `is_active`, `created_at`, `updated_at`, `num_ifu`, `emecef_token`) VALUES
(2, 'Alpha Stock', 41, '2024-05-28', '18', 'TVA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.00, 4, 'Africa/Abidjan', 1, 'fifo', 0.00, 'includes', NULL, NULL, 0, 'add_expiry', 'keep_selling', 0, 1, 0, NULL, 1.000, 30, 30, '{\"pos\":{\"express_checkout\":\"shift+e\",\"pay_n_ckeckout\":\"shift+p\",\"draft\":\"shift+d\",\"cancel\":\"shift+c\",\"recent_product_quantity\":\"f2\",\"weighing_scale\":null,\"edit_discount\":\"shift+i\",\"edit_order_tax\":\"shift+t\",\"add_payment_row\":\"shift+r\",\"finalize_payment\":\"shift+f\",\"add_new_product\":\"f4\"}}', '{\"amount_rounding_method\":null,\"cmmsn_calculation_type\":\"invoice_value\",\"razor_pay_key_id\":null,\"razor_pay_key_secret\":null,\"stripe_public_key\":null,\"stripe_secret_key\":null,\"cash_denominations\":null,\"enable_cash_denomination_on\":\"pos_screen\",\"disable_pay_checkout\":0,\"disable_draft\":0,\"disable_express_checkout\":0,\"hide_product_suggestion\":0,\"hide_recent_trans\":0,\"disable_discount\":0,\"disable_order_tax\":0,\"is_pos_subtotal_editable\":0}', '{\"label_prefix\":null,\"product_sku_length\":\"2\",\"qty_length\":\"3\",\"qty_length_decimal\":\"2\"}', 1, 1, 1, 1, 1, 0, NULL, 0, 0, 0, 0, 1, NULL, 1, 1, 'before', '[\"purchases\",\"add_sale\",\"pos_sale\",\"stock_transfers\",\"stock_adjustment\",\"expenses\"]', 'd-m-Y', '12', 2, 2, '{\"purchase\":\"PO\",\"purchase_return\":null,\"purchase_requisition\":null,\"purchase_order\":null,\"stock_transfer\":\"ST\",\"stock_adjustment\":\"SA\",\"sell_return\":\"CN\",\"expense\":\"EP\",\"contacts\":\"CO\",\"purchase_payment\":\"PP\",\"sell_payment\":\"SP\",\"expense_payment\":null,\"business_location\":\"BL\",\"username\":null,\"subscription\":null,\"draft\":null,\"sales_order\":null}', NULL, NULL, 0, NULL, 1.0000, 1.0000, NULL, 1.0000, 1.0000, NULL, NULL, NULL, 'year', '{\"mail_driver\":\"smtp\",\"mail_host\":null,\"mail_port\":null,\"mail_username\":\"homestead\",\"mail_password\":\"secret\",\"mail_encryption\":null,\"mail_from_address\":null,\"mail_from_name\":null}', '{\"sms_service\":\"other\",\"nexmo_key\":null,\"nexmo_secret\":null,\"nexmo_from\":null,\"twilio_sid\":null,\"twilio_token\":null,\"twilio_from\":null,\"url\":null,\"send_to_param_name\":\"to\",\"msg_param_name\":\"text\",\"request_method\":\"post\",\"header_1\":null,\"header_val_1\":null,\"header_2\":null,\"header_val_2\":null,\"header_3\":null,\"header_val_3\":null,\"param_1\":null,\"param_val_1\":null,\"param_2\":null,\"param_val_2\":null,\"param_3\":null,\"param_val_3\":null,\"param_4\":null,\"param_val_4\":null,\"param_5\":null,\"param_val_5\":null,\"param_6\":null,\"param_val_6\":null,\"param_7\":null,\"param_val_7\":null,\"param_8\":null,\"param_val_8\":null,\"param_9\":null,\"param_val_9\":null,\"param_10\":null,\"param_val_10\":null}', '{\"payments\":{\"custom_pay_1\":null,\"custom_pay_2\":null,\"custom_pay_3\":null,\"custom_pay_4\":null,\"custom_pay_5\":null,\"custom_pay_6\":null,\"custom_pay_7\":null},\"contact\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null,\"custom_field_5\":null,\"custom_field_6\":null,\"custom_field_7\":null,\"custom_field_8\":null,\"custom_field_9\":null,\"custom_field_10\":null},\"product\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null,\"custom_field_5\":null,\"custom_field_6\":null,\"custom_field_7\":null,\"custom_field_8\":null,\"custom_field_9\":null,\"custom_field_10\":null,\"custom_field_11\":null,\"custom_field_12\":null,\"custom_field_13\":null,\"custom_field_14\":null,\"custom_field_15\":null,\"custom_field_16\":null,\"custom_field_17\":null,\"custom_field_18\":null,\"custom_field_19\":null,\"custom_field_20\":null},\"product_cf_details\":{\"1\":{\"type\":null,\"dropdown_options\":null},\"2\":{\"type\":null,\"dropdown_options\":null},\"3\":{\"type\":null,\"dropdown_options\":null},\"4\":{\"type\":null,\"dropdown_options\":null},\"5\":{\"type\":null,\"dropdown_options\":null},\"6\":{\"type\":null,\"dropdown_options\":null},\"7\":{\"type\":null,\"dropdown_options\":null},\"8\":{\"type\":null,\"dropdown_options\":null},\"9\":{\"type\":null,\"dropdown_options\":null},\"10\":{\"type\":null,\"dropdown_options\":null},\"11\":{\"type\":null,\"dropdown_options\":null},\"12\":{\"type\":null,\"dropdown_options\":null},\"13\":{\"type\":null,\"dropdown_options\":null},\"14\":{\"type\":null,\"dropdown_options\":null},\"15\":{\"type\":null,\"dropdown_options\":null},\"16\":{\"type\":null,\"dropdown_options\":null},\"17\":{\"type\":null,\"dropdown_options\":null},\"18\":{\"type\":null,\"dropdown_options\":null},\"19\":{\"type\":null,\"dropdown_options\":null},\"20\":{\"type\":null,\"dropdown_options\":null}},\"location\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null},\"user\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null},\"purchase\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null},\"purchase_shipping\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null,\"custom_field_5\":null},\"sell\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null},\"shipping\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null,\"custom_field_5\":null},\"types_of_service\":{\"custom_field_1\":null,\"custom_field_2\":null,\"custom_field_3\":null,\"custom_field_4\":null,\"custom_field_5\":null,\"custom_field_6\":null}}', '{\"default_credit_limit\":null,\"default_datatable_page_entries\":\"25\"}', 1, '2024-05-28 12:49:03', '2024-06-18 06:00:59', '3202391786505', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6IjMyMDIzOTE3ODY1MDV8VFMwMTAwNjI0NiIsInJvbGUiOiJUYXhwYXllciIsIm5iZiI6MTcxNjkwNzY2MCwiZXhwIjoxNzE5NTI5MjAwLCJpYXQiOjE3MTY5MDc2NjAsImlzcyI6ImltcG90cy5iaiIsImF1ZCI6ImltcG90cy5iaiJ9.KRynweQmUNvpYfP7ykX4AAlghh21AyTExan3OnPnVtg');

-- --------------------------------------------------------

--
-- Structure de la table `business_locations`
--

CREATE TABLE `business_locations` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `location_id` varchar(191) DEFAULT NULL,
  `name` varchar(256) NOT NULL,
  `landmark` text DEFAULT NULL,
  `country` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `zip_code` char(7) NOT NULL,
  `invoice_scheme_id` int(10) UNSIGNED NOT NULL,
  `sale_invoice_scheme_id` int(11) DEFAULT NULL,
  `invoice_layout_id` int(10) UNSIGNED NOT NULL,
  `sale_invoice_layout_id` int(11) DEFAULT NULL,
  `selling_price_group_id` int(11) DEFAULT NULL,
  `print_receipt_on_invoice` tinyint(1) DEFAULT 1,
  `receipt_printer_type` enum('browser','printer') NOT NULL DEFAULT 'browser',
  `printer_id` int(11) DEFAULT NULL,
  `mobile` varchar(191) DEFAULT NULL,
  `alternate_number` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `website` varchar(191) DEFAULT NULL,
  `featured_products` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `default_payment_accounts` text DEFAULT NULL,
  `custom_field1` varchar(191) DEFAULT NULL,
  `custom_field2` varchar(191) DEFAULT NULL,
  `custom_field3` varchar(191) DEFAULT NULL,
  `custom_field4` varchar(191) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `business_locations`
--

INSERT INTO `business_locations` (`id`, `business_id`, `location_id`, `name`, `landmark`, `country`, `state`, `city`, `zip_code`, `invoice_scheme_id`, `sale_invoice_scheme_id`, `invoice_layout_id`, `sale_invoice_layout_id`, `selling_price_group_id`, `print_receipt_on_invoice`, `receipt_printer_type`, `printer_id`, `mobile`, `alternate_number`, `email`, `website`, `featured_products`, `is_active`, `default_payment_accounts`, `custom_field1`, `custom_field2`, `custom_field3`, `custom_field4`, `deleted_at`, `created_at`, `updated_at`) VALUES
(2, 2, 'BL0001', 'Alpha Stock', 'Cotonou', 'Bénin', 'Afrique', 'Cotonou', 'BP 0808', 1, NULL, 1, 1, NULL, 1, 'browser', NULL, '51515151', '51515151', '', '', NULL, 1, '{\"cash\":{\"is_enabled\":1,\"account\":null},\"card\":{\"is_enabled\":1,\"account\":null},\"cheque\":{\"is_enabled\":1,\"account\":null},\"bank_transfer\":{\"is_enabled\":1,\"account\":null},\"other\":{\"is_enabled\":1,\"account\":null},\"custom_pay_1\":{\"is_enabled\":1,\"account\":null},\"custom_pay_2\":{\"is_enabled\":1,\"account\":null},\"custom_pay_3\":{\"is_enabled\":1,\"account\":null},\"custom_pay_4\":{\"is_enabled\":1,\"account\":null},\"custom_pay_5\":{\"is_enabled\":1,\"account\":null},\"custom_pay_6\":{\"is_enabled\":1,\"account\":null},\"custom_pay_7\":{\"is_enabled\":1,\"account\":null}}', NULL, NULL, NULL, NULL, NULL, '2024-05-28 12:49:03', '2024-05-28 12:49:03');

-- --------------------------------------------------------

--
-- Structure de la table `cash_denominations`
--

CREATE TABLE `cash_denominations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `business_id` int(11) NOT NULL,
  `amount` decimal(22,4) NOT NULL,
  `total_count` int(11) NOT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `cash_registers`
--

CREATE TABLE `cash_registers` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `location_id` int(11) DEFAULT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('close','open') NOT NULL DEFAULT 'open',
  `closed_at` datetime DEFAULT NULL,
  `closing_amount` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `total_card_slips` int(11) NOT NULL DEFAULT 0,
  `total_cheques` int(11) NOT NULL DEFAULT 0,
  `denominations` text DEFAULT NULL,
  `closing_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cash_registers`
--

INSERT INTO `cash_registers` (`id`, `business_id`, `location_id`, `user_id`, `status`, `closed_at`, `closing_amount`, `total_card_slips`, `total_cheques`, `denominations`, `closing_note`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 4, 'open', NULL, 0.0000, 0, 0, NULL, NULL, '2024-05-28 07:24:00', '2024-05-28 07:24:10');

-- --------------------------------------------------------

--
-- Structure de la table `cash_register_transactions`
--

CREATE TABLE `cash_register_transactions` (
  `id` int(10) UNSIGNED NOT NULL,
  `cash_register_id` int(10) UNSIGNED NOT NULL,
  `amount` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `pay_method` varchar(191) DEFAULT NULL,
  `type` enum('debit','credit') NOT NULL,
  `transaction_type` varchar(191) DEFAULT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cash_register_transactions`
--

INSERT INTO `cash_register_transactions` (`id`, `cash_register_id`, `amount`, `pay_method`, `type`, `transaction_type`, `transaction_id`, `created_at`, `updated_at`) VALUES
(1, 1, 50000.0000, 'cash', 'credit', 'initial', NULL, '2024-05-28 07:24:10', '2024-05-28 07:24:10'),
(2, 1, 11875.0000, 'cash', 'credit', 'sell', 22, '2024-06-20 07:05:18', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `short_code` varchar(191) DEFAULT NULL,
  `parent_id` int(11) NOT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `category_type` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `slug` varchar(191) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `name`, `business_id`, `short_code`, `parent_id`, `created_by`, `category_type`, `description`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(22, 'Alimentaires', 2, '#01-cat', 0, 4, 'product', NULL, NULL, NULL, '2024-05-28 07:32:14', '2024-05-28 07:33:04');

-- --------------------------------------------------------

--
-- Structure de la table `categorizables`
--

CREATE TABLE `categorizables` (
  `category_id` int(11) NOT NULL,
  `categorizable_type` varchar(191) NOT NULL,
  `categorizable_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `type` varchar(191) NOT NULL,
  `contact_type` varchar(191) DEFAULT NULL,
  `supplier_business_name` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `prefix` varchar(191) DEFAULT NULL,
  `first_name` varchar(191) DEFAULT NULL,
  `middle_name` varchar(191) DEFAULT NULL,
  `last_name` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `contact_id` varchar(191) DEFAULT NULL,
  `contact_status` varchar(191) NOT NULL DEFAULT 'active',
  `tax_number` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `state` varchar(191) DEFAULT NULL,
  `country` varchar(191) DEFAULT NULL,
  `address_line_1` text DEFAULT NULL,
  `address_line_2` text DEFAULT NULL,
  `zip_code` varchar(191) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `mobile` varchar(191) NOT NULL,
  `landline` varchar(191) DEFAULT NULL,
  `alternate_number` varchar(191) DEFAULT NULL,
  `pay_term_number` int(11) DEFAULT NULL,
  `pay_term_type` enum('days','months') DEFAULT NULL,
  `credit_limit` decimal(22,4) DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `balance` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `total_rp` int(11) NOT NULL DEFAULT 0 COMMENT 'rp is the short form of reward points',
  `total_rp_used` int(11) NOT NULL DEFAULT 0 COMMENT 'rp is the short form of reward points',
  `total_rp_expired` int(11) NOT NULL DEFAULT 0 COMMENT 'rp is the short form of reward points',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `shipping_address` text DEFAULT NULL,
  `shipping_custom_field_details` longtext DEFAULT NULL,
  `is_export` tinyint(1) NOT NULL DEFAULT 0,
  `export_custom_field_1` varchar(191) DEFAULT NULL,
  `export_custom_field_2` varchar(191) DEFAULT NULL,
  `export_custom_field_3` varchar(191) DEFAULT NULL,
  `export_custom_field_4` varchar(191) DEFAULT NULL,
  `export_custom_field_5` varchar(191) DEFAULT NULL,
  `export_custom_field_6` varchar(191) DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `customer_group_id` int(11) DEFAULT NULL,
  `custom_field1` varchar(191) DEFAULT NULL,
  `custom_field2` varchar(191) DEFAULT NULL,
  `custom_field3` varchar(191) DEFAULT NULL,
  `custom_field4` varchar(191) DEFAULT NULL,
  `custom_field5` varchar(191) DEFAULT NULL,
  `custom_field6` varchar(191) DEFAULT NULL,
  `custom_field7` varchar(191) DEFAULT NULL,
  `custom_field8` varchar(191) DEFAULT NULL,
  `custom_field9` varchar(191) DEFAULT NULL,
  `custom_field10` varchar(191) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `contacts`
--

INSERT INTO `contacts` (`id`, `business_id`, `type`, `contact_type`, `supplier_business_name`, `name`, `prefix`, `first_name`, `middle_name`, `last_name`, `email`, `contact_id`, `contact_status`, `tax_number`, `city`, `state`, `country`, `address_line_1`, `address_line_2`, `zip_code`, `dob`, `mobile`, `landline`, `alternate_number`, `pay_term_number`, `pay_term_type`, `credit_limit`, `created_by`, `balance`, `total_rp`, `total_rp_used`, `total_rp_expired`, `is_default`, `shipping_address`, `shipping_custom_field_details`, `is_export`, `export_custom_field_1`, `export_custom_field_2`, `export_custom_field_3`, `export_custom_field_4`, `export_custom_field_5`, `export_custom_field_6`, `position`, `customer_group_id`, `custom_field1`, `custom_field2`, `custom_field3`, `custom_field4`, `custom_field5`, `custom_field6`, `custom_field7`, `custom_field8`, `custom_field9`, `custom_field10`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 2, 'customer', NULL, NULL, 'Walk-In Customer', NULL, NULL, NULL, NULL, NULL, 'CO0001', 'active', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 0.0000, 4, 0.0000, 0, 0, 0, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(2, 2, 'customer', 'individual', NULL, 'M Yann Collince Ganvi', 'M', 'Yann', 'Collince', 'Ganvi', 'rabelaiskpechekou@gmail.com', 'CO0002', 'active', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-21', '51515151', '21212121', '51515151', NULL, NULL, NULL, 4, 0.0000, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-28 07:44:06', '2024-05-28 07:44:06'),
(3, 2, 'customer', 'business', 'NDA', '', NULL, NULL, NULL, NULL, NULL, 'CO0003', 'active', '3202112698115', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '97890363', NULL, NULL, NULL, NULL, NULL, 4, 0.0000, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-20 07:00:40', '2024-06-20 07:00:40');

-- --------------------------------------------------------

--
-- Structure de la table `currencies`
--

CREATE TABLE `currencies` (
  `id` int(10) UNSIGNED NOT NULL,
  `country` varchar(100) NOT NULL,
  `currency` varchar(100) NOT NULL,
  `code` varchar(25) NOT NULL,
  `symbol` varchar(25) NOT NULL,
  `thousand_separator` varchar(10) NOT NULL,
  `decimal_separator` varchar(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `currencies`
--

INSERT INTO `currencies` (`id`, `country`, `currency`, `code`, `symbol`, `thousand_separator`, `decimal_separator`, `created_at`, `updated_at`) VALUES
(1, 'Albania', 'Leke', 'ALL', 'Lek', ',', '.', NULL, NULL),
(2, 'America', 'Dollars', 'USD', '$', ',', '.', NULL, NULL),
(3, 'Afghanistan', 'Afghanis', 'AF', '؋', ',', '.', NULL, NULL),
(4, 'Argentina', 'Pesos', 'ARS', '$', ',', '.', NULL, NULL),
(5, 'Aruba', 'Guilders', 'AWG', 'ƒ', ',', '.', NULL, NULL),
(6, 'Australia', 'Dollars', 'AUD', '$', ',', '.', NULL, NULL),
(7, 'Azerbaijan', 'New Manats', 'AZ', 'ман', ',', '.', NULL, NULL),
(8, 'Bahamas', 'Dollars', 'BSD', '$', ',', '.', NULL, NULL),
(9, 'Barbados', 'Dollars', 'BBD', '$', ',', '.', NULL, NULL),
(10, 'Belarus', 'Rubles', 'BYR', 'p.', ',', '.', NULL, NULL),
(11, 'Belgium', 'Euro', 'EUR', '€', ',', '.', NULL, NULL),
(12, 'Beliz', 'Dollars', 'BZD', 'BZ$', ',', '.', NULL, NULL),
(13, 'Bermuda', 'Dollars', 'BMD', '$', ',', '.', NULL, NULL),
(14, 'Bolivia', 'Bolivianos', 'BOB', '$b', ',', '.', NULL, NULL),
(15, 'Bosnia and Herzegovina', 'Convertible Marka', 'BAM', 'KM', ',', '.', NULL, NULL),
(16, 'Botswana', 'Pula\'s', 'BWP', 'P', ',', '.', NULL, NULL),
(17, 'Bulgaria', 'Leva', 'BG', 'лв', ',', '.', NULL, NULL),
(18, 'Brazil', 'Reais', 'BRL', 'R$', ',', '.', NULL, NULL),
(19, 'Britain [United Kingdom]', 'Pounds', 'GBP', '£', ',', '.', NULL, NULL),
(20, 'Brunei Darussalam', 'Dollars', 'BND', '$', ',', '.', NULL, NULL),
(21, 'Cambodia', 'Riels', 'KHR', '៛', ',', '.', NULL, NULL),
(22, 'Canada', 'Dollars', 'CAD', '$', ',', '.', NULL, NULL),
(23, 'Cayman Islands', 'Dollars', 'KYD', '$', ',', '.', NULL, NULL),
(24, 'Chile', 'Pesos', 'CLP', '$', ',', '.', NULL, NULL),
(25, 'China', 'Yuan Renminbi', 'CNY', '¥', ',', '.', NULL, NULL),
(26, 'Colombia', 'Pesos', 'COP', '$', ',', '.', NULL, NULL),
(27, 'Costa Rica', 'Colón', 'CRC', '₡', ',', '.', NULL, NULL),
(28, 'Croatia', 'Kuna', 'HRK', 'kn', ',', '.', NULL, NULL),
(29, 'Cuba', 'Pesos', 'CUP', '₱', ',', '.', NULL, NULL),
(30, 'Cyprus', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(31, 'Czech Republic', 'Koruny', 'CZK', 'Kč', ',', '.', NULL, NULL),
(32, 'Denmark', 'Kroner', 'DKK', 'kr', ',', '.', NULL, NULL),
(33, 'Dominican Republic', 'Pesos', 'DOP ', 'RD$', ',', '.', NULL, NULL),
(34, 'East Caribbean', 'Dollars', 'XCD', '$', ',', '.', NULL, NULL),
(35, 'Egypt', 'Pounds', 'EGP', '£', ',', '.', NULL, NULL),
(36, 'El Salvador', 'Colones', 'SVC', '$', ',', '.', NULL, NULL),
(37, 'England [United Kingdom]', 'Pounds', 'GBP', '£', ',', '.', NULL, NULL),
(38, 'Euro', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(39, 'Falkland Islands', 'Pounds', 'FKP', '£', ',', '.', NULL, NULL),
(40, 'Fiji', 'Dollars', 'FJD', '$', ',', '.', NULL, NULL),
(41, 'France', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(42, 'Ghana', 'Cedis', 'GHS', '¢', ',', '.', NULL, NULL),
(43, 'Gibraltar', 'Pounds', 'GIP', '£', ',', '.', NULL, NULL),
(44, 'Greece', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(45, 'Guatemala', 'Quetzales', 'GTQ', 'Q', ',', '.', NULL, NULL),
(46, 'Guernsey', 'Pounds', 'GGP', '£', ',', '.', NULL, NULL),
(47, 'Guyana', 'Dollars', 'GYD', '$', ',', '.', NULL, NULL),
(48, 'Holland [Netherlands]', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(49, 'Honduras', 'Lempiras', 'HNL', 'L', ',', '.', NULL, NULL),
(50, 'Hong Kong', 'Dollars', 'HKD', '$', ',', '.', NULL, NULL),
(51, 'Hungary', 'Forint', 'HUF', 'Ft', ',', '.', NULL, NULL),
(52, 'Iceland', 'Kronur', 'ISK', 'kr', ',', '.', NULL, NULL),
(53, 'India', 'Rupees', 'INR', '₹', ',', '.', NULL, NULL),
(54, 'Indonesia', 'Rupiahs', 'IDR', 'Rp', ',', '.', NULL, NULL),
(55, 'Iran', 'Rials', 'IRR', '﷼', ',', '.', NULL, NULL),
(56, 'Ireland', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(57, 'Isle of Man', 'Pounds', 'IMP', '£', ',', '.', NULL, NULL),
(58, 'Israel', 'New Shekels', 'ILS', '₪', ',', '.', NULL, NULL),
(59, 'Italy', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(60, 'Jamaica', 'Dollars', 'JMD', 'J$', ',', '.', NULL, NULL),
(61, 'Japan', 'Yen', 'JPY', '¥', ',', '.', NULL, NULL),
(62, 'Jersey', 'Pounds', 'JEP', '£', ',', '.', NULL, NULL),
(63, 'Kazakhstan', 'Tenge', 'KZT', 'лв', ',', '.', NULL, NULL),
(64, 'Korea [North]', 'Won', 'KPW', '₩', ',', '.', NULL, NULL),
(65, 'Korea [South]', 'Won', 'KRW', '₩', ',', '.', NULL, NULL),
(66, 'Kyrgyzstan', 'Soms', 'KGS', 'лв', ',', '.', NULL, NULL),
(67, 'Laos', 'Kips', 'LAK', '₭', ',', '.', NULL, NULL),
(68, 'Latvia', 'Lati', 'LVL', 'Ls', ',', '.', NULL, NULL),
(69, 'Lebanon', 'Pounds', 'LBP', '£', ',', '.', NULL, NULL),
(70, 'Liberia', 'Dollars', 'LRD', '$', ',', '.', NULL, NULL),
(71, 'Liechtenstein', 'Switzerland Francs', 'CHF', 'CHF', ',', '.', NULL, NULL),
(72, 'Lithuania', 'Litai', 'LTL', 'Lt', ',', '.', NULL, NULL),
(73, 'Luxembourg', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(74, 'Macedonia', 'Denars', 'MKD', 'ден', ',', '.', NULL, NULL),
(75, 'Malaysia', 'Ringgits', 'MYR', 'RM', ',', '.', NULL, NULL),
(76, 'Malta', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(77, 'Mauritius', 'Rupees', 'MUR', '₨', ',', '.', NULL, NULL),
(78, 'Mexico', 'Pesos', 'MXN', '$', ',', '.', NULL, NULL),
(79, 'Mongolia', 'Tugriks', 'MNT', '₮', ',', '.', NULL, NULL),
(80, 'Mozambique', 'Meticais', 'MZ', 'MT', ',', '.', NULL, NULL),
(81, 'Namibia', 'Dollars', 'NAD', '$', ',', '.', NULL, NULL),
(82, 'Nepal', 'Rupees', 'NPR', '₨', ',', '.', NULL, NULL),
(83, 'Netherlands Antilles', 'Guilders', 'ANG', 'ƒ', ',', '.', NULL, NULL),
(84, 'Netherlands', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(85, 'New Zealand', 'Dollars', 'NZD', '$', ',', '.', NULL, NULL),
(86, 'Nicaragua', 'Cordobas', 'NIO', 'C$', ',', '.', NULL, NULL),
(87, 'Nigeria', 'Nairas', 'NGN', '₦', ',', '.', NULL, NULL),
(88, 'North Korea', 'Won', 'KPW', '₩', ',', '.', NULL, NULL),
(89, 'Norway', 'Krone', 'NOK', 'kr', ',', '.', NULL, NULL),
(90, 'Oman', 'Rials', 'OMR', '﷼', ',', '.', NULL, NULL),
(91, 'Pakistan', 'Rupees', 'PKR', '₨', ',', '.', NULL, NULL),
(92, 'Panama', 'Balboa', 'PAB', 'B/.', ',', '.', NULL, NULL),
(93, 'Paraguay', 'Guarani', 'PYG', 'Gs', ',', '.', NULL, NULL),
(94, 'Peru', 'Nuevos Soles', 'PE', 'S/.', ',', '.', NULL, NULL),
(95, 'Philippines', 'Pesos', 'PHP', 'Php', ',', '.', NULL, NULL),
(96, 'Poland', 'Zlotych', 'PL', 'zł', ',', '.', NULL, NULL),
(97, 'Qatar', 'Rials', 'QAR', '﷼', ',', '.', NULL, NULL),
(98, 'Romania', 'New Lei', 'RO', 'lei', ',', '.', NULL, NULL),
(99, 'Russia', 'Rubles', 'RUB', 'руб', ',', '.', NULL, NULL),
(100, 'Saint Helena', 'Pounds', 'SHP', '£', ',', '.', NULL, NULL),
(101, 'Saudi Arabia', 'Riyals', 'SAR', '﷼', ',', '.', NULL, NULL),
(102, 'Serbia', 'Dinars', 'RSD', 'Дин.', ',', '.', NULL, NULL),
(103, 'Seychelles', 'Rupees', 'SCR', '₨', ',', '.', NULL, NULL),
(104, 'Singapore', 'Dollars', 'SGD', '$', ',', '.', NULL, NULL),
(105, 'Slovenia', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(106, 'Solomon Islands', 'Dollars', 'SBD', '$', ',', '.', NULL, NULL),
(107, 'Somalia', 'Shillings', 'SOS', 'S', ',', '.', NULL, NULL),
(108, 'South Africa', 'Rand', 'ZAR', 'R', ',', '.', NULL, NULL),
(109, 'South Korea', 'Won', 'KRW', '₩', ',', '.', NULL, NULL),
(110, 'Spain', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(111, 'Sri Lanka', 'Rupees', 'LKR', '₨', ',', '.', NULL, NULL),
(112, 'Sweden', 'Kronor', 'SEK', 'kr', ',', '.', NULL, NULL),
(113, 'Switzerland', 'Francs', 'CHF', 'CHF', ',', '.', NULL, NULL),
(114, 'Suriname', 'Dollars', 'SRD', '$', ',', '.', NULL, NULL),
(115, 'Syria', 'Pounds', 'SYP', '£', ',', '.', NULL, NULL),
(116, 'Taiwan', 'New Dollars', 'TWD', 'NT$', ',', '.', NULL, NULL),
(117, 'Thailand', 'Baht', 'THB', '฿', ',', '.', NULL, NULL),
(118, 'Trinidad and Tobago', 'Dollars', 'TTD', 'TT$', ',', '.', NULL, NULL),
(119, 'Turkey', 'Lira', 'TRY', 'TL', ',', '.', NULL, NULL),
(120, 'Turkey', 'Liras', 'TRL', '£', ',', '.', NULL, NULL),
(121, 'Tuvalu', 'Dollars', 'TVD', '$', ',', '.', NULL, NULL),
(122, 'Ukraine', 'Hryvnia', 'UAH', '₴', ',', '.', NULL, NULL),
(123, 'United Kingdom', 'Pounds', 'GBP', '£', ',', '.', NULL, NULL),
(124, 'United States of America', 'Dollars', 'USD', '$', ',', '.', NULL, NULL),
(125, 'Uruguay', 'Pesos', 'UYU', '$U', ',', '.', NULL, NULL),
(126, 'Uzbekistan', 'Sums', 'UZS', 'лв', ',', '.', NULL, NULL),
(127, 'Vatican City', 'Euro', 'EUR', '€', '.', ',', NULL, NULL),
(128, 'Venezuela', 'Bolivares Fuertes', 'VEF', 'Bs', ',', '.', NULL, NULL),
(129, 'Vietnam', 'Dong', 'VND', '₫', ',', '.', NULL, NULL),
(130, 'Yemen', 'Rials', 'YER', '﷼', ',', '.', NULL, NULL),
(131, 'Zimbabwe', 'Zimbabwe Dollars', 'ZWD', 'Z$', ',', '.', NULL, NULL),
(132, 'Iraq', 'Iraqi dinar', 'IQD', 'د.ع', ',', '.', NULL, NULL),
(133, 'Kenya', 'Kenyan shilling', 'KES', 'KSh', ',', '.', NULL, NULL),
(134, 'Bangladesh', 'Taka', 'BDT', '৳', ',', '.', NULL, NULL),
(135, 'Algerie', 'Algerian dinar', 'DZD', 'د.ج', ' ', '.', NULL, NULL),
(136, 'United Arab Emirates', 'United Arab Emirates dirham', 'AED', 'د.إ', ',', '.', NULL, NULL),
(137, 'Uganda', 'Uganda shillings', 'UGX', 'USh', ',', '.', NULL, NULL),
(138, 'Tanzania', 'Tanzanian shilling', 'TZS', 'TSh', ',', '.', NULL, NULL),
(139, 'Angola', 'Kwanza', 'AOA', 'Kz', ',', '.', NULL, NULL),
(140, 'Kuwait', 'Kuwaiti dinar', 'KWD', 'KD', ',', '.', NULL, NULL),
(141, 'Bahrain', 'Bahraini dinar', 'BHD', 'BD', ',', '.', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `customer_groups`
--

CREATE TABLE `customer_groups` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `amount` double(5,2) NOT NULL,
  `price_calculation_type` varchar(191) DEFAULT 'percentage',
  `selling_price_group_id` int(11) DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `dashboard_configurations`
--

CREATE TABLE `dashboard_configurations` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `created_by` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `color` varchar(191) NOT NULL,
  `configuration` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `discounts`
--

CREATE TABLE `discounts` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `business_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `priority` int(11) DEFAULT NULL,
  `discount_type` varchar(191) DEFAULT NULL,
  `discount_amount` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `spg` varchar(100) DEFAULT NULL COMMENT 'Applicable in specified selling price group only. Use of applicable_in_spg column is discontinued',
  `applicable_in_cg` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `discount_variations`
--

CREATE TABLE `discount_variations` (
  `discount_id` int(11) NOT NULL,
  `variation_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `document_and_notes`
--

CREATE TABLE `document_and_notes` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(11) NOT NULL,
  `notable_id` int(11) NOT NULL,
  `notable_type` varchar(191) NOT NULL,
  `heading` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_private` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `emecef_invoices`
--

CREATE TABLE `emecef_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_uuid` varchar(191) NOT NULL,
  `code_mecef` varchar(191) NOT NULL,
  `nim_mecef` varchar(191) NOT NULL,
  `compteurs_mecef` varchar(191) NOT NULL,
  `qrcode_mecef` varchar(191) NOT NULL,
  `date_mecef` varchar(191) NOT NULL,
  `transaction_id` int(10) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `emecef_invoices`
--

INSERT INTO `emecef_invoices` (`id`, `invoice_uuid`, `code_mecef`, `nim_mecef`, `compteurs_mecef`, `qrcode_mecef`, `date_mecef`, `transaction_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '128f3a32-715d-4198-bdff-b039a5d99523', 'TEST-LECS-GAXA-MSWW-XQT2-FEXS', 'TS01006246', '75/77 FV', 'F;TS01006246;TESTLECSGAXAMSWWXQT2FEXS;3202391786505;20240530125329', '30/05/2024 12:53:29', 11, NULL, '2024-05-30 14:23:29', '2024-05-30 14:23:29'),
(2, 'cf99330a-f4a1-4386-9148-7166d91cac96', 'TEST-5NGJ-RWON-IL5W-HLAH-5IBO', 'TS01006246', '76/78 FV', 'F;TS01006246;TEST5NGJRWONIL5WHLAH5IBO;3202391786505;20240530125436', '30/05/2024 12:54:36', 8, NULL, '2024-05-30 14:24:35', '2024-05-30 14:24:35'),
(3, 'c4b336ad-d67c-457a-97a3-4444610a713a', 'TEST-ICXG-YDMF-TWFG-QM7W-QEXE', 'TS01006246', '77/79 FV', 'F;TS01006246;TESTICXGYDMFTWFGQM7WQEXE;3202391786505;20240530125522', '30/05/2024 12:55:22', 3, NULL, '2024-05-30 14:25:21', '2024-05-30 14:25:21'),
(4, '20cf0ae9-0265-4b4b-93fc-5360d001d577', 'TEST-GAP6-GTXZ-GYM4-VL34-LU4I', 'TS01006246', '78/80 FV', 'F;TS01006246;TESTGAP6GTXZGYM4VL34LU4I;3202391786505;20240530125726', '30/05/2024 12:57:26', 12, NULL, '2024-05-30 14:27:25', '2024-05-30 14:27:25'),
(5, '41a976c7-b5df-4d7d-bf45-3b2a19488f2d', 'TEST-MUJA-MMX6-ABXO-YIKU-TEPN', 'TS01006246', '79/81 FV', 'F;TS01006246;TESTMUJAMMX6ABXOYIKUTEPN;3202391786505;20240530153117', '30/05/2024 15:31:17', 14, NULL, '2024-05-30 17:01:17', '2024-05-30 17:01:17'),
(6, 'd4c5ff92-27d9-405b-8f54-ee1ff563c531', 'TEST-HXMP-HIBQ-RV2P-ZET4-TZJP', 'TS01006246', '80/82 FV', 'F;TS01006246;TESTHXMPHIBQRV2PZET4TZJP;3202391786505;20240530154413', '30/05/2024 15:44:13', 15, NULL, '2024-05-30 17:14:13', '2024-05-30 17:14:13'),
(7, '147e6977-447d-4930-bdd6-6bff04ca9f32', 'TEST-4Y5K-LZ62-B3AG-EOTD-5JHP', 'TS01006246', '81/83 FV', 'F;TS01006246;TEST4Y5KLZ62B3AGEOTD5JHP;3202391786505;20240612114605', '12/06/2024 11:46:05', 16, NULL, '2024-06-12 13:15:57', '2024-06-12 13:15:57'),
(8, '362f592f-ee44-4699-8f8a-bd9b0f6d8b6e', 'TEST-EMCI-2RV5-634S-XFOO-23SY', 'TS01006246', '82/84 FV', 'F;TS01006246;TESTEMCI2RV5634SXFOO23SY;3202391786505;20240613112831', '13/06/2024 11:28:31', 17, NULL, '2024-06-13 12:58:24', '2024-06-13 12:58:24'),
(9, '5a23a0aa-e3fb-4eec-9727-09d39c1d2afa', 'TEST-3DU5-MB3E-KETW-FIHN-L6NW', 'TS01006246', '83/85 FV', 'F;TS01006246;TEST3DU5MB3EKETWFIHNL6NW;3202391786505;20240613113150', '13/06/2024 11:31:50', 18, NULL, '2024-06-13 07:31:43', '2024-06-13 07:31:43'),
(10, 'fd5c25c8-ec82-43ea-beb5-53af004fb8fa', 'TEST-WDQU-54ZX-OWAF-WCGS-USEV', 'TS01006246', '84/86 FV', 'F;TS01006246;TESTWDQU54ZXOWAFWCGSUSEV;3202391786505;20240620093305', '20/06/2024 09:33:05', 19, NULL, '2024-06-20 11:03:02', '2024-06-20 11:03:02'),
(11, 'f949e5a0-ab78-4457-8adc-6e3b6c1b4754', 'TEST-YXYR-4UIN-6UC7-6HPG-MUVJ', 'TS01006246', '85/87 FV', 'F;TS01006246;TESTYXYR4UIN6UC76HPGMUVJ;3202391786505;20240620102141', '20/06/2024 10:21:41', 20, NULL, '2024-06-20 11:51:38', '2024-06-20 11:51:38'),
(12, '0d4f40b0-4fc1-4590-a685-b394a3914276', 'TEST-6KMR-VTY6-IJSN-27TC-LGAR', 'TS01006246', '86/88 FV', 'F;TS01006246;TEST6KMRVTY6IJSN27TCLGAR;3202391786505;20240620110334', '20/06/2024 11:03:34', 21, NULL, '2024-06-20 12:33:30', '2024-06-20 12:33:30'),
(13, 'e6520f4c-d230-4377-b8f5-25436897a4dd', 'TEST-J2X2-VC43-NEIV-6N7G-OVVT', 'TS01006246', '87/89 FV', 'F;TS01006246;TESTJ2X2VC43NEIV6N7GOVVT;3202391786505;20240620110522', '20/06/2024 11:05:22', 22, NULL, '2024-06-20 07:05:18', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `expense_categories`
--

CREATE TABLE `expense_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `code` varchar(191) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `group_sub_taxes`
--

CREATE TABLE `group_sub_taxes` (
  `group_tax_id` int(10) UNSIGNED NOT NULL,
  `tax_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `invoice_layouts`
--

CREATE TABLE `invoice_layouts` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `header_text` text DEFAULT NULL,
  `invoice_no_prefix` varchar(191) DEFAULT NULL,
  `quotation_no_prefix` varchar(191) DEFAULT NULL,
  `invoice_heading` varchar(191) DEFAULT NULL,
  `sub_heading_line1` varchar(191) DEFAULT NULL,
  `sub_heading_line2` varchar(191) DEFAULT NULL,
  `sub_heading_line3` varchar(191) DEFAULT NULL,
  `sub_heading_line4` varchar(191) DEFAULT NULL,
  `sub_heading_line5` varchar(191) DEFAULT NULL,
  `invoice_heading_not_paid` varchar(191) DEFAULT NULL,
  `invoice_heading_paid` varchar(191) DEFAULT NULL,
  `quotation_heading` varchar(191) DEFAULT NULL,
  `sub_total_label` varchar(191) DEFAULT NULL,
  `discount_label` varchar(191) DEFAULT NULL,
  `tax_label` varchar(191) DEFAULT NULL,
  `total_label` varchar(191) DEFAULT NULL,
  `round_off_label` varchar(191) DEFAULT NULL,
  `total_due_label` varchar(191) DEFAULT NULL,
  `paid_label` varchar(191) DEFAULT NULL,
  `show_client_id` tinyint(1) NOT NULL DEFAULT 0,
  `client_id_label` varchar(191) DEFAULT NULL,
  `client_tax_label` varchar(191) DEFAULT NULL,
  `date_label` varchar(191) DEFAULT NULL,
  `date_time_format` varchar(191) DEFAULT NULL,
  `show_time` tinyint(1) NOT NULL DEFAULT 1,
  `show_brand` tinyint(1) NOT NULL DEFAULT 0,
  `show_sku` tinyint(1) NOT NULL DEFAULT 1,
  `show_cat_code` tinyint(1) NOT NULL DEFAULT 1,
  `show_expiry` tinyint(1) NOT NULL DEFAULT 0,
  `show_lot` tinyint(1) NOT NULL DEFAULT 0,
  `show_image` tinyint(1) NOT NULL DEFAULT 0,
  `show_sale_description` tinyint(1) NOT NULL DEFAULT 0,
  `sales_person_label` varchar(191) DEFAULT NULL,
  `show_sales_person` tinyint(1) NOT NULL DEFAULT 0,
  `table_product_label` varchar(191) DEFAULT NULL,
  `table_qty_label` varchar(191) DEFAULT NULL,
  `table_unit_price_label` varchar(191) DEFAULT NULL,
  `table_subtotal_label` varchar(191) DEFAULT NULL,
  `cat_code_label` varchar(191) DEFAULT NULL,
  `logo` varchar(191) DEFAULT NULL,
  `show_logo` tinyint(1) NOT NULL DEFAULT 0,
  `show_business_name` tinyint(1) NOT NULL DEFAULT 0,
  `show_location_name` tinyint(1) NOT NULL DEFAULT 1,
  `show_landmark` tinyint(1) NOT NULL DEFAULT 1,
  `show_city` tinyint(1) NOT NULL DEFAULT 1,
  `show_state` tinyint(1) NOT NULL DEFAULT 1,
  `show_zip_code` tinyint(1) NOT NULL DEFAULT 1,
  `show_country` tinyint(1) NOT NULL DEFAULT 1,
  `show_mobile_number` tinyint(1) NOT NULL DEFAULT 1,
  `show_alternate_number` tinyint(1) NOT NULL DEFAULT 0,
  `show_email` tinyint(1) NOT NULL DEFAULT 0,
  `show_tax_1` tinyint(1) NOT NULL DEFAULT 1,
  `show_tax_2` tinyint(1) NOT NULL DEFAULT 0,
  `show_barcode` tinyint(1) NOT NULL DEFAULT 0,
  `show_payments` tinyint(1) NOT NULL DEFAULT 0,
  `show_customer` tinyint(1) NOT NULL DEFAULT 0,
  `customer_label` varchar(191) DEFAULT NULL,
  `commission_agent_label` varchar(191) DEFAULT NULL,
  `show_commission_agent` tinyint(1) NOT NULL DEFAULT 0,
  `show_reward_point` tinyint(1) NOT NULL DEFAULT 0,
  `highlight_color` varchar(10) DEFAULT NULL,
  `footer_text` text DEFAULT NULL,
  `module_info` text DEFAULT NULL,
  `common_settings` text DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `business_id` int(10) UNSIGNED NOT NULL,
  `show_letter_head` tinyint(1) NOT NULL DEFAULT 0,
  `letter_head` varchar(191) DEFAULT NULL,
  `show_qr_code` tinyint(1) NOT NULL DEFAULT 0,
  `qr_code_fields` text DEFAULT NULL,
  `design` varchar(190) DEFAULT 'classic',
  `cn_heading` varchar(191) DEFAULT NULL COMMENT 'cn = credit note',
  `cn_no_label` varchar(191) DEFAULT NULL,
  `cn_amount_label` varchar(191) DEFAULT NULL,
  `table_tax_headings` text DEFAULT NULL,
  `show_previous_bal` tinyint(1) NOT NULL DEFAULT 0,
  `prev_bal_label` varchar(191) DEFAULT NULL,
  `change_return_label` varchar(191) DEFAULT NULL,
  `product_custom_fields` text DEFAULT NULL,
  `contact_custom_fields` text DEFAULT NULL,
  `location_custom_fields` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `invoice_layouts`
--

INSERT INTO `invoice_layouts` (`id`, `name`, `header_text`, `invoice_no_prefix`, `quotation_no_prefix`, `invoice_heading`, `sub_heading_line1`, `sub_heading_line2`, `sub_heading_line3`, `sub_heading_line4`, `sub_heading_line5`, `invoice_heading_not_paid`, `invoice_heading_paid`, `quotation_heading`, `sub_total_label`, `discount_label`, `tax_label`, `total_label`, `round_off_label`, `total_due_label`, `paid_label`, `show_client_id`, `client_id_label`, `client_tax_label`, `date_label`, `date_time_format`, `show_time`, `show_brand`, `show_sku`, `show_cat_code`, `show_expiry`, `show_lot`, `show_image`, `show_sale_description`, `sales_person_label`, `show_sales_person`, `table_product_label`, `table_qty_label`, `table_unit_price_label`, `table_subtotal_label`, `cat_code_label`, `logo`, `show_logo`, `show_business_name`, `show_location_name`, `show_landmark`, `show_city`, `show_state`, `show_zip_code`, `show_country`, `show_mobile_number`, `show_alternate_number`, `show_email`, `show_tax_1`, `show_tax_2`, `show_barcode`, `show_payments`, `show_customer`, `customer_label`, `commission_agent_label`, `show_commission_agent`, `show_reward_point`, `highlight_color`, `footer_text`, `module_info`, `common_settings`, `is_default`, `business_id`, `show_letter_head`, `letter_head`, `show_qr_code`, `qr_code_fields`, `design`, `cn_heading`, `cn_no_label`, `cn_amount_label`, `table_tax_headings`, `show_previous_bal`, `prev_bal_label`, `change_return_label`, `product_custom_fields`, `contact_custom_fields`, `location_custom_fields`, `created_at`, `updated_at`) VALUES
(1, 'Default', NULL, 'Num. Facture', NULL, 'Facture', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Sous-total', 'Réduction', 'Taxe', 'Total', NULL, 'Total Due', 'Total Payé', 0, NULL, NULL, 'Date', NULL, 1, 0, 1, 1, 0, 0, 0, 0, NULL, 0, 'Article(s)', 'Quantité(s)', 'Prix unitaire', 'Sous-total', NULL, NULL, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 0, 1, 1, 'Client', NULL, 0, 0, '#000000', NULL, NULL, '{\"proforma_heading\":null,\"sales_order_heading\":null,\"due_date_label\":null,\"total_quantity_label\":null,\"item_discount_label\":null,\"discounted_unit_price_label\":null,\"total_items_label\":null,\"num_to_word_format\":\"international\",\"tax_summary_label\":null}', 1, 2, 0, NULL, 0, NULL, 'classic', NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, '[\"custom_field1\"]', NULL, '2024-05-28 12:49:03', '2024-06-20 07:15:34'),
(2, 'Optimise', '<p><strong>Tout pour vous !</strong></p>', 'Facture n°.', 'Numéro de devis', 'Facture', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Citation', 'Total', 'Remise', 'Impôt', 'Total', 'Compléter', 'Dû', 'Total payé', 0, NULL, NULL, 'Rendez-vous amoureux', NULL, 1, 0, 1, 0, 0, 0, 0, 0, NULL, 1, 'Produit', 'Quantité', 'Prix unitaire', 'Total', 'HSN', NULL, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 0, 1, 1, 'Client', 'Agent de commission', 0, 0, '#000000', NULL, NULL, '{\"proforma_heading\":\"Facture proforma\",\"sales_order_heading\":\"Commande client\",\"due_date_label\":\"Date d\'\\u00e9ch\\u00e9ance\",\"total_quantity_label\":\"Total Quantity\",\"item_discount_label\":\"Discount\",\"discounted_unit_price_label\":\"Price after discount\",\"total_items_label\":null,\"num_to_word_format\":\"international\",\"tax_summary_label\":null}', 0, 2, 0, NULL, 1, '[\"business_name\",\"address\",\"tax_1\",\"invoice_no\",\"subtotal\",\"total_amount\",\"total_tax\",\"customer_name\"]', 'classic', 'Credit Note', 'Numéro de référence', 'Credit Amount', NULL, 0, NULL, 'Change Return', NULL, NULL, NULL, '2024-05-30 11:26:16', '2024-05-30 11:56:44');

-- --------------------------------------------------------

--
-- Structure de la table `invoice_schemes`
--

CREATE TABLE `invoice_schemes` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `scheme_type` enum('blank','year') NOT NULL,
  `number_type` varchar(100) NOT NULL DEFAULT 'sequential',
  `prefix` varchar(191) DEFAULT NULL,
  `start_number` int(11) DEFAULT NULL,
  `invoice_count` int(11) NOT NULL DEFAULT 0,
  `total_digits` int(11) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `invoice_schemes`
--

INSERT INTO `invoice_schemes` (`id`, `business_id`, `name`, `scheme_type`, `number_type`, `prefix`, `start_number`, `invoice_count`, `total_digits`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 2, 'Default', 'blank', 'sequential', '', 1, 11, 4, 1, '2024-05-28 12:49:03', '2024-06-20 07:05:18'),
(2, 2, 'Nouveau', 'year', 'random', 'fact', 0, 2, 4, 0, '2024-05-30 11:16:46', '2024-05-30 11:56:28');

-- --------------------------------------------------------

--
-- Structure de la table `media`
--

CREATE TABLE `media` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(11) NOT NULL,
  `file_name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `uploaded_by` int(11) DEFAULT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_media_type` varchar(191) DEFAULT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2016_06_01_000001_create_oauth_auth_codes_table', 1),
(4, '2016_06_01_000002_create_oauth_access_tokens_table', 1),
(5, '2016_06_01_000003_create_oauth_refresh_tokens_table', 1),
(6, '2016_06_01_000004_create_oauth_clients_table', 1),
(7, '2016_06_01_000005_create_oauth_personal_access_clients_table', 1),
(8, '2017_07_05_071953_create_currencies_table', 1),
(9, '2017_07_05_073658_create_business_table', 1),
(10, '2017_07_22_075923_add_business_id_users_table', 1),
(11, '2017_07_23_113209_create_brands_table', 1),
(12, '2017_07_26_083429_create_permission_tables', 1),
(13, '2017_07_26_110000_create_tax_rates_table', 1),
(14, '2017_07_26_122313_create_units_table', 1),
(15, '2017_07_27_075706_create_contacts_table', 1),
(16, '2017_08_04_071038_create_categories_table', 1),
(17, '2017_08_08_115903_create_products_table', 1),
(18, '2017_08_09_061616_create_variation_templates_table', 1),
(19, '2017_08_09_061638_create_variation_value_templates_table', 1),
(20, '2017_08_10_061146_create_product_variations_table', 1),
(21, '2017_08_10_061216_create_variations_table', 1),
(22, '2017_08_19_054827_create_transactions_table', 1),
(23, '2017_08_31_073533_create_purchase_lines_table', 1),
(24, '2017_10_15_064638_create_transaction_payments_table', 1),
(25, '2017_10_31_065621_add_default_sales_tax_to_business_table', 1),
(26, '2017_11_20_051930_create_table_group_sub_taxes', 1),
(27, '2017_11_20_063603_create_transaction_sell_lines', 1),
(28, '2017_11_21_064540_create_barcodes_table', 1),
(29, '2017_11_23_181237_create_invoice_schemes_table', 1),
(30, '2017_12_25_122822_create_business_locations_table', 1),
(31, '2017_12_25_160253_add_location_id_to_transactions_table', 1),
(32, '2017_12_25_163227_create_variation_location_details_table', 1),
(33, '2018_01_04_115627_create_sessions_table', 1),
(34, '2018_01_05_112817_create_invoice_layouts_table', 1),
(35, '2018_01_06_112303_add_invoice_scheme_id_and_invoice_layout_id_to_business_locations', 1),
(36, '2018_01_08_104124_create_expense_categories_table', 1),
(37, '2018_01_08_123327_modify_transactions_table_for_expenses', 1),
(38, '2018_01_09_111005_modify_payment_status_in_transactions_table', 1),
(39, '2018_01_09_111109_add_paid_on_column_to_transaction_payments_table', 1),
(40, '2018_01_25_172439_add_printer_related_fields_to_business_locations_table', 1),
(41, '2018_01_27_184322_create_printers_table', 1),
(42, '2018_01_30_181442_create_cash_registers_table', 1),
(43, '2018_01_31_125836_create_cash_register_transactions_table', 1),
(44, '2018_02_07_173326_modify_business_table', 1),
(45, '2018_02_08_105425_add_enable_product_expiry_column_to_business_table', 1),
(46, '2018_02_08_111027_add_expiry_period_and_expiry_period_type_columns_to_products_table', 1),
(47, '2018_02_08_131118_add_mfg_date_and_exp_date_purchase_lines_table', 1),
(48, '2018_02_08_155348_add_exchange_rate_to_transactions_table', 1),
(49, '2018_02_09_124945_modify_transaction_payments_table_for_contact_payments', 1),
(50, '2018_02_12_113640_create_transaction_sell_lines_purchase_lines_table', 1),
(51, '2018_02_12_114605_add_quantity_sold_in_purchase_lines_table', 1),
(52, '2018_02_13_183323_alter_decimal_fields_size', 1),
(53, '2018_02_14_161928_add_transaction_edit_days_to_business_table', 1),
(54, '2018_02_15_161032_add_document_column_to_transactions_table', 1),
(55, '2018_02_17_124709_add_more_options_to_invoice_layouts', 1),
(56, '2018_02_19_111517_add_keyboard_shortcut_column_to_business_table', 1),
(57, '2018_02_19_121537_stock_adjustment_move_to_transaction_table', 1),
(58, '2018_02_20_165505_add_is_direct_sale_column_to_transactions_table', 1),
(59, '2018_02_21_105329_create_system_table', 1),
(60, '2018_02_23_100549_version_1_2', 1),
(61, '2018_02_23_125648_add_enable_editing_sp_from_purchase_column_to_business_table', 1),
(62, '2018_02_26_103612_add_sales_commission_agent_column_to_business_table', 1),
(63, '2018_02_26_130519_modify_users_table_for_sales_cmmsn_agnt', 1),
(64, '2018_02_26_134500_add_commission_agent_to_transactions_table', 1),
(65, '2018_02_27_121422_add_item_addition_method_to_business_table', 1),
(66, '2018_02_27_170232_modify_transactions_table_for_stock_transfer', 1),
(67, '2018_03_05_153510_add_enable_inline_tax_column_to_business_table', 1),
(68, '2018_03_06_210206_modify_product_barcode_types', 1),
(69, '2018_03_13_181541_add_expiry_type_to_business_table', 1),
(70, '2018_03_16_113446_product_expiry_setting_for_business', 1),
(71, '2018_03_19_113601_add_business_settings_options', 1),
(72, '2018_03_26_125334_add_pos_settings_to_business_table', 1),
(73, '2018_03_26_165350_create_customer_groups_table', 1),
(74, '2018_03_27_122720_customer_group_related_changes_in_tables', 1),
(75, '2018_03_29_110138_change_tax_field_to_nullable_in_business_table', 1),
(76, '2018_03_29_115502_add_changes_for_sr_number_in_products_and_sale_lines_table', 1),
(77, '2018_03_29_134340_add_inline_discount_fields_in_purchase_lines', 1),
(78, '2018_03_31_140921_update_transactions_table_exchange_rate', 1),
(79, '2018_04_03_103037_add_contact_id_to_contacts_table', 1),
(80, '2018_04_03_122709_add_changes_to_invoice_layouts_table', 1),
(81, '2018_04_09_135320_change_exchage_rate_size_in_business_table', 1),
(82, '2018_04_17_123122_add_lot_number_to_business', 1),
(83, '2018_04_17_160845_add_product_racks_table', 1),
(84, '2018_04_20_182015_create_res_tables_table', 1),
(85, '2018_04_24_105246_restaurant_fields_in_transaction_table', 1),
(86, '2018_04_24_114149_add_enabled_modules_business_table', 1),
(87, '2018_04_24_133704_add_modules_fields_in_invoice_layout_table', 1),
(88, '2018_04_27_132653_quotation_related_change', 1),
(89, '2018_05_02_104439_add_date_format_and_time_format_to_business', 1),
(90, '2018_05_02_111939_add_sell_return_to_transaction_payments', 1),
(91, '2018_05_14_114027_add_rows_positions_for_products', 1),
(92, '2018_05_14_125223_add_weight_to_products_table', 1),
(93, '2018_05_14_164754_add_opening_stock_permission', 1),
(94, '2018_05_15_134729_add_design_to_invoice_layouts', 1),
(95, '2018_05_16_183307_add_tax_fields_invoice_layout', 1),
(96, '2018_05_18_191956_add_sell_return_to_transaction_table', 1),
(97, '2018_05_21_131349_add_custom_fileds_to_contacts_table', 1),
(98, '2018_05_21_131607_invoice_layout_fields_for_sell_return', 1),
(99, '2018_05_21_131949_add_custom_fileds_and_website_to_business_locations_table', 1),
(100, '2018_05_22_123527_create_reference_counts_table', 1),
(101, '2018_05_22_154540_add_ref_no_prefixes_column_to_business_table', 1),
(102, '2018_05_24_132620_add_ref_no_column_to_transaction_payments_table', 1),
(103, '2018_05_24_161026_add_location_id_column_to_business_location_table', 1),
(104, '2018_05_25_180603_create_modifiers_related_table', 1),
(105, '2018_05_29_121714_add_purchase_line_id_to_stock_adjustment_line_table', 1),
(106, '2018_05_31_114645_add_res_order_status_column_to_transactions_table', 1),
(107, '2018_06_05_103530_rename_purchase_line_id_in_stock_adjustment_lines_table', 1),
(108, '2018_06_05_111905_modify_products_table_for_modifiers', 1),
(109, '2018_06_06_110524_add_parent_sell_line_id_column_to_transaction_sell_lines_table', 1),
(110, '2018_06_07_152443_add_is_service_staff_to_roles_table', 1),
(111, '2018_06_07_182258_add_image_field_to_products_table', 1),
(112, '2018_06_13_133705_create_bookings_table', 1),
(113, '2018_06_15_173636_add_email_column_to_contacts_table', 1),
(114, '2018_06_27_182835_add_superadmin_related_fields_business', 1),
(115, '2018_07_10_101913_add_custom_fields_to_products_table', 1),
(116, '2018_07_17_103434_add_sales_person_name_label_to_invoice_layouts_table', 1),
(117, '2018_07_17_163920_add_theme_skin_color_column_to_business_table', 1),
(118, '2018_07_24_160319_add_lot_no_line_id_to_transaction_sell_lines_table', 1),
(119, '2018_07_25_110004_add_show_expiry_and_show_lot_colums_to_invoice_layouts_table', 1),
(120, '2018_07_25_172004_add_discount_columns_to_transaction_sell_lines_table', 1),
(121, '2018_07_26_124720_change_design_column_type_in_invoice_layouts_table', 1),
(122, '2018_07_26_170424_add_unit_price_before_discount_column_to_transaction_sell_line_table', 1),
(123, '2018_07_28_103614_add_credit_limit_column_to_contacts_table', 1),
(124, '2018_08_08_110755_add_new_payment_methods_to_transaction_payments_table', 1),
(125, '2018_08_08_122225_modify_cash_register_transactions_table_for_new_payment_methods', 1),
(126, '2018_08_14_104036_add_opening_balance_type_to_transactions_table', 1),
(127, '2018_09_04_155900_create_accounts_table', 1),
(128, '2018_09_06_114438_create_selling_price_groups_table', 1),
(129, '2018_09_06_154057_create_variation_group_prices_table', 1),
(130, '2018_09_07_102413_add_permission_to_access_default_selling_price', 1),
(131, '2018_09_07_134858_add_selling_price_group_id_to_transactions_table', 1),
(132, '2018_09_10_112448_update_product_type_to_single_if_null_in_products_table', 1),
(133, '2018_09_10_152703_create_account_transactions_table', 1),
(134, '2018_09_10_173656_add_account_id_column_to_transaction_payments_table', 1),
(135, '2018_09_19_123914_create_notification_templates_table', 1),
(136, '2018_09_22_110504_add_sms_and_email_settings_columns_to_business_table', 1),
(137, '2018_09_24_134942_add_lot_no_line_id_to_stock_adjustment_lines_table', 1),
(138, '2018_09_26_105557_add_transaction_payments_for_existing_expenses', 1),
(139, '2018_09_27_111609_modify_transactions_table_for_purchase_return', 1),
(140, '2018_09_27_131154_add_quantity_returned_column_to_purchase_lines_table', 1),
(141, '2018_10_02_131401_add_return_quantity_column_to_transaction_sell_lines_table', 1),
(142, '2018_10_03_104918_add_qty_returned_column_to_transaction_sell_lines_purchase_lines_table', 1),
(143, '2018_10_03_185947_add_default_notification_templates_to_database', 1),
(144, '2018_10_09_153105_add_business_id_to_transaction_payments_table', 1),
(145, '2018_10_16_135229_create_permission_for_sells_and_purchase', 1),
(146, '2018_10_22_114441_add_columns_for_variable_product_modifications', 1),
(147, '2018_10_22_134428_modify_variable_product_data', 1),
(148, '2018_10_30_181558_add_table_tax_headings_to_invoice_layout', 1),
(149, '2018_10_31_122619_add_pay_terms_field_transactions_table', 1),
(150, '2018_10_31_161328_add_new_permissions_for_pos_screen', 1),
(151, '2018_10_31_174752_add_access_selected_contacts_only_to_users_table', 1),
(152, '2018_10_31_175627_add_user_contact_access', 1),
(153, '2018_10_31_180559_add_auto_send_sms_column_to_notification_templates_table', 1),
(154, '2018_11_02_171949_change_card_type_column_to_varchar_in_transaction_payments_table', 1),
(155, '2018_11_08_105621_add_role_permissions', 1),
(156, '2018_11_26_114135_add_is_suspend_column_to_transactions_table', 1),
(157, '2018_11_28_104410_modify_units_table_for_multi_unit', 1),
(158, '2018_11_28_170952_add_sub_unit_id_to_purchase_lines_and_sell_lines', 1),
(159, '2018_11_29_115918_add_primary_key_in_system_table', 1),
(160, '2018_12_03_185546_add_product_description_column_to_products_table', 1),
(161, '2018_12_06_114937_modify_system_table_and_users_table', 1),
(162, '2018_12_13_160007_add_custom_fields_display_options_to_invoice_layouts_table', 1),
(163, '2018_12_14_103307_modify_system_table', 1),
(164, '2018_12_18_133837_add_prev_balance_due_columns_to_invoice_layouts_table', 1),
(165, '2018_12_18_170656_add_invoice_token_column_to_transaction_table', 1),
(166, '2018_12_20_133639_add_date_time_format_column_to_invoice_layouts_table', 1),
(167, '2018_12_21_120659_add_recurring_invoice_fields_to_transactions_table', 1),
(168, '2018_12_24_154933_create_notifications_table', 1),
(169, '2019_01_08_112015_add_document_column_to_transaction_payments_table', 1),
(170, '2019_01_10_124645_add_account_permission', 1),
(171, '2019_01_16_125825_add_subscription_no_column_to_transactions_table', 1),
(172, '2019_01_28_111647_add_order_addresses_column_to_transactions_table', 1),
(173, '2019_02_13_173821_add_is_inactive_column_to_products_table', 1),
(174, '2019_02_19_103118_create_discounts_table', 1),
(175, '2019_02_21_120324_add_discount_id_column_to_transaction_sell_lines_table', 1),
(176, '2019_02_21_134324_add_permission_for_discount', 1),
(177, '2019_03_04_170832_add_service_staff_columns_to_transaction_sell_lines_table', 1),
(178, '2019_03_09_102425_add_sub_type_column_to_transactions_table', 1),
(179, '2019_03_09_124457_add_indexing_transaction_sell_lines_purchase_lines_table', 1),
(180, '2019_03_12_120336_create_activity_log_table', 1),
(181, '2019_03_15_132925_create_media_table', 1),
(182, '2019_05_08_130339_add_indexing_to_parent_id_in_transaction_payments_table', 1),
(183, '2019_05_10_132311_add_missing_column_indexing', 1),
(184, '2019_05_14_091812_add_show_image_column_to_invoice_layouts_table', 1),
(185, '2019_05_25_104922_add_view_purchase_price_permission', 1),
(186, '2019_06_17_103515_add_profile_informations_columns_to_users_table', 1),
(187, '2019_06_18_135524_add_permission_to_view_own_sales_only', 1),
(188, '2019_06_19_112058_add_database_changes_for_reward_points', 1),
(189, '2019_06_28_133732_change_type_column_to_string_in_transactions_table', 1),
(190, '2019_07_13_111420_add_is_created_from_api_column_to_transactions_table', 1),
(191, '2019_07_15_165136_add_fields_for_combo_product', 1),
(192, '2019_07_19_103446_add_mfg_quantity_used_column_to_purchase_lines_table', 1),
(193, '2019_07_22_152649_add_not_for_selling_in_product_table', 1),
(194, '2019_07_29_185351_add_show_reward_point_column_to_invoice_layouts_table', 1),
(195, '2019_08_08_162302_add_sub_units_related_fields', 1),
(196, '2019_08_26_133419_update_price_fields_decimal_point', 1),
(197, '2019_09_02_160054_remove_location_permissions_from_roles', 1),
(198, '2019_09_03_185259_add_permission_for_pos_screen', 1),
(199, '2019_09_04_163141_add_location_id_to_cash_registers_table', 1),
(200, '2019_09_04_184008_create_types_of_services_table', 1),
(201, '2019_09_06_131445_add_types_of_service_fields_to_transactions_table', 1),
(202, '2019_09_09_134810_add_default_selling_price_group_id_column_to_business_locations_table', 1),
(203, '2019_09_12_105616_create_product_locations_table', 1),
(204, '2019_09_17_122522_add_custom_labels_column_to_business_table', 1),
(205, '2019_09_18_164319_add_shipping_fields_to_transactions_table', 1),
(206, '2019_09_19_170927_close_all_active_registers', 1),
(207, '2019_09_23_161906_add_media_description_cloumn_to_media_table', 1),
(208, '2019_10_18_155633_create_account_types_table', 1),
(209, '2019_10_22_163335_add_common_settings_column_to_business_table', 1),
(210, '2019_10_29_132521_add_update_purchase_status_permission', 1),
(211, '2019_11_09_110522_add_indexing_to_lot_number', 1),
(212, '2019_11_19_170824_add_is_active_column_to_business_locations_table', 1),
(213, '2019_11_21_162913_change_quantity_field_types_to_decimal', 1),
(214, '2019_11_25_160340_modify_categories_table_for_polymerphic_relationship', 1),
(215, '2019_12_02_105025_create_warranties_table', 1),
(216, '2019_12_03_180342_add_common_settings_field_to_invoice_layouts_table', 1),
(217, '2019_12_05_183955_add_more_fields_to_users_table', 1),
(218, '2019_12_06_174904_add_change_return_label_column_to_invoice_layouts_table', 1),
(219, '2019_12_11_121307_add_draft_and_quotation_list_permissions', 1),
(220, '2019_12_12_180126_copy_expense_total_to_total_before_tax', 1),
(221, '2019_12_19_181412_make_alert_quantity_field_nullable_on_products_table', 1),
(222, '2019_12_25_173413_create_dashboard_configurations_table', 1),
(223, '2020_01_08_133506_create_document_and_notes_table', 1),
(224, '2020_01_09_113252_add_cc_bcc_column_to_notification_templates_table', 1),
(225, '2020_01_16_174818_add_round_off_amount_field_to_transactions_table', 1),
(226, '2020_01_28_162345_add_weighing_scale_settings_in_business_settings_table', 1),
(227, '2020_02_18_172447_add_import_fields_to_transactions_table', 1),
(228, '2020_03_13_135844_add_is_active_column_to_selling_price_groups_table', 1),
(229, '2020_03_16_115449_add_contact_status_field_to_contacts_table', 1),
(230, '2020_03_26_124736_add_allow_login_column_in_users_table', 1),
(231, '2020_04_13_154150_add_feature_products_column_to_business_loactions', 1),
(232, '2020_04_15_151802_add_user_type_to_users_table', 1),
(233, '2020_04_22_153905_add_subscription_repeat_on_column_to_transactions_table', 1),
(234, '2020_04_28_111436_add_shipping_address_to_contacts_table', 1),
(235, '2020_06_01_094654_add_max_sale_discount_column_to_users_table', 1),
(236, '2020_06_12_162245_modify_contacts_table', 1),
(237, '2020_06_22_103104_change_recur_interval_default_to_one', 1),
(238, '2020_07_09_174621_add_balance_field_to_contacts_table', 1),
(239, '2020_07_23_104933_change_status_column_to_varchar_in_transaction_table', 1),
(240, '2020_09_07_171059_change_completed_stock_transfer_status_to_final', 1),
(241, '2020_09_21_123224_modify_booking_status_column_in_bookings_table', 1),
(242, '2020_09_22_121639_create_discount_variations_table', 1),
(243, '2020_10_05_121550_modify_business_location_table_for_invoice_layout', 1),
(244, '2020_10_16_175726_set_status_as_received_for_opening_stock', 1),
(245, '2020_10_23_170823_add_for_group_tax_column_to_tax_rates_table', 1),
(246, '2020_11_04_130940_add_more_custom_fields_to_contacts_table', 1),
(247, '2020_11_10_152841_add_cash_register_permissions', 1),
(248, '2020_11_17_164041_modify_type_column_to_varchar_in_contacts_table', 1),
(249, '2020_12_18_181447_add_shipping_custom_fields_to_transactions_table', 1),
(250, '2020_12_22_164303_add_sub_status_column_to_transactions_table', 1),
(251, '2020_12_24_153050_add_custom_fields_to_transactions_table', 1),
(252, '2020_12_28_105403_add_whatsapp_text_column_to_notification_templates_table', 1),
(253, '2020_12_29_165925_add_model_document_type_to_media_table', 1),
(254, '2021_02_08_175632_add_contact_number_fields_to_users_table', 1),
(255, '2021_02_11_172217_add_indexing_for_multiple_columns', 1),
(256, '2021_02_23_122043_add_more_columns_to_customer_groups_table', 1),
(257, '2021_02_24_175551_add_print_invoice_permission_to_all_roles', 1),
(258, '2021_03_03_162021_add_purchase_order_columns_to_purchase_lines_and_transactions_table', 1),
(259, '2021_03_11_120229_add_sales_order_columns', 1),
(260, '2021_03_16_120705_add_business_id_to_activity_log_table', 1),
(261, '2021_03_16_153427_add_code_columns_to_business_table', 1),
(262, '2021_03_18_173308_add_account_details_column_to_accounts_table', 1),
(263, '2021_03_18_183119_add_prefer_payment_account_columns_to_transactions_table', 1),
(264, '2021_03_22_120810_add_more_types_of_service_custom_fields', 1),
(265, '2021_03_24_183132_add_shipping_export_custom_field_details_to_contacts_table', 1),
(266, '2021_03_25_170715_add_export_custom_fields_info_to_transactions_table', 1),
(267, '2021_04_15_063449_add_denominations_column_to_cash_registers_table', 1),
(268, '2021_05_22_083426_add_indexing_to_account_transactions_table', 1),
(269, '2021_07_08_065808_add_additional_expense_columns_to_transaction_table', 1),
(270, '2021_07_13_082918_add_qr_code_columns_to_invoice_layouts_table', 1),
(271, '2021_07_21_061615_add_fields_to_show_commission_agent_in_invoice_layout', 1),
(272, '2021_08_13_105549_add_crm_contact_id_to_users_table', 1),
(273, '2021_08_25_114932_add_payment_link_fields_to_transaction_payments_table', 1),
(274, '2021_09_01_063110_add_spg_column_to_discounts_table', 1),
(275, '2021_09_03_061528_modify_cash_register_transactions_table', 1),
(276, '2021_10_05_061658_add_source_column_to_transactions_table', 1),
(277, '2021_12_16_121851_add_parent_id_column_to_expense_categories_table', 1),
(278, '2022_04_14_075120_add_payment_type_column_to_transaction_payments_table', 1),
(279, '2022_04_21_083327_create_cash_denominations_table', 1),
(280, '2022_05_10_055307_add_delivery_date_column_to_transactions_table', 1),
(281, '2022_06_13_123135_add_currency_precision_and_quantity_precision_fields_to_business_table', 1),
(282, '2022_06_28_133342_add_secondary_unit_columns_to_products_sell_line_purchase_lines_tables', 1),
(283, '2022_07_13_114307_create_purchase_requisition_related_columns', 1),
(284, '2022_08_25_132707_add_service_staff_timer_fields_to_products_and_users_table', 1),
(285, '2023_01_28_114255_add_letter_head_column_to_invoice_layouts_table', 1),
(286, '2023_02_11_161510_add_event_column_to_activity_log_table', 1),
(287, '2023_02_11_161511_add_batch_uuid_column_to_activity_log_table', 1),
(288, '2023_03_02_170312_add_provider_to_oauth_clients_table', 1),
(289, '2023_03_21_122731_add_sale_invoice_scheme_id_business_table', 1),
(290, '2023_03_21_170446_add_number_type_to_invoice_scheme', 1),
(291, '2023_04_17_155216_add_custom_fields_to_products', 1),
(292, '2023_04_28_130247_add_price_type_to_group_price_table', 1),
(293, '2023_06_21_033923_add_delivery_person_in_transactions', 1),
(294, '2023_09_13_153555_add_service_staff_pin_columns_in_users', 1),
(295, '2023_09_15_154404_add_is_kitchen_order_in_transactions', 1),
(296, '2023_12_06_152840_add_contact_type_in_contacts', 1),
(301, '2024_05_30_151616_create_emecef_invoices_table', 2),
(304, '2024_06_12_142316_add_columns_to_business_table', 3);

-- --------------------------------------------------------

--
-- Structure de la table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` int(10) UNSIGNED NOT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` int(10) UNSIGNED NOT NULL,
  `model_type` varchar(191) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\User', 4);

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(191) NOT NULL,
  `notifiable_type` varchar(191) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `notification_templates`
--

CREATE TABLE `notification_templates` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(11) NOT NULL,
  `template_for` varchar(191) NOT NULL,
  `email_body` text DEFAULT NULL,
  `sms_body` text DEFAULT NULL,
  `whatsapp_text` text DEFAULT NULL,
  `subject` varchar(191) DEFAULT NULL,
  `cc` varchar(191) DEFAULT NULL,
  `bcc` varchar(191) DEFAULT NULL,
  `auto_send` tinyint(1) NOT NULL DEFAULT 0,
  `auto_send_sms` tinyint(1) NOT NULL DEFAULT 0,
  `auto_send_wa_notif` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `notification_templates`
--

INSERT INTO `notification_templates` (`id`, `business_id`, `template_for`, `email_body`, `sms_body`, `whatsapp_text`, `subject`, `cc`, `bcc`, `auto_send`, `auto_send_sms`, `auto_send_wa_notif`, `created_at`, `updated_at`) VALUES
(1, 2, 'new_sale', '<p>Dear {contact_name},</p>\n\n                    <p>Your invoice number is {invoice_number}<br />\n                    Total amount: {total_amount}<br />\n                    Paid amount: {received_amount}</p>\n\n                    <p>Thank you for shopping with us.</p>\n\n                    <p>{business_logo}</p>\n\n                    <p>&nbsp;</p>', 'Dear {contact_name}, Thank you for shopping with us. {business_name}', NULL, 'Thank you from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(2, 2, 'payment_received', '<p>Dear {contact_name},</p>\n\n                <p>We have received a payment of {received_amount}</p>\n\n                <p>{business_logo}</p>', 'Dear {contact_name}, We have received a payment of {received_amount}. {business_name}', NULL, 'Payment Received, from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(3, 2, 'payment_reminder', '<p>Dear {contact_name},</p>\n\n                    <p>This is to remind you that you have pending payment of {due_amount}. Kindly pay it as soon as possible.</p>\n\n                    <p>{business_logo}</p>', 'Dear {contact_name}, You have pending payment of {due_amount}. Kindly pay it as soon as possible. {business_name}', NULL, 'Payment Reminder, from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(4, 2, 'new_booking', '<p>Dear {contact_name},</p>\n\n                    <p>Your booking is confirmed</p>\n\n                    <p>Date: {start_time} to {end_time}</p>\n\n                    <p>Table: {table}</p>\n\n                    <p>Location: {location}</p>\n\n                    <p>{business_logo}</p>', 'Dear {contact_name}, Your booking is confirmed. Date: {start_time} to {end_time}, Table: {table}, Location: {location}', NULL, 'Booking Confirmed - {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(5, 2, 'new_order', '<p>Dear {contact_name},</p>\n\n                    <p>We have a new order with reference number {order_ref_number}. Kindly process the products as soon as possible.</p>\n\n                    <p>{business_name}<br />\n                    {business_logo}</p>', 'Dear {contact_name}, We have a new order with reference number {order_ref_number}. Kindly process the products as soon as possible. {business_name}', NULL, 'New Order, from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(6, 2, 'payment_paid', '<p>Dear {contact_name},</p>\n\n                    <p>We have paid amount {paid_amount} again invoice number {order_ref_number}.<br />\n                    Kindly note it down.</p>\n\n                    <p>{business_name}<br />\n                    {business_logo}</p>', 'We have paid amount {paid_amount} again invoice number {order_ref_number}.\n                    Kindly note it down. {business_name}', NULL, 'Payment Paid, from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(7, 2, 'items_received', '<p>Dear {contact_name},</p>\n\n                    <p>We have received all items from invoice reference number {order_ref_number}. Thank you for processing it.</p>\n\n                    <p>{business_name}<br />\n                    {business_logo}</p>', 'We have received all items from invoice reference number {order_ref_number}. Thank you for processing it. {business_name}', NULL, 'Items received, from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(8, 2, 'items_pending', '<p>Dear {contact_name},<br />\n                    This is to remind you that we have not yet received some items from invoice reference number {order_ref_number}. Please process it as soon as possible.</p>\n\n                    <p>{business_name}<br />\n                    {business_logo}</p>', 'This is to remind you that we have not yet received some items from invoice reference number {order_ref_number} . Please process it as soon as possible.{business_name}', NULL, 'Items Pending, from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(9, 2, 'new_quotation', '<p>Dear {contact_name},</p>\n\n                    <p>Your quotation number is {invoice_number}<br />\n                    Total amount: {total_amount}</p>\n\n                    <p>Thank you for shopping with us.</p>\n\n                    <p>{business_logo}</p>\n\n                    <p>&nbsp;</p>', 'Dear {contact_name}, Thank you for shopping with us. {business_name}', NULL, 'Thank you from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(10, 2, 'purchase_order', '<p>Dear {contact_name},</p>\n\n                    <p>We have a new purchase order with reference number {order_ref_number}. The respective invoice is attached here with.</p>\n\n                    <p>{business_logo}</p>', 'We have a new purchase order with reference number {order_ref_number}. {business_name}', NULL, 'New Purchase Order, from {business_name}', NULL, NULL, 0, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03');

-- --------------------------------------------------------

--
-- Structure de la table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `client_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `client_id` int(10) UNSIGNED NOT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `secret` varchar(100) NOT NULL,
  `provider` varchar(191) DEFAULT NULL,
  `redirect` text NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` int(10) UNSIGNED NOT NULL,
  `client_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) NOT NULL,
  `access_token_id` varchar(100) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `guard_name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'profit_loss_report.view', 'web', '2024-05-28 12:20:03', NULL),
(2, 'direct_sell.access', 'web', '2024-05-28 12:20:03', NULL),
(3, 'product.opening_stock', 'web', '2024-05-28 12:20:04', '2024-05-28 12:20:04'),
(4, 'crud_all_bookings', 'web', '2024-05-28 12:20:05', '2024-05-28 12:20:05'),
(5, 'crud_own_bookings', 'web', '2024-05-28 12:20:05', '2024-05-28 12:20:05'),
(6, 'access_default_selling_price', 'web', '2024-05-28 12:20:05', '2024-05-28 12:20:05'),
(7, 'purchase.payments', 'web', '2024-05-28 12:20:05', '2024-05-28 12:20:05'),
(8, 'sell.payments', 'web', '2024-05-28 12:20:05', '2024-05-28 12:20:05'),
(9, 'edit_product_price_from_sale_screen', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(10, 'edit_product_discount_from_sale_screen', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(11, 'roles.view', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(12, 'roles.create', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(13, 'roles.update', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(14, 'roles.delete', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(15, 'account.access', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(16, 'discount.access', 'web', '2024-05-28 12:20:06', '2024-05-28 12:20:06'),
(17, 'view_purchase_price', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(18, 'view_own_sell_only', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(19, 'edit_product_discount_from_pos_screen', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(20, 'edit_product_price_from_pos_screen', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(21, 'access_shipping', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(22, 'purchase.update_status', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(23, 'list_drafts', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(24, 'list_quotations', 'web', '2024-05-28 12:20:07', '2024-05-28 12:20:07'),
(25, 'view_cash_register', 'web', '2024-05-28 12:20:08', '2024-05-28 12:20:08'),
(26, 'close_cash_register', 'web', '2024-05-28 12:20:08', '2024-05-28 12:20:08'),
(27, 'print_invoice', 'web', '2024-05-28 12:20:09', '2024-05-28 12:20:09'),
(28, 'user.view', 'web', '2024-05-28 12:32:59', NULL),
(29, 'user.create', 'web', '2024-05-28 12:32:59', NULL),
(30, 'user.update', 'web', '2024-05-28 12:32:59', NULL),
(31, 'user.delete', 'web', '2024-05-28 12:32:59', NULL),
(32, 'supplier.view', 'web', '2024-05-28 12:32:59', NULL),
(33, 'supplier.create', 'web', '2024-05-28 12:32:59', NULL),
(34, 'supplier.update', 'web', '2024-05-28 12:32:59', NULL),
(35, 'supplier.delete', 'web', '2024-05-28 12:32:59', NULL),
(36, 'customer.view', 'web', '2024-05-28 12:32:59', NULL),
(37, 'customer.create', 'web', '2024-05-28 12:32:59', NULL),
(38, 'customer.update', 'web', '2024-05-28 12:32:59', NULL),
(39, 'customer.delete', 'web', '2024-05-28 12:32:59', NULL),
(40, 'product.view', 'web', '2024-05-28 12:32:59', NULL),
(41, 'product.create', 'web', '2024-05-28 12:32:59', NULL),
(42, 'product.update', 'web', '2024-05-28 12:32:59', NULL),
(43, 'product.delete', 'web', '2024-05-28 12:32:59', NULL),
(44, 'purchase.view', 'web', '2024-05-28 12:32:59', NULL),
(45, 'purchase.create', 'web', '2024-05-28 12:32:59', NULL),
(46, 'purchase.update', 'web', '2024-05-28 12:32:59', NULL),
(47, 'purchase.delete', 'web', '2024-05-28 12:32:59', NULL),
(48, 'sell.view', 'web', '2024-05-28 12:32:59', NULL),
(49, 'sell.create', 'web', '2024-05-28 12:32:59', NULL),
(50, 'sell.update', 'web', '2024-05-28 12:32:59', NULL),
(51, 'sell.delete', 'web', '2024-05-28 12:32:59', NULL),
(52, 'purchase_n_sell_report.view', 'web', '2024-05-28 12:32:59', NULL),
(53, 'contacts_report.view', 'web', '2024-05-28 12:32:59', NULL),
(54, 'stock_report.view', 'web', '2024-05-28 12:32:59', NULL),
(55, 'tax_report.view', 'web', '2024-05-28 12:32:59', NULL),
(56, 'trending_product_report.view', 'web', '2024-05-28 12:32:59', NULL),
(57, 'register_report.view', 'web', '2024-05-28 12:32:59', NULL),
(58, 'sales_representative.view', 'web', '2024-05-28 12:32:59', NULL),
(59, 'expense_report.view', 'web', '2024-05-28 12:32:59', NULL),
(60, 'business_settings.access', 'web', '2024-05-28 12:32:59', NULL),
(61, 'barcode_settings.access', 'web', '2024-05-28 12:32:59', NULL),
(62, 'invoice_settings.access', 'web', '2024-05-28 12:32:59', NULL),
(63, 'brand.view', 'web', '2024-05-28 12:32:59', NULL),
(64, 'brand.create', 'web', '2024-05-28 12:32:59', NULL),
(65, 'brand.update', 'web', '2024-05-28 12:32:59', NULL),
(66, 'brand.delete', 'web', '2024-05-28 12:32:59', NULL),
(67, 'tax_rate.view', 'web', '2024-05-28 12:32:59', NULL),
(68, 'tax_rate.create', 'web', '2024-05-28 12:32:59', NULL),
(69, 'tax_rate.update', 'web', '2024-05-28 12:32:59', NULL),
(70, 'tax_rate.delete', 'web', '2024-05-28 12:32:59', NULL),
(71, 'unit.view', 'web', '2024-05-28 12:32:59', NULL),
(72, 'unit.create', 'web', '2024-05-28 12:32:59', NULL),
(73, 'unit.update', 'web', '2024-05-28 12:32:59', NULL),
(74, 'unit.delete', 'web', '2024-05-28 12:32:59', NULL),
(75, 'category.view', 'web', '2024-05-28 12:32:59', NULL),
(76, 'category.create', 'web', '2024-05-28 12:32:59', NULL),
(77, 'category.update', 'web', '2024-05-28 12:32:59', NULL),
(78, 'category.delete', 'web', '2024-05-28 12:32:59', NULL),
(79, 'expense.access', 'web', '2024-05-28 12:32:59', NULL),
(80, 'access_all_locations', 'web', '2024-05-28 12:32:59', NULL),
(81, 'dashboard.data', 'web', '2024-05-28 12:32:59', NULL),
(82, 'location.2', 'web', '2024-05-28 12:49:03', '2024-05-28 12:49:03');

-- --------------------------------------------------------

--
-- Structure de la table `printers`
--

CREATE TABLE `printers` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `connection_type` enum('network','windows','linux') NOT NULL,
  `capability_profile` enum('default','simple','SP2000','TEP-200M','P822D') NOT NULL DEFAULT 'default',
  `char_per_line` varchar(191) DEFAULT NULL,
  `ip_address` varchar(191) DEFAULT NULL,
  `port` varchar(191) DEFAULT NULL,
  `path` varchar(191) DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `type` enum('single','variable','modifier','combo') DEFAULT NULL,
  `unit_id` int(11) UNSIGNED DEFAULT NULL,
  `secondary_unit_id` int(11) DEFAULT NULL,
  `sub_unit_ids` text DEFAULT NULL,
  `brand_id` int(10) UNSIGNED DEFAULT NULL,
  `category_id` int(10) UNSIGNED DEFAULT NULL,
  `sub_category_id` int(10) UNSIGNED DEFAULT NULL,
  `tax` int(10) UNSIGNED DEFAULT NULL,
  `tax_type` enum('inclusive','exclusive') NOT NULL,
  `enable_stock` tinyint(1) NOT NULL DEFAULT 0,
  `alert_quantity` decimal(22,4) DEFAULT NULL,
  `sku` varchar(191) NOT NULL,
  `barcode_type` enum('C39','C128','EAN13','EAN8','UPCA','UPCE') DEFAULT 'C128',
  `expiry_period` decimal(4,2) DEFAULT NULL,
  `expiry_period_type` enum('days','months') DEFAULT NULL,
  `enable_sr_no` tinyint(1) NOT NULL DEFAULT 0,
  `weight` varchar(191) DEFAULT NULL,
  `product_custom_field1` varchar(191) DEFAULT NULL,
  `product_custom_field2` varchar(191) DEFAULT NULL,
  `product_custom_field3` varchar(191) DEFAULT NULL,
  `product_custom_field4` varchar(191) DEFAULT NULL,
  `product_custom_field5` varchar(191) DEFAULT NULL,
  `product_custom_field6` varchar(191) DEFAULT NULL,
  `product_custom_field7` varchar(191) DEFAULT NULL,
  `product_custom_field8` varchar(191) DEFAULT NULL,
  `product_custom_field9` varchar(191) DEFAULT NULL,
  `product_custom_field10` varchar(191) DEFAULT NULL,
  `product_custom_field11` varchar(191) DEFAULT NULL,
  `product_custom_field12` varchar(191) DEFAULT NULL,
  `product_custom_field13` varchar(191) DEFAULT NULL,
  `product_custom_field14` varchar(191) DEFAULT NULL,
  `product_custom_field15` varchar(191) DEFAULT NULL,
  `product_custom_field16` varchar(191) DEFAULT NULL,
  `product_custom_field17` varchar(191) DEFAULT NULL,
  `product_custom_field18` varchar(191) DEFAULT NULL,
  `product_custom_field19` varchar(191) DEFAULT NULL,
  `product_custom_field20` varchar(191) DEFAULT NULL,
  `image` varchar(191) DEFAULT NULL,
  `product_description` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `preparation_time_in_minutes` int(11) DEFAULT NULL,
  `warranty_id` int(11) DEFAULT NULL,
  `is_inactive` tinyint(1) NOT NULL DEFAULT 0,
  `not_for_selling` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `products`
--

INSERT INTO `products` (`id`, `name`, `business_id`, `type`, `unit_id`, `secondary_unit_id`, `sub_unit_ids`, `brand_id`, `category_id`, `sub_category_id`, `tax`, `tax_type`, `enable_stock`, `alert_quantity`, `sku`, `barcode_type`, `expiry_period`, `expiry_period_type`, `enable_sr_no`, `weight`, `product_custom_field1`, `product_custom_field2`, `product_custom_field3`, `product_custom_field4`, `product_custom_field5`, `product_custom_field6`, `product_custom_field7`, `product_custom_field8`, `product_custom_field9`, `product_custom_field10`, `product_custom_field11`, `product_custom_field12`, `product_custom_field13`, `product_custom_field14`, `product_custom_field15`, `product_custom_field16`, `product_custom_field17`, `product_custom_field18`, `product_custom_field19`, `product_custom_field20`, `image`, `product_description`, `created_by`, `preparation_time_in_minutes`, `warranty_id`, `is_inactive`, `not_for_selling`, `created_at`, `updated_at`) VALUES
(1, 'Riz', 2, 'single', 1, NULL, NULL, 15, 22, NULL, NULL, 'exclusive', 1, 50.0000, '0001', 'C128', NULL, NULL, 0, NULL, '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', NULL, NULL, 4, NULL, NULL, 0, 0, '2024-05-28 07:38:43', '2024-05-28 07:55:36'),
(7, 'ABSOLUT VODKA 1L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0007', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(8, 'AMARULA CREAM & FRUIT 700ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0008', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(9, 'AMARULA CREAM GIVE EN CARTON 700ML 17% ALC', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0009', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(10, 'ANANAS JUS VICTOIRE 33 CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0010', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(11, 'APPLE JUICE SPRING VALLEY 1L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0011', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(12, 'B VIN DOMAINE DE LA BAUME', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0012', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(13, 'BAILEYS THE ORIGINAL FRISH CREAM 700ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0013', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(14, 'BAOBAB AFRIJUS 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0014', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(15, 'BAOBAB VICTOIRE 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0015', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(16, 'BERMUD VODKA SILVER 40% 0,5L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0016', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(17, 'BETA MALT 250ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0017', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(18, 'BEVERLY SPARKING RED GRAPE 75 CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0018', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(19, 'BEVERLY SPARKING WHITE GRAPE 75 CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0019', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(20, 'BIERE 33 EXPORT 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0020', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(21, 'BIERE 33EXPORT BB CAN C 24 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0021', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(22, 'BIERE 33EXPORT CAN C 1 3CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0022', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(23, 'BIERE 8.6 BAVARIA ORIGINAL 0% MALT DRINK 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0023', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(24, 'BIERE 8.6 BLACK INTENSE 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0024', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(25, 'BIERE 8.6 EXTREME INTENSE 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0025', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(26, 'BIERE 8.6 GOLD INTENSE 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0026', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(27, 'BIERE 8.6 ORIGINAL INTENSE BLOND 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0027', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(28, 'BIERE 8.6 RED INTENSE 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0028', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(29, 'BIERE BEAUFORT BB CAN C 1 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0029', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(30, 'BIERE BEAUFORT BB CAN C 24 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0030', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(31, 'BIERE BEAUFORT CAN C 1 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0031', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(32, 'BIERE BECKS BOUTEILLE 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0032', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(33, 'BIERE BECKS CAN 1 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0033', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(34, 'BIERE BECKS CAN 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0034', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(35, 'BIERE BLONDE FISCHER 25CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0035', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(36, 'BIERE BROK BTE 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0036', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(37, 'BIERE BROK BTE 33CL L24', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0037', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(38, 'BIERE BROK CAN 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0038', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(39, 'BIERE BROK CAN 33CL L 24', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0039', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(40, 'BIERE BROK CAN 50CL C 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0040', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(41, 'BIERE CINTRA BTE 25CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0041', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(42, 'BIERE CINTRA CAN 1 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0042', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(43, 'BIERE DESPERADO 33CL BTL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0043', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(44, 'BIERE DESPERADO CAN C 1 44CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0044', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(45, 'BIERE DESPERADO CAN C 1 44CL L 24', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0045', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(46, 'BIERE DUBIC MALT BTLE 300ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0046', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(47, 'BIERE EL GRANDE 33CL L 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0047', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(48, 'BIERE EL GRANDE 33CL L 3', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0048', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(49, 'BIERE ESTRELLA GALICIA 0,0 % BTE 25CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0049', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(50, 'BIERE ESTRELLA GALICIA BTE 25CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0050', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(51, 'BIERE ESTRELLA GALICIA BTE 25CL L 24', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0051', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(52, 'BIERE FISCHER BLONDE 65CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0052', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(53, 'BIERE FLASH THUNDER 250ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0053', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(54, 'BIERE FUN WINE SANGRIA NATURAL FLAVOR 250ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0054', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(55, 'BIERE GUINESS CAN C 1 330ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0055', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(56, 'BIERE GUINESS SMOOTH CAN C 1 330ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0056', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(57, 'BIERE GULDER CAN C 1 3CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0057', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(58, 'BIERE HEINEKEN BTE 250ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0058', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(59, 'BIERE HEINEKEN BTE 60ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0059', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(60, 'BIERE HEINEKEN CANETTE 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0060', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(61, 'BIERE HEINEKEN ORIGINAL 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0061', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(62, 'BIERE KISS CERISE 500ML 4,5% ALC', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0062', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(63, 'BIERE KISS FRAISE 500ML 4,5% ALC', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0063', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(64, 'BIERE KISS POIRE 500ML 4,5% ALC', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0064', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(65, 'BIERE LEGEND EXTRA STOUT CAN/1 44CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0065', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(66, 'BIERE ONE BEER BLANCHE 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0066', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(67, 'BIERE ONE BEER BLONDE 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0067', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(68, 'BIERE PANACHE BELLE F L 10', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0068', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(69, 'BIERE PANACHE BELLE F L 20', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0069', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(70, 'BIERE PILS BB CAN C 1 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0070', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(71, 'BIERE PILS CAN C 1 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0071', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(72, 'BIERE SAVANA LOCO 330ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0072', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(73, 'BIERE SAVANA PREMIUM CIDER 330ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0073', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(74, 'BIERE SAVANA PREMIUM CIDER 330ML L 24', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0074', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(75, 'BIERE STAR 44CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0075', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(76, 'BIERE STAR BTLE 45CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0076', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(77, 'BIERE STAR CITRUS RADLER 44CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0077', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(78, 'BIERE TIGER 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0078', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(79, 'BIERE TIGER BTLE 45CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0079', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(80, 'BIERE VAN PUR SANS ALCOOL C 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0080', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(81, 'BIGOO APPLE 350ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0081', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(82, 'BIGOO CITRON 350ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0082', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(83, 'BIGOO COCKTAIL 350ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0083', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(84, 'BIGOO COLA 350ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0084', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(85, 'BIGOO LEMON LIME 350ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0085', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(86, 'BIGOO ORANGE 350ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0086', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(87, 'BLUE SPARKING COCKTAIL 75 CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0087', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(88, 'BOISSON APHRODISIAQUE KOMBUCHA LABEL 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0088', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(89, 'BOISSON BETA MALT 330ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0089', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(90, 'BOISSON SAVEURS FRUITS EXOTIQUES 2L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0090', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(91, 'BOISSON THE LIPTON LEMON BTL P 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0091', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(92, 'BOISSON THE LIPTON PEACH BTL P 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0092', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(93, 'BOMBONNE D EAU FIFA SANS BIDON', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0093', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(94, 'BOMBONNE D\'EAU FIFA AVEC BIDON', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0094', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(95, 'BONUS COFFRET TOP WINES', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0095', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(96, 'CAMPARI 25% 1L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0096', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(97, 'CANETTE COLA LITO 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0097', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(98, 'CANETTE ORANGE LITO 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0098', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(99, 'CANETTE POMME LITO 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0099', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(100, 'CAP DES VINS DU MONDE', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0100', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(101, 'CARTON CADEAU VIN L 2', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0101', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(102, 'CARTON CADEAU VIN L 3', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0102', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(103, 'CHAMPAGNE CUVEE ROSE LAURENT-PERRIER BRUT 75CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0103', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(104, 'CHAMPAGNE L\'ELU ROSE PINOT NOIR 12,20% EXTRA BRUT', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0104', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(105, 'CHAMPAGNE MOET ET CHANDON BRUT 12%', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0105', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(106, 'CHAMPAGNE MOET ET CHANDON RESERVE IMPERIALE 12%', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0106', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(107, 'CHAMPAGNE VEUVE CLICQUOT BRUT 750M', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0107', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(108, 'CHAMPAGNE VEUVE CLICQUOT DEMI SEC 12%VOL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0108', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(109, 'COCA COLA 1 5L PET', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0109', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(110, 'COCA COLA 1L NIG', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0110', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(111, 'COCA COLA 250ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0111', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(112, 'COCA COLA BTL 50CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0112', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(113, 'COCA COLA CAN BB 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0113', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(114, 'COCA COLA CAN BB C 24 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0114', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(115, 'COCA COLA CAN C 24 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0115', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(116, 'COCA COLA ORIGINAL TASTE CAN 24 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0116', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(117, 'COCA COLA ORIGINAL TASTE CAN 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0117', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(118, 'COCA COLA ZERO BELLE F 1 5L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0118', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(119, 'COCKTAIL DE FRUIT CAN BB 33CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0119', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(120, 'COF ARNOZAN SUP + MOET ET CHANDON', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0120', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(121, 'COF BEAU REVE ROUGE+BEAU REVE BLANC', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0121', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(122, 'COF CHEMIN DES PAPES + CHAT MOSSE', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0122', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(123, 'COF RIVESALT+JACQUEYVES+MOUTON CADET 2017', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0123', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(124, 'COFFRET BONNE ANNEE', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0124', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(125, 'COFFRET EN CUIR POKER + 1 VIN ROUGE', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0125', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(126, 'COFFRET LIVRE VIN LOUIS ESCHENAUER 1821 L / 3', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0126', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(127, 'COFFRET ONE WINE EN CARTON', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0127', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(128, 'COFFRET VIN CALVET A FLIGHT OF EXCELLENCE 1818 L/3', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0128', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(129, 'COFFRET VIN DOMAINE DE LA BAUME', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0129', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(130, 'COFFRET VIN ROUGE CALVET BORDEAUX MERLOT CABERNET', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0130', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(131, 'COFFRET VIN ROUGE CALVET RESERVE BORDEAUX 2015', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0131', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(132, 'COFFRET VIN ROUGE CALVET RESERVE BORDEAUX 2015 750', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0132', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(133, 'COLA BELLE FRANCE 1.5L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0133', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(134, 'CREAM LIQUEUR ALBANY CASTLE 17 % 700ML', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0134', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(135, 'CREME DE COCO LEGERE BJORG 20CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0135', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(136, 'CREME LIQUEUR DE SOUCHET 75CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0136', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(137, 'DUBONNET 75CL', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0137', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(138, 'EAU ALCALINE LABEL DU BIEN ETRE 1,5L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0138', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(139, 'EAU AQUABELLE 1,5L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0139', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(140, 'EAU COMTESSE 1,5L', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0140', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(141, 'EAU COMTESSE 400ML SANS SUCRE', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0141', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(142, 'EAU COMTESSE CITRON 1,25L P 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0142', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(143, 'EAU COMTESSE CITRON 400ML P 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0143', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(144, 'EAU COMTESSE O 1,25L P 1', 2, 'single', 2, NULL, NULL, NULL, NULL, NULL, NULL, 'inclusive', 1, 0.0000, '0144', 'C128', NULL, NULL, 0, '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, 4, NULL, NULL, 0, 0, '2024-07-18 08:51:07', '2024-07-18 08:51:07');

-- --------------------------------------------------------

--
-- Structure de la table `product_locations`
--

CREATE TABLE `product_locations` (
  `product_id` int(11) NOT NULL,
  `location_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `product_locations`
--

INSERT INTO `product_locations` (`product_id`, `location_id`) VALUES
(1, 2);

-- --------------------------------------------------------

--
-- Structure de la table `product_racks`
--

CREATE TABLE `product_racks` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `location_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `rack` varchar(191) DEFAULT NULL,
  `row` varchar(191) DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `product_variations`
--

CREATE TABLE `product_variations` (
  `id` int(10) UNSIGNED NOT NULL,
  `variation_template_id` int(11) DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `is_dummy` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `product_variations`
--

INSERT INTO `product_variations` (`id`, `variation_template_id`, `name`, `product_id`, `is_dummy`, `created_at`, `updated_at`) VALUES
(1, NULL, 'DUMMY', 1, 1, '2024-05-28 07:38:43', '2024-05-28 07:38:43'),
(7, NULL, 'DUMMY', 7, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(8, NULL, 'DUMMY', 8, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(9, NULL, 'DUMMY', 9, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(10, NULL, 'DUMMY', 10, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(11, NULL, 'DUMMY', 11, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(12, NULL, 'DUMMY', 12, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(13, NULL, 'DUMMY', 13, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(14, NULL, 'DUMMY', 14, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(15, NULL, 'DUMMY', 15, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(16, NULL, 'DUMMY', 16, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(17, NULL, 'DUMMY', 17, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(18, NULL, 'DUMMY', 18, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(19, NULL, 'DUMMY', 19, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(20, NULL, 'DUMMY', 20, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(21, NULL, 'DUMMY', 21, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(22, NULL, 'DUMMY', 22, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(23, NULL, 'DUMMY', 23, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(24, NULL, 'DUMMY', 24, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(25, NULL, 'DUMMY', 25, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(26, NULL, 'DUMMY', 26, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(27, NULL, 'DUMMY', 27, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(28, NULL, 'DUMMY', 28, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(29, NULL, 'DUMMY', 29, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(30, NULL, 'DUMMY', 30, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(31, NULL, 'DUMMY', 31, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(32, NULL, 'DUMMY', 32, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(33, NULL, 'DUMMY', 33, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(34, NULL, 'DUMMY', 34, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(35, NULL, 'DUMMY', 35, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(36, NULL, 'DUMMY', 36, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(37, NULL, 'DUMMY', 37, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(38, NULL, 'DUMMY', 38, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(39, NULL, 'DUMMY', 39, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(40, NULL, 'DUMMY', 40, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(41, NULL, 'DUMMY', 41, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(42, NULL, 'DUMMY', 42, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(43, NULL, 'DUMMY', 43, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(44, NULL, 'DUMMY', 44, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(45, NULL, 'DUMMY', 45, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(46, NULL, 'DUMMY', 46, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(47, NULL, 'DUMMY', 47, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(48, NULL, 'DUMMY', 48, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(49, NULL, 'DUMMY', 49, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(50, NULL, 'DUMMY', 50, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(51, NULL, 'DUMMY', 51, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(52, NULL, 'DUMMY', 52, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(53, NULL, 'DUMMY', 53, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(54, NULL, 'DUMMY', 54, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(55, NULL, 'DUMMY', 55, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(56, NULL, 'DUMMY', 56, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(57, NULL, 'DUMMY', 57, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(58, NULL, 'DUMMY', 58, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(59, NULL, 'DUMMY', 59, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(60, NULL, 'DUMMY', 60, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(61, NULL, 'DUMMY', 61, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(62, NULL, 'DUMMY', 62, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(63, NULL, 'DUMMY', 63, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(64, NULL, 'DUMMY', 64, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(65, NULL, 'DUMMY', 65, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(66, NULL, 'DUMMY', 66, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(67, NULL, 'DUMMY', 67, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(68, NULL, 'DUMMY', 68, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(69, NULL, 'DUMMY', 69, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(70, NULL, 'DUMMY', 70, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(71, NULL, 'DUMMY', 71, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(72, NULL, 'DUMMY', 72, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(73, NULL, 'DUMMY', 73, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(74, NULL, 'DUMMY', 74, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(75, NULL, 'DUMMY', 75, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(76, NULL, 'DUMMY', 76, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(77, NULL, 'DUMMY', 77, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(78, NULL, 'DUMMY', 78, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(79, NULL, 'DUMMY', 79, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(80, NULL, 'DUMMY', 80, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(81, NULL, 'DUMMY', 81, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(82, NULL, 'DUMMY', 82, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(83, NULL, 'DUMMY', 83, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(84, NULL, 'DUMMY', 84, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(85, NULL, 'DUMMY', 85, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(86, NULL, 'DUMMY', 86, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(87, NULL, 'DUMMY', 87, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(88, NULL, 'DUMMY', 88, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(89, NULL, 'DUMMY', 89, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(90, NULL, 'DUMMY', 90, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(91, NULL, 'DUMMY', 91, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(92, NULL, 'DUMMY', 92, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(93, NULL, 'DUMMY', 93, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(94, NULL, 'DUMMY', 94, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(95, NULL, 'DUMMY', 95, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(96, NULL, 'DUMMY', 96, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(97, NULL, 'DUMMY', 97, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(98, NULL, 'DUMMY', 98, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(99, NULL, 'DUMMY', 99, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(100, NULL, 'DUMMY', 100, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(101, NULL, 'DUMMY', 101, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(102, NULL, 'DUMMY', 102, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(103, NULL, 'DUMMY', 103, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(104, NULL, 'DUMMY', 104, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(105, NULL, 'DUMMY', 105, 1, '2024-07-18 08:51:06', '2024-07-18 08:51:06'),
(106, NULL, 'DUMMY', 106, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(107, NULL, 'DUMMY', 107, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(108, NULL, 'DUMMY', 108, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(109, NULL, 'DUMMY', 109, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(110, NULL, 'DUMMY', 110, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(111, NULL, 'DUMMY', 111, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(112, NULL, 'DUMMY', 112, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(113, NULL, 'DUMMY', 113, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(114, NULL, 'DUMMY', 114, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(115, NULL, 'DUMMY', 115, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(116, NULL, 'DUMMY', 116, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(117, NULL, 'DUMMY', 117, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(118, NULL, 'DUMMY', 118, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(119, NULL, 'DUMMY', 119, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(120, NULL, 'DUMMY', 120, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(121, NULL, 'DUMMY', 121, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(122, NULL, 'DUMMY', 122, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(123, NULL, 'DUMMY', 123, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(124, NULL, 'DUMMY', 124, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(125, NULL, 'DUMMY', 125, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(126, NULL, 'DUMMY', 126, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(127, NULL, 'DUMMY', 127, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(128, NULL, 'DUMMY', 128, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(129, NULL, 'DUMMY', 129, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(130, NULL, 'DUMMY', 130, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(131, NULL, 'DUMMY', 131, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(132, NULL, 'DUMMY', 132, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(133, NULL, 'DUMMY', 133, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(134, NULL, 'DUMMY', 134, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(135, NULL, 'DUMMY', 135, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(136, NULL, 'DUMMY', 136, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(137, NULL, 'DUMMY', 137, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(138, NULL, 'DUMMY', 138, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(139, NULL, 'DUMMY', 139, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(140, NULL, 'DUMMY', 140, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(141, NULL, 'DUMMY', 141, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(142, NULL, 'DUMMY', 142, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(143, NULL, 'DUMMY', 143, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07'),
(144, NULL, 'DUMMY', 144, 1, '2024-07-18 08:51:07', '2024-07-18 08:51:07');

-- --------------------------------------------------------

--
-- Structure de la table `purchase_lines`
--

CREATE TABLE `purchase_lines` (
  `id` int(10) UNSIGNED NOT NULL,
  `transaction_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL,
  `quantity` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `secondary_unit_quantity` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `pp_without_discount` decimal(22,4) NOT NULL DEFAULT 0.0000 COMMENT 'Purchase price before inline discounts',
  `discount_percent` decimal(5,2) NOT NULL DEFAULT 0.00 COMMENT 'Inline discount percentage',
  `purchase_price` decimal(22,4) NOT NULL,
  `purchase_price_inc_tax` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `item_tax` decimal(22,4) NOT NULL COMMENT 'Tax for one quantity',
  `tax_id` int(10) UNSIGNED DEFAULT NULL,
  `purchase_requisition_line_id` int(11) DEFAULT NULL,
  `purchase_order_line_id` int(11) DEFAULT NULL,
  `quantity_sold` decimal(22,4) NOT NULL DEFAULT 0.0000 COMMENT 'Quanity sold from this purchase line',
  `quantity_adjusted` decimal(22,4) NOT NULL DEFAULT 0.0000 COMMENT 'Quanity adjusted in stock adjustment from this purchase line',
  `quantity_returned` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `po_quantity_purchased` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `mfg_quantity_used` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `mfg_date` date DEFAULT NULL,
  `exp_date` date DEFAULT NULL,
  `lot_number` varchar(191) DEFAULT NULL,
  `sub_unit_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `purchase_lines`
--

INSERT INTO `purchase_lines` (`id`, `transaction_id`, `product_id`, `variation_id`, `quantity`, `secondary_unit_quantity`, `pp_without_discount`, `discount_percent`, `purchase_price`, `purchase_price_inc_tax`, `item_tax`, `tax_id`, `purchase_requisition_line_id`, `purchase_order_line_id`, `quantity_sold`, `quantity_adjusted`, `quantity_returned`, `po_quantity_purchased`, `mfg_quantity_used`, `mfg_date`, `exp_date`, `lot_number`, `sub_unit_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 2500.0000, 0.0000, 150.0000, 0.00, 150.0000, 150.0000, 0.0000, NULL, NULL, NULL, 19.0000, 0.0000, 0.0000, 0.0000, 0.0000, NULL, NULL, NULL, NULL, '2024-05-28 07:39:27', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `reference_counts`
--

CREATE TABLE `reference_counts` (
  `id` int(10) UNSIGNED NOT NULL,
  `ref_type` varchar(191) NOT NULL,
  `ref_count` int(11) NOT NULL,
  `business_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `reference_counts`
--

INSERT INTO `reference_counts` (`id`, `ref_type`, `ref_count`, `business_id`, `created_at`, `updated_at`) VALUES
(1, 'contacts', 3, 2, '2024-05-28 12:49:03', '2024-06-20 07:00:40'),
(2, 'business_location', 1, 2, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(3, 'draft', 9, 2, '2024-05-28 07:46:56', '2024-05-30 08:58:56'),
(4, 'sell_payment', 13, 2, '2024-05-28 08:28:43', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `res_product_modifier_sets`
--

CREATE TABLE `res_product_modifier_sets` (
  `modifier_set_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL COMMENT 'Table use to store the modifier sets applicable for a product'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `res_tables`
--

CREATE TABLE `res_tables` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `location_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `guard_name` varchar(191) NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_service_staff` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `business_id`, `is_default`, `is_service_staff`, `created_at`, `updated_at`) VALUES
(1, 'Admin#2', 'web', 2, 1, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(2, 'Cashier#2', 'web', 2, 0, 0, '2024-05-28 12:49:03', '2024-05-28 12:49:03');

-- --------------------------------------------------------

--
-- Structure de la table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(25, 2),
(26, 2),
(48, 2),
(49, 2),
(50, 2),
(51, 2),
(80, 2);

-- --------------------------------------------------------

--
-- Structure de la table `selling_price_groups`
--

CREATE TABLE `selling_price_groups` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `sell_line_warranties`
--

CREATE TABLE `sell_line_warranties` (
  `sell_line_id` int(11) NOT NULL,
  `warranty_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(191) NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` text NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `stock_adjustments_temp`
--

CREATE TABLE `stock_adjustments_temp` (
  `id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `stock_adjustment_lines`
--

CREATE TABLE `stock_adjustment_lines` (
  `id` int(10) UNSIGNED NOT NULL,
  `transaction_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL,
  `quantity` decimal(22,4) NOT NULL,
  `secondary_unit_quantity` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `unit_price` decimal(22,4) DEFAULT NULL COMMENT 'Last purchase unit price',
  `removed_purchase_line` int(11) DEFAULT NULL,
  `lot_no_line_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `system`
--

CREATE TABLE `system` (
  `id` int(10) UNSIGNED NOT NULL,
  `key` varchar(191) NOT NULL,
  `value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `system`
--

INSERT INTO `system` (`id`, `key`, `value`) VALUES
(1, 'db_version', '5.40'),
(2, 'default_business_active_status', '1');

-- --------------------------------------------------------

--
-- Structure de la table `tax_rates`
--

CREATE TABLE `tax_rates` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `amount` double(22,4) NOT NULL,
  `is_tax_group` tinyint(1) NOT NULL DEFAULT 0,
  `for_tax_group` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` int(10) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `location_id` int(10) UNSIGNED DEFAULT NULL,
  `is_kitchen_order` tinyint(1) NOT NULL DEFAULT 0,
  `res_table_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'fields to restaurant module',
  `res_waiter_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'fields to restaurant module',
  `res_order_status` enum('received','cooked','served') DEFAULT NULL,
  `type` varchar(191) DEFAULT NULL,
  `sub_type` varchar(20) DEFAULT NULL,
  `status` varchar(191) NOT NULL,
  `sub_status` varchar(191) DEFAULT NULL,
  `is_quotation` tinyint(1) NOT NULL DEFAULT 0,
  `payment_status` enum('paid','due','partial') DEFAULT NULL,
  `adjustment_type` enum('normal','abnormal') DEFAULT NULL,
  `contact_id` int(11) UNSIGNED DEFAULT NULL,
  `customer_group_id` int(11) DEFAULT NULL COMMENT 'used to add customer group while selling',
  `invoice_no` varchar(191) DEFAULT NULL,
  `ref_no` varchar(191) DEFAULT NULL,
  `source` varchar(191) DEFAULT NULL,
  `subscription_no` varchar(191) DEFAULT NULL,
  `subscription_repeat_on` varchar(191) DEFAULT NULL,
  `transaction_date` datetime NOT NULL,
  `total_before_tax` decimal(22,4) NOT NULL DEFAULT 0.0000 COMMENT 'Total before the purchase/invoice tax, this includeds the indivisual product tax',
  `tax_id` int(10) UNSIGNED DEFAULT NULL,
  `tax_amount` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `discount_type` enum('fixed','percentage') DEFAULT NULL,
  `discount_amount` decimal(22,4) DEFAULT 0.0000,
  `rp_redeemed` int(11) NOT NULL DEFAULT 0 COMMENT 'rp is the short form of reward points',
  `rp_redeemed_amount` decimal(22,4) NOT NULL DEFAULT 0.0000 COMMENT 'rp is the short form of reward points',
  `shipping_details` varchar(191) DEFAULT NULL,
  `shipping_address` text DEFAULT NULL,
  `delivery_date` datetime DEFAULT NULL,
  `shipping_status` varchar(191) DEFAULT NULL,
  `delivered_to` varchar(191) DEFAULT NULL,
  `delivery_person` bigint(20) DEFAULT NULL,
  `shipping_charges` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `shipping_custom_field_1` varchar(191) DEFAULT NULL,
  `shipping_custom_field_2` varchar(191) DEFAULT NULL,
  `shipping_custom_field_3` varchar(191) DEFAULT NULL,
  `shipping_custom_field_4` varchar(191) DEFAULT NULL,
  `shipping_custom_field_5` varchar(191) DEFAULT NULL,
  `additional_notes` text DEFAULT NULL,
  `staff_note` text DEFAULT NULL,
  `is_export` tinyint(1) NOT NULL DEFAULT 0,
  `export_custom_fields_info` longtext DEFAULT NULL,
  `round_off_amount` decimal(22,4) NOT NULL DEFAULT 0.0000 COMMENT 'Difference of rounded total and actual total',
  `additional_expense_key_1` varchar(191) DEFAULT NULL,
  `additional_expense_value_1` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `additional_expense_key_2` varchar(191) DEFAULT NULL,
  `additional_expense_value_2` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `additional_expense_key_3` varchar(191) DEFAULT NULL,
  `additional_expense_value_3` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `additional_expense_key_4` varchar(191) DEFAULT NULL,
  `additional_expense_value_4` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `final_total` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `expense_category_id` int(10) UNSIGNED DEFAULT NULL,
  `expense_sub_category_id` int(11) DEFAULT NULL,
  `expense_for` int(10) UNSIGNED DEFAULT NULL,
  `commission_agent` int(11) DEFAULT NULL,
  `document` varchar(191) DEFAULT NULL,
  `is_direct_sale` tinyint(1) NOT NULL DEFAULT 0,
  `is_suspend` tinyint(1) NOT NULL DEFAULT 0,
  `exchange_rate` decimal(20,3) NOT NULL DEFAULT 1.000,
  `total_amount_recovered` decimal(22,4) DEFAULT NULL COMMENT 'Used for stock adjustment.',
  `transfer_parent_id` int(11) DEFAULT NULL,
  `return_parent_id` int(11) DEFAULT NULL,
  `opening_stock_product_id` int(11) DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `purchase_requisition_ids` text DEFAULT NULL,
  `prefer_payment_method` varchar(191) DEFAULT NULL,
  `prefer_payment_account` int(11) DEFAULT NULL,
  `sales_order_ids` text DEFAULT NULL,
  `purchase_order_ids` text DEFAULT NULL,
  `custom_field_1` varchar(191) DEFAULT NULL,
  `custom_field_2` varchar(191) DEFAULT NULL,
  `custom_field_3` varchar(191) DEFAULT NULL,
  `custom_field_4` varchar(191) DEFAULT NULL,
  `import_batch` int(11) DEFAULT NULL,
  `import_time` datetime DEFAULT NULL,
  `types_of_service_id` int(11) DEFAULT NULL,
  `packing_charge` decimal(22,4) DEFAULT NULL,
  `packing_charge_type` enum('fixed','percent') DEFAULT NULL,
  `service_custom_field_1` text DEFAULT NULL,
  `service_custom_field_2` text DEFAULT NULL,
  `service_custom_field_3` text DEFAULT NULL,
  `service_custom_field_4` text DEFAULT NULL,
  `service_custom_field_5` text DEFAULT NULL,
  `service_custom_field_6` text DEFAULT NULL,
  `is_created_from_api` tinyint(1) NOT NULL DEFAULT 0,
  `rp_earned` int(11) NOT NULL DEFAULT 0 COMMENT 'rp is the short form of reward points',
  `order_addresses` text DEFAULT NULL,
  `is_recurring` tinyint(1) NOT NULL DEFAULT 0,
  `recur_interval` double(22,4) DEFAULT NULL,
  `recur_interval_type` enum('days','months','years') DEFAULT NULL,
  `recur_repetitions` int(11) DEFAULT NULL,
  `recur_stopped_on` datetime DEFAULT NULL,
  `recur_parent_id` int(11) DEFAULT NULL,
  `invoice_token` varchar(191) DEFAULT NULL,
  `pay_term_number` int(11) DEFAULT NULL,
  `pay_term_type` enum('days','months') DEFAULT NULL,
  `selling_price_group_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `transactions`
--

INSERT INTO `transactions` (`id`, `business_id`, `location_id`, `is_kitchen_order`, `res_table_id`, `res_waiter_id`, `res_order_status`, `type`, `sub_type`, `status`, `sub_status`, `is_quotation`, `payment_status`, `adjustment_type`, `contact_id`, `customer_group_id`, `invoice_no`, `ref_no`, `source`, `subscription_no`, `subscription_repeat_on`, `transaction_date`, `total_before_tax`, `tax_id`, `tax_amount`, `discount_type`, `discount_amount`, `rp_redeemed`, `rp_redeemed_amount`, `shipping_details`, `shipping_address`, `delivery_date`, `shipping_status`, `delivered_to`, `delivery_person`, `shipping_charges`, `shipping_custom_field_1`, `shipping_custom_field_2`, `shipping_custom_field_3`, `shipping_custom_field_4`, `shipping_custom_field_5`, `additional_notes`, `staff_note`, `is_export`, `export_custom_fields_info`, `round_off_amount`, `additional_expense_key_1`, `additional_expense_value_1`, `additional_expense_key_2`, `additional_expense_value_2`, `additional_expense_key_3`, `additional_expense_value_3`, `additional_expense_key_4`, `additional_expense_value_4`, `final_total`, `expense_category_id`, `expense_sub_category_id`, `expense_for`, `commission_agent`, `document`, `is_direct_sale`, `is_suspend`, `exchange_rate`, `total_amount_recovered`, `transfer_parent_id`, `return_parent_id`, `opening_stock_product_id`, `created_by`, `purchase_requisition_ids`, `prefer_payment_method`, `prefer_payment_account`, `sales_order_ids`, `purchase_order_ids`, `custom_field_1`, `custom_field_2`, `custom_field_3`, `custom_field_4`, `import_batch`, `import_time`, `types_of_service_id`, `packing_charge`, `packing_charge_type`, `service_custom_field_1`, `service_custom_field_2`, `service_custom_field_3`, `service_custom_field_4`, `service_custom_field_5`, `service_custom_field_6`, `is_created_from_api`, `rp_earned`, `order_addresses`, `is_recurring`, `recur_interval`, `recur_interval_type`, `recur_repetitions`, `recur_stopped_on`, `recur_parent_id`, `invoice_token`, `pay_term_number`, `pay_term_type`, `selling_price_group_id`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 0, NULL, NULL, NULL, 'opening_stock', NULL, 'received', NULL, 0, 'paid', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-28 09:39:00', 150.0000, NULL, 0.0000, NULL, 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 375000.0000, NULL, NULL, NULL, NULL, NULL, 0, 0, 1.000, NULL, NULL, NULL, 1, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-28 07:39:27', '2024-05-28 07:39:27'),
(2, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'draft', 'proforma', 0, NULL, NULL, 2, NULL, '2024/0001', '', NULL, NULL, NULL, '2024-05-28 09:40:00', 0.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 0.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '44208e814e6cee69d83b19b3dd6480f9', 1, 'days', NULL, '2024-05-28 07:46:56', '2024-05-28 07:46:56'),
(3, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 2, NULL, '0001', '', NULL, NULL, NULL, '2024-05-28 10:05:00', 12500.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 12500.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, NULL, 0, NULL, NULL, 'a46d0f4391f30bc8c5bf8d02896e76b6', NULL, NULL, NULL, '2024-05-28 08:28:43', '2024-05-29 12:28:45'),
(4, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'draft', 'proforma', 0, NULL, NULL, 1, NULL, '2024/0002', '', NULL, NULL, NULL, '2024-05-29 13:35:00', 6250.0000, NULL, 0.0000, 'percentage', 10.0000, 0, 0.0000, 'Je veux être livré chez moi.', 'Glo-Djigbé', NULL, 'ordered', NULL, NULL, 5000.0000, NULL, NULL, NULL, NULL, NULL, 'Un bon client.', NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 10625.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, 'd6b4d95ff8e66b84e13a8dcd43d89029', 1, 'days', NULL, '2024-05-29 11:38:23', '2024-05-29 11:38:23'),
(5, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'draft', 'proforma', 0, NULL, NULL, 1, NULL, '2024/0003', '', NULL, NULL, NULL, '2024-05-29 13:35:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '0f1cee7dcf8fae80fde1930b059b75f4', 1, 'days', NULL, '2024-05-29 11:40:08', '2024-05-29 11:40:08'),
(6, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'draft', 'proforma', 0, NULL, NULL, 1, NULL, '2024/0004', '', NULL, NULL, NULL, '2024-05-29 14:28:00', 6250.0000, NULL, 0.0000, 'percentage', 5.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 5937.5000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, 'fd4993135bc893f40d39159cbd017e60', 2, 'days', NULL, '2024-05-29 12:29:42', '2024-05-29 12:29:43'),
(7, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'draft', 'proforma', 0, 'due', NULL, 1, NULL, '2024/0005', '', NULL, NULL, NULL, '2024-05-29 14:28:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, NULL, 0, NULL, NULL, 'bff256d999068b2082ad503aa345cdf8', 122, 'days', NULL, '2024-05-29 12:31:21', '2024-05-29 13:12:56'),
(8, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, '0002', '', NULL, NULL, NULL, '2024-05-29 14:33:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '6934b9610dd0142369eb0696ad6488db', 15, 'days', NULL, '2024-05-29 12:33:54', '2024-05-29 12:36:23'),
(10, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'draft', 'proforma', 0, NULL, NULL, 1, NULL, '2024/0007', '', NULL, NULL, NULL, '2024-05-29 15:01:00', 6250.0000, NULL, 0.0000, 'percentage', 12.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 5500.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, 'c1321aaefee3c0315092ce283ccfd926', 1, 'days', NULL, '2024-05-29 13:02:08', '2024-05-29 13:02:08'),
(11, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, '2024/0008', '', NULL, NULL, NULL, '2024-05-29 15:02:00', 6250.0000, NULL, 0.0000, 'percentage', 12.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 5500.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, NULL, 0, NULL, NULL, '80f4fcf26399c003922a29e07ea9ae2e', 1, 'days', NULL, '2024-05-29 13:03:55', '2024-05-29 13:11:46'),
(12, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, '0004', '', NULL, NULL, NULL, '2024-05-30 10:56:00', 25000.0000, NULL, 0.0000, 'percentage', 15.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 21250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, NULL, 0, NULL, NULL, 'c5505dc13a96e934f40e3830a3404ca3', 1, 'days', NULL, '2024-05-30 08:57:24', '2024-05-30 11:04:59'),
(13, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'draft', 'proforma', 0, NULL, NULL, 2, NULL, '2024/0009', '', NULL, NULL, NULL, '2024-05-30 10:58:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '42f197e79c6ced5287a7bcb7363d796c', 1, 'days', NULL, '2024-05-30 08:58:56', '2024-05-30 08:58:56'),
(14, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, 'fact2024-1235', '', NULL, NULL, NULL, '2024-05-30 13:28:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '22a41244247d758536cad000ed507bef', 1, 'days', NULL, '2024-05-30 11:31:16', '2024-05-30 11:31:16'),
(15, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, 'fact2024-3654', '', NULL, NULL, NULL, '2024-05-30 13:41:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, 'f53457fb98773891fcacfc4d6060c057', NULL, NULL, NULL, '2024-05-30 11:44:12', '2024-05-30 11:44:13'),
(16, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, '0005', '', NULL, NULL, NULL, '2024-06-12 09:34:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, 'd2c561676bc64969ec819f5b53ed0a35', 1, 'months', NULL, '2024-06-12 07:34:49', '2024-06-12 07:34:49'),
(17, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 2, NULL, '0006', '', NULL, NULL, NULL, '2024-06-13 09:27:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '831ec5ad5982ebecd9b982a997670e6a', 1, 'days', NULL, '2024-06-13 07:28:22', '2024-06-13 07:28:23'),
(18, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, '0007', '', NULL, NULL, NULL, '2024-06-13 09:29:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, NULL, 1, 'months', NULL, '2024-06-13 07:30:36', '2024-06-13 07:30:36'),
(19, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, '0008', '', NULL, NULL, NULL, '2024-06-20 07:32:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '6c02e731d28829393758d1a4c3107386', 1, 'months', NULL, '2024-06-20 05:32:59', '2024-06-20 05:32:59'),
(20, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 1, NULL, '0009', '', NULL, NULL, NULL, '2024-06-20 08:19:00', 12500.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 12500.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, 'b2463b0783ed6cb60d087fa6a7d6847b', 1, 'days', NULL, '2024-06-20 06:21:33', '2024-06-20 06:21:33'),
(21, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 3, NULL, '0010', '', NULL, NULL, NULL, '2024-06-20 08:55:00', 6250.0000, NULL, 0.0000, 'percentage', 0.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 6250.0000, NULL, NULL, NULL, NULL, NULL, 1, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '2c776d907cce19e562723fda7858b5a0', NULL, NULL, NULL, '2024-06-20 07:03:29', '2024-06-20 07:03:29'),
(22, 2, 2, 0, NULL, NULL, NULL, 'sell', NULL, 'final', NULL, 0, 'paid', NULL, 3, NULL, '0011', '', NULL, NULL, NULL, '2024-06-20 09:05:18', 12500.0000, NULL, 0.0000, 'percentage', 5.0000, 0, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, NULL, 0.0000, 11875.0000, NULL, NULL, NULL, NULL, NULL, 0, 0, 1.000, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, 0, 1.0000, 'days', 0, NULL, NULL, '1e89e75e0f83ac28791410968e488935', NULL, NULL, 0, '2024-06-20 07:05:18', '2024-06-20 07:05:55');

-- --------------------------------------------------------

--
-- Structure de la table `transaction_payments`
--

CREATE TABLE `transaction_payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `transaction_id` int(11) UNSIGNED DEFAULT NULL,
  `business_id` int(11) DEFAULT NULL,
  `is_return` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Used during sales to return the change',
  `amount` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `method` varchar(191) DEFAULT NULL,
  `payment_type` varchar(191) DEFAULT NULL,
  `transaction_no` varchar(191) DEFAULT NULL,
  `card_transaction_number` varchar(191) DEFAULT NULL,
  `card_number` varchar(191) DEFAULT NULL,
  `card_type` varchar(191) DEFAULT NULL,
  `card_holder_name` varchar(191) DEFAULT NULL,
  `card_month` varchar(191) DEFAULT NULL,
  `card_year` varchar(191) DEFAULT NULL,
  `card_security` varchar(5) DEFAULT NULL,
  `cheque_number` varchar(191) DEFAULT NULL,
  `bank_account_number` varchar(191) DEFAULT NULL,
  `paid_on` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `paid_through_link` tinyint(1) NOT NULL DEFAULT 0,
  `gateway` varchar(191) DEFAULT NULL,
  `is_advance` tinyint(1) NOT NULL DEFAULT 0,
  `payment_for` int(11) DEFAULT NULL COMMENT 'stores the contact id',
  `parent_id` int(11) DEFAULT NULL,
  `note` varchar(191) DEFAULT NULL,
  `document` varchar(191) DEFAULT NULL,
  `payment_ref_no` varchar(191) DEFAULT NULL,
  `account_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `transaction_payments`
--

INSERT INTO `transaction_payments` (`id`, `transaction_id`, `business_id`, `is_return`, `amount`, `method`, `payment_type`, `transaction_no`, `card_transaction_number`, `card_number`, `card_type`, `card_holder_name`, `card_month`, `card_year`, `card_security`, `cheque_number`, `bank_account_number`, `paid_on`, `created_by`, `paid_through_link`, `gateway`, `is_advance`, `payment_for`, `parent_id`, `note`, `document`, `payment_ref_no`, `account_id`, `created_at`, `updated_at`) VALUES
(1, 3, 2, 0, 12500.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-28 10:05:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0001', NULL, '2024-05-28 08:28:43', '2024-05-29 12:28:45'),
(2, 8, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-29 14:33:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0002', NULL, '2024-05-29 12:33:54', '2024-05-29 12:33:54'),
(3, 11, 2, 0, 5500.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-29 15:10:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0003', NULL, '2024-05-29 13:11:46', '2024-05-29 13:11:46'),
(4, 12, 2, 0, 21250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-30 10:56:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0004', NULL, '2024-05-30 08:57:24', '2024-05-30 11:04:59'),
(5, 14, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-30 13:28:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0005', NULL, '2024-05-30 11:31:16', '2024-05-30 11:31:16'),
(6, 15, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-30 13:41:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0006', NULL, '2024-05-30 11:44:12', '2024-05-30 11:44:12'),
(7, 16, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-12 09:34:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0007', NULL, '2024-06-12 07:34:49', '2024-06-12 07:34:49'),
(8, 17, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-13 09:27:00', 4, 0, NULL, 0, 2, NULL, NULL, NULL, 'SP2024/0008', NULL, '2024-06-13 07:28:22', '2024-06-13 07:28:22'),
(9, 18, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-13 09:29:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0009', NULL, '2024-06-13 07:30:36', '2024-06-13 07:30:36'),
(10, 19, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-20 07:32:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0010', NULL, '2024-06-20 05:32:59', '2024-06-20 05:32:59'),
(11, 20, 2, 0, 12500.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-20 08:19:00', 4, 0, NULL, 0, 1, NULL, NULL, NULL, 'SP2024/0011', NULL, '2024-06-20 06:21:33', '2024-06-20 06:21:33'),
(12, 21, 2, 0, 6250.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-20 08:55:00', 4, 0, NULL, 0, 3, NULL, NULL, NULL, 'SP2024/0012', NULL, '2024-06-20 07:03:29', '2024-06-20 07:03:29'),
(13, 22, 2, 0, 11875.0000, 'cash', NULL, NULL, NULL, NULL, 'credit', NULL, NULL, NULL, NULL, NULL, NULL, '2024-06-20 09:05:18', 4, 0, NULL, 0, 3, NULL, NULL, NULL, 'SP2024/0013', NULL, '2024-06-20 07:05:18', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `transaction_sell_lines`
--

CREATE TABLE `transaction_sell_lines` (
  `id` int(10) UNSIGNED NOT NULL,
  `transaction_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL,
  `quantity` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `secondary_unit_quantity` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `quantity_returned` decimal(20,4) NOT NULL DEFAULT 0.0000,
  `unit_price_before_discount` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `unit_price` decimal(22,4) DEFAULT NULL COMMENT 'Sell price excluding tax',
  `line_discount_type` enum('fixed','percentage') DEFAULT NULL,
  `line_discount_amount` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `unit_price_inc_tax` decimal(22,4) DEFAULT NULL COMMENT 'Sell price including tax',
  `item_tax` decimal(22,4) NOT NULL COMMENT 'Tax for one quantity',
  `tax_id` int(10) UNSIGNED DEFAULT NULL,
  `discount_id` int(11) DEFAULT NULL,
  `lot_no_line_id` int(11) DEFAULT NULL,
  `sell_line_note` text DEFAULT NULL,
  `so_line_id` int(11) DEFAULT NULL,
  `so_quantity_invoiced` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `res_service_staff_id` int(11) DEFAULT NULL,
  `res_line_order_status` varchar(191) DEFAULT NULL,
  `parent_sell_line_id` int(11) DEFAULT NULL,
  `children_type` varchar(191) NOT NULL DEFAULT '' COMMENT 'Type of children for the parent, like modifier or combo',
  `sub_unit_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `transaction_sell_lines`
--

INSERT INTO `transaction_sell_lines` (`id`, `transaction_id`, `product_id`, `variation_id`, `quantity`, `secondary_unit_quantity`, `quantity_returned`, `unit_price_before_discount`, `unit_price`, `line_discount_type`, `line_discount_amount`, `unit_price_inc_tax`, `item_tax`, `tax_id`, `discount_id`, `lot_no_line_id`, `sell_line_note`, `so_line_id`, `so_quantity_invoiced`, `res_service_staff_id`, `res_line_order_status`, `parent_sell_line_id`, `children_type`, `sub_unit_id`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 1, 1.0000, 0.0000, 0.0000, 0.0000, 0.0000, 'fixed', 0.0000, 0.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-28 07:46:56', '2024-05-28 07:46:56'),
(2, 3, 1, 1, 2.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-28 08:28:43', '2024-05-29 12:28:45'),
(3, 4, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-29 11:38:23', '2024-05-29 11:38:23'),
(4, 5, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-29 11:40:08', '2024-05-29 11:40:08'),
(5, 6, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-29 12:29:43', '2024-05-29 12:29:43'),
(6, 7, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-29 12:31:21', '2024-05-29 13:12:56'),
(7, 8, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-29 12:33:54', '2024-05-29 12:33:54'),
(9, 10, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-29 13:02:08', '2024-05-29 13:02:08'),
(10, 11, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-29 13:03:55', '2024-05-29 13:11:46'),
(11, 12, 1, 1, 4.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-30 08:57:24', '2024-05-30 11:04:59'),
(12, 13, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-30 08:58:56', '2024-05-30 08:58:56'),
(13, 14, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-30 11:31:16', '2024-05-30 11:31:16'),
(14, 15, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-05-30 11:44:12', '2024-05-30 11:44:12'),
(15, 16, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-06-12 07:34:49', '2024-06-12 07:34:49'),
(16, 17, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-06-13 07:28:22', '2024-06-13 07:28:22'),
(17, 18, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-06-13 07:30:36', '2024-06-13 07:30:36'),
(18, 19, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-06-20 05:32:59', '2024-06-20 05:32:59'),
(19, 20, 1, 1, 2.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-06-20 06:21:33', '2024-06-20 06:21:33'),
(20, 21, 1, 1, 1.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-06-20 07:03:29', '2024-06-20 07:03:29'),
(21, 22, 1, 1, 2.0000, 0.0000, 0.0000, 6250.0000, 6250.0000, 'fixed', 0.0000, 6250.0000, 0.0000, NULL, NULL, NULL, '', NULL, 0.0000, NULL, NULL, NULL, '', NULL, '2024-06-20 07:05:18', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `transaction_sell_lines_purchase_lines`
--

CREATE TABLE `transaction_sell_lines_purchase_lines` (
  `id` int(10) UNSIGNED NOT NULL,
  `sell_line_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'id from transaction_sell_lines',
  `stock_adjustment_line_id` int(10) UNSIGNED DEFAULT NULL COMMENT 'id from stock_adjustment_lines',
  `purchase_line_id` int(10) UNSIGNED NOT NULL COMMENT 'id from purchase_lines',
  `quantity` decimal(22,4) NOT NULL,
  `qty_returned` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `transaction_sell_lines_purchase_lines`
--

INSERT INTO `transaction_sell_lines_purchase_lines` (`id`, `sell_line_id`, `stock_adjustment_line_id`, `purchase_line_id`, `quantity`, `qty_returned`, `created_at`, `updated_at`) VALUES
(1, 2, NULL, 1, 2.0000, 0.0000, '2024-05-28 08:28:43', '2024-05-28 08:28:43'),
(2, 7, NULL, 1, 1.0000, 0.0000, '2024-05-29 12:33:54', '2024-05-29 12:33:54'),
(3, 10, NULL, 1, 1.0000, 0.0000, '2024-05-29 13:11:46', '2024-05-29 13:11:46'),
(4, 11, NULL, 1, 4.0000, 0.0000, '2024-05-30 08:57:25', '2024-05-30 08:57:25'),
(5, 13, NULL, 1, 1.0000, 0.0000, '2024-05-30 11:31:16', '2024-05-30 11:31:16'),
(6, 14, NULL, 1, 1.0000, 0.0000, '2024-05-30 11:44:12', '2024-05-30 11:44:12'),
(7, 15, NULL, 1, 1.0000, 0.0000, '2024-06-12 07:34:49', '2024-06-12 07:34:49'),
(8, 16, NULL, 1, 1.0000, 0.0000, '2024-06-13 07:28:23', '2024-06-13 07:28:23'),
(9, 17, NULL, 1, 1.0000, 0.0000, '2024-06-13 07:30:36', '2024-06-13 07:30:36'),
(10, 18, NULL, 1, 1.0000, 0.0000, '2024-06-20 05:32:59', '2024-06-20 05:32:59'),
(11, 19, NULL, 1, 2.0000, 0.0000, '2024-06-20 06:21:33', '2024-06-20 06:21:33'),
(12, 20, NULL, 1, 1.0000, 0.0000, '2024-06-20 07:03:29', '2024-06-20 07:03:29'),
(13, 21, NULL, 1, 2.0000, 0.0000, '2024-06-20 07:05:18', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `types_of_services`
--

CREATE TABLE `types_of_services` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `business_id` int(11) NOT NULL,
  `location_price_group` text DEFAULT NULL,
  `packing_charge` decimal(22,4) DEFAULT NULL,
  `packing_charge_type` enum('fixed','percent') DEFAULT NULL,
  `enable_custom_fields` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `units`
--

CREATE TABLE `units` (
  `id` int(10) UNSIGNED NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `actual_name` varchar(191) NOT NULL,
  `short_name` varchar(191) NOT NULL,
  `allow_decimal` tinyint(1) NOT NULL,
  `base_unit_id` int(11) DEFAULT NULL,
  `base_unit_multiplier` decimal(20,4) DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `units`
--

INSERT INTO `units` (`id`, `business_id`, `actual_name`, `short_name`, `allow_decimal`, `base_unit_id`, `base_unit_multiplier`, `created_by`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 2, 'Pieces', 'Pc(s)', 0, NULL, NULL, 4, NULL, '2024-05-28 12:49:03', '2024-05-28 12:49:03'),
(2, 2, 'Unité', 'u', 1, NULL, NULL, 4, NULL, '2024-07-17 08:38:45', '2024-07-17 08:39:03');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_type` varchar(191) NOT NULL DEFAULT 'user',
  `surname` char(10) DEFAULT NULL,
  `first_name` varchar(191) NOT NULL,
  `last_name` varchar(191) DEFAULT NULL,
  `username` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `password` varchar(191) DEFAULT NULL,
  `language` char(7) NOT NULL DEFAULT 'en',
  `contact_no` char(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `business_id` int(10) UNSIGNED DEFAULT NULL,
  `available_at` datetime DEFAULT NULL COMMENT 'Service staff avilable at. Calculated from product preparation_time_in_minutes',
  `paused_at` datetime DEFAULT NULL COMMENT 'Service staff available time paused at, Will be nulled on resume.',
  `max_sales_discount_percent` decimal(5,2) DEFAULT NULL,
  `allow_login` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('active','inactive','terminated') NOT NULL DEFAULT 'active',
  `is_enable_service_staff_pin` tinyint(1) NOT NULL DEFAULT 0,
  `service_staff_pin` text DEFAULT NULL,
  `crm_contact_id` int(10) UNSIGNED DEFAULT NULL,
  `is_cmmsn_agnt` tinyint(1) NOT NULL DEFAULT 0,
  `cmmsn_percent` decimal(4,2) NOT NULL DEFAULT 0.00,
  `selected_contacts` tinyint(1) NOT NULL DEFAULT 0,
  `dob` date DEFAULT NULL,
  `gender` varchar(191) DEFAULT NULL,
  `marital_status` enum('married','unmarried','divorced') DEFAULT NULL,
  `blood_group` char(10) DEFAULT NULL,
  `contact_number` char(20) DEFAULT NULL,
  `alt_number` varchar(191) DEFAULT NULL,
  `family_number` varchar(191) DEFAULT NULL,
  `fb_link` varchar(191) DEFAULT NULL,
  `twitter_link` varchar(191) DEFAULT NULL,
  `social_media_1` varchar(191) DEFAULT NULL,
  `social_media_2` varchar(191) DEFAULT NULL,
  `permanent_address` text DEFAULT NULL,
  `current_address` text DEFAULT NULL,
  `guardian_name` varchar(191) DEFAULT NULL,
  `custom_field_1` varchar(191) DEFAULT NULL,
  `custom_field_2` varchar(191) DEFAULT NULL,
  `custom_field_3` varchar(191) DEFAULT NULL,
  `custom_field_4` varchar(191) DEFAULT NULL,
  `bank_details` longtext DEFAULT NULL,
  `id_proof_name` varchar(191) DEFAULT NULL,
  `id_proof_number` varchar(191) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `user_type`, `surname`, `first_name`, `last_name`, `username`, `email`, `password`, `language`, `contact_no`, `address`, `remember_token`, `business_id`, `available_at`, `paused_at`, `max_sales_discount_percent`, `allow_login`, `status`, `is_enable_service_staff_pin`, `service_staff_pin`, `crm_contact_id`, `is_cmmsn_agnt`, `cmmsn_percent`, `selected_contacts`, `dob`, `gender`, `marital_status`, `blood_group`, `contact_number`, `alt_number`, `family_number`, `fb_link`, `twitter_link`, `social_media_1`, `social_media_2`, `permanent_address`, `current_address`, `guardian_name`, `custom_field_1`, `custom_field_2`, `custom_field_3`, `custom_field_4`, `bank_details`, `id_proof_name`, `id_proof_number`, `deleted_at`, `created_at`, `updated_at`) VALUES
(4, 'user', 'M', 'Hermann', 'AVAHOUIN', 'homestead', 'rabelaiskpechekou@gmail.com', '$2y$10$/5GwoeoQnuAFyfcuawYLHO74p9w/cemnkxWFHDogU60y4AHi7t7J2', 'fr', NULL, NULL, 'RJoS06SUwkEww338qSDaXYWvrl8dsBodiaoboUidLYwzasHxMGOCpDiFrI6q', 2, NULL, NULL, NULL, 1, 'active', 0, NULL, NULL, 0, 0.00, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-05-28 12:49:03', '2024-05-28 12:49:03');

-- --------------------------------------------------------

--
-- Structure de la table `user_contact_access`
--

CREATE TABLE `user_contact_access` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `contact_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `user_contact_access`
--

INSERT INTO `user_contact_access` (`id`, `user_id`, `contact_id`) VALUES
(1, 4, 2);

-- --------------------------------------------------------

--
-- Structure de la table `variations`
--

CREATE TABLE `variations` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `sub_sku` varchar(191) DEFAULT NULL,
  `product_variation_id` int(10) UNSIGNED NOT NULL,
  `variation_value_id` int(11) DEFAULT NULL,
  `default_purchase_price` decimal(22,4) DEFAULT NULL,
  `dpp_inc_tax` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `profit_percent` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `default_sell_price` decimal(22,4) DEFAULT NULL,
  `sell_price_inc_tax` decimal(22,4) DEFAULT NULL COMMENT 'Sell price including tax',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `combo_variations` text DEFAULT NULL COMMENT 'Contains the combo variation details'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `variations`
--

INSERT INTO `variations` (`id`, `name`, `product_id`, `sub_sku`, `product_variation_id`, `variation_value_id`, `default_purchase_price`, `dpp_inc_tax`, `profit_percent`, `default_sell_price`, `sell_price_inc_tax`, `created_at`, `updated_at`, `deleted_at`, `combo_variations`) VALUES
(1, 'DUMMY', 1, '0001', 1, NULL, 5000.0000, 5000.0000, 25.0000, 6250.0000, 6250.0000, '2024-05-28 07:38:43', '2024-05-28 07:55:36', NULL, '[]'),
(7, 'DUMMY', 7, '0007', 7, NULL, 6356.0000, 7500.0000, 25.0000, 9500.0000, 9500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(8, 'DUMMY', 8, '0008', 8, NULL, 4096.0000, 4833.0000, 25.0000, 6500.0000, 6500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(9, 'DUMMY', 9, '0009', 9, NULL, 4943.0000, 5833.0000, 25.0000, 7200.0000, 7200.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(10, 'DUMMY', 10, '0010', 10, NULL, 169.0000, 200.0000, 25.0000, 300.0000, 300.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(11, 'DUMMY', 11, '0011', 11, NULL, 1075.0000, 1269.0000, 25.0000, 1490.0000, 1490.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(12, 'DUMMY', 12, '0012', 12, NULL, 4237.0000, 5000.0000, 25.0000, 7000.0000, 7000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(13, 'DUMMY', 13, '0013', 13, NULL, 7333.0000, 8653.0000, 25.0000, 9900.0000, 9900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(14, 'DUMMY', 14, '0014', 14, NULL, 186.0000, 219.0000, 25.0000, 325.0000, 325.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(15, 'DUMMY', 15, '0015', 15, NULL, 200.0000, 236.0000, 25.0000, 300.0000, 300.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(16, 'DUMMY', 16, '0016', 16, NULL, 2375.0000, 2803.0000, 25.0000, 3500.0000, 3500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(17, 'DUMMY', 17, '0017', 17, NULL, 124.0000, 146.0000, 25.0000, 200.0000, 200.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(18, 'DUMMY', 18, '0018', 18, NULL, 1000.0000, 1180.0000, 25.0000, 1450.0000, 1450.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(19, 'DUMMY', 19, '0019', 19, NULL, 1000.0000, 1180.0000, 25.0000, 1450.0000, 1450.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(20, 'DUMMY', 20, '0020', 20, NULL, 354.0000, 418.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(21, 'DUMMY', 21, '0021', 21, NULL, 5200.0000, 6136.0000, 25.0000, 6200.0000, 6200.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(22, 'DUMMY', 22, '0022', 22, NULL, 217.0000, 256.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(23, 'DUMMY', 23, '0023', 23, NULL, 530.0000, 625.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(24, 'DUMMY', 24, '0024', 24, NULL, 671.0000, 792.0000, 25.0000, 1000.0000, 1000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(25, 'DUMMY', 25, '0025', 25, NULL, 847.0000, 1000.0000, 25.0000, 1250.0000, 1250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(26, 'DUMMY', 26, '0026', 26, NULL, 847.0000, 1000.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(27, 'DUMMY', 27, '0027', 27, NULL, 636.0000, 750.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(28, 'DUMMY', 28, '0028', 28, NULL, 847.0000, 1000.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(29, 'DUMMY', 29, '0029', 29, NULL, 388.0000, 458.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(30, 'DUMMY', 30, '0030', 30, NULL, 10500.0000, 12390.0000, 25.0000, 12500.0000, 12500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(31, 'DUMMY', 31, '0031', 31, NULL, 406.0000, 479.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(32, 'DUMMY', 32, '0032', 32, NULL, 406.0000, 479.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(33, 'DUMMY', 33, '0033', 33, NULL, 424.0000, 500.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(34, 'DUMMY', 34, '0034', 34, NULL, 424.0000, 500.0000, 25.0000, 800.0000, 800.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(35, 'DUMMY', 35, '0035', 35, NULL, 742.0000, 875.0000, 25.0000, 1100.0000, 1100.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(36, 'DUMMY', 36, '0036', 36, NULL, 442.0000, 521.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(37, 'DUMMY', 37, '0037', 37, NULL, 0.0000, 0.0000, 25.0000, 15960.0000, 15960.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(38, 'DUMMY', 38, '0038', 38, NULL, 311.0000, 367.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(39, 'DUMMY', 39, '0039', 39, NULL, 0.0000, 0.0000, 25.0000, 14250.0000, 14250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(40, 'DUMMY', 40, '0040', 40, NULL, 399.0000, 471.0000, 25.0000, 600.0000, 600.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(41, 'DUMMY', 41, '0041', 41, NULL, 375.0000, 443.0000, 25.0000, 550.0000, 550.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(42, 'DUMMY', 42, '0042', 42, NULL, 240.0000, 283.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(43, 'DUMMY', 43, '0043', 43, NULL, 865.0000, 1021.0000, 25.0000, 1100.0000, 1100.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(44, 'DUMMY', 44, '0044', 44, NULL, 300.0000, 354.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(45, 'DUMMY', 45, '0045', 45, NULL, 0.0000, 0.0000, 25.0000, 11400.0000, 11400.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(46, 'DUMMY', 46, '0046', 46, NULL, 250.0000, 295.0000, 25.0000, 400.0000, 400.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(47, 'DUMMY', 47, '0047', 47, NULL, 493.0000, 582.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(48, 'DUMMY', 48, '0048', 48, NULL, 1748.0000, 2063.0000, 25.0000, 2500.0000, 2500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(49, 'DUMMY', 49, '0049', 49, NULL, 406.0000, 479.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(50, 'DUMMY', 50, '0050', 50, NULL, 395.0000, 467.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(51, 'DUMMY', 51, '0051', 51, NULL, 0.0000, 0.0000, 25.0000, 14500.0000, 14500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(52, 'DUMMY', 52, '0052', 52, NULL, 1405.0000, 1658.0000, 25.0000, 2100.0000, 2100.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(53, 'DUMMY', 53, '0053', 53, NULL, 311.0000, 367.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(54, 'DUMMY', 54, '0054', 54, NULL, 424.0000, 500.0000, 25.0000, 700.0000, 700.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(55, 'DUMMY', 55, '0055', 55, NULL, 318.0000, 375.0000, 25.0000, 525.0000, 525.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(56, 'DUMMY', 56, '0056', 56, NULL, 333.0000, 393.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(57, 'DUMMY', 57, '0057', 57, NULL, 183.0000, 216.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(58, 'DUMMY', 58, '0058', 58, NULL, 519.0000, 613.0000, 25.0000, 850.0000, 850.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(59, 'DUMMY', 59, '0059', 59, NULL, 625.0000, 738.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(60, 'DUMMY', 60, '0060', 60, NULL, 230.0000, 271.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(61, 'DUMMY', 61, '0061', 61, NULL, 583.0000, 688.0000, 25.0000, 850.0000, 850.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(62, 'DUMMY', 62, '0062', 62, NULL, 565.0000, 667.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(63, 'DUMMY', 63, '0063', 63, NULL, 565.0000, 667.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(64, 'DUMMY', 64, '0064', 64, NULL, 565.0000, 667.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(65, 'DUMMY', 65, '0065', 65, NULL, 247.0000, 292.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(66, 'DUMMY', 66, '0066', 66, NULL, 636.0000, 750.0000, 25.0000, 1000.0000, 1000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(67, 'DUMMY', 67, '0067', 67, NULL, 636.0000, 750.0000, 25.0000, 1000.0000, 1000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(68, 'DUMMY', 68, '0068', 68, NULL, 2263.0000, 2670.0000, 25.0000, 3250.0000, 3250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(69, 'DUMMY', 69, '0069', 69, NULL, 4661.0000, 5500.0000, 25.0000, 6500.0000, 6500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(70, 'DUMMY', 70, '0070', 70, NULL, 371.0000, 438.0000, 25.0000, 600.0000, 600.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(71, 'DUMMY', 71, '0071', 71, NULL, 300.0000, 354.0000, 25.0000, 550.0000, 550.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(72, 'DUMMY', 72, '0072', 72, NULL, 777.0000, 917.0000, 25.0000, 1300.0000, 1300.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(73, 'DUMMY', 73, '0073', 73, NULL, 636.0000, 750.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(74, 'DUMMY', 74, '0074', 74, NULL, 0.0000, 0.0000, 25.0000, 22575.0000, 22575.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(75, 'DUMMY', 75, '0075', 75, NULL, 354.0000, 418.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(76, 'DUMMY', 76, '0076', 76, NULL, 292.0000, 344.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(77, 'DUMMY', 77, '0077', 77, NULL, 196.0000, 231.0000, 25.0000, 450.0000, 450.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(78, 'DUMMY', 78, '0078', 78, NULL, 250.0000, 295.0000, 25.0000, 450.0000, 450.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(79, 'DUMMY', 79, '0079', 79, NULL, 292.0000, 344.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(80, 'DUMMY', 80, '0080', 80, NULL, 494.0000, 583.0000, 25.0000, 750.0000, 750.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(81, 'DUMMY', 81, '0081', 81, NULL, 117.0000, 138.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(82, 'DUMMY', 82, '0082', 82, NULL, 117.0000, 138.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(83, 'DUMMY', 83, '0083', 83, NULL, 117.0000, 138.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(84, 'DUMMY', 84, '0084', 84, NULL, 117.0000, 138.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(85, 'DUMMY', 85, '0085', 85, NULL, 117.0000, 138.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(86, 'DUMMY', 86, '0086', 86, NULL, 117.0000, 138.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(87, 'DUMMY', 87, '0087', 87, NULL, 1000.0000, 1180.0000, 25.0000, 1450.0000, 1450.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(88, 'DUMMY', 88, '0088', 88, NULL, 636.0000, 750.0000, 25.0000, 1100.0000, 1100.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(89, 'DUMMY', 89, '0089', 89, NULL, 148.0000, 175.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(90, 'DUMMY', 90, '0090', 90, NULL, 1201.0000, 1417.0000, 25.0000, 1900.0000, 1900.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(91, 'DUMMY', 91, '0091', 91, NULL, 167.0000, 197.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(92, 'DUMMY', 92, '0092', 92, NULL, 167.0000, 197.0000, 25.0000, 250.0000, 250.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(93, 'DUMMY', 93, '0093', 93, NULL, 1017.0000, 1200.0000, 25.0000, 1650.0000, 1650.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(94, 'DUMMY', 94, '0094', 94, NULL, 3814.0000, 4500.0000, 25.0000, 5000.0000, 5000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(95, 'DUMMY', 95, '0095', 95, NULL, 19068.0000, 22500.0000, 25.0000, 2700.0000, 2700.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(96, 'DUMMY', 96, '0096', 96, NULL, 6780.0000, 8000.0000, 25.0000, 12000.0000, 12000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(97, 'DUMMY', 97, '0097', 97, NULL, 208.0000, 246.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(98, 'DUMMY', 98, '0098', 98, NULL, 208.0000, 246.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(99, 'DUMMY', 99, '0099', 99, NULL, 208.0000, 246.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(100, 'DUMMY', 100, '0100', 100, NULL, 25424.0000, 30000.0000, 25.0000, 47500.0000, 47500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(101, 'DUMMY', 101, '0101', 101, NULL, 2.0000, 2.0000, 25.0000, 2500.0000, 2500.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(102, 'DUMMY', 102, '0102', 102, NULL, 2000.0000, 2360.0000, 25.0000, 3000.0000, 3000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(103, 'DUMMY', 103, '0103', 103, NULL, 30000.0000, 35400.0000, 25.0000, 69000.0000, 69000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(104, 'DUMMY', 104, '0104', 104, NULL, 9604.0000, 11333.0000, 25.0000, 18000.0000, 18000.0000, '2024-07-18 08:51:06', '2024-07-18 08:51:06', NULL, '[]'),
(105, 'DUMMY', 105, '0105', 105, NULL, 24011.0000, 28333.0000, 25.0000, 39900.0000, 39900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(106, 'DUMMY', 106, '0106', 106, NULL, 29661.0000, 35000.0000, 25.0000, 49900.0000, 49900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(107, 'DUMMY', 107, '0107', 107, NULL, 33192.0000, 39167.0000, 25.0000, 58800.0000, 58800.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(108, 'DUMMY', 108, '0108', 108, NULL, 31780.0000, 37500.0000, 25.0000, 49900.0000, 49900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(109, 'DUMMY', 109, '0109', 109, NULL, 720.0000, 850.0000, 25.0000, 1250.0000, 1250.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(110, 'DUMMY', 110, '0110', 110, NULL, 417.0000, 492.0000, 25.0000, 650.0000, 650.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(111, 'DUMMY', 111, '0111', 111, NULL, 208.0000, 246.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(112, 'DUMMY', 112, '0112', 112, NULL, 240.0000, 283.0000, 25.0000, 400.0000, 400.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(113, 'DUMMY', 113, '0113', 113, NULL, 265.0000, 313.0000, 25.0000, 400.0000, 400.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(114, 'DUMMY', 114, '0114', 114, NULL, 6356.0000, 7500.0000, 25.0000, 9500.0000, 9500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(115, 'DUMMY', 115, '0115', 115, NULL, 4500.0000, 5310.0000, 25.0000, 7200.0000, 7200.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(116, 'DUMMY', 116, '0116', 116, NULL, 5254.0000, 6200.0000, 25.0000, 7200.0000, 7200.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(117, 'DUMMY', 117, '0117', 117, NULL, 212.0000, 250.0000, 25.0000, 350.0000, 350.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(118, 'DUMMY', 118, '0118', 118, NULL, 481.0000, 567.0000, 25.0000, 850.0000, 850.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(119, 'DUMMY', 119, '0119', 119, NULL, 396.0000, 467.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(120, 'DUMMY', 120, '0120', 120, NULL, 31500.0000, 37170.0000, 25.0000, 47800.0000, 47800.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(121, 'DUMMY', 121, '0121', 121, NULL, 7037.0000, 8304.0000, 25.0000, 12500.0000, 12500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(122, 'DUMMY', 122, '0122', 122, NULL, 14333.0000, 16913.0000, 25.0000, 23900.0000, 23900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(123, 'DUMMY', 123, '0123', 123, NULL, 28814.0000, 34000.0000, 25.0000, 50000.0000, 50000.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(124, 'DUMMY', 124, '0124', 124, NULL, 14407.0000, 17000.0000, 25.0000, 20000.0000, 20000.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(125, 'DUMMY', 125, '0125', 125, NULL, 19831.0000, 23400.0000, 25.0000, 39900.0000, 39900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(126, 'DUMMY', 126, '0126', 126, NULL, 15678.0000, 18500.0000, 25.0000, 28000.0000, 28000.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(127, 'DUMMY', 127, '0127', 127, NULL, 424.0000, 500.0000, 25.0000, 1000.0000, 1000.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(128, 'DUMMY', 128, '0128', 128, NULL, 15254.0000, 18000.0000, 25.0000, 25900.0000, 25900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(129, 'DUMMY', 129, '0129', 129, NULL, 9322.0000, 11000.0000, 25.0000, 16000.0000, 16000.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(130, 'DUMMY', 130, '0130', 130, NULL, 15678.0000, 18500.0000, 25.0000, 28000.0000, 28000.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(131, 'DUMMY', 131, '0131', 131, NULL, 9322.0000, 11000.0000, 25.0000, 14500.0000, 14500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(132, 'DUMMY', 132, '0132', 132, NULL, 9322.0000, 11000.0000, 25.0000, 14500.0000, 14500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(133, 'DUMMY', 133, '0133', 133, NULL, 610.0000, 720.0000, 25.0000, 900.0000, 900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(134, 'DUMMY', 134, '0134', 134, NULL, 2119.0000, 2500.0000, 25.0000, 3400.0000, 3400.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(135, 'DUMMY', 135, '0135', 135, NULL, 1797.0000, 2121.0000, 25.0000, 2450.0000, 2450.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(136, 'DUMMY', 136, '0136', 136, NULL, 2825.0000, 3334.0000, 25.0000, 4500.0000, 4500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(137, 'DUMMY', 137, '0137', 137, NULL, 4661.0000, 5500.0000, 25.0000, 6900.0000, 6900.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(138, 'DUMMY', 138, '0138', 138, NULL, 376.0000, 444.0000, 25.0000, 700.0000, 700.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(139, 'DUMMY', 139, '0139', 139, NULL, 234.0000, 276.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(140, 'DUMMY', 140, '0140', 140, NULL, 197.0000, 233.0000, 25.0000, 400.0000, 400.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(141, 'DUMMY', 141, '0141', 141, NULL, 89.0000, 105.0000, 25.0000, 200.0000, 200.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(142, 'DUMMY', 142, '0142', 142, NULL, 275.0000, 325.0000, 25.0000, 500.0000, 500.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(143, 'DUMMY', 143, '0143', 143, NULL, 110.0000, 130.0000, 25.0000, 200.0000, 200.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]'),
(144, 'DUMMY', 144, '0144', 144, NULL, 183.0000, 216.0000, 25.0000, 300.0000, 300.0000, '2024-07-18 08:51:07', '2024-07-18 08:51:07', NULL, '[]');

-- --------------------------------------------------------

--
-- Structure de la table `variation_group_prices`
--

CREATE TABLE `variation_group_prices` (
  `id` int(10) UNSIGNED NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL,
  `price_group_id` int(10) UNSIGNED NOT NULL,
  `price_inc_tax` decimal(22,4) NOT NULL,
  `price_type` varchar(191) NOT NULL DEFAULT 'fixed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `variation_location_details`
--

CREATE TABLE `variation_location_details` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `product_variation_id` int(10) UNSIGNED NOT NULL COMMENT 'id from product_variations table',
  `variation_id` int(10) UNSIGNED NOT NULL,
  `location_id` int(10) UNSIGNED NOT NULL,
  `qty_available` decimal(22,4) NOT NULL DEFAULT 0.0000,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `variation_location_details`
--

INSERT INTO `variation_location_details` (`id`, `product_id`, `product_variation_id`, `variation_id`, `location_id`, `qty_available`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 2, 2481.0000, '2024-05-28 07:39:27', '2024-06-20 07:05:18');

-- --------------------------------------------------------

--
-- Structure de la table `variation_templates`
--

CREATE TABLE `variation_templates` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `business_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `variation_value_templates`
--

CREATE TABLE `variation_value_templates` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `variation_template_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `warranties`
--

CREATE TABLE `warranties` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `business_id` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `duration` int(11) NOT NULL,
  `duration_type` enum('days','months','years') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `accounts_business_id_index` (`business_id`),
  ADD KEY `accounts_account_type_id_index` (`account_type_id`),
  ADD KEY `accounts_created_by_index` (`created_by`);

--
-- Index pour la table `account_transactions`
--
ALTER TABLE `account_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `account_transactions_account_id_index` (`account_id`),
  ADD KEY `account_transactions_transaction_id_index` (`transaction_id`),
  ADD KEY `account_transactions_transaction_payment_id_index` (`transaction_payment_id`),
  ADD KEY `account_transactions_transfer_transaction_id_index` (`transfer_transaction_id`),
  ADD KEY `account_transactions_created_by_index` (`created_by`),
  ADD KEY `account_transactions_type_index` (`type`),
  ADD KEY `account_transactions_sub_type_index` (`sub_type`),
  ADD KEY `account_transactions_operation_date_index` (`operation_date`);

--
-- Index pour la table `account_types`
--
ALTER TABLE `account_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `account_types_parent_account_type_id_index` (`parent_account_type_id`),
  ADD KEY `account_types_business_id_index` (`business_id`);

--
-- Index pour la table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_log_log_name_index` (`log_name`);

--
-- Index pour la table `barcodes`
--
ALTER TABLE `barcodes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barcodes_business_id_foreign` (`business_id`);

--
-- Index pour la table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookings_contact_id_foreign` (`contact_id`),
  ADD KEY `bookings_business_id_foreign` (`business_id`),
  ADD KEY `bookings_created_by_foreign` (`created_by`),
  ADD KEY `bookings_table_id_index` (`table_id`),
  ADD KEY `bookings_waiter_id_index` (`waiter_id`),
  ADD KEY `bookings_location_id_index` (`location_id`),
  ADD KEY `bookings_booking_status_index` (`booking_status`),
  ADD KEY `bookings_correspondent_id_index` (`correspondent_id`);

--
-- Index pour la table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD KEY `brands_business_id_foreign` (`business_id`),
  ADD KEY `brands_created_by_foreign` (`created_by`);

--
-- Index pour la table `business`
--
ALTER TABLE `business`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `business_num_ifu_unique` (`num_ifu`),
  ADD UNIQUE KEY `business_emecef_token_unique` (`emecef_token`) USING HASH,
  ADD KEY `business_owner_id_foreign` (`owner_id`),
  ADD KEY `business_currency_id_foreign` (`currency_id`),
  ADD KEY `business_default_sales_tax_foreign` (`default_sales_tax`);

--
-- Index pour la table `business_locations`
--
ALTER TABLE `business_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `business_locations_business_id_index` (`business_id`),
  ADD KEY `business_locations_invoice_scheme_id_foreign` (`invoice_scheme_id`),
  ADD KEY `business_locations_invoice_layout_id_foreign` (`invoice_layout_id`),
  ADD KEY `business_locations_sale_invoice_layout_id_index` (`sale_invoice_layout_id`),
  ADD KEY `business_locations_selling_price_group_id_index` (`selling_price_group_id`),
  ADD KEY `business_locations_receipt_printer_type_index` (`receipt_printer_type`),
  ADD KEY `business_locations_printer_id_index` (`printer_id`);

--
-- Index pour la table `cash_denominations`
--
ALTER TABLE `cash_denominations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cash_denominations_model_type_model_id_index` (`model_type`,`model_id`);

--
-- Index pour la table `cash_registers`
--
ALTER TABLE `cash_registers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cash_registers_business_id_foreign` (`business_id`),
  ADD KEY `cash_registers_user_id_foreign` (`user_id`),
  ADD KEY `cash_registers_location_id_index` (`location_id`);

--
-- Index pour la table `cash_register_transactions`
--
ALTER TABLE `cash_register_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cash_register_transactions_cash_register_id_foreign` (`cash_register_id`),
  ADD KEY `cash_register_transactions_transaction_id_index` (`transaction_id`),
  ADD KEY `cash_register_transactions_type_index` (`type`),
  ADD KEY `cash_register_transactions_transaction_type_index` (`transaction_type`);

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_business_id_foreign` (`business_id`),
  ADD KEY `categories_created_by_foreign` (`created_by`),
  ADD KEY `categories_parent_id_index` (`parent_id`);

--
-- Index pour la table `categorizables`
--
ALTER TABLE `categorizables`
  ADD KEY `categorizables_categorizable_type_categorizable_id_index` (`categorizable_type`,`categorizable_id`);

--
-- Index pour la table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contacts_business_id_foreign` (`business_id`),
  ADD KEY `contacts_created_by_foreign` (`created_by`),
  ADD KEY `contacts_type_index` (`type`),
  ADD KEY `contacts_contact_status_index` (`contact_status`);

--
-- Index pour la table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `customer_groups`
--
ALTER TABLE `customer_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_groups_business_id_foreign` (`business_id`),
  ADD KEY `customer_groups_created_by_index` (`created_by`),
  ADD KEY `customer_groups_price_calculation_type_index` (`price_calculation_type`),
  ADD KEY `customer_groups_selling_price_group_id_index` (`selling_price_group_id`);

--
-- Index pour la table `dashboard_configurations`
--
ALTER TABLE `dashboard_configurations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dashboard_configurations_business_id_foreign` (`business_id`);

--
-- Index pour la table `discounts`
--
ALTER TABLE `discounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `discounts_business_id_index` (`business_id`),
  ADD KEY `discounts_brand_id_index` (`brand_id`),
  ADD KEY `discounts_category_id_index` (`category_id`),
  ADD KEY `discounts_location_id_index` (`location_id`),
  ADD KEY `discounts_priority_index` (`priority`),
  ADD KEY `discounts_spg_index` (`spg`);

--
-- Index pour la table `discount_variations`
--
ALTER TABLE `discount_variations`
  ADD KEY `discount_variations_discount_id_index` (`discount_id`),
  ADD KEY `discount_variations_variation_id_index` (`variation_id`);

--
-- Index pour la table `document_and_notes`
--
ALTER TABLE `document_and_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_and_notes_business_id_index` (`business_id`),
  ADD KEY `document_and_notes_notable_id_index` (`notable_id`),
  ADD KEY `document_and_notes_created_by_index` (`created_by`);

--
-- Index pour la table `emecef_invoices`
--
ALTER TABLE `emecef_invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `emecef_invoices_invoice_uuid_unique` (`invoice_uuid`),
  ADD UNIQUE KEY `emecef_invoices_code_mecef_unique` (`code_mecef`),
  ADD KEY `emecef_invoices_transaction_id_foreign` (`transaction_id`);

--
-- Index pour la table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_categories_business_id_foreign` (`business_id`);

--
-- Index pour la table `group_sub_taxes`
--
ALTER TABLE `group_sub_taxes`
  ADD KEY `group_sub_taxes_group_tax_id_foreign` (`group_tax_id`),
  ADD KEY `group_sub_taxes_tax_id_foreign` (`tax_id`);

--
-- Index pour la table `invoice_layouts`
--
ALTER TABLE `invoice_layouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_layouts_business_id_foreign` (`business_id`);

--
-- Index pour la table `invoice_schemes`
--
ALTER TABLE `invoice_schemes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_schemes_business_id_foreign` (`business_id`),
  ADD KEY `invoice_schemes_scheme_type_index` (`scheme_type`),
  ADD KEY `invoice_schemes_number_type_index` (`number_type`);

--
-- Index pour la table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_business_id_index` (`business_id`),
  ADD KEY `media_uploaded_by_index` (`uploaded_by`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_type_model_id_index` (`model_type`,`model_id`);

--
-- Index pour la table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_type_model_id_index` (`model_type`,`model_id`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Index pour la table `notification_templates`
--
ALTER TABLE `notification_templates`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Index pour la table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Index pour la table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_personal_access_clients_client_id_index` (`client_id`);

--
-- Index pour la table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Index pour la table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Index pour la table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `printers`
--
ALTER TABLE `printers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `printers_business_id_foreign` (`business_id`);

--
-- Index pour la table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_sub_category_id_foreign` (`sub_category_id`),
  ADD KEY `products_tax_foreign` (`tax`),
  ADD KEY `products_name_index` (`name`),
  ADD KEY `products_business_id_index` (`business_id`),
  ADD KEY `products_unit_id_index` (`unit_id`),
  ADD KEY `products_created_by_index` (`created_by`),
  ADD KEY `products_warranty_id_index` (`warranty_id`),
  ADD KEY `products_type_index` (`type`),
  ADD KEY `products_tax_type_index` (`tax_type`),
  ADD KEY `products_barcode_type_index` (`barcode_type`),
  ADD KEY `products_secondary_unit_id_index` (`secondary_unit_id`);

--
-- Index pour la table `product_locations`
--
ALTER TABLE `product_locations`
  ADD KEY `product_locations_product_id_index` (`product_id`),
  ADD KEY `product_locations_location_id_index` (`location_id`);

--
-- Index pour la table `product_racks`
--
ALTER TABLE `product_racks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_racks_business_id_index` (`business_id`),
  ADD KEY `product_racks_location_id_index` (`location_id`),
  ADD KEY `product_racks_product_id_index` (`product_id`);

--
-- Index pour la table `product_variations`
--
ALTER TABLE `product_variations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_variations_name_index` (`name`),
  ADD KEY `product_variations_product_id_index` (`product_id`);

--
-- Index pour la table `purchase_lines`
--
ALTER TABLE `purchase_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_lines_transaction_id_foreign` (`transaction_id`),
  ADD KEY `purchase_lines_product_id_foreign` (`product_id`),
  ADD KEY `purchase_lines_variation_id_foreign` (`variation_id`),
  ADD KEY `purchase_lines_tax_id_foreign` (`tax_id`),
  ADD KEY `purchase_lines_sub_unit_id_index` (`sub_unit_id`),
  ADD KEY `purchase_lines_lot_number_index` (`lot_number`);

--
-- Index pour la table `reference_counts`
--
ALTER TABLE `reference_counts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reference_counts_business_id_index` (`business_id`);

--
-- Index pour la table `res_product_modifier_sets`
--
ALTER TABLE `res_product_modifier_sets`
  ADD KEY `res_product_modifier_sets_modifier_set_id_foreign` (`modifier_set_id`);

--
-- Index pour la table `res_tables`
--
ALTER TABLE `res_tables`
  ADD PRIMARY KEY (`id`),
  ADD KEY `res_tables_business_id_foreign` (`business_id`);

--
-- Index pour la table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `roles_business_id_foreign` (`business_id`);

--
-- Index pour la table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Index pour la table `selling_price_groups`
--
ALTER TABLE `selling_price_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `selling_price_groups_business_id_foreign` (`business_id`);

--
-- Index pour la table `sessions`
--
ALTER TABLE `sessions`
  ADD UNIQUE KEY `sessions_id_unique` (`id`);

--
-- Index pour la table `stock_adjustment_lines`
--
ALTER TABLE `stock_adjustment_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_adjustment_lines_product_id_foreign` (`product_id`),
  ADD KEY `stock_adjustment_lines_variation_id_foreign` (`variation_id`),
  ADD KEY `stock_adjustment_lines_transaction_id_index` (`transaction_id`),
  ADD KEY `stock_adjustment_lines_lot_no_line_id_index` (`lot_no_line_id`);

--
-- Index pour la table `system`
--
ALTER TABLE `system`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `tax_rates`
--
ALTER TABLE `tax_rates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tax_rates_business_id_foreign` (`business_id`),
  ADD KEY `tax_rates_created_by_foreign` (`created_by`);

--
-- Index pour la table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_tax_id_foreign` (`tax_id`),
  ADD KEY `transactions_business_id_index` (`business_id`),
  ADD KEY `transactions_type_index` (`type`),
  ADD KEY `transactions_contact_id_index` (`contact_id`),
  ADD KEY `transactions_transaction_date_index` (`transaction_date`),
  ADD KEY `transactions_created_by_index` (`created_by`),
  ADD KEY `transactions_location_id_index` (`location_id`),
  ADD KEY `transactions_expense_for_foreign` (`expense_for`),
  ADD KEY `transactions_expense_category_id_index` (`expense_category_id`),
  ADD KEY `transactions_sub_type_index` (`sub_type`),
  ADD KEY `transactions_return_parent_id_index` (`return_parent_id`),
  ADD KEY `type` (`type`),
  ADD KEY `transactions_status_index` (`status`),
  ADD KEY `transactions_sub_status_index` (`sub_status`),
  ADD KEY `transactions_res_table_id_index` (`res_table_id`),
  ADD KEY `transactions_res_waiter_id_index` (`res_waiter_id`),
  ADD KEY `transactions_res_order_status_index` (`res_order_status`),
  ADD KEY `transactions_payment_status_index` (`payment_status`),
  ADD KEY `transactions_discount_type_index` (`discount_type`),
  ADD KEY `transactions_commission_agent_index` (`commission_agent`),
  ADD KEY `transactions_transfer_parent_id_index` (`transfer_parent_id`),
  ADD KEY `transactions_types_of_service_id_index` (`types_of_service_id`),
  ADD KEY `transactions_packing_charge_type_index` (`packing_charge_type`),
  ADD KEY `transactions_recur_parent_id_index` (`recur_parent_id`),
  ADD KEY `transactions_selling_price_group_id_index` (`selling_price_group_id`),
  ADD KEY `transactions_delivery_date_index` (`delivery_date`),
  ADD KEY `transactions_delivery_person_index` (`delivery_person`);

--
-- Index pour la table `transaction_payments`
--
ALTER TABLE `transaction_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_payments_transaction_id_foreign` (`transaction_id`),
  ADD KEY `transaction_payments_created_by_index` (`created_by`),
  ADD KEY `transaction_payments_parent_id_index` (`parent_id`),
  ADD KEY `transaction_payments_payment_type_index` (`payment_type`);

--
-- Index pour la table `transaction_sell_lines`
--
ALTER TABLE `transaction_sell_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_sell_lines_transaction_id_foreign` (`transaction_id`),
  ADD KEY `transaction_sell_lines_product_id_foreign` (`product_id`),
  ADD KEY `transaction_sell_lines_variation_id_foreign` (`variation_id`),
  ADD KEY `transaction_sell_lines_tax_id_foreign` (`tax_id`),
  ADD KEY `transaction_sell_lines_children_type_index` (`children_type`),
  ADD KEY `transaction_sell_lines_parent_sell_line_id_index` (`parent_sell_line_id`),
  ADD KEY `transaction_sell_lines_line_discount_type_index` (`line_discount_type`),
  ADD KEY `transaction_sell_lines_discount_id_index` (`discount_id`),
  ADD KEY `transaction_sell_lines_lot_no_line_id_index` (`lot_no_line_id`),
  ADD KEY `transaction_sell_lines_sub_unit_id_index` (`sub_unit_id`);

--
-- Index pour la table `transaction_sell_lines_purchase_lines`
--
ALTER TABLE `transaction_sell_lines_purchase_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sell_line_id` (`sell_line_id`),
  ADD KEY `stock_adjustment_line_id` (`stock_adjustment_line_id`),
  ADD KEY `purchase_line_id` (`purchase_line_id`);

--
-- Index pour la table `types_of_services`
--
ALTER TABLE `types_of_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `types_of_services_business_id_index` (`business_id`);

--
-- Index pour la table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `units_business_id_foreign` (`business_id`),
  ADD KEY `units_created_by_foreign` (`created_by`),
  ADD KEY `units_base_unit_id_index` (`base_unit_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_business_id_foreign` (`business_id`),
  ADD KEY `users_user_type_index` (`user_type`),
  ADD KEY `users_crm_contact_id_foreign` (`crm_contact_id`);

--
-- Index pour la table `user_contact_access`
--
ALTER TABLE `user_contact_access`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_contact_access_user_id_index` (`user_id`),
  ADD KEY `user_contact_access_contact_id_index` (`contact_id`);

--
-- Index pour la table `variations`
--
ALTER TABLE `variations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variations_product_id_foreign` (`product_id`),
  ADD KEY `variations_product_variation_id_foreign` (`product_variation_id`),
  ADD KEY `variations_name_index` (`name`),
  ADD KEY `variations_sub_sku_index` (`sub_sku`),
  ADD KEY `variations_variation_value_id_index` (`variation_value_id`);

--
-- Index pour la table `variation_group_prices`
--
ALTER TABLE `variation_group_prices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variation_group_prices_variation_id_foreign` (`variation_id`),
  ADD KEY `variation_group_prices_price_group_id_foreign` (`price_group_id`);

--
-- Index pour la table `variation_location_details`
--
ALTER TABLE `variation_location_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variation_location_details_location_id_foreign` (`location_id`),
  ADD KEY `variation_location_details_product_id_index` (`product_id`),
  ADD KEY `variation_location_details_product_variation_id_index` (`product_variation_id`),
  ADD KEY `variation_location_details_variation_id_index` (`variation_id`);

--
-- Index pour la table `variation_templates`
--
ALTER TABLE `variation_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variation_templates_business_id_foreign` (`business_id`);

--
-- Index pour la table `variation_value_templates`
--
ALTER TABLE `variation_value_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variation_value_templates_name_index` (`name`),
  ADD KEY `variation_value_templates_variation_template_id_index` (`variation_template_id`);

--
-- Index pour la table `warranties`
--
ALTER TABLE `warranties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `warranties_business_id_index` (`business_id`),
  ADD KEY `warranties_duration_type_index` (`duration_type`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `account_transactions`
--
ALTER TABLE `account_transactions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `account_types`
--
ALTER TABLE `account_types`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT pour la table `barcodes`
--
ALTER TABLE `barcodes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT pour la table `business`
--
ALTER TABLE `business`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `business_locations`
--
ALTER TABLE `business_locations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `cash_denominations`
--
ALTER TABLE `cash_denominations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `cash_registers`
--
ALTER TABLE `cash_registers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `cash_register_transactions`
--
ALTER TABLE `cash_register_transactions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT pour la table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT pour la table `customer_groups`
--
ALTER TABLE `customer_groups`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `dashboard_configurations`
--
ALTER TABLE `dashboard_configurations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `discounts`
--
ALTER TABLE `discounts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `document_and_notes`
--
ALTER TABLE `document_and_notes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `emecef_invoices`
--
ALTER TABLE `emecef_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `expense_categories`
--
ALTER TABLE `expense_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `invoice_layouts`
--
ALTER TABLE `invoice_layouts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `invoice_schemes`
--
ALTER TABLE `invoice_schemes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `media`
--
ALTER TABLE `media`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=305;

--
-- AUTO_INCREMENT pour la table `notification_templates`
--
ALTER TABLE `notification_templates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT pour la table `printers`
--
ALTER TABLE `printers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT pour la table `product_racks`
--
ALTER TABLE `product_racks`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `product_variations`
--
ALTER TABLE `product_variations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT pour la table `purchase_lines`
--
ALTER TABLE `purchase_lines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `reference_counts`
--
ALTER TABLE `reference_counts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `res_tables`
--
ALTER TABLE `res_tables`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `selling_price_groups`
--
ALTER TABLE `selling_price_groups`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `stock_adjustment_lines`
--
ALTER TABLE `stock_adjustment_lines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `system`
--
ALTER TABLE `system`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `tax_rates`
--
ALTER TABLE `tax_rates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT pour la table `transaction_payments`
--
ALTER TABLE `transaction_payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `transaction_sell_lines`
--
ALTER TABLE `transaction_sell_lines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT pour la table `transaction_sell_lines_purchase_lines`
--
ALTER TABLE `transaction_sell_lines_purchase_lines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `types_of_services`
--
ALTER TABLE `types_of_services`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `units`
--
ALTER TABLE `units`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `user_contact_access`
--
ALTER TABLE `user_contact_access`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `variations`
--
ALTER TABLE `variations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT pour la table `variation_group_prices`
--
ALTER TABLE `variation_group_prices`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `variation_location_details`
--
ALTER TABLE `variation_location_details`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `variation_templates`
--
ALTER TABLE `variation_templates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `variation_value_templates`
--
ALTER TABLE `variation_value_templates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `warranties`
--
ALTER TABLE `warranties`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `barcodes`
--
ALTER TABLE `barcodes`
  ADD CONSTRAINT `barcodes_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `brands`
--
ALTER TABLE `brands`
  ADD CONSTRAINT `brands_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `brands_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `business`
--
ALTER TABLE `business`
  ADD CONSTRAINT `business_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `business_default_sales_tax_foreign` FOREIGN KEY (`default_sales_tax`) REFERENCES `tax_rates` (`id`),
  ADD CONSTRAINT `business_owner_id_foreign` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `business_locations`
--
ALTER TABLE `business_locations`
  ADD CONSTRAINT `business_locations_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `business_locations_invoice_layout_id_foreign` FOREIGN KEY (`invoice_layout_id`) REFERENCES `invoice_layouts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `business_locations_invoice_scheme_id_foreign` FOREIGN KEY (`invoice_scheme_id`) REFERENCES `invoice_schemes` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `cash_registers`
--
ALTER TABLE `cash_registers`
  ADD CONSTRAINT `cash_registers_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cash_registers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `cash_register_transactions`
--
ALTER TABLE `cash_register_transactions`
  ADD CONSTRAINT `cash_register_transactions_cash_register_id_foreign` FOREIGN KEY (`cash_register_id`) REFERENCES `cash_registers` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `contacts`
--
ALTER TABLE `contacts`
  ADD CONSTRAINT `contacts_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contacts_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `customer_groups`
--
ALTER TABLE `customer_groups`
  ADD CONSTRAINT `customer_groups_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `dashboard_configurations`
--
ALTER TABLE `dashboard_configurations`
  ADD CONSTRAINT `dashboard_configurations_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `emecef_invoices`
--
ALTER TABLE `emecef_invoices`
  ADD CONSTRAINT `emecef_invoices_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD CONSTRAINT `expense_categories_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `group_sub_taxes`
--
ALTER TABLE `group_sub_taxes`
  ADD CONSTRAINT `group_sub_taxes_group_tax_id_foreign` FOREIGN KEY (`group_tax_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `group_sub_taxes_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `invoice_layouts`
--
ALTER TABLE `invoice_layouts`
  ADD CONSTRAINT `invoice_layouts_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `invoice_schemes`
--
ALTER TABLE `invoice_schemes`
  ADD CONSTRAINT `invoice_schemes_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `printers`
--
ALTER TABLE `printers`
  ADD CONSTRAINT `printers_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_tax_foreign` FOREIGN KEY (`tax`) REFERENCES `tax_rates` (`id`),
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `product_variations`
--
ALTER TABLE `product_variations`
  ADD CONSTRAINT `product_variations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `purchase_lines`
--
ALTER TABLE `purchase_lines`
  ADD CONSTRAINT `purchase_lines_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_lines_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_lines_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_lines_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `res_product_modifier_sets`
--
ALTER TABLE `res_product_modifier_sets`
  ADD CONSTRAINT `res_product_modifier_sets_modifier_set_id_foreign` FOREIGN KEY (`modifier_set_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `res_tables`
--
ALTER TABLE `res_tables`
  ADD CONSTRAINT `res_tables_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `roles_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `selling_price_groups`
--
ALTER TABLE `selling_price_groups`
  ADD CONSTRAINT `selling_price_groups_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `stock_adjustment_lines`
--
ALTER TABLE `stock_adjustment_lines`
  ADD CONSTRAINT `stock_adjustment_lines_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_adjustment_lines_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_adjustment_lines_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `tax_rates`
--
ALTER TABLE `tax_rates`
  ADD CONSTRAINT `tax_rates_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tax_rates_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_contact_id_foreign` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_expense_category_id_foreign` FOREIGN KEY (`expense_category_id`) REFERENCES `expense_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_expense_for_foreign` FOREIGN KEY (`expense_for`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `business_locations` (`id`),
  ADD CONSTRAINT `transactions_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `transaction_payments`
--
ALTER TABLE `transaction_payments`
  ADD CONSTRAINT `transaction_payments_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `transaction_sell_lines`
--
ALTER TABLE `transaction_sell_lines`
  ADD CONSTRAINT `transaction_sell_lines_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_sell_lines_tax_id_foreign` FOREIGN KEY (`tax_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_sell_lines_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_sell_lines_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `units`
--
ALTER TABLE `units`
  ADD CONSTRAINT `units_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `units_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `users_crm_contact_id_foreign` FOREIGN KEY (`crm_contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `variations`
--
ALTER TABLE `variations`
  ADD CONSTRAINT `variations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `variations_product_variation_id_foreign` FOREIGN KEY (`product_variation_id`) REFERENCES `product_variations` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `variation_group_prices`
--
ALTER TABLE `variation_group_prices`
  ADD CONSTRAINT `variation_group_prices_price_group_id_foreign` FOREIGN KEY (`price_group_id`) REFERENCES `selling_price_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `variation_group_prices_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `variation_location_details`
--
ALTER TABLE `variation_location_details`
  ADD CONSTRAINT `variation_location_details_location_id_foreign` FOREIGN KEY (`location_id`) REFERENCES `business_locations` (`id`),
  ADD CONSTRAINT `variation_location_details_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`);

--
-- Contraintes pour la table `variation_templates`
--
ALTER TABLE `variation_templates`
  ADD CONSTRAINT `variation_templates_business_id_foreign` FOREIGN KEY (`business_id`) REFERENCES `business` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `variation_value_templates`
--
ALTER TABLE `variation_value_templates`
  ADD CONSTRAINT `variation_value_templates_variation_template_id_foreign` FOREIGN KEY (`variation_template_id`) REFERENCES `variation_templates` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
