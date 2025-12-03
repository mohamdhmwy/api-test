-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:4307
-- Generation Time: Dec 03, 2025 at 10:45 PM
-- Server version: 8.0.30
-- PHP Version: 8.2.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `api_test`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_01_175254_create_personal_access_tokens_table', 2),
(5, '2025_12_01_175701_create_permission_tables', 3);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(2, 'App\\Models\\User', 1),
(3, 'App\\Models\\User', 10);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(2, 'admin', 'web', '2025-12-02 02:06:51', '2025-12-02 02:06:51'),
(3, 'user', 'web', '2025-12-02 02:07:13', '2025-12-02 02:07:13');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'email', 'f619575c23d5af988389bb0f178652751371478330ef65d1b25960fc17512906', '[\"*\"]', '2025-12-02 03:52:37', NULL, '2025-12-02 03:49:01', '2025-12-02 03:52:37'),
(2, 'App\\Models\\User', 1, 'email', 'ee4694ec2c0b59c30a44aed5b771ccbe45d2f5b7f5c48d258ceaaaa4ada61208', '[\"*\"]', NULL, NULL, '2025-12-02 04:32:02', '2025-12-02 04:32:02'),
(3, 'App\\Models\\User', 1, 'email', 'fff86d127818eb0701456d7651ac51b78340156b7b155fd3293a3b4846ff6c59', '[\"*\"]', NULL, NULL, '2025-12-02 04:32:26', '2025-12-02 04:32:26'),
(4, 'App\\Models\\User', 1, 'email', '892f90cc5228025aecc1cac839c0bb7f4308f3f4fc52f3b4377fa8bead233bca', '[\"*\"]', NULL, NULL, '2025-12-02 04:32:37', '2025-12-02 04:32:37'),
(5, 'App\\Models\\User', 1, 'email', '79727b4388e3d231f70cda8ce7bb3df520fd275eba32dbc7fda621b49142bcd5', '[\"*\"]', NULL, NULL, '2025-12-02 04:33:01', '2025-12-02 04:33:01'),
(6, 'App\\Models\\User', 3, 'email', '2c20dcc90103237b22c2c9be59fdffaec221fa0e879d654be0f6a82da008799d', '[\"*\"]', NULL, NULL, '2025-12-02 04:33:55', '2025-12-02 04:33:55'),
(7, 'App\\Models\\User', 4, 'email', '40126ea66a7e361889934c6af09b24af0d319bc9fcc2723447015875320e0af4', '[\"*\"]', NULL, NULL, '2025-12-02 04:37:48', '2025-12-02 04:37:48'),
(8, 'App\\Models\\User', 5, 'email', '1307a9d715205dc68c92931aaab79d6c8e5a588dc6aebc02301def42b71d4661', '[\"*\"]', NULL, NULL, '2025-12-02 05:33:51', '2025-12-02 05:33:51'),
(9, 'App\\Models\\User', 5, 'email', '84081840869b830c7d56c04d623535f2adc9abcf65b44f68621fa1007f751e68', '[\"*\"]', NULL, NULL, '2025-12-02 05:35:08', '2025-12-02 05:35:08'),
(10, 'App\\Models\\User', 1, 'email', '12e5c338f0b91cae569060210c2510eff92ed98230a3c486ea056126b5d8c8da', '[\"*\"]', NULL, NULL, '2025-12-02 18:59:36', '2025-12-02 18:59:36'),
(11, 'App\\Models\\User', 1, 'email', '7072e4ad761c6b334c92b20583c2eeb33e94ef0079431c00dd7227cddac138db', '[\"*\"]', NULL, NULL, '2025-12-02 19:01:03', '2025-12-02 19:01:03'),
(12, 'App\\Models\\User', 1, 'email', 'ccf3c3556c99e661b9e537688bdfde11723d1d274b638b9da2f23c4357fe7c8e', '[\"*\"]', NULL, NULL, '2025-12-02 19:26:59', '2025-12-02 19:26:59'),
(13, 'App\\Models\\User', 1, 'email', 'c181f744d4cf739635755121a2237c4a41bcbac414d4545e3cb1b35c1c9e912c', '[\"*\"]', NULL, NULL, '2025-12-02 19:41:54', '2025-12-02 19:41:54'),
(14, 'App\\Models\\User', 6, 'email', '338d6f7213b16d4c2c56dda218087d038c2a3b3ae201362e99308e87aa39a984', '[\"*\"]', NULL, NULL, '2025-12-03 06:11:33', '2025-12-03 06:11:33'),
(15, 'App\\Models\\User', 1, 'email', '54e5d6f59c361157e15472fc0ba65cd5c5c2a95c9872841cec3c05600f12a5f6', '[\"*\"]', NULL, NULL, '2025-12-04 04:06:54', '2025-12-04 04:06:54'),
(16, 'App\\Models\\User', 1, 'email', 'd6822ebf1f22d0a2acf60cac8c07ced87b0943c2761dbcb01474dfe41fb0939e', '[\"*\"]', NULL, NULL, '2025-12-04 04:13:53', '2025-12-04 04:13:53'),
(17, 'App\\Models\\User', 1, 'email', '0f4770e456d7ae393d951274f09c348298b02c54f41a97cc98a902d555e19d17', '[\"*\"]', NULL, NULL, '2025-12-04 04:19:03', '2025-12-04 04:19:03'),
(18, 'App\\Models\\User', 1, 'email', '6958de1bb40066f6aac72ecfb640cb6667acd78883e880f5f1808df85f17377d', '[\"*\"]', NULL, NULL, '2025-12-04 04:22:24', '2025-12-04 04:22:24'),
(19, 'App\\Models\\User', 6, 'email', 'e517cbe42197439cb0ea39288ef5eb36244a948606af174880c57b4199498b10', '[\"*\"]', NULL, NULL, '2025-12-04 04:26:33', '2025-12-04 04:26:33'),
(20, 'App\\Models\\User', 1, 'email', 'ba2dd54fc28e3418534172f46f5be3a7e94ff539d034a4bace8b9da641221a3a', '[\"*\"]', NULL, NULL, '2025-12-04 04:31:08', '2025-12-04 04:31:08'),
(21, 'App\\Models\\User', 1, 'email', 'e32bdfbcc6edca2b239474b5c07749fd2cf9a37a5d66d11a8dea3d6b8eb9d8be', '[\"*\"]', NULL, NULL, '2025-12-04 04:48:04', '2025-12-04 04:48:04'),
(22, 'App\\Models\\User', 1, 'email', '34cce9a66fbf195b8547ab011a03e2fc5750516a3d0897fa198c76c4795d2cf3', '[\"*\"]', NULL, NULL, '2025-12-04 05:03:23', '2025-12-04 05:03:23'),
(23, 'App\\Models\\User', 1, 'email', 'a63c59f5371733d93f2c0da6a9150815c17be5b4e7557a37eb9a33673b255cf6', '[\"*\"]', NULL, NULL, '2025-12-04 05:03:51', '2025-12-04 05:03:51'),
(24, 'App\\Models\\User', 1, 'email', '550859955db8b0455f766f2d219c8f7d0c2e84486470a822e39f0db1b935f36b', '[\"*\"]', NULL, NULL, '2025-12-04 05:05:10', '2025-12-04 05:05:10'),
(25, 'App\\Models\\User', 1, 'email', '8050fe5dc6522199bb7900af4f7e8df32ebc1ce1a34be8649f6e688a38bbc690', '[\"*\"]', NULL, NULL, '2025-12-04 05:10:49', '2025-12-04 05:10:49'),
(27, 'App\\Models\\User', 1, 'email', 'a9b19a964622d1136a499ce4c1602a7b217ec9ea831556659afb46e6eec77a98', '[\"*\"]', NULL, NULL, '2025-12-04 05:24:25', '2025-12-04 05:24:25'),
(28, 'App\\Models\\User', 1, 'email', '076cf07e7bb88a98044569fc497b936439a32518d1eeadbcc753c8f1863acd36', '[\"*\"]', NULL, NULL, '2025-12-04 05:42:58', '2025-12-04 05:42:58'),
(29, 'App\\Models\\User', 6, 'email', '1525b09999f5e3e287410ec920665ee4a57dbe57f069aa67a24216250ee798ea', '[\"*\"]', NULL, NULL, '2025-12-04 05:50:11', '2025-12-04 05:50:11'),
(30, 'App\\Models\\User', 1, 'email', 'dc3117a02d8e65e63ee2780e36bbaa0867b5085173e042a49a24440d468e3c4f', '[\"*\"]', NULL, NULL, '2025-12-04 05:52:44', '2025-12-04 05:52:44'),
(31, 'App\\Models\\User', 1, 'email', 'dc0551c376d9534f5ebafc3ba23b0675c79e3bcdb8e7cf4679b5cb65168d17ba', '[\"*\"]', NULL, NULL, '2025-12-04 05:59:12', '2025-12-04 05:59:12'),
(33, 'App\\Models\\User', 1, 'email', '5160c6b1e7b9cf96390302c1dbe42776c86abab5edcefb1c66258283ed709bac', '[\"*\"]', NULL, NULL, '2025-12-04 06:06:41', '2025-12-04 06:06:41'),
(34, 'App\\Models\\User', 1, 'email', 'a5aa739020a69b81a356f28a25e55d70a440e061de4575add1d06a6e8084467f', '[\"*\"]', NULL, NULL, '2025-12-04 06:14:57', '2025-12-04 06:14:57'),
(35, 'App\\Models\\User', 1, 'email', 'ed542bf31663dcf436af895bcd7ad13e773d2fa719e8dbb6f298add1c5f2ef27', '[\"*\"]', NULL, NULL, '2025-12-04 06:20:36', '2025-12-04 06:20:36'),
(36, 'App\\Models\\User', 1, 'email', '2da4751febfabb412799a1db9373815ba1de0676bbcc9a7b5ca9f93002109769', '[\"*\"]', NULL, NULL, '2025-12-04 06:27:42', '2025-12-04 06:27:42'),
(37, 'App\\Models\\User', 8, 'email', 'f1c7313c1ebdb71d7eb3bef5898558e56ac801bffbf02b9e75649db6d361812f', '[\"*\"]', NULL, NULL, '2025-12-04 06:31:21', '2025-12-04 06:31:21'),
(38, 'App\\Models\\User', 10, 'email', '83ebfe984bf68090c4533a0b0d73ab9dbc6d242931f88553bfc268456ccd2267', '[\"*\"]', NULL, NULL, '2025-12-04 06:40:34', '2025-12-04 06:40:34');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(2, 'admin', 'web', '2025-12-02 02:06:51', '2025-12-02 02:06:51'),
(3, 'user', 'web', '2025-12-02 02:07:13', '2025-12-02 02:07:13');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('tyIvzhNUnMX734sm4aNs2PSttXKoCSUDD5y3YxrY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVFBUVZTb00wZmZHbDRiNWx3enNMQ213NXgybGRSdDIyVjM3UkV2TCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764612433);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', NULL, '$2y$12$.oxd1fb5U9GSEjO1khiBMOqjVkvnmtZIeMItZisjHdhDdA3fIygYm', NULL, '2025-12-02 03:49:01', '2025-12-02 03:49:01'),
(10, 'user', 'user@gmail.com', NULL, '$2y$12$BvBwryJCwkzk8F.jUJc4o.wI4OrNbpSQbw6uSxaLc14k4BvfO/Q9y', NULL, '2025-12-04 06:40:33', '2025-12-04 06:40:33');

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
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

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
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
