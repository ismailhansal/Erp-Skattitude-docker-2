-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 04:36 PM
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
-- Database: `skattitude`
--

-- --------------------------------------------------------

--
-- Table structure for table `bon_livraisons`
--

CREATE TABLE `bon_livraisons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-11e85bfac182269e3886b5faf190ab22', 'i:1;', 1770330270),
('laravel-cache-11e85bfac182269e3886b5faf190ab22:timer', 'i:1770330270;', 1770330270),
('laravel-cache-a8fdc7169eb27d2a7688eee456761d07', 'i:1;', 1771507741),
('laravel-cache-a8fdc7169eb27d2a7688eee456761d07:timer', 'i:1771507741;', 1771507741),
('laravel-cache-c6be2cf7c13d9a527ee2fe401bbae3c7', 'i:3;', 1771507643),
('laravel-cache-c6be2cf7c13d9a527ee2fe401bbae3c7:timer', 'i:1771507643;', 1771507643),
('laravel-cache-ismailhansal3@gmail.co5m|127.0.0.1', 'i:1;', 1770330270),
('laravel-cache-ismailhansal3@gmail.co5m|127.0.0.1:timer', 'i:1770330270;', 1770330270);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nom_societe` varchar(255) NOT NULL,
  `adresse` varchar(255) NOT NULL,
  `ville` varchar(255) NOT NULL,
  `pays` varchar(255) NOT NULL,
  `ice` varchar(255) NOT NULL,
  `telephone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `nom_societe`, `adresse`, `ville`, `pays`, `ice`, `telephone`, `email`, `created_at`, `updated_at`) VALUES
(46, 'societe generale', '55, Bd Zerktouni Espace Zerktounii 1er Etage Appt N3', 'casablanca', 'Maroc', '001234567890123', '0663248487', 'societegenerale@gmail.com', '2026-01-31 15:51:46', '2026-02-05 17:00:32'),
(47, 'BMCE', '3, Bd Ziraoui 5er Etage Appt N4', 'casablanca', 'Maroc', '0012376541890123', '0663031148', 'bmce@gmail.com', '2026-02-03 20:12:41', '2026-02-03 20:12:56'),
(49, 'emsi', 'rue de la fontaine', 'paris', 'Maroc', '001234567890123', '0700917097', 'ismailhansal44@gmail.com', '2026-02-05 21:44:39', '2026-02-05 21:44:39'),
(50, 'qt', '2 mars', 'casablanca', 'Maroc', '123456', '0700917099', 'ismailhansal3@gmail.com', '2026-02-17 21:20:44', '2026-02-17 21:20:44');

-- --------------------------------------------------------

--
-- Table structure for table `configurations`
--

CREATE TABLE `configurations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `devis`
--

CREATE TABLE `devis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `numero_devis` varchar(255) NOT NULL,
  `sous_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_ttc` decimal(12,2) NOT NULL DEFAULT 0.00,
  `condition_reglement` varchar(255) DEFAULT NULL,
  `date_evenement` date DEFAULT NULL,
  `statut` varchar(255) NOT NULL DEFAULT 'en_attente',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `montant_tva` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `devis`
--

INSERT INTO `devis` (`id`, `client_id`, `numero_devis`, `sous_total`, `total_ttc`, `condition_reglement`, `date_evenement`, `statut`, `created_at`, `updated_at`, `montant_tva`) VALUES
(39, 47, 'DEV/2026/0012', 102314.00, 122776.80, '30 jours fin de mois', '2026-02-11', 'facturé', '2026-02-03 21:16:31', '2026-02-17 18:53:56', 20462.80),
(40, 47, 'DEV/2026/0013', 5555.00, 6666.00, '30 jours fin de mois', '2026-02-03', 'facturé', '2026-02-03 21:27:27', '2026-02-04 16:08:06', 1111.00),
(41, 46, 'DEV/2026/0014', 987.00, 1184.40, '30 jours fin de mois', '2026-01-02', 'facturé', '2026-02-04 16:30:46', '2026-02-05 17:28:54', 197.40),
(44, 46, 'DEV/2026/0015', 5477.00, 6572.40, '30 jours fin de mois', '2026-02-02', 'facturé', '2026-02-04 17:10:38', '2026-02-04 17:10:45', 1095.40),
(45, 46, 'DEV/2026/0016', 9.00, 10.80, '30 jours fin de mois', '2026-02-27', 'en_attente', '2026-02-04 17:10:55', '2026-02-04 17:10:55', 1.80),
(46, 46, 'DEV/2026/0017', 9110.00, 10932.00, '30 jours fin de mois', '2026-02-25', 'facturé', '2026-02-04 17:25:28', '2026-02-04 17:25:35', 1822.00),
(50, 46, 'DEV/2026/0021', 645.00, 774.00, '30 jours fin de mois', '2026-02-25', 'facturé', '2026-02-04 22:02:05', '2026-02-04 22:02:16', 129.00),
(51, 46, 'DEV/2026/0022', 7776.00, 9331.20, '30 jours fin de mois', '2026-02-05', 'facturé', '2026-02-05 17:13:08', '2026-02-05 17:26:30', 1555.20),
(52, 46, 'DEV/2026/0023', 1000.00, 1200.00, '30 jours fin de mois', '2026-02-02', 'en_attente', '2026-02-05 21:24:52', '2026-02-05 21:24:52', 200.00),
(54, 46, 'DEV/2026/0024', 44550.00, 53460.00, '30 jours fin de mois', '2026-02-13', 'en_attente', '2026-02-15 15:06:20', '2026-02-15 15:06:20', 8910.00),
(55, 46, 'DEV/2026/0025', 11184.00, 13420.80, '30 jours fin de mois', '2026-02-04', 'facturé', '2026-02-15 15:07:30', '2026-02-19 13:11:25', 2236.80),
(56, 46, 'DEV/2026/0026', 168.00, 201.60, '30 jours fin de mois', '2026-02-19', 'en_attente', '2026-02-17 19:58:58', '2026-02-18 23:14:42', 33.60);

-- --------------------------------------------------------

--
-- Table structure for table `devis_lignes`
--

CREATE TABLE `devis_lignes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `devis_id` bigint(20) UNSIGNED NOT NULL,
  `description` varchar(255) NOT NULL,
  `quantite` int(11) NOT NULL,
  `nombre_jours` int(11) NOT NULL,
  `prix_unitaire` decimal(10,2) NOT NULL,
  `tva` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `devis_lignes`
--

INSERT INTO `devis_lignes` (`id`, `devis_id`, `description`, `quantite`, `nombre_jours`, `prix_unitaire`, `tva`, `created_at`, `updated_at`) VALUES
(32, 40, 'defe', 1, 1, 5555.00, 20.00, '2026-02-03 21:27:27', '2026-02-03 21:27:27'),
(37, 44, 'vbfvf', 1, 1, 5477.00, 20.00, '2026-02-04 17:10:38', '2026-02-04 17:10:38'),
(38, 45, 'fghtg', 1, 1, 9.00, 20.00, '2026-02-04 17:10:55', '2026-02-04 17:10:55'),
(39, 46, 'erere', 2, 1, 4555.00, 20.00, '2026-02-04 17:25:28', '2026-02-04 17:25:28'),
(43, 50, 'kjhgf', 1, 1, 645.00, 20.00, '2026-02-04 22:02:05', '2026-02-04 22:02:05'),
(44, 51, 'zzzzzzz', 1, 1, 7776.00, 20.00, '2026-02-05 17:13:08', '2026-02-05 17:13:08'),
(45, 41, 'evenement nostalgi', 1, 1, 987.00, 20.00, '2026-02-05 17:28:54', '2026-02-05 17:28:54'),
(46, 52, 'qqq', 1, 2, 500.00, 20.00, '2026-02-05 21:24:52', '2026-02-05 21:24:52'),
(48, 54, 'aaaaaa', 11, 9, 450.00, 20.00, '2026-02-15 15:06:20', '2026-02-15 15:06:20'),
(49, 55, 'eeee', 4, 5, 450.00, 20.00, '2026-02-15 15:07:30', '2026-02-15 15:07:30'),
(50, 55, 'ddd', 4, 1, 546.00, 20.00, '2026-02-15 15:07:30', '2026-02-15 15:07:30'),
(51, 39, 'iuiu', 1, 1, 5858.00, 20.00, '2026-02-15 15:17:29', '2026-02-15 15:17:29'),
(52, 39, 'll', 1, 1, 96456.00, 20.00, '2026-02-15 15:17:29', '2026-02-15 15:17:29'),
(56, 56, 'rrrrrrrr', 4, 1, 42.00, 20.00, '2026-02-18 23:14:42', '2026-02-18 23:14:42');

-- --------------------------------------------------------

--
-- Table structure for table `entreprises`
--

CREATE TABLE `entreprises` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nom` varchar(255) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `ville` varchar(255) DEFAULT NULL,
  `telephone_1` varchar(255) DEFAULT NULL,
  `telephone_2` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `ICE` varchar(255) DEFAULT NULL,
  `RC` varchar(255) DEFAULT NULL,
  `TVA` varchar(255) DEFAULT NULL,
  `patente` varchar(255) DEFAULT NULL,
  `CNSS` varchar(255) DEFAULT NULL,
  `RIB` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `couleur_accent` varchar(7) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `entreprises`
--

INSERT INTO `entreprises` (`id`, `nom`, `logo`, `adresse`, `ville`, `telephone_1`, `telephone_2`, `email`, `ICE`, `RC`, `TVA`, `patente`, `CNSS`, `RIB`, `created_at`, `updated_at`, `couleur_accent`) VALUES
(2, 'SkAttitude', '/uploads/logo_skattitude.jpg', '55, Bd Zerktouni Espace Zerktounii 1er Etage Appt N3 Quartier des Hopitaux', 'casablanca', '0663248487', '0660564797', 'hotesse.attitude@gmail.com', '003212688900002B', '383287', '36366697', '53601318', '4658777', 'MA64 0011 0000 0000 1234 5678 9012', '2026-01-31 19:52:18', '2026-02-17 18:54:21', '#a57373');

-- --------------------------------------------------------

--
-- Table structure for table `factures`
--

CREATE TABLE `factures` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `numero_facture` varchar(255) NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `devis_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date_facture` date NOT NULL,
  `date_echeance` date NOT NULL,
  `sous_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_ttc` decimal(10,2) NOT NULL DEFAULT 0.00,
  `condition_reglement` varchar(255) NOT NULL DEFAULT '30 jours',
  `statut` varchar(255) NOT NULL DEFAULT 'impayé',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `montant_tva` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `factures`
--

INSERT INTO `factures` (`id`, `numero_facture`, `client_id`, `devis_id`, `date_facture`, `date_echeance`, `sous_total`, `total_ttc`, `condition_reglement`, `statut`, `created_at`, `updated_at`, `montant_tva`) VALUES
(19, 'FAC/2026/0003', 46, NULL, '2026-02-03', '2026-02-28', 55.00, 66.00, '30 jours fin de mois', 'impayee', '2026-02-03 12:09:07', '2026-02-03 12:09:07', 0.00),
(20, 'FAC/2026/0004', 46, NULL, '2026-02-03', '2026-02-28', 7888.00, 9465.60, '30 jours fin de mois', 'payé', '2026-02-03 12:50:11', '2026-02-17 20:25:54', 1561.00),
(21, 'FAC/2026/0005', 46, NULL, '2026-02-03', '2026-02-28', 9998.98, 11998.78, '30 jours fin de mois', 'payé', '2026-02-03 19:09:21', '2026-02-03 22:15:45', 1999.80),
(22, 'FAC/2026/0006', 46, NULL, '2026-02-03', '2026-03-05', 9000.00, 10800.00, '30 jours fin de mois', 'payé', '2026-02-03 19:39:21', '2026-02-03 19:59:24', 1800.00),
(23, 'FAC/2026/0007', 47, NULL, '2026-02-03', '2026-02-28', 6750.00, 8100.00, '30 jours fin de mois', 'payé', '2026-02-03 20:16:22', '2026-02-03 20:16:42', 1350.00),
(24, 'FAC/2026/0008', 47, NULL, '2026-02-03', '2026-02-28', 200.00, 240.00, '30 jours fin de mois', 'payé', '2026-02-03 20:16:55', '2026-02-03 20:31:55', 40.00),
(26, 'FAC/2026/0010', 47, NULL, '2026-02-03', '2026-02-28', 465.00, 558.00, '30 jours fin de mois', 'payé', '2026-02-03 20:51:00', '2026-02-03 20:51:26', 93.00),
(27, 'FAC/2026/0011', 47, NULL, '2026-02-03', '2026-02-28', 200.00, 240.00, '30 jours fin de mois', 'payé', '2026-02-03 20:51:17', '2026-02-03 20:51:31', 40.00),
(28, 'FAC/2026/0012', 47, NULL, '2026-02-03', '2026-02-28', 6750.00, 8100.00, '30 jours fin de mois', 'payé', '2026-02-03 20:51:21', '2026-02-03 20:51:35', 1350.00),
(29, 'FAC/2026/0013', 47, NULL, '2026-02-04', '2026-02-28', 894.00, 1072.80, '30 jours fin de mois', 'impayé', '2026-02-04 16:07:57', '2026-02-04 16:07:57', 178.80),
(30, 'FAC/2026/0014', 47, 40, '2026-02-04', '2026-02-28', 5555.00, 6666.00, '30 jours fin de mois', 'impayé', '2026-02-04 16:08:06', '2026-02-04 16:08:06', 1111.00),
(31, 'FAC/2026/0015', 46, 41, '2026-01-02', '2026-02-28', 987.00, 1184.40, '30 jours fin de mois', 'payé', '2026-01-02 16:33:10', '2026-01-02 16:34:04', 197.40),
(32, 'FAC/2026/0016', 46, 44, '2026-02-04', '2026-02-28', 5477.00, 6572.40, '30 jours fin de mois', 'impayé', '2026-02-04 17:10:45', '2026-02-04 17:10:45', 1095.40),
(33, 'FAC/2026/0017', 46, 46, '2026-02-04', '2026-02-28', 9110.00, 10932.00, '30 jours fin de mois', 'impayé', '2026-02-04 17:25:35', '2026-02-04 17:25:35', 1822.00),
(37, 'FAC/2026/0020', 46, NULL, '2026-01-11', '2026-02-11', 1000.50, 1200.60, '30 jours', 'payé', '2026-02-04 19:41:42', '2026-02-15 15:09:29', 200.10),
(39, 'FAC/2026/0022', 46, 50, '2026-02-04', '2026-02-28', 645.00, 774.00, '30 jours fin de mois', 'payé', '2026-02-04 22:02:16', '2026-02-04 22:02:26', 129.00),
(40, 'FAC/2026/0023', 46, 51, '2026-02-05', '2026-02-28', 7776.00, 9331.20, '30 jours fin de mois', 'payé', '2026-02-05 17:26:30', '2026-02-05 17:26:35', 1555.20),
(43, 'FAC/2026/0024', 46, 55, '2026-02-19', '2026-02-28', 11184.00, 13420.80, '30 jours fin de mois', 'impayé', '2026-02-19 13:11:25', '2026-02-19 13:11:25', 2236.80);

-- --------------------------------------------------------

--
-- Table structure for table `facture_lignes`
--

CREATE TABLE `facture_lignes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `facture_id` bigint(20) UNSIGNED NOT NULL,
  `description` varchar(255) NOT NULL,
  `quantite` int(11) NOT NULL,
  `nombre_jours` int(11) NOT NULL,
  `prix_unitaire` decimal(15,2) NOT NULL,
  `tva` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `facture_lignes`
--

INSERT INTO `facture_lignes` (`id`, `facture_id`, `description`, `quantite`, `nombre_jours`, `prix_unitaire`, `tva`, `created_at`, `updated_at`) VALUES
(5, 19, 'kjuh', 1, 1, 55.00, 20.00, '2026-02-03 12:09:07', '2026-02-03 12:09:07'),
(6, 20, 'rzterztgert', 1, 1, 7888.00, 20.00, '2026-02-03 12:50:11', '2026-02-03 12:50:11'),
(7, 21, 'rere', 1, 1, 9998.98, 20.00, '2026-02-03 19:09:21', '2026-02-03 19:09:21'),
(8, 22, 'bmce stand entrée vip', 6, 3, 500.00, 20.00, '2026-02-03 19:39:21', '2026-02-03 19:39:21'),
(11, 23, 'Darkitchen', 3, 5, 450.00, 20.00, '2026-02-03 20:16:39', '2026-02-03 20:16:39'),
(12, 24, 'chawarma', 1, 1, 200.00, 20.00, '2026-02-03 20:16:55', '2026-02-03 20:16:55'),
(14, 26, 'dede', 1, 1, 465.00, 20.00, '2026-02-03 20:51:00', '2026-02-03 20:51:00'),
(15, 27, 'chawarma', 1, 1, 200.00, 20.00, '2026-02-03 20:51:17', '2026-02-03 20:51:17'),
(16, 28, 'Darkitchen', 3, 5, 450.00, 20.00, '2026-02-03 20:51:21', '2026-02-03 20:51:21'),
(17, 29, 'jyrtjrt', 1, 1, 894.00, 20.00, '2026-02-04 16:07:57', '2026-02-04 16:07:57'),
(18, 30, 'defe', 1, 1, 5555.00, 20.00, '2026-02-04 16:08:06', '2026-02-04 16:08:06'),
(19, 31, 'evenement nostalgia', 1, 1, 987.00, 20.00, '2026-02-04 16:33:10', '2026-02-04 16:33:10'),
(20, 32, 'vbfvf', 1, 1, 5477.00, 20.00, '2026-02-04 17:10:45', '2026-02-04 17:10:45'),
(21, 33, 'erere', 2, 1, 4555.00, 20.00, '2026-02-04 17:25:35', '2026-02-04 17:25:35'),
(24, 37, 'Test ligne 1', 1, 1, 1000.50, 20.00, '2026-02-04 19:41:42', '2026-02-04 19:41:42'),
(26, 39, 'kjhgf', 1, 1, 645.00, 20.00, '2026-02-04 22:02:16', '2026-02-04 22:02:16'),
(27, 40, 'zzzzzzz', 1, 1, 7776.00, 20.00, '2026-02-05 17:26:30', '2026-02-05 17:26:30'),
(31, 43, 'eeee', 4, 5, 450.00, 20.00, '2026-02-19 13:11:25', '2026-02-19 13:11:25'),
(32, 43, 'ddd', 4, 1, 546.00, 20.00, '2026-02-19 13:11:25', '2026-02-19 13:11:25');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_11_220738_create_clients_table', 1),
(5, '2026_01_11_221026_create_factures_table', 1),
(6, '2026_01_11_222520_create_bon_livraisons_table', 1),
(7, '2026_01_11_222557_create_configurations_table', 1),
(8, '2026_01_27_204516_create_devis_table', 2),
(9, '2026_01_27_205925_create_factures_table', 3),
(10, '2026_01_28_140404_rename_numero_facture_to_numero_in_factures', 4),
(11, '2026_01_29_151026_create_devis_lignes_table', 5),
(12, '2026_01_29_151409_create_devis_lignes_table', 6),
(13, '2026_01_29_225111_create_facture_lignes_table', 7),
(14, '2026_01_31_204257_create_entreprises_table', 8),
(15, '2026_02_04_185626_add_two_factor_columns_to_users_table', 9),
(16, '2026_02_04_190240_create_personal_access_tokens_table', 10);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(2, 'App\\Models\\User', 3, 'auth_token', '5104188c328b705418588a37bac2ddb2a7e57184d62589283574dbe216ef4056', '[\"*\"]', NULL, NULL, '2026-02-04 19:08:56', '2026-02-04 19:08:56'),
(5, 'App\\Models\\User', 3, 'auth_token', '9a4c6ad0a632728674b40db45724b2629b6b6b1271e076d969f21677e3173f24', '[\"*\"]', '2026-02-04 19:42:39', NULL, '2026-02-04 19:16:44', '2026-02-04 19:42:39'),
(6, 'App\\Models\\User', 3, 'test-token', 'cf091056e5853ef68d683b7f4b1f39393780c0ec29f55fa836ad521a49407a78', '[\"*\"]', '2026-02-04 19:41:42', NULL, '2026-02-04 19:38:25', '2026-02-04 19:41:42');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0sMblfZDJAmV0NRsLVvg1x29tsx5cORa8i4jBSxQ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFZPcTF1cDFhZ3I4T2J5S21Od1hlRVpYUUZ1cDNhbW9JcmE0emU3dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234549),
('0t9zn2OoSHc32DFZLthIh3tUOHCUKSlElB9YH3bR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXpWREltcDc4VjZwM1dkZXh1Y3pUa2N1bFN2bk1VeEhoMEx1UnRlSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235160),
('2e3Gyv8wAI0gWqGipIRGcFvKSaPetOpjabpPDVZy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibW9qUUQwYUtnOWQ2dnNOOG5Yc3ZTeGpiRkdDVnVYY1VaeVlQR2wyNiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770237782),
('2rjChteTPC3L5DMRjYIvF1nrSv2eUPsysEndYule', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiM2tVRkpONElvdE1YcjMwRGIzbE05YUFRYjk3QlNTWHQzNjNnT3ROdSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233720),
('2vmnLdADTESdZVkg7Ed6lknpyg266tJcxokki0tp', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYm1oQ1I1bDQ2WFF0VlBTNWlzUmQxMXRoWXJtZGRIU3k4VERxRUg3byI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770242735),
('34bAsznxoPKaK7ckQJYci32rxR5ZlvAvgRiNYWow', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0ZlRWNyWVp6YWdFS0xqNnhLcmxnWk9zNUswbFo2QUVZSjZSWTRCSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235091),
('4EVYPpvBgz4YZTgFmOdnWoVCBNcka8VCNjCatsp9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZDk0QU11NjlMTjJ1VjJiQUoxTm01dFRBSU5jQnVqY05yTmRORmhGOCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770243109),
('4gUQC53x919S3fUsKtoWdAgUfAMQpk3YKZTZOyye', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzVTYWtidWhlN205c0h4TFNWeDlSRHR3Z2VncE82emNoeXk1a0NPaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770232696),
('5sMzqL4uAX8aXx7uCRuazKh2k7MhBIYQ0gA0umsz', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVZUMDFSbUtsZ040blo4SjR3eDhScVBScG9IeVlLVjM3akdZVklQbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233452),
('6f3WVUSD4ukW23S6vxLPGzwROTdSn4L4dJuJgcq1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYjBFeW1ackY5U3hNTmE5VkVOZ3BwMUJPOWN2TXoxWEFnOFdNTU5xTiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234550),
('6hoTSqNmiNVG9ikiu7w6iB9WZ5R5gG4GRmQckOPI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVlMzbnNxazV0UTloTGR2WjJQSFVubTM2TXAyVzJiQjZuaDdya0RpRiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770242752),
('76CFWCzLqqCbU11Zr6LZdvouvvsRktiU3CdwBfE2', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZmJuMjQwQ2V2bGxjbVFYWkFBeThsRVB4dTRYWUVvMHRlRFVMeEdvTCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233452),
('8nWT2jZVVoH0VUF37nXQpcWhgt0kQypzOWEEgYTW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQm5vYkFMQzVIQ1J0NDVyblh6M2pPaU9tcHJJYVhVd2VVSjNNalhIeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233718),
('9iNEwanKWOq1H2BnM6pk4VKelQVItB1PrJNwASbI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieTlUWTM2R21LSDczbm9WREd4V2V6Sk1lVTNoaHBnOUlEa1JqNTZidiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235155),
('ar45GzweSG95qEkwEwRQnbI5VGgCuXLjslpyu91E', NULL, '127.0.0.1', 'PostmanRuntime/7.51.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibEdSUkd4dXdZYlp0a0xmaVI0c2oxY1ZHZVVyR3RmekM2T3hmZ1VLZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770243929),
('bSRsAs40rylwK9tvdQZzmZ4c5ysw1AUfcsFhczqy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzU4blJFNWZGVEV2NUR5N3UxNElHMmNRaWg1aEUyTHN1RVg2WG9VViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770242735),
('C0JrCYUYhj9oi56Yrp4YEtkIlUErfsRSYntnFWGg', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic1FVOHhsdEtDblB3Q2xGME5SSnM1YzZtVEpYUU1CV1BPTk5xT1VmQiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234387),
('c8N5JZIahPMsr0TV1C1Hof2WN9M8X45jU6hiSuQ9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXF0VkJyNnFPT0pCNzRyNnhjQm5ZT2Q3RHBkSm5hR1dyaDFuT3gwUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770243112),
('c9MDmCOccqUQgZjlQgTs0DyvESJDcsfvUnb9cgcN', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZWdHb2R3SWtxZTd6cnFvWG5tZ1lDcEt3eTJFTlRwcFRmUk9naWdSMiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235160),
('CwSHaV60F7mo9Xkf19A7RzWMlj8Y7DtAzgx8Nv94', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoianRsQVNMOTNxNENJTVhmV0VSNFRBc1hBcDNCN0pxMWxLdWo2VmozdCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233430),
('d2vKCk0VHGuLZnfsUW0jVIJdlCjuDDRZ7leU6U2S', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSDk3UmpXc1Q3VENHbk9ZMWU5Y0VPdUZiUFJuZDRPQlZmNGJKQkFLcSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770243112),
('E7TsWwN6WEe4sbRDIyguiyOOjefVQoJaJc4RuznP', NULL, '127.0.0.1', 'PostmanRuntime/7.51.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibThpVzVmZXZYdFkxWkcyOHJvdDZ4NUo1aVpES2Z6Q0dlZG5zMEJPMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770243390),
('EHx9vmcH7DrSdqR5a5IWrtIla3ijV5whZMmVacsP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRjFxczNaSVVkZ3htRjdMaTNQQmlzZDlUTFY2Sm9NY1ROUW9rRms3QyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235144),
('eWq3Ebp4XeT3shtL3mVPJ7scfxxSn0aJxJWoEA6A', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEV2dUVsMFIzNHBSVVQ0bGlEWTBHVVJKamNjdHJ1VVpESTFKeFJsTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233430),
('F9NELxIESlR9u7uKCaJHB2Vuc8GRusUpxhNwjSCW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFdzNHBHR0prUGxPNkJnQjNENjdDSHI4aDBydDBnMFV3eEFQRWxxcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770242752),
('gHjIPFArgWRw4MEzlqnGtix916416f1IoFRVFhfN', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWlDYkV0OFFpMFN3d1dnNFh1RHRmTUgyVWJLSWZ4N3k2cGZockxJNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235144),
('h5xetQczySqP4WAOXTvi3wYra2BsX5kyASx10jYh', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiaEJxRXhZcTNVYUFsSTg1NUNPa0NYa0s0MWlFYWg1amttcDdXR1JxRCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770232696),
('hFg3PXwGvwufAeCqSVZJ57LphsWhzbC2gbuYgvsV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWZVZ0xlV1cyRUtXNzFjRGpUZnB5Q2RnWlVwNU56U2pjMGV4NXlEcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235147),
('iAaPHU19qYhR3LyLnLOA4sh0ZuTPbMgJKLXpgSjI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTDVGczNHR1RtOHVzelBPWHdKRTh4eHlUdVkwaHZrS1hhbnM0bVhNNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233381),
('iXGDLhNpzyvgTAnsHfEc2W14rDxosaeI9elsBHMM', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVGVneHJpOGo0T3ljeVROSzJ2TkVyWTdzODV1aUhQY3poR0liMHRZYiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235092),
('IZM5CD1Ey58yxKcqXkqImhyZ2zhCy5En078air36', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiaXdjRVNiRDdIYnZwbElYR1VRZUtsaU8ya2w3dVRsWmVZRzJiN3RtWiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233722),
('jeMBngKhwF9aVWGfigw0L3zQNaG8qh8XssZYSCKX', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicktiTmVEdXdVaml6QUQ5dFZJRzVLZ0dOZ3dVZ0NjVkI4eGVhZkpMMCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233461),
('KJ7Ofof5uAhZ3WVn6DGHS9ftTVQ2WLXpBgwsuU4N', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblNOazViVUJhamF1NHMyYlFqc2FjbzB5emFLVWpWT29PNkJwdDFDYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770232668),
('kN1UT6TjdjjiVqoqkj9c4CBWaqt01OgSIxLMDHef', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNzdEcHBTY2tIYm84MDFibFpKbFRFQ1p6RVY1b2xLOEVYNjFtZTZKRCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770237775),
('lI1nmQqPtfsLkFKlRLcrYegwrQsYakbT7kuJ3d7T', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYkJDaXk2dnRuVEVYWTVBN3BqenZvRVpUQmM5R1h4cDJmNUpVYnk1YiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234387),
('m9lS5GUGTgrJW6u82hwL85kZxHIFqlKvXqZ3yRaY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHI4NDZDVTJtN3djeTg4ZTluUEVaRENhTXB6ZElVT1FUc2Z5RTlOYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233458),
('NAUmFdcemc023Gid44fycB22P2o5XRuNmLMSnrVE', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHdzWmhNbEFsVUhkb1dXcVBCWVdQenBzd2FxQmlvM3M2T2R3S3ZiVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770242539),
('ncwVPEiUWdzAPgzuSRatxIwfiuDNUz6eY8DonZWb', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieTVES09PM3ZYc2RLMGhiNDBmcWd6TExoT0VqVnFSeW9EYmNTaUMyTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770237782),
('NMlZ55SgsauZWySFwhDyIit5pnE5mYEqHVY9wC7f', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ01ERWxHVXFudjdHejFqbmptSk94N1VhMVdzdFVWdW1aZUtvY09tSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770244176),
('p95UhQEPyjXrOPJiLTDqHMUNeAzrjnvsSq8BxGSa', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXI5cHBFWkM4amlPU0pSZEs2MFBoajR6cmlERDRjTHpWSFdqSlJjeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235149),
('pA5OvagbdbpmiPPynXWLvoa0gn21YEFZp3sddzjn', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibWE4WlVhRlBESDl3STdRVWZSbDNHMGl1Uk5CMGVtaFVHSmEwZVUzMSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234466),
('q1UIUSAC2ZXD4NiQ7xsCMYa97DC1Ae4o1vYDy3HB', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiR0xKQWRPYWM3ek5Pb0cwZUdJV3hvVnN1N1k4cTFxajIxVDlKeGRCOSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233459),
('qe71vXX6CSLxLq4DFJuGUVAymSIK6LTRE5WpeZuJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUQxQjQycjJhejhvRG5DeWZlRkF4TU9sMWZzU2h2MlBDUkJqbVBCZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233721),
('qFtVCgduikTyx72LVoHsAANT6txOJ1183kZZhl92', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3hyOGk2WnZtaExOQWY3UXFkQ3AwUjdXdWpyVzJTclJuVmI3U3BLcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234466),
('qz9LqJp2xHmmInO2Z7z7wt6llr2uym8ZBArpeqZ1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFV4akJNcHVJbTFDWGZBQ1J6YnZrN3RTU2ZFTmNnd0htWTRvc0VqRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233720),
('rqIwJCSaER5CLYUmIoZbamNs6CuCgMogJ3K58hoY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUlHaXZhdnJsdEFqWENmYmxLaXBxUTVqT2txNk4xcGhaTTFET3JxTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233461),
('t6hgOrKEolKC9l0Bw6EeOJxfDpZ5TNU2PWktfndq', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOUptNmdiV3NLOFlwWkc2V1ZQYjFCbVY4VXpyMUtUVG5hMG9ZTTE3NiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770242539),
('tqoP9EbPhbKfrzQtmTSgCSMTJqyijrzDCdssIeev', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiR0plZHNJYzJlQ2x5TlZiRzNEY0d1M0dOS2VTS2dJVWQ0OW9HU1RGQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235146),
('trYFgu9ivtFCPHziJWqSCqlte9UpzLPN1ddFHBYt', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWVFVUdHRkxNNElpTlR4NDVxVm1jMzFyWDJFTkE1SzNyOXlQb1hBSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770232674),
('tuAqMM4t92DmcabEIG4Ef0iyfeHfzjS8IXEW9EQy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQUZxQkQxbDg1a3M4Z25LTVNneHV5OTc4QUtSRktTNXVqbG44YkpZeiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234558),
('TYbcxWeXGX1vcHw8IHTUB1yT05FfsKhPJHfRsnp1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMFZaUFFyQXFySkhHTmZVR2xXNlp6SzBBVjFObDNwUnZ2NVY5N3RXZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233382),
('U0YYUs42lW1h8iQyAU0zPNi4cF4kV89aAeK7AbRs', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZjZ1VzJhS0g5MVNDenA0OGdQd0l4WHZRbGxSbkpkWXdVTU1GMnZHdCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770233718),
('ulWY6PPTwGwIRhADimCE92f884Mqi9cyLCgSKWbE', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmtIV1hnOHExMzZnMEJiM2JBakdqNkIwN3dBa005YWpjY3dsQWlzUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770243109),
('v8ynehqTvhGDzT1iIxBVjwsqj9EJkqfTwvzBmnaz', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoia05iSTl6blUzeHFGcHg4aFoxVFFYRktCaEVXWU50Rk5Xb2FCNzFhOCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770244176),
('vWhcqBS7fTsmTD5z68mqZ4wKppEIN6F3aoeQD8jK', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHlhNXN2YUpuQVNxVWNoTmwzTTk4U0hIRGVucUVweVdYb3VYRmU0ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770232676),
('WbJ55AhiNLPme6fJbxulVionhM9MhuJoctQvvfOU', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicXBpTG03S3V6OEdWeDZMdGRXWWZtWmtDY2gya0N1Wmo1eGQwMno3RCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235149),
('WL4w4ODHjgBJig167ilVqjmho1VLcxJwjyzXOb3u', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazByTExEc3lOdUV6WjF4V0ZTdFl1Y2ZLaUdEQ1lLazV5Mm5OaTZINiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770237775),
('Xkd2D8zriRjTmXBmP6Fq5JJ2JmQaWSFKXgHFfmmZ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1F0Y1BFNE5la1FHQjBHRXBSWFBaZGw4eDA4MlJBWGRSQnl4MHFNeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770234558),
('YJRS55XRPhfvW51ezcpxt7SYpcCikx9YKR4maz3f', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2I4RDBVTzM1Q2FlTkI5NFBCcVkwbGpNR1E5VVUzZGFhWjNtaFozdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235146),
('yMjLfjwSd3bG7pls6nV9zT7nGvDOpdcFk4zAvsVq', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUxuU1gwcUZTdnBoQ2tBb21STWg2TXg1R2dmRzlmb3lYWkExVXNPciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235154),
('zJgPCl6ethuOUPRHpkNepwgv6LgAifqtbLs9SnRA', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMGxZcUtFRHJDNVlnN21YanloYUdKV0cyZWY4U2liUTBLRlBwN2VCcCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235148),
('ZK4aE6enVrDPfsfJeFeJf7igIzdaS0eQw736Ld8K', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.7462', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiT1F5THdXampHbklwMjVzalJubzl0a05zVlExbGpvOGVqeUV5UWhtRSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770235305);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(3, 'Ismail Hansal', 'ismailhansal3@gmail.com', NULL, '$2y$12$tgnQFkH.eJzRdvSpYpFSj.1n8YC.rwD7Qc1oWRmUGyHvVHNsRvCji', NULL, NULL, NULL, NULL, '2026-02-04 18:33:35', '2026-02-04 18:33:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bon_livraisons`
--
ALTER TABLE `bon_livraisons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clients_email_unique` (`email`);

--
-- Indexes for table `configurations`
--
ALTER TABLE `configurations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `devis`
--
ALTER TABLE `devis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `devis_numero_devis_unique` (`numero_devis`),
  ADD KEY `devis_client_id_foreign` (`client_id`);

--
-- Indexes for table `devis_lignes`
--
ALTER TABLE `devis_lignes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `devis_lignes_devis_id_foreign` (`devis_id`);

--
-- Indexes for table `entreprises`
--
ALTER TABLE `entreprises`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `factures`
--
ALTER TABLE `factures`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `factures_numero_unique` (`numero_facture`),
  ADD KEY `factures_client_id_foreign` (`client_id`),
  ADD KEY `factures_devis_id_foreign` (`devis_id`);

--
-- Indexes for table `facture_lignes`
--
ALTER TABLE `facture_lignes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `facture_lignes_facture_id_foreign` (`facture_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bon_livraisons`
--
ALTER TABLE `bon_livraisons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `configurations`
--
ALTER TABLE `configurations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `devis`
--
ALTER TABLE `devis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `devis_lignes`
--
ALTER TABLE `devis_lignes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `entreprises`
--
ALTER TABLE `entreprises`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `factures`
--
ALTER TABLE `factures`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `facture_lignes`
--
ALTER TABLE `facture_lignes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `devis`
--
ALTER TABLE `devis`
  ADD CONSTRAINT `devis_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `devis_lignes`
--
ALTER TABLE `devis_lignes`
  ADD CONSTRAINT `devis_lignes_devis_id_foreign` FOREIGN KEY (`devis_id`) REFERENCES `devis` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `factures`
--
ALTER TABLE `factures`
  ADD CONSTRAINT `factures_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `factures_devis_id_foreign` FOREIGN KEY (`devis_id`) REFERENCES `devis` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `facture_lignes`
--
ALTER TABLE `facture_lignes`
  ADD CONSTRAINT `facture_lignes_facture_id_foreign` FOREIGN KEY (`facture_id`) REFERENCES `factures` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
