-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 17, 2025 at 04:31 PM
-- Server version: 11.4.9-MariaDB-cll-lve
-- PHP Version: 8.4.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ourj2192_riauport`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(9, '0001_01_01_000000_create_users_table', 1),
(10, '0001_01_01_000001_create_cache_table', 1),
(11, '0001_01_01_000002_create_jobs_table', 1),
(12, '2025_11_18_015534_create_pelanggans_table', 1),
(13, '2025_11_20_122821_add_role_to_users_table', 2),
(14, '2025_11_23_151710_create_contacts_table', 3),
(15, '2025_11_20_030917_create_travels_table', 4),
(16, '2025_11_25_022721_create_personal_access_tokens_table', 4),
(19, '2025_11_25_045351_update_travels_for_sopir_features', 5),
(20, '2025_11_26_091247_add_fields_to_travels_table', 6),
(21, '2025_11_26_100058_add_extra_fields_to_travels_table', 7),
(22, '2025_12_03_065908_add_otp_to_users_table', 7),
(23, '2025_12_09_035816_add_avatar_path_to_users_table', 8),
(24, '2025_12_09_073712_create_reviews_table', 8),
(25, '2025_12_14_052211_add_approval_columns_to_travels_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('zzsmylpnedzdcbyhpu@nesopf.com', '$2y$12$/gi4B2cAmiyqmaw4STqlJ.kdwk6RGOy/zMcri3qGXWAPMwmn70cU6', '2025-12-15 05:11:30');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggans`
--

CREATE TABLE `pelanggans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telepon` varchar(255) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pelanggans`
--

INSERT INTO `pelanggans` (`id`, `nama`, `email`, `telepon`, `alamat`, `created_at`, `updated_at`) VALUES
(3, 'arbi', 'arbi@gmail.com', '+6283727782', 'Jl. Pramuka', '2025-12-01 07:28:06', '2025-12-01 07:28:06');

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

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('ffEQPcoc0DwCnl56fTvUGJmz7I7DRVTDVWqmdIsq', NULL, '103.90.67.254', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS3dqbHBHNldxR1hRM2dGbXV1dW9kNTFLVTYyQzZXc2FvclRmdk1kUSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQvbG9naW4iO319', 1765963071),
('hpEyvdHXRCW9iONdQU7mmonPQjRxovdd4t0rdLkH', 938986, '103.90.67.254', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiN3dGMGt1ZUZ1Y040T1ViM3JNU0JVTHU3WXhPQlk4emlERmNUZU1MNSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDg6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQvc29waXIvamFkd2FsL2NyZWF0ZSI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjkzODk4Njt9', 1765963838),
('KuU0C3l6tG9Kg5VshAJzYwWl9yHhpMRN5KYM55zm', NULL, '182.23.28.56', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoibFN3QTFhdEhxRnV3VFFjVkdlRFlCaGZSTUw2UnJaRG9ZMmtOSkUxYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTQ6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQvYXV0aC9nb29nbGU/Y29udGV4dD1sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MTk6Imdvb2dsZV9hdXRoX2NvbnRleHQiO3M6NToibG9naW4iO3M6MTY6Imdvb2dsZV9hdXRoX3RpbWUiO2k6MTc2NTk1Njk4NTtzOjU6InN0YXRlIjtzOjQwOiJJTGdJRVJKMTlRMXNPellsem80dTUwMnB5YUhkbU13OUtGUDEwNlVKIjt9', 1765956985),
('LhaIL9AdMU9WyjxEvZjMUaLZC9atw3QwMix57nCg', NULL, '125.165.105.51', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGpLdU5LUnFWTFhjb0tkc1VFcmk2MGZ4OVNNQkp0Wk9RemNMNDVQbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1765960712),
('Ph9M4yx0YHfiSCDEX2LGB6lFPMFK5dS2E6aasTTH', NULL, '100.30.248.17', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRm9sY3RvRkNhUkNzNEtkSmVaSkxhckR6U0w0U2pMUWFDdE9RRjZOZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly93d3cucmlhdXBvcnQub3Vycy53ZWIuaWQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1765963320),
('tKkWTorCCT5FvRGO7g8CYdXBRwrjhWTMVm2bI0sE', NULL, '103.90.67.254', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQnZKUGlOd2w5bkM1SnpGWXlxdXNTUzZkclVJODgxTEFoSFZUajIzeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDY6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQvYWRtaW4vYXV0aC9nb29nbGUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjU6InN0YXRlIjtzOjQwOiJBZ0cxMG45U1B1RHRxNW4xYkhyWVFOYTVxRjBnUUJVcTBWbzdBVDlVIjt9', 1765954539),
('txT6ze79P6bKxSIZrW1kEizki2pclPw240fUhN5d', NULL, '125.165.105.51', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVlLamVMc2p2ZVVGWVhuWUJsN0plYTZQSkY3VTk1QkNiVWFHQVA0ViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1765956738),
('vFz1opZD27WjB9RL7m6tnpg5lCgOZGYBtPtOmfAT', NULL, '103.90.67.254', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQnNCazlWT3d2UU5IajFIcmJtVE5vWkNrY2s0d0ZKdmNMSFhUV2FOUiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765959379),
('vzKgToO2wqFEeoZZNdrCh3l5EssAEYIqhFN2kZ8p', NULL, '112.215.245.151', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzJZSDJHZXlnMjBINDdMeGRXa3dDZUE4eXhOelp4TkpTOXFVTmR6ciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTU6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQvYW5kcm9pZC1jaHJvbWUtMTkyeDE5Mi5wbmciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1765956563),
('XFu4vDNeH4SOfDRTmAOTMQILzMk74k5THnVFbSMk', NULL, '2404:c0:1060::5d0:253c', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHNPMEFPZHRkVkRwSkZqOUNiT05KdkI1emtmeE9pQUZFN1dsbVhCUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vcmlhdXBvcnQub3Vycy53ZWIuaWQvYWJvdXQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1765956906);

-- --------------------------------------------------------

--
-- Table structure for table `travels`
--

CREATE TABLE `travels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sopir_id` bigint(20) UNSIGNED NOT NULL,
  `kode_travel` varchar(255) NOT NULL,
  `rute` varchar(255) NOT NULL,
  `lokasi_asal` varchar(255) NOT NULL,
  `titik_jemput` varchar(255) DEFAULT NULL,
  `lokasi_tujuan` varchar(255) NOT NULL,
  `titik_turun` varchar(255) DEFAULT NULL,
  `tanggal_berangkat` date NOT NULL,
  `jam_berangkat` time NOT NULL,
  `estimasi_waktu` varchar(255) DEFAULT NULL,
  `kapasitas_penumpang` int(11) NOT NULL DEFAULT 0,
  `kursi_tersedia` int(11) DEFAULT NULL,
  `penumpang_terdaftar` int(11) NOT NULL DEFAULT 0,
  `harga_per_orang` decimal(10,2) NOT NULL DEFAULT 0.00,
  `whatsapp` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `status_approval` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `submitted_at` timestamp NULL DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `armada` varchar(255) DEFAULT NULL,
  `warna` varchar(255) DEFAULT NULL,
  `plat_nomor` varchar(255) DEFAULT NULL,
  `jenis_layanan` varchar(255) DEFAULT NULL,
  `foto_armada` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `travels`
--

INSERT INTO `travels` (`id`, `sopir_id`, `kode_travel`, `rute`, `lokasi_asal`, `titik_jemput`, `lokasi_tujuan`, `titik_turun`, `tanggal_berangkat`, `jam_berangkat`, `estimasi_waktu`, `kapasitas_penumpang`, `kursi_tersedia`, `penumpang_terdaftar`, `harga_per_orang`, `whatsapp`, `deskripsi`, `status`, `status_approval`, `submitted_at`, `reviewed_at`, `reviewed_by`, `rejection_reason`, `keterangan`, `armada`, `warna`, `plat_nomor`, `jenis_layanan`, `foto_armada`, `created_at`, `updated_at`) VALUES
(10, 938986, 'TRV001', 'Bengkalis – Pekanbaru', 'Bengkalis', NULL, 'Pekanbaru', NULL, '2025-01-10', '08:00:00', NULL, 4, NULL, 0, 120000.00, '6282311412523', NULL, 'aktif', 'approved', NULL, '2025-12-14 22:01:28', 939004, NULL, NULL, 'Toyota Innova', 'Hitam Metalik', 'BM 1233 DF', 'eksklusif', 'armada/8Uslbhhbuy1hSJ2YW6PC20w6ZSze8Vybt02V4eG8.jpg', NULL, '2025-12-14 22:01:28');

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
  `avatar_path` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `otp_code` varchar(10) DEFAULT NULL,
  `otp_expires_at` timestamp NULL DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `avatar_path`, `remember_token`, `created_at`, `updated_at`, `role`, `otp_code`, `otp_expires_at`, `is_verified`) VALUES
(938985, 'arbi', 'arbi@gmail.com', NULL, '$2y$12$84ifRc7EQqW84ysuV7pu/Ovl/XUI3amDinY3mt08T95BY7evYwUhK', NULL, NULL, '2025-11-20 12:39:26', '2025-11-20 12:39:26', 'user', NULL, NULL, 0),
(938986, 'Nur Lela Sabila', 'nurlela@gmail.com', NULL, '$2y$12$85TmVux/HK91I6s/8Kl0IuIBt4ZhEdPTHsQQZQtHX6oud82LivPOK', NULL, NULL, '2025-11-20 12:41:43', '2025-12-08 10:30:37', 'sopir', NULL, NULL, 0),
(939002, 'defri', 'ttcbzzonmdwprasqgg@nesopf.com', NULL, '$2y$12$iesxw9ogxfuAiaLBq8gTMe24ZX962iUEmifkbNhcfF0aaXohje7la', NULL, NULL, '2025-12-04 02:36:38', '2025-12-04 02:37:02', 'sopir', NULL, NULL, 1),
(939003, 'Admin', 'riauport.info@gmail.com', NULL, '$2y$12$qlpBcUm1fKn4J6cdv4lbwuycAgOFiWfkBKdaCTBrx71SM9sL5WSdK', NULL, 'MhY0yKD7PR66H5qYg178dXfzryW1v1xgnivBYgiyDV5bZj1bODwjdtwJs1C5', '2025-12-04 09:15:42', '2025-12-04 09:15:42', 'admin', NULL, NULL, 0),
(939004, 'Admin', 'admin@riauport.ours.id', NULL, '$2y$12$1CAPx2zjVwf5NGc9O3lTzOdvzsxEib1J.OL.k4s7CqseFu0Vh7nvO', NULL, NULL, '2025-12-04 09:29:30', '2025-12-04 09:29:30', 'admin', NULL, NULL, 0),
(939011, 'Sulis', 'nurviasulistry@gmail.com', NULL, '$2y$12$cbBqOFQfyBFmI2AIkqniGuS7jiNGJ/hGbaKuaBlp7YvS2Z5B4EDgm', NULL, NULL, '2025-12-15 02:10:44', '2025-12-15 02:12:10', 'user', NULL, NULL, 1),
(939013, 'Stave', 'pjsabwvnjwmghhehdj@enotj.com', NULL, '$2y$12$Z7PYeNRXuTWPQVcjmau/hum.As8BxPOWY/eiqsqSrx2xesyYhmzxu', NULL, NULL, '2025-12-16 19:01:47', '2025-12-16 19:01:47', 'user', '189141', '2025-12-16 19:02:47', 0),
(939014, 'ibell', 'nurlelasabila4@gmail.com', NULL, '$2y$12$8jsK7D.UYGcMWcVjUX1iUuCvhBDctPoEl66uBVYVLjLiTG72OOFQi', NULL, NULL, '2025-12-16 21:05:37', '2025-12-16 21:06:06', 'user', NULL, NULL, 1),
(939015, 'abell', 'ibell310327@gmail.com', NULL, '$2y$12$ih.czZ88fanxrtTXhdY5mOk/kDYOGnsqMrJjQHOQx./qW1wIK18.m', NULL, NULL, '2025-12-16 21:08:25', '2025-12-16 21:08:25', 'user', '643585', '2025-12-16 21:09:25', 0),
(939016, 'abell', 'uvcerlcxzzvuilgiwr@nesopf.com', NULL, '$2y$12$biKEmHQr4AxYwKQCqmPIz.KiU1PI8OGN9tbtI9HyxBiv0aDEK/Bsa', NULL, NULL, '2025-12-16 21:10:02', '2025-12-16 21:10:35', 'user', NULL, NULL, 1),
(939017, 'bell', 'jhfnxclmoncmjkamke@nespj.com', NULL, '$2y$12$3WmxDUU.p9YV8cCW.vf7cuRvBgGLyv321a13hMtvv.ySqWUzPIsYu', NULL, NULL, '2025-12-16 21:21:11', '2025-12-16 21:21:55', 'user', NULL, NULL, 1);

--
-- Indexes for dumped tables
--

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
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `pelanggans`
--
ALTER TABLE `pelanggans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `travels`
--
ALTER TABLE `travels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `travels_kode_travel_unique` (`kode_travel`),
  ADD KEY `travels_sopir_id_foreign` (`sopir_id`),
  ADD KEY `travels_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `travels_status_approval_index` (`status_approval`),
  ADD KEY `travels_lokasi_asal_lokasi_tujuan_status_approval_index` (`lokasi_asal`,`lokasi_tujuan`,`status_approval`);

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
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `pelanggans`
--
ALTER TABLE `pelanggans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `travels`
--
ALTER TABLE `travels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=939018;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `travels`
--
ALTER TABLE `travels`
  ADD CONSTRAINT `travels_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `travels_sopir_id_foreign` FOREIGN KEY (`sopir_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
