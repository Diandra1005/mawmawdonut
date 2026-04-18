-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 11, 2026 at 06:44 PM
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
-- Database: `mawmawdonut`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kategori`
--

CREATE TABLE `tbl_kategori` (
  `id_kategori` int(10) UNSIGNED NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `jumlah_produk` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_kategori`
--

INSERT INTO `tbl_kategori` (`id_kategori`, `nama_kategori`, `gambar`, `status`, `jumlah_produk`, `created_at`, `updated_at`) VALUES
(1, 'zzzzz', 'kategori/Yewq6GUHsi0qkzm2e6wZCvDuoLCUMNkqOJZ8qLbq.jpg', 'aktif', 2, '2026-04-11 00:40:04', '2026-04-11 09:21:19'),
(2, 'yyyyyyyyyyyy', 'kategori/kbWLeWwLFK3JmsXruYRcSwUix5fg58IWfQtePvCe.jpg', 'aktif', 2, '2026-04-11 00:47:14', '2026-04-11 09:18:58');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_produk`
--

CREATE TABLE `tbl_produk` (
  `id_produk` int(10) UNSIGNED NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `id_kategori` int(10) UNSIGNED NOT NULL,
  `harga` decimal(12,2) NOT NULL DEFAULT 0.00,
  `deskripsi` text DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_produk`
--

INSERT INTO `tbl_produk` (`id_produk`, `nama_produk`, `id_kategori`, `harga`, `deskripsi`, `gambar`, `status`, `created_at`, `updated_at`) VALUES
(1, 'ccccccccccccc', 1, 100000000.00, 'andbsadbsadjsld', 'produk/fAoMTPCugYMpIAM93oo9V5kbgi0vzJ0CniXePbbs.jpg', 'aktif', '2026-04-11 00:40:28', '2026-04-11 00:46:35'),
(2, 'aduhai', 2, 5000000000.00, 'adlsadhlkda', 'produk/0YKRhFGEZ9cSkv67f4c5PXQUoCXDiRlLlW4nxcm8.jpg', 'aktif', '2026-04-11 00:48:02', '2026-04-11 00:48:02'),
(3, 'james', 2, 1000000000.00, 'suamiku', 'produk/OUv7JknvTnSbUuNhYGWFn0dUbdT97mWA8tmaS0K7.jpg', 'aktif', '2026-04-11 09:18:58', '2026-04-11 09:18:58'),
(4, 'ahn keonho', 1, 1999999.00, 'ENAK', 'produk/w35UDJmXnV9jk6ukT4YehXS0WLnOU29jaSHBtxWs.jpg', 'aktif', '2026-04-11 09:21:19', '2026-04-11 09:21:19');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_profile_perusahaan`
--

CREATE TABLE `tbl_profile_perusahaan` (
  `id_profile` int(10) UNSIGNED NOT NULL,
  `nama_perusahaan` varchar(150) NOT NULL,
  `alamat` text DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `sejarah` longtext DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_profile_perusahaan`
--

INSERT INTO `tbl_profile_perusahaan` (`id_profile`, `nama_perusahaan`, `alamat`, `telepon`, `email`, `deskripsi`, `sejarah`, `logo`, `created_at`, `updated_at`) VALUES
(1, 'MawMaw Donut', 'AMPHOREUS', '0833556087', 'mawmawdonut@gmail.com', 'Maw-nya keterusan', 'hjbjjbjbkjbkb', 'profile/8usT7ctcpUiqSrjxGf4KQEd3dCzJRWUmgDl0kP00.jpg', '2026-04-11 00:14:14', '2026-04-11 09:15:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','superadmin') NOT NULL DEFAULT 'admin',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'superadmin', '$2y$12$xl4ZKBRd6efo88LPefnL7OQvfsffjintQv/a2CRtsJHtl6z5L.V8O', 'superadmin', NULL, NULL, NULL),
(3, 'ahn keonho', 'keonho', '$2y$12$LpjX6PJqilKP2A/PUs0gDeW2WYNQAK1c5gX0NFCW2vr7FanNR2BQW', 'admin', NULL, '2026-04-11 05:46:00', '2026-04-11 05:46:00'),
(4, 'martin sayang', 'martin', '$2y$12$x5QbGegqszY4QdxayBG4UuI2sl34Ujs06EZ5xSIiXZi6ESeTHfGq6', 'admin', NULL, '2026-04-11 09:20:14', '2026-04-11 09:20:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_kategori`
--
ALTER TABLE `tbl_kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `tbl_produk`
--
ALTER TABLE `tbl_produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD KEY `idx_status_kategori` (`status`,`id_kategori`),
  ADD KEY `tbl_produk_id_kategori_foreign` (`id_kategori`);

--
-- Indexes for table `tbl_profile_perusahaan`
--
ALTER TABLE `tbl_profile_perusahaan`
  ADD PRIMARY KEY (`id_profile`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_kategori`
--
ALTER TABLE `tbl_kategori`
  MODIFY `id_kategori` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_produk`
--
ALTER TABLE `tbl_produk`
  MODIFY `id_produk` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_profile_perusahaan`
--
ALTER TABLE `tbl_profile_perusahaan`
  MODIFY `id_profile` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_produk`
--
ALTER TABLE `tbl_produk`
  ADD CONSTRAINT `tbl_produk_id_kategori_foreign` FOREIGN KEY (`id_kategori`) REFERENCES `tbl_kategori` (`id_kategori`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
