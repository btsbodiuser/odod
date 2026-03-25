-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Mar 25, 2026 at 03:59 AM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `odod`
--

-- --------------------------------------------------------

--
-- Table structure for table `ad_spaces`
--

DROP TABLE IF EXISTS `ad_spaces`;
CREATE TABLE IF NOT EXISTS `ad_spaces` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `ad_space` text COLLATE utf8mb4_general_ci,
  `ad_code_desktop` text COLLATE utf8mb4_general_ci,
  `desktop_width` int DEFAULT NULL,
  `desktop_height` int DEFAULT NULL,
  `ad_code_mobile` text COLLATE utf8mb4_general_ci,
  `mobile_width` int DEFAULT NULL,
  `mobile_height` int DEFAULT NULL,
  `display_category_id` int DEFAULT NULL,
  `paragraph_number` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audios`
--

DROP TABLE IF EXISTS `audios`;
CREATE TABLE IF NOT EXISTS `audios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `audio_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `audio_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `download_button` tinyint(1) DEFAULT '1',
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `user_id` int DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent_id` int DEFAULT '0',
  `description` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `keywords` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `block_type` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `category_order` int DEFAULT '0',
  `show_on_homepage` tinyint(1) DEFAULT '1',
  `show_on_menu` tinyint(1) DEFAULT '1',
  `category_status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `lang_id`, `name`, `slug`, `parent_id`, `description`, `keywords`, `color`, `block_type`, `category_order`, `show_on_homepage`, `show_on_menu`, `category_status`, `created_at`) VALUES
(1, 1, 'Улс төр', 'uls-tor', 0, 'Монгол улсын болон олон улсын улс төрийн мэдээ', 'улс төр, засгийн газар, сонгууль', '#e74c3c', 'block-1', 1, 1, 1, 1, '2026-03-25 01:04:47'),
(2, 1, 'Эдийн засаг', 'ediin-zasag', 0, 'Эдийн засгийн мэдээ, санхүү, бизнес', 'эдийн засаг, санхүү, бизнес, хөрөнгө оруулалт', '#2ecc71', 'block-2', 2, 1, 1, 1, '2026-03-25 01:04:47'),
(3, 1, 'Нийгэм', 'niigem', 0, 'Нийгмийн амьдрал, боловсрол, эрүүл мэнд', 'нийгэм, боловсрол, эрүүл мэнд', '#3498db', 'block-3', 3, 1, 1, 1, '2026-03-25 01:04:47'),
(4, 1, 'Спорт', 'sport', 0, 'Спортын мэдээ, тэмцээн уралдаан', 'спорт, хөл бөмбөг, бөх, сагсан бөмбөг', '#f39c12', 'block-1', 4, 1, 1, 1, '2026-03-25 01:04:47'),
(5, 1, 'Технологи', 'teknologi', 0, 'Технологийн мэдээ, шинэ бүтээгдэхүүн', 'технологи, хиймэл оюун ухаан, програм хангамж', '#9b59b6', 'block-2', 5, 1, 1, 1, '2026-03-25 01:04:47'),
(6, 1, 'Соёл урлаг', 'soyol-urlag', 0, 'Соёл урлагийн мэдээ, үзвэр, тоглолт', 'соёл, урлаг, кино, хөгжим, уран зохиол', '#1abc9c', 'block-3', 6, 1, 1, 1, '2026-03-25 01:04:47'),
(7, 1, 'Олон улс', 'olon-uls', 0, 'Олон улсын мэдээ, гадаад бодлого', 'олон улс, гадаад, дипломат, НҮБ', '#e67e22', 'block-1', 7, 1, 1, 1, '2026-03-25 01:04:47'),
(8, 1, 'Амьдралын хэв маяг', 'amidralyn-khev-mayag', 0, 'Амьдралын хэв маяг, аялал, хоол', 'амьдралын хэв маяг, аялал, хоол, эрүүл мэнд', '#e91e63', 'block-2', 8, 1, 1, 1, '2026-03-25 01:04:47');

-- --------------------------------------------------------

--
-- Table structure for table `ci_sessions`
--

DROP TABLE IF EXISTS `ci_sessions`;
CREATE TABLE IF NOT EXISTS `ci_sessions` (
  `id` varchar(128) COLLATE utf8mb4_general_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `data` blob NOT NULL,
  KEY `ci_sessions_timestamp` (`timestamp`),
  KEY `idx_id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ci_sessions`
--

INSERT INTO `ci_sessions` (`id`, `ip_address`, `timestamp`, `data`) VALUES
('vr_session:f6pk9lsebau4jq6fo3kj16jt9mng3dlk', '::1', '2026-03-25 01:15:46', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737343339393332313b6163746976654c616e6749647c733a313a2231223b5f63695f70726576696f75735f75726c7c733a32323a22687474703a2f2f6c6f63616c686f73742f6f646f642f223b7670725f31307c733a313a2231223b7670725f32377c733a313a2231223b7670725f32347c733a313a2231223b7670725f31337c733a313a2231223b);

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
CREATE TABLE IF NOT EXISTS `comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `parent_id` int DEFAULT '0',
  `post_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `comment` varchar(5000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `like_count` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_post_id` (`post_id`),
  KEY `idx_status` (`status`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_comments_optimized` (`post_id`,`parent_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `parent_id`, `post_id`, `user_id`, `email`, `name`, `comment`, `ip_address`, `like_count`, `status`, `created_at`) VALUES
(1, 0, 5, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 0, 1, '2026-03-24 18:04:47'),
(2, 0, 23, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 1, 1, '2026-03-23 02:04:47'),
(3, 0, 3, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 9, 1, '2026-03-22 14:04:47'),
(4, 0, 28, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 0, 1, '2026-03-22 02:04:47'),
(5, 0, 9, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 1, 1, '2026-03-22 21:04:47'),
(6, 0, 25, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 6, 1, '2026-03-24 19:04:47'),
(7, 0, 1, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 5, 1, '2026-03-23 18:04:47'),
(8, 0, 15, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 9, 1, '2026-03-23 18:04:47'),
(9, 0, 13, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 8, 1, '2026-03-22 10:04:47'),
(10, 0, 5, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 0, 1, '2026-03-22 08:04:47'),
(11, 0, 5, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 7, 1, '2026-03-24 05:04:47'),
(12, 0, 21, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 9, 1, '2026-03-24 17:04:47'),
(13, 0, 26, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 0, 1, '2026-03-22 14:04:47'),
(14, 0, 12, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 2, 1, '2026-03-25 00:04:47'),
(15, 0, 24, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 7, 1, '2026-03-23 14:04:47'),
(16, 0, 14, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 6, 1, '2026-03-23 06:04:47'),
(17, 0, 25, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 3, 1, '2026-03-24 00:04:47'),
(18, 0, 15, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 8, 1, '2026-03-23 19:04:47'),
(19, 0, 19, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 9, 1, '2026-03-24 07:04:47'),
(20, 0, 7, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 6, 1, '2026-03-22 21:04:47'),
(21, 0, 11, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 2, 1, '2026-03-23 17:04:47'),
(22, 0, 24, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 9, 1, '2026-03-22 14:04:47'),
(23, 0, 7, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 0, 1, '2026-03-23 14:04:47'),
(24, 0, 28, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 0, 1, '2026-03-24 04:04:47'),
(25, 0, 17, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 7, 1, '2026-03-23 10:04:47'),
(26, 0, 10, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 8, 1, '2026-03-25 00:04:47'),
(27, 0, 9, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 0, 1, '2026-03-22 09:04:47'),
(28, 0, 4, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 9, 1, '2026-03-24 08:04:47'),
(29, 0, 22, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 3, 1, '2026-03-23 09:04:47'),
(30, 0, 15, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 1, 1, '2026-03-23 07:04:47'),
(31, 0, 23, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 0, 1, '2026-03-24 19:04:47'),
(32, 0, 12, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 6, 1, '2026-03-24 18:04:47'),
(33, 0, 3, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 7, 1, '2026-03-24 04:04:47'),
(34, 0, 10, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 8, 1, '2026-03-23 11:04:47'),
(35, 0, 9, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 1, 1, '2026-03-24 23:04:47'),
(36, 0, 16, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 5, 1, '2026-03-24 01:04:47'),
(37, 0, 25, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 2, 1, '2026-03-23 23:04:47'),
(38, 0, 26, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 8, 1, '2026-03-22 13:04:47'),
(39, 0, 8, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 7, 1, '2026-03-24 09:04:47'),
(40, 0, 18, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 7, 1, '2026-03-24 18:04:47'),
(41, 0, 4, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 6, 1, '2026-03-23 21:04:47'),
(42, 0, 27, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 4, 1, '2026-03-24 06:04:47'),
(43, 0, 10, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 3, 1, '2026-03-22 09:04:47'),
(44, 0, 24, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 7, 1, '2026-03-24 18:04:47'),
(45, 0, 17, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 2, 1, '2026-03-23 23:04:47'),
(46, 0, 3, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 2, 1, '2026-03-23 13:04:47'),
(47, 0, 19, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 9, 1, '2026-03-25 01:04:47'),
(48, 0, 23, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 8, 1, '2026-03-24 02:04:47'),
(49, 0, 27, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 1, 1, '2026-03-22 20:04:47'),
(50, 0, 30, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 0, 1, '2026-03-24 10:04:47'),
(51, 0, 14, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 1, 1, '2026-03-22 22:04:47'),
(52, 0, 12, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 5, 1, '2026-03-23 20:04:47'),
(53, 0, 6, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 5, 1, '2026-03-23 12:04:47'),
(54, 0, 27, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 6, 1, '2026-03-22 15:04:47'),
(55, 0, 18, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 5, 1, '2026-03-23 20:04:47'),
(56, 0, 11, 0, 'ganbat@mail.mn', 'Ганбат', 'Сайн мэдээ! Монголд сайн сайхан бүхэн болоосой.', '1', 1, 1, '2026-03-24 08:04:47'),
(57, 0, 27, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 5, 1, '2026-03-24 15:04:47'),
(58, 0, 18, 0, 'sarangerel@mail.mn', 'Сарангэрэл', 'Энэ талаар илүү дэлгэрэнгүй мэдээлэл хүсье.', '1', 5, 1, '2026-03-24 17:04:47'),
(59, 0, 29, 0, 'oyuunchimeg@mail.mn', 'Оюунчимэг', 'Баярлалаа, мэдээллийг цаг тухайд нь хүргэж байна.', '1', 2, 1, '2026-03-23 14:04:47'),
(60, 0, 19, 0, 'batbayar@mail.mn', 'Батбаяр', 'Маш сонирхолтой мэдээ байна. Баярлалаа!', '1', 3, 1, '2026-03-24 12:04:47');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
CREATE TABLE IF NOT EXISTS `contacts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `message` varchar(5000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `message`, `created_at`) VALUES
(1, 'Батсүх', 'batsukh@mail.mn', 'Сайн байна уу? Вэбсайт маш сайхан болсон байна. Амжилт хүсье!', '2026-03-20 01:04:47'),
(2, 'Нарантуяа', 'narantuya@mail.mn', 'Мэдээний агуулга маш сонирхолтой байна. Спортын мэдээг илүү ихээр нийтлээрэй.', '2026-03-22 01:04:47'),
(3, 'Энхбаяр', 'enkhbayar@mail.mn', 'Манай байгууллагатай хамтран ажиллах боломжийн талаар ярилцмаар байна.', '2026-03-24 01:04:47');

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
CREATE TABLE IF NOT EXISTS `files` (
  `id` int NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `followers`
--

DROP TABLE IF EXISTS `followers`;
CREATE TABLE IF NOT EXISTS `followers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `following_id` int DEFAULT NULL,
  `follower_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_following_id` (`following_id`),
  KEY `idx_follower_id` (`follower_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fonts`
--

DROP TABLE IF EXISTS `fonts`;
CREATE TABLE IF NOT EXISTS `fonts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `font_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `font_key` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `font_url` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `font_family` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `font_source` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'google',
  `has_local_file` tinyint(1) DEFAULT '0',
  `is_default` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fonts`
--

INSERT INTO `fonts` (`id`, `font_name`, `font_key`, `font_url`, `font_family`, `font_source`, `has_local_file`, `is_default`) VALUES
(1, 'Arial', 'arial', NULL, 'font-family: Arial, Helvetica, sans-serif', 'local', 0, 1),
(2, 'Arvo', 'arvo', '<link href=\"https://fonts.googleapis.com/css?family=Arvo:400,700&display=swap\" rel=\"stylesheet\">\r\n', 'font-family: \"Arvo\", Helvetica, sans-serif', 'google', 0, 0),
(3, 'Averia Libre', 'averia-libre', '<link href=\"https://fonts.googleapis.com/css?family=Averia+Libre:300,400,700&display=swap\" rel=\"stylesheet\">\r\n', 'font-family: \"Averia Libre\", Helvetica, sans-serif', 'google', 0, 0),
(4, 'Bitter', 'bitter', '<link href=\"https://fonts.googleapis.com/css?family=Bitter:400,400i,700&display=swap&subset=latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"Bitter\", Helvetica, sans-serif', 'google', 0, 0),
(5, 'Cabin', 'cabin', '<link href=\"https://fonts.googleapis.com/css?family=Cabin:400,500,600,700&display=swap&subset=latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Cabin\", Helvetica, sans-serif', 'google', 0, 0),
(6, 'Cherry Swash', 'cherry-swash', '<link href=\"https://fonts.googleapis.com/css?family=Cherry+Swash:400,700&display=swap&subset=latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"Cherry Swash\", Helvetica, sans-serif', 'google', 0, 0),
(7, 'Encode Sans', 'encode-sans', '<link href=\"https://fonts.googleapis.com/css?family=Encode+Sans:300,400,500,600,700&display=swap&subset=latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Encode Sans\", Helvetica, sans-serif', 'google', 0, 0),
(8, 'Helvetica', 'helvetica', NULL, 'font-family: Helvetica, sans-serif', 'local', 0, 1),
(9, 'Hind', 'hind', '<link href=\"https://fonts.googleapis.com/css?family=Hind:300,400,500,600,700&display=swap&subset=devanagari,latin-ext\" rel=\"stylesheet\">', 'font-family: \"Hind\", Helvetica, sans-serif', 'google', 0, 0),
(10, 'Inter', 'inter', NULL, 'font-family: \"Inter\", sans-serif;', 'local', 1, 0),
(11, 'Josefin Sans', 'josefin-sans', '<link href=\"https://fonts.googleapis.com/css?family=Josefin+Sans:300,400,600,700&display=swap&subset=latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Josefin Sans\", Helvetica, sans-serif', 'google', 0, 0),
(12, 'Kalam', 'kalam', '<link href=\"https://fonts.googleapis.com/css?family=Kalam:300,400,700&display=swap&subset=devanagari,latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"Kalam\", Helvetica, sans-serif', 'google', 0, 0),
(13, 'Khula', 'khula', '<link href=\"https://fonts.googleapis.com/css?family=Khula:300,400,600,700&display=swap&subset=devanagari,latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"Khula\", Helvetica, sans-serif', 'google', 0, 0),
(14, 'Lato', 'lato', '<link href=\"https://fonts.googleapis.com/css?family=Lato:300,400,700&display=swap&subset=latin-ext\" rel=\"stylesheet\">', 'font-family: \"Lato\", Helvetica, sans-serif', 'google', 0, 0),
(15, 'Lora', 'lora', '<link href=\"https://fonts.googleapis.com/css?family=Lora:400,700&display=swap&subset=cyrillic,cyrillic-ext,latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Lora\", Helvetica, sans-serif', 'google', 0, 0),
(16, 'Merriweather', 'merriweather', '<link href=\"https://fonts.googleapis.com/css?family=Merriweather:300,400,700&display=swap&subset=cyrillic,cyrillic-ext,latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Merriweather\", Helvetica, sans-serif', 'google', 0, 0),
(17, 'Montserrat', 'montserrat', '<link href=\"https://fonts.googleapis.com/css?family=Montserrat:300,400,500,600,700&display=swap&subset=cyrillic,cyrillic-ext,latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Montserrat\", Helvetica, sans-serif', 'google', 0, 0),
(18, 'Mukta', 'mukta', '<link href=\"https://fonts.googleapis.com/css?family=Mukta:300,400,500,600,700&display=swap&subset=devanagari,latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"Mukta\", Helvetica, sans-serif', 'google', 0, 0),
(19, 'Nunito', 'nunito', '<link href=\"https://fonts.googleapis.com/css?family=Nunito:300,400,600,700&display=swap&subset=cyrillic,cyrillic-ext,latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Nunito\", Helvetica, sans-serif', 'google', 0, 0),
(20, 'Open Sans', 'open-sans', NULL, 'font-family: \"Open Sans\", Helvetica, sans-serif', 'local', 1, 0),
(21, 'Oswald', 'oswald', '<link href=\"https://fonts.googleapis.com/css?family=Oswald:300,400,500,600,700&display=swap&subset=cyrillic,cyrillic-ext,latin-ext,vietnamese\" rel=\"stylesheet\">', 'font-family: \"Oswald\", Helvetica, sans-serif', 'google', 0, 0),
(22, 'Oxygen', 'oxygen', '<link href=\"https://fonts.googleapis.com/css?family=Oxygen:300,400,700&display=swap&subset=latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"Oxygen\", Helvetica, sans-serif', 'google', 0, 0),
(23, 'Poppins', 'poppins', '<link href=\"https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700&display=swap&subset=devanagari,latin-ext\" rel=\"stylesheet\">', 'font-family: \"Poppins\", Helvetica, sans-serif', 'google', 0, 0),
(24, 'PT Sans', 'pt-sans', '<link href=\"https://fonts.googleapis.com/css?family=PT+Sans:400,700&display=swap&subset=cyrillic,cyrillic-ext,latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"PT Sans\", Helvetica, sans-serif', 'google', 0, 0),
(25, 'PT Serif', 'pt-serif', NULL, 'font-family: \"PT Serif\", serif;', 'local', 1, 0),
(26, 'Raleway', 'raleway', '<link href=\"https://fonts.googleapis.com/css?family=Raleway:300,400,500,600,700&display=swap&subset=latin-ext\" rel=\"stylesheet\">\r\n', 'font-family: \"Raleway\", Helvetica, sans-serif', 'google', 0, 0),
(27, 'Roboto', 'roboto', NULL, 'font-family: \"Roboto\", Helvetica, sans-serif', 'local', 1, 0),
(28, 'Roboto Condensed', 'roboto-condensed', '<link href=\"https://fonts.googleapis.com/css?family=Roboto+Condensed:300,400,700&display=swap&subset=cyrillic,cyrillic-ext,greek,greek-ext,latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Roboto Condensed\", Helvetica, sans-serif', 'google', 0, 0),
(29, 'Roboto Slab', 'roboto-slab', '<link href=\"https://fonts.googleapis.com/css?family=Roboto+Slab:300,400,500,600,700&display=swap&subset=cyrillic,cyrillic-ext,greek,greek-ext,latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Roboto Slab\", Helvetica, sans-serif', 'google', 0, 0),
(30, 'Rokkitt', 'rokkitt', '<link href=\"https://fonts.googleapis.com/css?family=Rokkitt:300,400,500,600,700&display=swap&subset=latin-ext,vietnamese\" rel=\"stylesheet\">\r\n', 'font-family: \"Rokkitt\", Helvetica, sans-serif', 'google', 0, 0),
(31, 'Source Sans Pro', 'source-sans-pro', '<link href=\"https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,600,700&display=swap&subset=cyrillic,cyrillic-ext,greek,greek-ext,latin-ext,vietnamese\" rel=\"stylesheet\">', 'font-family: \"Source Sans Pro\", Helvetica, sans-serif', 'google', 0, 0),
(32, 'Titillium Web', 'titillium-web', '<link href=\"https://fonts.googleapis.com/css?family=Titillium+Web:300,400,600,700&display=swap&subset=latin-ext\" rel=\"stylesheet\">', 'font-family: \"Titillium Web\", Helvetica, sans-serif', 'google', 0, 0),
(33, 'Ubuntu', 'ubuntu', '<link href=\"https://fonts.googleapis.com/css?family=Ubuntu:300,400,500,700&display=swap&subset=cyrillic,cyrillic-ext,greek,greek-ext,latin-ext\" rel=\"stylesheet\">', 'font-family: \"Ubuntu\", Helvetica, sans-serif', 'google', 0, 0),
(34, 'Verdana', 'verdana', NULL, 'font-family: Verdana, Helvetica, sans-serif', 'local', 0, 1),
(35, 'Source Sans 3', 'source-sans-3', NULL, 'font-family: \"Source Sans 3\", Helvetica, sans-serif', 'local', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

DROP TABLE IF EXISTS `gallery`;
CREATE TABLE IF NOT EXISTS `gallery` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `album_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `path_big` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `path_small` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_album_cover` tinyint(1) DEFAULT '0',
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gallery_albums`
--

DROP TABLE IF EXISTS `gallery_albums`;
CREATE TABLE IF NOT EXISTS `gallery_albums` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gallery_categories`
--

DROP TABLE IF EXISTS `gallery_categories`;
CREATE TABLE IF NOT EXISTS `gallery_categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `album_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `general_settings`
--

DROP TABLE IF EXISTS `general_settings`;
CREATE TABLE IF NOT EXISTS `general_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_lang` int NOT NULL DEFAULT '1',
  `multilingual_system` tinyint(1) DEFAULT '1',
  `theme_mode` varchar(25) COLLATE utf8mb4_general_ci DEFAULT 'light',
  `logo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `logo_footer` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `logo_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `favicon` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_hits` tinyint(1) DEFAULT '1',
  `show_rss` tinyint(1) DEFAULT '1',
  `rss_content_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '''summary''',
  `show_newsticker` tinyint(1) DEFAULT '1',
  `pagination_per_page` smallint DEFAULT '10',
  `google_analytics` text COLLATE utf8mb4_general_ci,
  `mail_service` varchar(100) COLLATE utf8mb4_general_ci DEFAULT 'swift',
  `mail_protocol` varchar(100) COLLATE utf8mb4_general_ci DEFAULT 'smtp',
  `mail_encryption` varchar(100) COLLATE utf8mb4_general_ci DEFAULT 'tls',
  `mail_host` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mail_port` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '587',
  `mail_username` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mail_password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mail_title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mail_reply_to` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'noreply@domain.com',
  `mailjet_api_key` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mailjet_secret_key` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mailjet_email_address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `google_client_id` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `google_client_secret` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `vk_app_id` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `vk_secure_key` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `facebook_app_id` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `facebook_app_secret` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `facebook_comment` text COLLATE utf8mb4_general_ci,
  `facebook_comment_active` tinyint(1) DEFAULT '1',
  `show_featured_section` tinyint(1) DEFAULT '1',
  `show_latest_posts` tinyint(1) DEFAULT '1',
  `pwa_status` tinyint(1) DEFAULT '0',
  `pwa_logo` text COLLATE utf8mb4_general_ci,
  `registration_system` tinyint(1) DEFAULT '1',
  `post_url_structure` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '''slug''',
  `comment_system` tinyint(1) DEFAULT '1',
  `comment_approval_system` tinyint(1) DEFAULT '1',
  `show_post_author` tinyint(1) DEFAULT '1',
  `show_post_date` tinyint(1) DEFAULT '1',
  `menu_limit` tinyint DEFAULT '8',
  `custom_header_codes` mediumtext COLLATE utf8mb4_general_ci,
  `custom_footer_codes` mediumtext COLLATE utf8mb4_general_ci,
  `adsense_activation_code` text COLLATE utf8mb4_general_ci,
  `recaptcha_site_key` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `recaptcha_secret_key` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `emoji_reactions` tinyint(1) DEFAULT '1',
  `mail_contact_status` tinyint(1) DEFAULT '0',
  `mail_contact` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cache_system` tinyint(1) DEFAULT '0',
  `static_cache_system` tinyint(1) DEFAULT '1',
  `cache_refresh_time` int DEFAULT '1800',
  `refresh_cache_database_changes` tinyint(1) DEFAULT '0',
  `email_verification` tinyint(1) DEFAULT '0',
  `file_manager_show_files` tinyint(1) DEFAULT '1',
  `audio_download_button` tinyint(1) DEFAULT '1',
  `approve_added_user_posts` tinyint(1) DEFAULT '1',
  `approve_updated_user_posts` tinyint(1) DEFAULT '1',
  `timezone` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'America/New_York',
  `show_latest_posts_on_slider` tinyint(1) DEFAULT '0',
  `show_latest_posts_on_featured` tinyint(1) DEFAULT '0',
  `sort_slider_posts` varchar(100) COLLATE utf8mb4_general_ci DEFAULT 'by_slider_order',
  `sort_featured_posts` varchar(100) COLLATE utf8mb4_general_ci DEFAULT 'by_featured_order',
  `newsletter_status` tinyint(1) DEFAULT '1',
  `newsletter_popup` tinyint(1) DEFAULT '0',
  `newsletter_image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_home_link` tinyint(1) DEFAULT '1',
  `post_format_article` tinyint(1) DEFAULT '1',
  `post_format_gallery` tinyint(1) DEFAULT '1',
  `post_format_sorted_list` tinyint(1) DEFAULT '1',
  `post_format_video` tinyint(1) DEFAULT '1',
  `post_format_audio` tinyint(1) DEFAULT '1',
  `post_format_trivia_quiz` tinyint(1) DEFAULT '1',
  `post_format_personality_quiz` tinyint(1) DEFAULT '1',
  `post_format_poll` tinyint(1) DEFAULT '1',
  `post_format_table_of_contents` tinyint(1) DEFAULT '1',
  `post_format_recipe` tinyint(1) DEFAULT '1',
  `maintenance_mode_title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT 'Coming Soon!',
  `maintenance_mode_description` varchar(5000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `maintenance_mode_status` tinyint(1) DEFAULT '0',
  `sitemap_frequency` varchar(30) COLLATE utf8mb4_general_ci DEFAULT 'auto',
  `sitemap_last_modification` varchar(30) COLLATE utf8mb4_general_ci DEFAULT 'auto',
  `sitemap_priority` varchar(30) COLLATE utf8mb4_general_ci DEFAULT 'auto',
  `show_user_email_on_profile` tinyint(1) DEFAULT '1',
  `reward_system_status` tinyint(1) DEFAULT '0',
  `reward_amount` double DEFAULT '1',
  `human_verification` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `currency_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT 'US Dollar',
  `currency_symbol` varchar(10) COLLATE utf8mb4_general_ci DEFAULT '$',
  `currency_format` varchar(10) COLLATE utf8mb4_general_ci DEFAULT 'us',
  `currency_symbol_format` varchar(10) COLLATE utf8mb4_general_ci DEFAULT 'left',
  `payout_methods` text COLLATE utf8mb4_general_ci,
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `aws_key` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `aws_secret` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `aws_bucket` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `aws_region` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `auto_post_deletion` tinyint(1) DEFAULT '0',
  `auto_post_deletion_days` smallint DEFAULT '30',
  `auto_post_deletion_delete_all` tinyint(1) DEFAULT '0',
  `redirect_rss_posts_to_original` tinyint(1) DEFAULT '0',
  `image_file_format` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '''JPG''',
  `allowed_file_extensions` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '''jpg,jpeg,png,gif,svg,csv,doc,docx,pdf,ppt,psd,mp4,mp3,zip''',
  `google_news` tinyint(1) DEFAULT '0',
  `delete_images_with_post` tinyint(1) DEFAULT '0',
  `sticky_sidebar` tinyint(1) DEFAULT '0',
  `ai_writer` text COLLATE utf8mb4_general_ci,
  `google_indexing_api` tinyint(1) DEFAULT '0',
  `bulk_post_upload_for_authors` tinyint(1) DEFAULT '1',
  `logo_size` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '178x56',
  `routes` text COLLATE utf8mb4_general_ci,
  `last_cron_update` timestamp NULL DEFAULT NULL,
  `version` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `site_lang`, `multilingual_system`, `theme_mode`, `logo`, `logo_footer`, `logo_email`, `favicon`, `show_hits`, `show_rss`, `rss_content_type`, `show_newsticker`, `pagination_per_page`, `google_analytics`, `mail_service`, `mail_protocol`, `mail_encryption`, `mail_host`, `mail_port`, `mail_username`, `mail_password`, `mail_title`, `mail_reply_to`, `mailjet_api_key`, `mailjet_secret_key`, `mailjet_email_address`, `google_client_id`, `google_client_secret`, `vk_app_id`, `vk_secure_key`, `facebook_app_id`, `facebook_app_secret`, `facebook_comment`, `facebook_comment_active`, `show_featured_section`, `show_latest_posts`, `pwa_status`, `pwa_logo`, `registration_system`, `post_url_structure`, `comment_system`, `comment_approval_system`, `show_post_author`, `show_post_date`, `menu_limit`, `custom_header_codes`, `custom_footer_codes`, `adsense_activation_code`, `recaptcha_site_key`, `recaptcha_secret_key`, `emoji_reactions`, `mail_contact_status`, `mail_contact`, `cache_system`, `static_cache_system`, `cache_refresh_time`, `refresh_cache_database_changes`, `email_verification`, `file_manager_show_files`, `audio_download_button`, `approve_added_user_posts`, `approve_updated_user_posts`, `timezone`, `show_latest_posts_on_slider`, `show_latest_posts_on_featured`, `sort_slider_posts`, `sort_featured_posts`, `newsletter_status`, `newsletter_popup`, `newsletter_image`, `show_home_link`, `post_format_article`, `post_format_gallery`, `post_format_sorted_list`, `post_format_video`, `post_format_audio`, `post_format_trivia_quiz`, `post_format_personality_quiz`, `post_format_poll`, `post_format_table_of_contents`, `post_format_recipe`, `maintenance_mode_title`, `maintenance_mode_description`, `maintenance_mode_status`, `sitemap_frequency`, `sitemap_last_modification`, `sitemap_priority`, `show_user_email_on_profile`, `reward_system_status`, `reward_amount`, `human_verification`, `currency_name`, `currency_symbol`, `currency_format`, `currency_symbol_format`, `payout_methods`, `storage`, `aws_key`, `aws_secret`, `aws_bucket`, `aws_region`, `auto_post_deletion`, `auto_post_deletion_days`, `auto_post_deletion_delete_all`, `redirect_rss_posts_to_original`, `image_file_format`, `allowed_file_extensions`, `google_news`, `delete_images_with_post`, `sticky_sidebar`, `ai_writer`, `google_indexing_api`, `bulk_post_upload_for_authors`, `logo_size`, `routes`, `last_cron_update`, `version`) VALUES
(1, 1, 1, 'light', NULL, NULL, NULL, NULL, 1, 1, 'summary', 1, 16, NULL, 'swift', 'smtp', 'tls', NULL, '587', NULL, NULL, 'Varient', 'noreply@domain.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 1, 0, NULL, 1, 'slug', 1, 1, 1, 1, 9, NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, 0, 0, 1800, 0, 0, 1, 1, 1, 1, 'Asia/Ulaanbaatar', 0, 0, 'by_slider_order', 'by_featured_order', 1, 0, NULL, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 'Coming Soon!', 'Our website is under construction. We\'ll be here soon with our new awesome site.', 0, 'auto', 'auto', 'auto', 1, 0, 0.25, NULL, 'USD', '$', 'us', 'left', NULL, 'local', NULL, NULL, NULL, NULL, 0, 30, 0, 0, 'JPG', 'jpg,jpeg,png,gif,svg,csv,doc,docx,pdf,ppt,psd,mp4,mp3,zip', 0, 0, 0, NULL, 0, 1, '178x56', NULL, '2026-03-25 00:46:45', '2.4');

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

DROP TABLE IF EXISTS `images`;
CREATE TABLE IF NOT EXISTS `images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `image_big` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_default` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_slider` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_mid` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_small` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_mime` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'jpg',
  `file_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `user_id` int DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

DROP TABLE IF EXISTS `languages`;
CREATE TABLE IF NOT EXISTS `languages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `short_form` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `language_code` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `text_direction` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `text_editor_lang` varchar(30) COLLATE utf8mb4_general_ci DEFAULT 'en',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `language_order` smallint NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `short_form`, `language_code`, `text_direction`, `text_editor_lang`, `status`, `language_order`) VALUES
(1, 'Монгол', 'mn', 'mn-MN', 'ltr', 'en', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `language_translations`
--

DROP TABLE IF EXISTS `language_translations`;
CREATE TABLE IF NOT EXISTS `language_translations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` smallint DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `translation` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_lang_id` (`lang_id`)
) ENGINE=InnoDB AUTO_INCREMENT=949 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `language_translations`
--

INSERT INTO `language_translations` (`id`, `lang_id`, `label`, `translation`) VALUES
(1, 1, 'about_me', 'About Me'),
(2, 1, 'accept_cookies', 'Accept Cookies'),
(3, 1, 'activate', 'Activate'),
(4, 1, 'activated', 'Activated'),
(5, 1, 'active', 'Active'),
(6, 1, 'active_payment_request_error', 'You already have an active payment request! Once this is complete, you can make a new request.'),
(7, 1, 'additional_images', 'Additional Images'),
(8, 1, 'address', 'Address'),
(9, 1, 'add_album', 'Add Album'),
(10, 1, 'add_answer', 'Add Answer'),
(11, 1, 'add_article', 'Add Article'),
(12, 1, 'add_audio', 'Add Audio'),
(13, 1, 'add_breaking', 'Add to Breaking'),
(14, 1, 'add_category', 'Add Category'),
(15, 1, 'add_featured', 'Add to Featured'),
(16, 1, 'add_font', 'Add Font'),
(17, 1, 'add_gallery', 'Add Gallery'),
(18, 1, 'add_iframe', 'Add Iframe'),
(19, 1, 'add_image', 'Add Image'),
(20, 1, 'add_image_url', 'Add Image Url'),
(21, 1, 'add_language', 'Add Language'),
(22, 1, 'add_link', 'Add Menu Link'),
(23, 1, 'add_new', 'Add New'),
(24, 1, 'add_new_item', 'Add New Item'),
(25, 1, 'add_page', 'Add Page'),
(26, 1, 'add_payout', 'Add Payout'),
(27, 1, 'add_personality_quiz', 'Add Personality Quiz'),
(28, 1, 'add_poll', 'Add Poll'),
(29, 1, 'add_post', 'Add Post'),
(30, 1, 'add_posts_as_draft', 'Add Posts as Draft'),
(31, 1, 'add_question', 'Add Question'),
(32, 1, 'add_quiz', 'Add Quiz'),
(33, 1, 'add_reading_list', 'Add to Reading List'),
(34, 1, 'add_recipe', 'Add Recipe'),
(35, 1, 'add_recommended', 'Add to Recommended'),
(36, 1, 'add_result', 'Add Result'),
(37, 1, 'add_role', 'Add Role'),
(38, 1, 'add_slider', 'Add to Slider'),
(39, 1, 'add_sorted_list', 'Add Sorted List'),
(40, 1, 'add_table_of_contents', 'Add Table of Contents'),
(41, 1, 'add_tag', 'Add Tag'),
(42, 1, 'add_trivia_quiz', 'Add Trivia Quiz'),
(43, 1, 'add_user', 'Add User'),
(44, 1, 'add_video', 'Add Video'),
(45, 1, 'add_widget', 'Add Widget'),
(46, 1, 'admin', 'Admin'),
(47, 1, 'admin_panel', 'Admin Panel'),
(48, 1, 'admin_panel_link', 'Admin Panel Link'),
(49, 1, 'adsense_activation_code', 'AdSense Activation Code'),
(50, 1, 'advanced', 'Advanced'),
(51, 1, 'ad_size', 'Ad Size'),
(52, 1, 'ad_space', 'Ad Space'),
(53, 1, 'ad_spaces', 'Ad Spaces'),
(54, 1, 'ad_space_header', 'Header'),
(55, 1, 'ad_space_index_bottom', 'Index (Bottom)'),
(56, 1, 'ad_space_index_top', 'Index (Top)'),
(57, 1, 'ad_space_in_article', 'In-Article'),
(58, 1, 'ad_space_paragraph_exp', 'The ad will be displayed after the paragraph number you selected'),
(59, 1, 'ad_space_posts_bottom', 'Posts (Bottom)'),
(60, 1, 'ad_space_posts_exp', 'This ad will be displayed on Posts, Category, Profile, Tag, Search and Profile pages'),
(61, 1, 'ad_space_posts_top', 'Posts (Top)'),
(62, 1, 'ad_space_post_bottom', 'Post Details (Bottom)'),
(63, 1, 'ad_space_post_top', 'Post Details (Top)'),
(64, 1, 'ago', 'ago'),
(65, 1, 'ai_content_creator', 'AI Content Creator'),
(66, 1, 'ai_writer', 'AI Writer'),
(67, 1, 'album', 'Album'),
(68, 1, 'albums', 'Albums'),
(69, 1, 'album_cover', 'Album Cover'),
(70, 1, 'album_name', 'Album Name'),
(71, 1, 'all', 'All'),
(72, 1, 'allowed_file_extensions', 'Allowed File Extensions'),
(73, 1, 'all_permissions', 'All Permissions'),
(74, 1, 'all_posts', 'All Posts'),
(75, 1, 'all_time', 'All Time'),
(76, 1, 'all_users_can_vote', 'All Users Can Vote'),
(77, 1, 'always', 'Always'),
(78, 1, 'amount', 'Amount'),
(79, 1, 'angry', 'Angry'),
(80, 1, 'answers', 'Answers'),
(81, 1, 'answer_format', 'Answer Format'),
(82, 1, 'answer_text', 'Answer Text'),
(83, 1, 'api_key', 'API Key'),
(84, 1, 'approve', 'Approve'),
(85, 1, 'approved_comments', 'Approved Comments'),
(86, 1, 'approve_added_user_posts', 'Approve Added User Posts'),
(87, 1, 'approve_updated_user_posts', 'Approve Updated User Posts'),
(88, 1, 'app_id', 'App ID'),
(89, 1, 'app_name', 'Application Name'),
(90, 1, 'app_secret', 'App Secret'),
(91, 1, 'April', 'Apr'),
(92, 1, 'article', 'Article'),
(93, 1, 'article_post_exp', 'An article with images and embed videos'),
(94, 1, 'audio', 'Audio'),
(95, 1, 'audios', 'Audios'),
(96, 1, 'audios_exp', 'Select your audios and create your playlist'),
(97, 1, 'audio_download_button', 'Audio Download Button'),
(98, 1, 'audio_post_exp', 'Upload audios and create playlist'),
(99, 1, 'August', 'Aug'),
(100, 1, 'author', 'Author'),
(101, 1, 'automatically_calculated', 'Automatically Calculated'),
(102, 1, 'auto_post_deletion', 'Auto Post Deletion'),
(103, 1, 'auto_update', 'Auto Update'),
(104, 1, 'avatar', 'Avatar'),
(105, 1, 'aws_key', 'AWS Access Key'),
(106, 1, 'aws_secret', 'AWS Secret Key'),
(107, 1, 'aws_storage', 'AWS S3 Storage'),
(108, 1, 'back', 'Back'),
(109, 1, 'balance', 'Balance'),
(110, 1, 'bank_account_holder_name', 'Bank Account Holder\'s Name'),
(111, 1, 'bank_branch_city', 'Bank Branch City'),
(112, 1, 'bank_branch_country', 'Bank Branch Country'),
(113, 1, 'bank_name', 'Bank Name'),
(114, 1, 'banned', 'Banned'),
(115, 1, 'banner', 'Banner'),
(116, 1, 'banner_desktop', 'Desktop Banner'),
(117, 1, 'banner_desktop_exp', 'This ad will be displayed on screens larger than 992px'),
(118, 1, 'banner_mobile', 'Mobile Banner'),
(119, 1, 'banner_mobile_exp', 'This ad will be displayed on screens smaller than 992px'),
(120, 1, 'ban_user', 'Ban User'),
(121, 1, 'bitcoin', 'Bitcoin'),
(122, 1, 'bitcoin_address', 'Bitcoin Address'),
(123, 1, 'block_color', 'Top Header and Block Heads Color'),
(124, 1, 'breaking', 'Breaking'),
(125, 1, 'breaking_news', 'Breaking News'),
(126, 1, 'browse_files', 'Browse Files'),
(127, 1, 'btn_goto_home', 'Go Back to the Homepage'),
(128, 1, 'btn_reply', 'Reply'),
(129, 1, 'btn_send', 'Send'),
(130, 1, 'btn_submit', 'Submit'),
(131, 1, 'bucket_name', 'Bucket Name'),
(132, 1, 'bulk_post_upload', 'Bulk Post Upload'),
(133, 1, 'bulk_post_upload_exp', 'You can add your posts with a CSV file from this section'),
(134, 1, 'bulk_post_upload_for_authors', 'Bulk Post Upload for Authors'),
(135, 1, 'by_date', 'by Date'),
(136, 1, 'by_featured_order', 'by Featured Order'),
(137, 1, 'by_slider_order', 'by Slider Order'),
(138, 1, 'cache_refresh_time', 'Cache Refresh Time (Minute)'),
(139, 1, 'cache_refresh_time_exp', 'After this time, your cache files will be refreshed.'),
(140, 1, 'cache_system', 'Cache System'),
(141, 1, 'cancel', 'Cancel'),
(142, 1, 'categories', 'Categories'),
(143, 1, 'category', 'Category'),
(144, 1, 'category_block_style', 'Category Block Style'),
(145, 1, 'category_ids_list', 'Category Ids list'),
(146, 1, 'category_name', 'Category Name'),
(147, 1, 'category_select_widget', 'Select the widgets you want to show in the sidebar'),
(148, 1, 'change', 'Change'),
(149, 1, 'change_avatar', 'Change Avatar'),
(150, 1, 'change_favicon', 'Change favicon'),
(151, 1, 'change_logo', 'Change logo'),
(152, 1, 'change_password', 'Change Password'),
(153, 1, 'change_user_role', 'Change User Role'),
(154, 1, 'choose_post_format', 'Choose a Post Format'),
(155, 1, 'circle', 'Circle'),
(156, 1, 'city', 'City'),
(157, 1, 'client_id', 'Client ID'),
(158, 1, 'client_secret', 'Client Secret'),
(159, 1, 'close', 'Close'),
(160, 1, 'color', 'Color'),
(161, 1, 'color_code', 'Color Code'),
(162, 1, 'comment', 'Comment'),
(163, 1, 'comments', 'Comments'),
(164, 1, 'comments_contact', 'Comments & Contact Messages'),
(165, 1, 'comment_approval_system', 'Comment Approval System'),
(166, 1, 'comment_system', 'Comment System'),
(167, 1, 'completed', 'Completed'),
(168, 1, 'confirmed', 'Confirmed'),
(169, 1, 'confirm_album', 'Are you sure you want to delete this album?'),
(170, 1, 'confirm_answer', 'Are you sure you want to delete this answer?'),
(171, 1, 'confirm_ban', 'Are you sure you want to ban this user?'),
(172, 1, 'confirm_category', 'Are you sure you want to delete this category?'),
(173, 1, 'confirm_comment', 'Are you sure you want to delete this comment?'),
(174, 1, 'confirm_comments', 'Are you sure you want to delete selected comments?'),
(175, 1, 'confirm_image', 'Are you sure you want to delete this image?'),
(176, 1, 'confirm_item', 'Are you sure you want to delete this item?'),
(177, 1, 'confirm_language', 'Are you sure you want to delete this language?'),
(178, 1, 'confirm_link', 'Are you sure you want to delete this link?'),
(179, 1, 'confirm_message', 'Are you sure you want to delete this message?'),
(180, 1, 'confirm_messages', 'Are you sure you want to delete selected messages?'),
(181, 1, 'confirm_page', 'Are you sure you want to delete this page?'),
(182, 1, 'confirm_password', 'Confirm Password'),
(183, 1, 'confirm_poll', 'Are you sure you want to delete this poll?'),
(184, 1, 'confirm_post', 'Are you sure you want to delete this post?'),
(185, 1, 'confirm_posts', 'Are you sure you want to delete selected posts?'),
(186, 1, 'confirm_question', 'Are you sure you want to delete this question?'),
(187, 1, 'confirm_record', 'Are you sure you want to delete this record?'),
(188, 1, 'confirm_result', 'Are you sure you want to delete this result?'),
(189, 1, 'confirm_rss', 'Are you sure you want to delete this feed?'),
(190, 1, 'confirm_user', 'Are you sure you want to delete this user?'),
(191, 1, 'confirm_user_email', 'Confirm User Email'),
(192, 1, 'confirm_widget', 'Are you sure you want to delete this widget?'),
(193, 1, 'confirm_your_email', 'Confirm Your Email'),
(194, 1, 'connect_with_facebook', 'Connect with Facebook'),
(195, 1, 'connect_with_google', 'Connect with Google'),
(196, 1, 'connect_with_vk', 'Connect with VK'),
(197, 1, 'contact', 'Contact'),
(198, 1, 'contact_message', 'Contact Message'),
(199, 1, 'contact_messages', 'Contact Messages'),
(200, 1, 'contact_messages_will_send', 'Contact messages will be sent to this email.'),
(201, 1, 'contact_settings', 'Contact Settings'),
(202, 1, 'contact_text', 'Contact Text'),
(203, 1, 'content', 'Content'),
(204, 1, 'cookies_warning', 'Cookies Warning'),
(205, 1, 'cookie_prefix', 'Cookie Prefix'),
(206, 1, 'cook_time', 'Cook Time'),
(207, 1, 'copyright', 'Copyright'),
(208, 1, 'correct', 'Correct'),
(209, 1, 'correct_answer', 'Correct Answer'),
(210, 1, 'country', 'Country'),
(211, 1, 'create_account', 'Create an Account'),
(212, 1, 'create_ad_exp', 'If you don\'t have an ad code, you can create an ad code by selecting an image and adding an URL'),
(213, 1, 'currency', 'Currency'),
(214, 1, 'currency_format', 'Currency Format'),
(215, 1, 'currency_name', 'Currency Name'),
(216, 1, 'currency_symbol', 'Currency Symbol'),
(217, 1, 'currency_symbol_format', 'Currency Symbol Format'),
(218, 1, 'custom', 'Custom'),
(219, 1, 'custom_footer_codes', 'Custom Footer Codes'),
(220, 1, 'custom_footer_codes_exp', 'These codes will be added to the footer of the site.'),
(221, 1, 'custom_header_codes', 'Custom Header Codes'),
(222, 1, 'custom_header_codes_exp', 'These codes will be added to the header of the site.'),
(223, 1, 'daily', 'Daily'),
(224, 1, 'dark_mode', 'Dark Mode'),
(225, 1, 'dashboard', 'Dashboard'),
(226, 1, 'data_type', 'Data Type'),
(227, 1, 'date', 'Date'),
(228, 1, 'date_added', 'Date Added'),
(229, 1, 'date_publish', 'Date Published'),
(230, 1, 'day', 'day'),
(231, 1, 'days', 'days'),
(232, 1, 'days_remaining', 'Days Remaining'),
(233, 1, 'December', 'Dec'),
(234, 1, 'default', 'Default'),
(235, 1, 'default_language', 'Default Language'),
(236, 1, 'delete', 'Delete'),
(237, 1, 'delete_account', 'Delete Account'),
(238, 1, 'delete_account_confirm', 'Deleting your account is permanent and will remove all content including comments, avatars and profile settings. Are you sure you want to delete your account?'),
(239, 1, 'delete_all_posts', 'Delete All Posts'),
(240, 1, 'delete_images_with_post', 'Delete Images Along with Post'),
(241, 1, 'delete_only_rss_posts', 'Delete only RSS Posts'),
(242, 1, 'delete_reading_list', 'Remove from Reading List'),
(243, 1, 'description', 'Description'),
(244, 1, 'difficulty', 'Difficulty'),
(245, 1, 'directions', 'Directions'),
(246, 1, 'disable', 'Disable'),
(247, 1, 'disable_reward_system', 'Disable Reward System'),
(248, 1, 'discord', 'Discord'),
(249, 1, 'dislike', 'Dislike'),
(250, 1, 'distribute_only_post_summary', 'Distribute only Post Summary'),
(251, 1, 'distribute_post_content', 'Distribute Post Content'),
(252, 1, 'documentation', 'Documentation'),
(253, 1, 'dont_add_menu', 'Don\'t Add to Menu'),
(254, 1, 'dont_want_receive_emails', 'Don\'t want receive these emails?'),
(255, 1, 'download', 'Download'),
(256, 1, 'download_button', 'Download Button'),
(257, 1, 'download_csv_example', 'Download CSV Example'),
(258, 1, 'download_csv_template', 'Download CSV Template'),
(259, 1, 'download_database_backup', 'Download Database Backup'),
(260, 1, 'download_images_my_server', 'Download Images to My Server'),
(261, 1, 'drafts', 'Drafts'),
(262, 1, 'drag_drop_files_here', 'Drag and drop files here or'),
(263, 1, 'drag_drop_file_here', 'Drag and drop file here or'),
(264, 1, 'earnings', 'Earnings'),
(265, 1, 'easy', 'Easy'),
(266, 1, 'edit', 'Edit'),
(267, 1, 'edited', 'Edited'),
(268, 1, 'edit_phrases', 'Edit Phrases'),
(269, 1, 'edit_role', 'Edit Role'),
(270, 1, 'edit_translations', 'Edit Translations'),
(271, 1, 'email', 'Email'),
(272, 1, 'email_reset_password', 'Please click on the button below to reset your password.'),
(273, 1, 'email_settings', 'Email Settings'),
(274, 1, 'email_status', 'Email Status'),
(275, 1, 'email_verification', 'Email Verification'),
(276, 1, 'embed_media', 'Embed Media'),
(277, 1, 'emoji_reactions', 'Emoji Reactions'),
(278, 1, 'enable', 'Enable'),
(279, 1, 'enable_reward_system', 'Enable Reward System'),
(280, 1, 'encryption', 'Encryption'),
(281, 1, 'enter_2_characters', 'Enter at least 2 characters'),
(282, 1, 'enter_email_address', 'Enter your email address'),
(283, 1, 'enter_new_password', 'Enter your new password'),
(284, 1, 'enter_topic', 'Enter topic'),
(285, 1, 'enter_url', 'Enter URL'),
(286, 1, 'example', 'Example'),
(287, 1, 'export', 'Export'),
(288, 1, 'facebook', 'Facebook'),
(289, 1, 'facebook_comments', 'Facebook Comments'),
(290, 1, 'facebook_comments_code', 'Facebook Comments Plugin Code'),
(291, 1, 'favicon', 'Favicon'),
(292, 1, 'featured', 'Featured'),
(293, 1, 'featured_order', 'Featured Order'),
(294, 1, 'featured_posts', 'Featured Posts'),
(295, 1, 'February', 'Feb'),
(296, 1, 'feed', 'Feed'),
(297, 1, 'feed_name', 'Feed Name'),
(298, 1, 'feed_url', 'Feed URL'),
(299, 1, 'field', 'Field'),
(300, 1, 'files', 'Files'),
(301, 1, 'files_exp', 'Downloadable additional files (.pdf, .docx, .zip etc..)'),
(302, 1, 'file_extensions', 'File Extensions'),
(303, 1, 'file_manager', 'File Manager'),
(304, 1, 'file_upload', 'File Upload'),
(305, 1, 'filter', 'Filter'),
(306, 1, 'folder_name', 'Folder Name'),
(307, 1, 'follow', 'Follow'),
(308, 1, 'followers', 'Followers'),
(309, 1, 'following', 'Following'),
(310, 1, 'fonts', 'Fonts'),
(311, 1, 'font_family', 'Font Family'),
(312, 1, 'font_settings', 'Font Settings'),
(313, 1, 'font_source', 'Font Source'),
(314, 1, 'footer', 'Footer'),
(315, 1, 'footer_about_section', 'Footer About Section'),
(316, 1, 'footer_follow', 'Social Media'),
(317, 1, 'forgot_password', 'Forgot Password'),
(318, 1, 'form_validation_is_unique', 'The {field} field must contain a unique value.'),
(319, 1, 'form_validation_matches', 'The {field} field does not match the {param} field.'),
(320, 1, 'form_validation_max_length', 'The {field} field cannot exceed {param} characters in length.'),
(321, 1, 'form_validation_min_length', 'The {field} field must be at least {param} characters in length.'),
(322, 1, 'form_validation_required', 'The {field} field is required.'),
(323, 1, 'frequency', 'Frequency'),
(324, 1, 'frequency_exp', 'This value indicates how frequently the content at a particular URL is likely to change'),
(325, 1, 'full_name', 'Full Name'),
(326, 1, 'funny', 'Funny'),
(327, 1, 'gallery', 'Gallery'),
(328, 1, 'gallery_albums', 'Gallery Albums'),
(329, 1, 'gallery_categories', 'Gallery Categories'),
(330, 1, 'gallery_post', 'Gallery Post'),
(331, 1, 'gallery_post_exp', 'A collection of images'),
(332, 1, 'gallery_post_items', 'Gallery Post Items'),
(333, 1, 'general', 'General'),
(334, 1, 'general_settings', 'General Settings'),
(335, 1, 'generate', 'Generate'),
(336, 1, 'generated_sitemaps', 'Generated Sitemaps'),
(337, 1, 'generated_text', 'Generated Text'),
(338, 1, 'generate_feed_url', 'Generate Feed URL'),
(339, 1, 'generate_keywords_from_title', 'Generate Keywords from Title'),
(340, 1, 'generate_sitemap', 'Generate Sitemap'),
(341, 1, 'generate_text', 'Generate Text'),
(342, 1, 'generating_text', 'Generating text...'),
(343, 1, 'get_video', 'Get Video'),
(344, 1, 'get_video_from_url', 'Get Video from URL'),
(345, 1, 'google', 'Google'),
(346, 1, 'google_analytics', 'Google Analytics'),
(347, 1, 'google_analytics_code', 'Google Analytics Code'),
(348, 1, 'google_indexing_api', 'Google Indexing API'),
(349, 1, 'google_news', 'Google News'),
(350, 1, 'google_news_cache_exp', 'This system uses cache system. So the records in your XML file will be automatically updated every 15 minutes.'),
(351, 1, 'google_news_exp', 'According to Google News rules, there can be a maximum of 1000 publications in an XML file. Therefore, it is not recommended to increase this limit.'),
(352, 1, 'google_recaptcha', 'Google reCAPTCHA'),
(353, 1, 'height', 'Height'),
(354, 1, 'help_documents', 'Help Documents'),
(355, 1, 'help_documents_exp', 'You can use these documents to generate your CSV file'),
(356, 1, 'hide', 'Hide'),
(357, 1, 'hit', 'Hit'),
(358, 1, 'home', 'Home'),
(359, 1, 'homepage', 'Homepage'),
(360, 1, 'home_title', 'Home Title'),
(361, 1, 'horizontal', 'Horizontal'),
(362, 1, 'hour', 'hour'),
(363, 1, 'hourly', 'Hourly'),
(364, 1, 'hours', 'hours'),
(365, 1, 'human_verification', 'Human Verification'),
(366, 1, 'human_verification_exp', 'Validate user activity through mouse movements, scrolling, and time spent on the page to ensure genuine interaction and prevent bots.'),
(367, 1, 'iban', 'IBAN'),
(368, 1, 'iban_long', 'International Bank Account Number'),
(369, 1, 'id', 'Id'),
(370, 1, 'image', 'Image'),
(371, 1, 'images', 'Images'),
(372, 1, 'image_description', 'Image Description'),
(373, 1, 'image_file_format', 'Image File Format'),
(374, 1, 'image_for_video', 'Image for video'),
(375, 1, 'importing_posts', 'Importing posts...'),
(376, 1, 'import_language', 'Import Language'),
(377, 1, 'import_rss_feed', 'Import RSS Feed'),
(378, 1, 'inactive', 'Inactive'),
(379, 1, 'index', 'Index'),
(380, 1, 'info_about_recipe', 'Information About the Recipe'),
(381, 1, 'ingredient', 'Ingredient'),
(382, 1, 'ingredients', 'Ingredients'),
(383, 1, 'ingredient_ex', 'Example: 1 tablespoon olive oil'),
(384, 1, 'instagram', 'Instagram'),
(385, 1, 'insufficient_balance', 'Insufficient balance!'),
(386, 1, 'intermediate', 'Intermediate'),
(387, 1, 'invalid', 'Invalid!'),
(388, 1, 'invalid_feed_url', 'Invalid feed URL!'),
(389, 1, 'invalid_file_type', 'Invalid file type!'),
(390, 1, 'invalid_url', 'Invalid URL!'),
(391, 1, 'invalid_withdrawal_amount', 'Invalid withdrawal amount!'),
(392, 1, 'ip_address', 'Ip Address'),
(393, 1, 'item_order', 'Item Order'),
(394, 1, 'January', 'Jan'),
(395, 1, 'join_newsletter', 'Join Our Newsletter'),
(396, 1, 'json_language_file', 'JSON Language File'),
(397, 1, 'July', 'Jul'),
(398, 1, 'June', 'Jun'),
(399, 1, 'just_now', 'Just Now'),
(400, 1, 'keywords', 'Keywords'),
(401, 1, 'label', 'Label'),
(402, 1, 'language', 'Language'),
(403, 1, 'languages', 'Languages'),
(404, 1, 'language_code', 'Language Code'),
(405, 1, 'language_name', 'Language Name'),
(406, 1, 'language_settings', 'Language Settings'),
(407, 1, 'last_comments', 'Latest Comments'),
(408, 1, 'last_contact_messages', 'Latest Contact Messages'),
(409, 1, 'last_modification', 'Last Modification'),
(410, 1, 'last_modification_exp', 'The time the URL was last modified'),
(411, 1, 'last_seen', 'Last seen:'),
(412, 1, 'latest_posts', 'Latest Posts'),
(413, 1, 'latest_users', 'Latest Users'),
(414, 1, 'leave_message', 'Send a Message'),
(415, 1, 'leave_reply', 'Leave a Reply'),
(416, 1, 'leave_your_comment', 'Leave your comment...'),
(417, 1, 'left', 'Left'),
(418, 1, 'left_to_right', 'Left to Right'),
(419, 1, 'length_of_text', 'Length of Text'),
(420, 1, 'level_1', 'Level 1'),
(421, 1, 'level_2', 'Level 2'),
(422, 1, 'level_3', 'Level 3'),
(423, 1, 'like', 'Like'),
(424, 1, 'limit', 'Limit'),
(425, 1, 'link', 'Link'),
(426, 1, 'linkedin', 'Linkedin'),
(427, 1, 'link_list_style', 'Link List Style'),
(428, 1, 'link_type', 'Link Type'),
(429, 1, 'load_more', 'Load More'),
(430, 1, 'load_more_comments', 'Load More Comments'),
(431, 1, 'local', 'Local'),
(432, 1, 'local_storage', 'Local Storage'),
(433, 1, 'location', 'Location'),
(434, 1, 'login', 'Login'),
(435, 1, 'login_error', 'Wrong username or password!'),
(436, 1, 'logo', 'Logo'),
(437, 1, 'logout', 'Logout'),
(438, 1, 'logo_email', 'Logo Email'),
(439, 1, 'logo_footer', 'Logo Footer'),
(440, 1, 'logo_size', 'Logo Size'),
(441, 1, 'long', 'Long'),
(442, 1, 'love', 'Love'),
(443, 1, 'mail', 'Mail'),
(444, 1, 'mailjet_email_address', 'Mailjet Email Address'),
(445, 1, 'mailjet_email_address_exp', 'The address you created your Mailjet account with'),
(446, 1, 'mail_host', 'Mail Host'),
(447, 1, 'mail_is_being_sent', 'Mail is being sent. Please do not close this page until the process is finished!'),
(448, 1, 'mail_password', 'Mail Password'),
(449, 1, 'mail_port', 'Mail Port'),
(450, 1, 'mail_protocol', 'Mail Protocol'),
(451, 1, 'mail_service', 'Mail Service'),
(452, 1, 'mail_title', 'Mail Title'),
(453, 1, 'mail_username', 'Mail Username'),
(454, 1, 'maintenance_mode', 'Maintenance Mode'),
(455, 1, 'main_menu', 'Main Menu'),
(456, 1, 'main_navigation', 'MAIN NAVIGATION'),
(457, 1, 'main_post_image', 'Main post image'),
(458, 1, 'manage_all_posts', 'Manage All Posts'),
(459, 1, 'manage_tags', 'Manage Tags'),
(460, 1, 'March', 'Mar'),
(461, 1, 'max', 'Max'),
(462, 1, 'May', 'May'),
(463, 1, 'medium', 'Medium'),
(464, 1, 'mega_menu_color', 'Mega Menu Color'),
(465, 1, 'member_since', 'Member since'),
(466, 1, 'menu_limit', 'Menu Limit '),
(467, 1, 'message', 'Message'),
(468, 1, 'message_ban_error', 'Your account has been banned!'),
(469, 1, 'message_change_password_error', 'There was a problem changing your password!'),
(470, 1, 'message_change_password_success', 'Your password has been successfully changed!'),
(471, 1, 'message_contact_error', 'There was a problem sending your message!'),
(472, 1, 'message_contact_success', 'Your message has been successfully sent!'),
(473, 1, 'message_email_unique_error', 'The email has already been taken.'),
(474, 1, 'message_invalid_email', 'Invalid email address!'),
(475, 1, 'message_newsletter_error', 'Your email address is already registered!'),
(476, 1, 'message_newsletter_success', 'Your email address has been successfully added!'),
(477, 1, 'message_page_auth', 'You must be logged in to view this page!'),
(478, 1, 'message_post_auth', 'You must be logged in to view this post!'),
(479, 1, 'message_profile_success', 'Your profile has been successfully updated!'),
(480, 1, 'message_register_error', 'There was a problem during registration. Please try again!'),
(481, 1, 'meta_tag', 'Meta Tag'),
(482, 1, 'min', 'Min'),
(483, 1, 'minute', 'minute'),
(484, 1, 'minutes', 'minutes'),
(485, 1, 'minute_short', 'min'),
(486, 1, 'min_mouse_movements', 'Minimum Mouse Movements'),
(487, 1, 'min_poyout_amount', 'Minimum payout amount'),
(488, 1, 'min_poyout_amounts', 'Minimum Payout Amounts'),
(489, 1, 'min_scroll_movements', 'Minimum Scroll Movements'),
(490, 1, 'min_time_spent_on_page', 'Minimum Time Spent on the Page (Seconds)'),
(491, 1, 'model', 'Model'),
(492, 1, 'month', 'month'),
(493, 1, 'monthly', 'Monthly'),
(494, 1, 'months', 'months'),
(495, 1, 'more', 'More'),
(496, 1, 'more_info', 'More info'),
(497, 1, 'more_main_images', 'More main images (slider will be active)'),
(498, 1, 'most_viewed_posts', 'Most Viewed Posts'),
(499, 1, 'msg_added', 'Item successfully added!'),
(500, 1, 'msg_beforeunload', 'You have unsaved changes! Are you sure you want to leave this page?'),
(501, 1, 'msg_comment_approved', 'Comment successfully approved!'),
(502, 1, 'msg_comment_sent_successfully', 'Your comment has been sent. It will be published after being reviewed by the site management.'),
(503, 1, 'msg_confirmation_email', 'Please confirm your email address by clicking the button below.'),
(504, 1, 'msg_confirmed', 'Your email address has been successfully confirmed!'),
(505, 1, 'msg_confirmed_required', 'Please verify your email address!'),
(506, 1, 'msg_cron_feed', 'With this URL you can automatically update your feeds.'),
(507, 1, 'msg_cron_sitemap', 'With this URL you can automatically update your sitemap.'),
(508, 1, 'msg_deleted', 'Item successfully deleted!'),
(509, 1, 'msg_delete_album', 'Please delete categories belonging to this album first!'),
(510, 1, 'msg_delete_images', 'Please delete images belonging to this category first!'),
(511, 1, 'msg_delete_posts', 'Please delete posts belonging to this category first!'),
(512, 1, 'msg_delete_subcategories', 'Please delete subcategories belonging to this category first!'),
(513, 1, 'msg_delete_subpages', 'Please delete subpages/sublinks first!'),
(514, 1, 'msg_email_sent', 'Email successfully sent!'),
(515, 1, 'msg_error', 'An error occurred please try again!'),
(516, 1, 'msg_language_delete', 'Default language cannot be deleted!'),
(517, 1, 'msg_not_authorized', 'You are not authorized to perform this operation!'),
(518, 1, 'msg_page_delete', 'Default pages cannot be deleted!'),
(519, 1, 'msg_payout_added', 'Payout has been successfully added!'),
(520, 1, 'msg_recaptcha', 'Please confirm that you are not a robot!'),
(521, 1, 'msg_request_sent', 'The request has been sent successfully!'),
(522, 1, 'msg_reset_cache', 'All cache files have been deleted!'),
(523, 1, 'msg_rss_warning', 'If you chose to download the images to your server, adding posts will take more time and will use more resources. If you see any problems, increase \'max_execution_time\' and \'memory_limit\' values from your server settings.'),
(524, 1, 'msg_send_confirmation_email', 'A confirmation email has been sent to your email address for activation. Please confirm your account.'),
(525, 1, 'msg_slug_used', 'The slug you entered is being used by another user!'),
(526, 1, 'msg_tag_exists', 'This tag already exists!'),
(527, 1, 'msg_topic_empty', 'Topic cannot be empty!'),
(528, 1, 'msg_unsubscribe', 'You will no longer receive emails from us!'),
(529, 1, 'msg_updated', 'Changes successfully saved!'),
(530, 1, 'msg_username_unique_error', 'The username has already been taken.'),
(531, 1, 'msg_user_added', 'User successfully added!'),
(532, 1, 'msg_widget_delete', 'Default widgets cannot be deleted!'),
(533, 1, 'msg_wrong_password', 'Wrong Password!'),
(534, 1, 'multilingual_system', 'Multilingual System'),
(535, 1, 'musician', 'Musician'),
(536, 1, 'my_earnings', 'My Earnings'),
(537, 1, 'name', 'Name'),
(538, 1, 'navigation', 'Navigation'),
(539, 1, 'navigation_exp', 'You can manage the navigation by dragging and dropping menu items.'),
(540, 1, 'nav_drag_warning', 'You cannot drag a category below a page or a page below a category link!'),
(541, 1, 'never', 'Never'),
(542, 1, 'newsletter', 'Newsletter'),
(543, 1, 'newsletter_desc', 'Join our subscribers list to get the latest news, updates and special offers directly in your inbox'),
(544, 1, 'newsletter_email_error', 'Select email addresses that you want to send mail!'),
(545, 1, 'newsletter_popup', 'Newsletter Popup'),
(546, 1, 'newsletter_send_many_exp', 'Some servers do not allow mass mailing. Therefore, instead of sending your mails to all subscribers at once, you can send them part by part (Example: 50 subscribers at once). If your mail server stops sending mail, the sending process will also stop.'),
(547, 1, 'new_password', 'New Password'),
(548, 1, 'new_payout_request', 'New Payout Request'),
(549, 1, 'next', 'Next'),
(550, 1, 'next_article', 'Next Article'),
(551, 1, 'next_video', 'Next Video'),
(552, 1, 'no', 'No'),
(553, 1, 'none', 'None'),
(554, 1, 'November', 'Nov'),
(555, 1, 'no_records_found', 'No records found.'),
(556, 1, 'number', 'Number'),
(557, 1, 'number_of_correct_answers', 'Number of Correct Answers'),
(558, 1, 'number_of_correct_answers_range', 'The range of correct answers to show this result'),
(559, 1, 'number_of_days', 'Number of Days'),
(560, 1, 'number_of_days_exp', 'If you add 30 here, the system will delete posts older than 30 days'),
(561, 1, 'number_of_links_in_menu', 'The number of links that appear in the menu'),
(562, 1, 'number_of_posts_import', 'Number of Posts to Import'),
(563, 1, 'number_short_billion', 'b'),
(564, 1, 'number_short_million', 'm'),
(565, 1, 'number_short_thousand', 'k'),
(566, 1, 'nutritional_ex', 'Example: Protein 34g'),
(567, 1, 'nutritional_information', 'Nutritional Information\r\n'),
(568, 1, 'October', 'Oct'),
(569, 1, 'ok', 'OK'),
(570, 1, 'old_password', 'Old Password'),
(571, 1, 'online', 'online'),
(572, 1, 'only_registered', 'Only Registered'),
(573, 1, 'optional', 'Optional'),
(574, 1, 'optional_url', 'Optional URL'),
(575, 1, 'optional_url_name', 'Post Optional URL Button Name'),
(576, 1, 'options', 'Options'),
(577, 1, 'option_1', 'Option 1'),
(578, 1, 'option_10', 'Option 10'),
(579, 1, 'option_2', 'Option 2'),
(580, 1, 'option_3', 'Option 3'),
(581, 1, 'option_4', 'Option 4'),
(582, 1, 'option_5', 'Option 5'),
(583, 1, 'option_6', 'Option 6'),
(584, 1, 'option_7', 'Option 7'),
(585, 1, 'option_8', 'Option 8'),
(586, 1, 'option_9', 'Option 9'),
(587, 1, 'or', 'or'),
(588, 1, 'order', 'Menu Order'),
(589, 1, 'order_1', 'Order'),
(590, 1, 'or_login_with_email', 'Or login with email'),
(591, 1, 'or_register_with_email', 'Or register with email'),
(592, 1, 'page', 'Page'),
(593, 1, 'pages', 'Pages'),
(594, 1, 'pageviews', 'Pageviews'),
(595, 1, 'page_not_found', 'Page not found'),
(596, 1, 'page_not_found_sub', 'The page you are looking for doesn\'t exist.'),
(597, 1, 'page_type', 'Page Type'),
(598, 1, 'pagination_number_posts', 'Number of Posts Per Page (Pagination)'),
(599, 1, 'panel', 'Panel'),
(600, 1, 'paragraph', 'Paragraph'),
(601, 1, 'parent_category', 'Parent Category'),
(602, 1, 'parent_link', 'Parent Link'),
(603, 1, 'password', 'Password'),
(604, 1, 'paste_ad_code', 'Ad Code'),
(605, 1, 'paste_ad_url', 'Ad URL'),
(606, 1, 'payouts', 'Payouts'),
(607, 1, 'payout_method', 'Payout Method'),
(608, 1, 'payout_methods', 'Payout Methods'),
(609, 1, 'paypal', 'PayPal'),
(610, 1, 'paypal_email_address', 'PayPal Email Address'),
(611, 1, 'pending', 'Pending'),
(612, 1, 'pending_comments', 'Pending Comments'),
(613, 1, 'pending_posts', 'Pending Posts'),
(614, 1, 'permissions', 'Permissions'),
(615, 1, 'personality_quiz', 'Personality Quiz'),
(616, 1, 'personality_quiz_exp', 'Quizzes with custom results'),
(617, 1, 'personal_website_url', 'Personal Website URL'),
(618, 1, 'phone', 'Phone'),
(619, 1, 'phrase', 'Phrase'),
(620, 1, 'phrases', 'Phrases'),
(621, 1, 'pinterest', 'Pinterest'),
(622, 1, 'placeholder_search', 'Search...'),
(623, 1, 'play_again', 'Play Again'),
(624, 1, 'play_list_empty', 'Playlist is empty.'),
(625, 1, 'please_select_option', 'Please select an option!'),
(626, 1, 'poll', 'Poll'),
(627, 1, 'polls', 'Polls'),
(628, 1, 'poll_exp', 'Get user opinions about something'),
(629, 1, 'popular_posts', 'Popular Posts'),
(630, 1, 'post', 'Post'),
(631, 1, 'postcode', 'Postcode'),
(632, 1, 'posts', 'Posts'),
(633, 1, 'post_comment', 'Post Comment'),
(634, 1, 'post_details', 'Post Details'),
(635, 1, 'post_formats', 'Post Formats'),
(636, 1, 'post_options', 'Post Options'),
(637, 1, 'post_owner', 'Post Owner'),
(638, 1, 'post_tags', 'Tags:'),
(639, 1, 'post_type', 'Post Type'),
(640, 1, 'post_url_structure', 'Post URL Structure'),
(641, 1, 'post_url_structure_exp', 'Changing the URL structure will not affect old records.'),
(642, 1, 'post_url_structure_slug', 'Use Slug in URLs'),
(643, 1, 'post_url_structur_id', 'Use ID Numbers in URLs'),
(644, 1, 'preferences', 'Preferences'),
(645, 1, 'prep_time', 'Prep Time'),
(646, 1, 'preview', 'Preview'),
(647, 1, 'previous', 'Previous'),
(648, 1, 'previous_article', 'Previous Article'),
(649, 1, 'previous_video', 'Previous Video'),
(650, 1, 'primary_font', 'Primary Font (Main)'),
(651, 1, 'priority', 'Priority'),
(652, 1, 'priority_exp', 'The priority of a particular URL relative to other pages on the same site'),
(653, 1, 'profile', 'Profile'),
(654, 1, 'progressive_web_app', 'Progressive Web App (PWA)'),
(655, 1, 'publish', 'Publish'),
(656, 1, 'pwa_logo', 'PWA Logo'),
(657, 1, 'question', 'Question'),
(658, 1, 'questions', 'Questions'),
(659, 1, 'quiz_images', 'Quiz Images'),
(660, 1, 'random_posts', 'Random Posts'),
(661, 1, 'reading_list', 'Reading List'),
(662, 1, 'read_more_button_text', 'Read More Button Text'),
(663, 1, 'recently_added_comments', 'Recently added comments'),
(664, 1, 'recently_added_contact_messages', 'Recently added contact messages'),
(665, 1, 'recently_added_unapproved_comments', 'Recently added unapproved comments'),
(666, 1, 'recently_registered_users', 'Recently registered users'),
(667, 1, 'recipe', 'Recipe'),
(668, 1, 'recipe_exp', 'A list of ingredients and directions for cooking'),
(669, 1, 'recipe_video', 'Recipe video'),
(670, 1, 'recommended', 'Recommended'),
(671, 1, 'recommended_posts', 'Recommended Posts'),
(672, 1, 'redirect_rss_posts_to_original', 'Redirect RSS Posts to the Original Site'),
(673, 1, 'refresh', 'Refresh'),
(674, 1, 'refresh_cache_database_changes', 'Refresh Cache Files When Database Changes'),
(675, 1, 'regenerate', 'Regenerate'),
(676, 1, 'region_code', 'Region Code'),
(677, 1, 'register', 'Register'),
(678, 1, 'registered_emails', 'Registered Emails'),
(679, 1, 'registered_users_can_vote', 'Only Registered Users Can Vote'),
(680, 1, 'registration_system', 'Registration System'),
(681, 1, 'related_posts', 'Related Posts'),
(682, 1, 'related_videos', 'Related Videos'),
(683, 1, 'remove_ban', 'Remove Ban'),
(684, 1, 'remove_breaking', 'Remove from Breaking'),
(685, 1, 'remove_featured', 'Remove from Featured'),
(686, 1, 'remove_recommended', 'Remove from Recommended'),
(687, 1, 'remove_slider', 'Remove from Slider'),
(688, 1, 'reply_to', 'Reply-To'),
(689, 1, 'required', 'Required'),
(690, 1, 'resend_activation_email', 'Resend Activation Email'),
(691, 1, 'reset', 'Reset'),
(692, 1, 'reset_cache', 'Reset Cache'),
(693, 1, 'reset_password', 'Reset Password'),
(694, 1, 'reset_password_error', 'We can\'t find a user with that e-mail address!'),
(695, 1, 'reset_password_success', 'We\'ve sent an email for resetting your password to your email address. Please check your email for next steps.'),
(696, 1, 'result', 'Result'),
(697, 1, 'results', 'Results'),
(698, 1, 'reward_amount', 'Reward Amount for 1000 Pageviews'),
(699, 1, 'reward_system', 'Reward System'),
(700, 1, 'right', 'Right'),
(701, 1, 'right_to_left', 'Right to Left'),
(702, 1, 'role', 'Role'),
(703, 1, 'roles', 'Roles'),
(704, 1, 'roles_permissions', 'Roles & Permissions'),
(705, 1, 'role_name', 'Role Name'),
(706, 1, 'route_settings', 'Route Settings'),
(707, 1, 'route_settings_warning', 'You cannot use special characters in routes. If your language contains special characters, please be careful when editing routes. If you enter an invalid route, you will not be able to access the related page.'),
(708, 1, 'rss', 'RSS'),
(709, 1, 'rss_content', 'RSS Content'),
(710, 1, 'rss_feeds', 'RSS Feeds'),
(711, 1, 'sad', 'Sad'),
(712, 1, 'save', 'Save'),
(713, 1, 'save_changes', 'Save Changes'),
(714, 1, 'save_draft', 'Save as Draft'),
(715, 1, 'scheduled_post', 'Scheduled Post'),
(716, 1, 'scheduled_posts', 'Scheduled Posts'),
(717, 1, 'search', 'Search'),
(718, 1, 'searching', 'Searching...'),
(719, 1, 'search_in_post_content', 'Search in Post Content'),
(720, 1, 'search_noresult', 'No results found.'),
(721, 1, 'secondary_font', 'Secondary Font (Titles)'),
(722, 1, 'secret_key', 'Secret Key'),
(723, 1, 'secure_key', 'Secure Key'),
(724, 1, 'select', 'Select'),
(725, 1, 'select_ad_spaces', 'Select Ad Space'),
(726, 1, 'select_an_option', 'Select an option'),
(727, 1, 'select_audio', 'Select Audio'),
(728, 1, 'select_a_result', 'Select a result'),
(729, 1, 'select_category', 'Select a category'),
(730, 1, 'select_file', 'Select File'),
(731, 1, 'select_image', 'Select Image'),
(732, 1, 'select_multiple_images', 'You can select multiple images.'),
(733, 1, 'select_video', 'Select Video'),
(734, 1, 'send_contact_to_mail', 'Send Contact Messages to Email Address'),
(735, 1, 'send_email', 'Send Email'),
(736, 1, 'send_email_registered', 'Send Email to Registered Emails'),
(737, 1, 'send_email_subscriber', 'Send Email to Subscriber'),
(738, 1, 'send_email_subscribers', 'Send Email to Subscribers'),
(739, 1, 'send_test_email', 'Send Test Email'),
(740, 1, 'send_test_email_exp', 'You can send a test mail to check if your mail server is working.'),
(741, 1, 'seo_options', 'Seo options'),
(742, 1, 'seo_tools', 'SEO Tools'),
(743, 1, 'September', 'Sep'),
(744, 1, 'serving', 'Serving'),
(745, 1, 'settings', 'Settings'),
(746, 1, 'settings_language', 'Settings Language'),
(747, 1, 'set_as_album_cover', 'Set as Album Cover'),
(748, 1, 'set_as_default', 'Set as Default'),
(749, 1, 'set_payout_account', 'Set Payout Account'),
(750, 1, 'share', 'Share'),
(751, 1, 'shared', 'Shared'),
(752, 1, 'short', 'Short'),
(753, 1, 'short_form', 'Short Form'),
(754, 1, 'show', 'Show'),
(755, 1, 'show_all_files', 'Show all Files'),
(756, 1, 'show_breadcrumb', 'Show Breadcrumb'),
(757, 1, 'show_cookies_warning', 'Show Cookies Warning'),
(758, 1, 'show_email_on_profile', 'Show Email on Profile Page'),
(759, 1, 'show_featured_section', 'Show Featured Section'),
(760, 1, 'show_images_from_original_source', 'Show Images from Original Source'),
(761, 1, 'show_item_numbers', 'Show Item Numbers in Post Details Page'),
(762, 1, 'show_latest_posts_homepage', 'Show Latest Posts on Homepage'),
(763, 1, 'show_latest_posts_on_featured', 'Show Latest Posts on Featured Posts'),
(764, 1, 'show_latest_posts_on_slider', 'Show Latest Posts on Slider'),
(765, 1, 'show_list_style_post_text', 'Show List Style in Post Text'),
(766, 1, 'show_news_ticker', 'Show News Ticker'),
(767, 1, 'show_only_own_files', 'Show Only Users Own Files'),
(768, 1, 'show_only_registered', 'Show Only to Registered Users'),
(769, 1, 'show_on_homepage', 'Show on Homepage'),
(770, 1, 'show_on_menu', 'Show on Menu'),
(771, 1, 'show_post_author', 'Show Post Author'),
(772, 1, 'show_post_dates', 'Show Post Date'),
(773, 1, 'show_post_view_counts', 'Show Post View Count'),
(774, 1, 'show_read_more_button', 'Show Read More Button'),
(775, 1, 'show_right_column', 'Show Right Column'),
(776, 1, 'show_title', 'Show Title'),
(777, 1, 'show_user_email_profile', 'Show User\'s Email on Profile'),
(778, 1, 'sidebar', 'Sidebar'),
(779, 1, 'sitemap', 'Sitemap'),
(780, 1, 'sitemap_generate_exp', 'If your site has more than 49,000 links, the sitemap.xml file will be created in parts.'),
(781, 1, 'site_color', 'Site Color'),
(782, 1, 'site_description', 'Site Description'),
(783, 1, 'site_font', 'Site Font'),
(784, 1, 'site_key', 'Site Key'),
(785, 1, 'site_title', 'Site Title'),
(786, 1, 'slider', 'Slider'),
(787, 1, 'slider_order', 'Slider Order'),
(788, 1, 'slider_posts', 'Slider Posts'),
(789, 1, 'slug', 'Slug'),
(790, 1, 'slug_exp', 'If you leave it blank, it will be generated automatically.'),
(791, 1, 'smtp', 'SMTP'),
(792, 1, 'social_accounts', 'Social Accounts'),
(793, 1, 'social_login_settings', 'Social Login Settings'),
(794, 1, 'social_media_settings', 'Social Media Settings'),
(795, 1, 'sorted_list', 'Sorted List'),
(796, 1, 'sorted_list_exp', 'A list based article'),
(797, 1, 'sorted_list_items', 'Sorted List Items'),
(798, 1, 'sort_featured_posts', 'Sort Featured Posts'),
(799, 1, 'sort_slider_posts', 'Sort Slider Posts'),
(800, 1, 'state', 'State'),
(801, 1, 'static_cache_system', 'Static Cache System'),
(802, 1, 'status', 'Status'),
(803, 1, 'sticky_sidebar', 'Sticky Sidebar'),
(804, 1, 'storage', 'Storage'),
(805, 1, 'style', 'Style'),
(806, 1, 'subcategory', 'Subcategory'),
(807, 1, 'subject', 'Subject'),
(808, 1, 'submit', 'Submit'),
(809, 1, 'subscribe', 'Subscribe'),
(810, 1, 'subscribers', 'Subscribers'),
(811, 1, 'summary', 'Summary'),
(812, 1, 'swift', 'SWIFT'),
(813, 1, 'swift_code', 'SWIFT Code'),
(814, 1, 'swift_iban', 'Bank Account Number/IBAN'),
(815, 1, 'table_of_contents', 'Table of Contents'),
(816, 1, 'table_of_contents_exp', 'List of links based on the headings'),
(817, 1, 'table_of_contents_items', 'Table Of Contents Items'),
(818, 1, 'tag', 'Tag'),
(819, 1, 'tags', 'Tags'),
(820, 1, 'telegram', 'Telegram'),
(821, 1, 'temperature_response_diversity', 'Temperature (Response Diversity)'),
(822, 1, 'terms_conditions', 'Terms & Conditions'),
(823, 1, 'terms_conditions_exp', 'I have read and agree to the'),
(824, 1, 'tertiary_font', 'Tertiary Font (Post & Page Text)'),
(825, 1, 'test_api', 'Test API'),
(826, 1, 'text_direction', 'Text Direction'),
(827, 1, 'text_editor_language', 'Text Editor Language'),
(828, 1, 'text_list_empty', 'Your reading list is empty.'),
(829, 1, 'themes', 'Themes'),
(830, 1, 'theme_settings', 'Theme Settings'),
(831, 1, 'the_operation_completed', 'The operation completed successfully!'),
(832, 1, 'this_month', 'This Month'),
(833, 1, 'this_week', 'This Week'),
(834, 1, 'tiktok', 'Tiktok'),
(835, 1, 'timezone', 'Timezone'),
(836, 1, 'title', 'Title'),
(837, 1, 'to', 'To:'),
(838, 1, 'tone_academic', 'Academic'),
(839, 1, 'tone_casual', 'Casual'),
(840, 1, 'tone_critical', 'Critical'),
(841, 1, 'tone_formal', 'Formal'),
(842, 1, 'tone_humorous', 'Humorous'),
(843, 1, 'tone_inspirational', 'Inspirational'),
(844, 1, 'tone_persuasive', 'Persuasive'),
(845, 1, 'tone_professional', 'Professional'),
(846, 1, 'tone_style', 'Tone/Style'),
(847, 1, 'topic', 'Topic'),
(848, 1, 'top_headlines', 'Top Headlines'),
(849, 1, 'top_menu', 'Top Menu'),
(850, 1, 'total_pageviews', 'Total Pageviews'),
(851, 1, 'total_vote', 'Total Vote:'),
(852, 1, 'total_votes', 'Total Votes'),
(853, 1, 'translation', 'Translation'),
(854, 1, 'trending_posts', 'Trending Posts'),
(855, 1, 'trivia_quiz', 'Trivia Quiz'),
(856, 1, 'trivia_quiz_exp', 'Quizzes with right and wrong answers'),
(857, 1, 'twitch', 'Twitch'),
(858, 1, 'twitter', 'Twitter'),
(859, 1, 'txt_processing', 'Processing...'),
(860, 1, 'type', 'Type'),
(861, 1, 'type_tag', 'Type tag and hit enter'),
(862, 1, 'unconfirmed', 'Unconfirmed'),
(863, 1, 'unfollow', 'Unfollow'),
(864, 1, 'unsubscribe', 'Unsubscribe'),
(865, 1, 'unsubscribe_successful', 'Unsubscribe Successful!'),
(866, 1, 'update', 'Update'),
(867, 1, 'updated', 'Updated'),
(868, 1, 'update_album', 'Update Album'),
(869, 1, 'update_article', 'Update Article'),
(870, 1, 'update_audio', 'Update Audio'),
(871, 1, 'update_category', 'Update Category'),
(872, 1, 'update_font', 'Update Font'),
(873, 1, 'update_gallery', 'Update Gallery'),
(874, 1, 'update_image', 'Update Image'),
(875, 1, 'update_language', 'Update Language'),
(876, 1, 'update_link', 'Update Menu Link'),
(877, 1, 'update_page', 'Update Page'),
(878, 1, 'update_personality_quiz', 'Update Personality Quiz'),
(879, 1, 'update_poll', 'Update Poll'),
(880, 1, 'update_post', 'Update Post'),
(881, 1, 'update_profile', 'Update Profile'),
(882, 1, 'update_recipe', 'Update Recipe'),
(883, 1, 'update_rss_feed', 'Update RSS Feed'),
(884, 1, 'update_sorted_list', 'Update Sorted List'),
(885, 1, 'update_subcategory', 'Update Subcategory'),
(886, 1, 'update_table_of_contents', 'Update Table of Contents'),
(887, 1, 'update_trivia_quiz', 'Update Trivia Quiz'),
(888, 1, 'update_video', 'Update Video'),
(889, 1, 'update_widget', 'Update Widget'),
(890, 1, 'upload', 'Upload'),
(891, 1, 'uploading', 'Uploading...'),
(892, 1, 'upload_csv_file', 'Upload CSV File'),
(893, 1, 'upload_image', 'Upload Image'),
(894, 1, 'upload_video', 'Upload Video'),
(895, 1, 'upload_your_banner', 'Create Ad Code'),
(896, 1, 'url', 'URL'),
(897, 1, 'user', 'User'),
(898, 1, 'username', 'Username'),
(899, 1, 'users', 'Users'),
(900, 1, 'user_agent', 'User-Agent'),
(901, 1, 'user_agreement', 'User Agreement'),
(902, 1, 'user_id', 'User Id'),
(903, 1, 'use_text', 'Use Text'),
(904, 1, 'value', 'Value'),
(905, 1, 'vertical', 'Vertical'),
(906, 1, 'very_long', 'Very Long'),
(907, 1, 'very_short', 'Very Short'),
(908, 1, 'video', 'Video'),
(909, 1, 'videos', 'Videos'),
(910, 1, 'video_embed_code', 'Video Embed Code'),
(911, 1, 'video_file', 'Video File'),
(912, 1, 'video_name', 'Video Name'),
(913, 1, 'video_post_exp', 'Upload or embed videos'),
(914, 1, 'video_thumbnails', 'Video Thumbnail'),
(915, 1, 'video_url', 'Video URL'),
(916, 1, 'view_all', 'View All'),
(917, 1, 'view_all_posts', 'View All Posts'),
(918, 1, 'view_options', 'View Options'),
(919, 1, 'view_post', 'View Post'),
(920, 1, 'view_results', 'View Results'),
(921, 1, 'view_site', 'View Site'),
(922, 1, 'visibility', 'Visibility'),
(923, 1, 'vk', 'VK'),
(924, 1, 'vkontakte', 'VKontakte'),
(925, 1, 'vote', 'Vote'),
(926, 1, 'voted_message', 'You already voted this poll before.'),
(927, 1, 'vote_permission', 'Vote Permission'),
(928, 1, 'warning', 'Warning'),
(929, 1, 'warning_documentation', 'Read the documentation before enabling this option'),
(930, 1, 'warning_edit_profile_image', 'Click on the save changes button after selecting your image'),
(931, 1, 'weekly', 'Weekly'),
(932, 1, 'whatsapp', 'WhatsApp'),
(933, 1, 'whats_your_reaction', 'What\'s Your Reaction?'),
(934, 1, 'where_to_display', 'Where To Display'),
(935, 1, 'widget', 'Widget'),
(936, 1, 'widgets', 'Widgets'),
(937, 1, 'width', 'Width'),
(938, 1, 'withdraw_amount', 'Withdrawal Amount'),
(939, 1, 'withdraw_method', 'Withdrawal Method'),
(940, 1, 'wow', 'Wow'),
(941, 1, 'wrong_answer', 'Wrong Answer'),
(942, 1, 'wrong_password_error', 'Wrong old password!'),
(943, 1, 'year', 'year'),
(944, 1, 'yearly', 'Yearly'),
(945, 1, 'years', 'years'),
(946, 1, 'yes', 'Yes'),
(947, 1, 'your_balance', 'Your Balance'),
(948, 1, 'youtube', 'YouTube');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
CREATE TABLE IF NOT EXISTS `pages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `slug` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `keywords` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_custom` tinyint(1) DEFAULT '1',
  `page_default_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `page_content` mediumtext COLLATE utf8mb4_general_ci,
  `page_order` smallint DEFAULT '1',
  `visibility` tinyint(1) DEFAULT '1',
  `title_active` tinyint(1) DEFAULT '1',
  `breadcrumb_active` tinyint(1) DEFAULT '1',
  `right_column_active` tinyint(1) DEFAULT '1',
  `need_auth` tinyint(1) DEFAULT '0',
  `location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'top',
  `link` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent_id` int DEFAULT '0',
  `page_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'page',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `lang_id`, `title`, `slug`, `description`, `keywords`, `is_custom`, `page_default_name`, `page_content`, `page_order`, `visibility`, `title_active`, `breadcrumb_active`, `right_column_active`, `need_auth`, `location`, `link`, `parent_id`, `page_type`, `created_at`) VALUES
(1, 1, 'Холбоо барих', 'contact', 'Бидэнтэй холбоо барих хуудас', 'холбоо барих, имэйл, утас', 0, 'contact', NULL, 1, 1, 1, 1, 0, 0, 'top', NULL, 0, 'page', '2025-02-04 13:26:07'),
(2, 1, 'Галерей', 'gallery', 'Зургийн галерей', 'зураг, галерей, медиа', 0, 'gallery', NULL, 1, 1, 1, 1, 0, 0, 'main', NULL, 0, 'page', '2025-02-04 13:26:07'),
(3, 1, 'Үйлчилгээний нөхцөл', 'terms-conditions', 'Вэбсайтын үйлчилгээний нөхцөл', 'үйлчилгээний нөхцөл, дүрэм, журам', 0, 'terms_conditions', '<h2>Үйлчилгээний нөхцөл</h2><p>ОДОД Мэдээ вэбсайтыг ашиглахдаа дараах нөхцлүүдийг хүлээн зөвшөөрнө:</p><h3>1. Агуулга</h3><p>Вэбсайтад нийтлэгдсэн бүх агуулга зохиогчийн эрхээр хамгаалагдсан болно. Зөвшөөрөлгүйгээр хуулбарлах, тарааxыг хориглоно.</p><h3>2. Хэрэглэгчийн үүрэг</h3><p>Хэрэглэгч нь бусдыг гутаан доромжлох, хуурамч мэдээлэл түгээх зэрэг үйлдэл хийхийг хориглоно.</p><h3>3. Хувийн мэдээлэл</h3><p>Бид таны хувийн мэдээллийг хуулийн дагуу хамгаалж, зөвхөн үйлчилгээ үзүүлэх зорилгоор ашиглана.</p>', 1, 1, 1, 1, 0, 0, 'footer', NULL, 0, 'page', '2025-02-04 13:26:07'),
(4, 1, 'Бидний тухай', 'bidnii-tuhai', 'ОДОД Мэдээний тухай', 'бидний тухай, одод мэдээ', 1, NULL, '<h2>Бидний тухай</h2><p>ОДОД Мэдээ нь 2024 онд үүсгэн байгуулагдсан Монголын тэргүүлэгч мэдээллийн сайт юм. Бид иргэдэд үнэн бодит, хурдан шуурхай мэдээллийг хүргэхийг зорьж байна.</p><h3>Манай зорилго</h3><p>Бид бие даасан, хараат бус мэдээллийн хэрэгслийн хувьд нийгэмд ил тод байдлыг хангах, иргэдийн мэдэх эрхийг хамгаалахад хувь нэмрээ оруулах зорилготой.</p><h3>Манай баг</h3><p>Манай редакцын баг нь туршлагатай сэтгүүлчид, аналитикчид, технологийн мэргэжилтнүүдээс бүрддэг.</p>', 2, 1, 1, 1, 1, 0, 'top', NULL, 0, 'page', '2026-03-25 01:04:47');

-- --------------------------------------------------------

--
-- Table structure for table `payouts`
--

DROP TABLE IF EXISTS `payouts`;
CREATE TABLE IF NOT EXISTS `payouts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `username` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `amount` double NOT NULL,
  `payout_method` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `polls`
--

DROP TABLE IF EXISTS `polls`;
CREATE TABLE IF NOT EXISTS `polls` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `question` text COLLATE utf8mb4_general_ci,
  `option1` text COLLATE utf8mb4_general_ci,
  `option2` text COLLATE utf8mb4_general_ci,
  `option3` text COLLATE utf8mb4_general_ci,
  `option4` text COLLATE utf8mb4_general_ci,
  `option5` text COLLATE utf8mb4_general_ci,
  `option6` text COLLATE utf8mb4_general_ci,
  `option7` text COLLATE utf8mb4_general_ci,
  `option8` text COLLATE utf8mb4_general_ci,
  `option9` text COLLATE utf8mb4_general_ci,
  `option10` text COLLATE utf8mb4_general_ci,
  `status` tinyint(1) DEFAULT '1',
  `vote_permission` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'all',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `polls`
--

INSERT INTO `polls` (`id`, `lang_id`, `question`, `option1`, `option2`, `option3`, `option4`, `option5`, `option6`, `option7`, `option8`, `option9`, `option10`, `status`, `vote_permission`, `created_at`) VALUES
(1, 1, 'Монголын хамгийн чухал асуудал юу вэ?', 'Эдийн засгийн хөгжил', 'Боловсролын чанар', 'Агаарын бохирдол', 'Авлигатай тэмцэх', NULL, NULL, NULL, NULL, NULL, NULL, 1, 'all', '2026-03-25 01:04:47'),
(2, 1, 'Та ямар спорт хамгийн их сонирхдог вэ?', 'Бөх', 'Хөл бөмбөг', 'Сагсан бөмбөг', 'Шатар', NULL, NULL, NULL, NULL, NULL, NULL, 1, 'all', '2026-03-25 01:04:47'),
(3, 1, 'Технологи таны амьдралд хэр нөлөөлдөг вэ?', 'Маш их', 'Дунд зэрэг', 'Бага зэрэг', 'Огт нөлөөлдөггүй', NULL, NULL, NULL, NULL, NULL, NULL, 1, 'all', '2026-03-25 01:04:47');

-- --------------------------------------------------------

--
-- Table structure for table `poll_votes`
--

DROP TABLE IF EXISTS `poll_votes`;
CREATE TABLE IF NOT EXISTS `poll_votes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `poll_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `vote` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_poll_id` (`poll_id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
CREATE TABLE IF NOT EXISTS `posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `slug` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `title_hash` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `keywords` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `summary` text COLLATE utf8mb4_general_ci,
  `content` longtext COLLATE utf8mb4_general_ci,
  `category_id` int DEFAULT NULL,
  `image_id` int DEFAULT NULL,
  `optional_url` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pageviews` int DEFAULT '0',
  `comment_count` int DEFAULT '0',
  `need_auth` tinyint(1) DEFAULT '0',
  `slider_order` tinyint(1) DEFAULT '1',
  `featured_order` tinyint(1) DEFAULT '1',
  `is_scheduled` tinyint(1) DEFAULT '0',
  `visibility` tinyint(1) DEFAULT '1',
  `show_right_column` tinyint(1) DEFAULT '1',
  `post_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'post',
  `video_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `video_storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `image_url` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `video_url` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `video_embed_code` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `feed_id` int DEFAULT NULL,
  `post_url` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_post_url` tinyint(1) DEFAULT '1',
  `image_description` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_item_numbers` tinyint(1) DEFAULT '1',
  `is_poll_public` tinyint(1) DEFAULT '0',
  `link_list_style` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `recipe_info` text COLLATE utf8mb4_general_ci,
  `post_data` text COLLATE utf8mb4_general_ci,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_category_id` (`category_id`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_lang_id` (`lang_id`),
  KEY `idx_is_scheduled` (`is_scheduled`),
  KEY `idx_visibility` (`visibility`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`),
  KEY `idx_slug` (`slug`),
  KEY `idx_title_hash` (`title_hash`),
  KEY `idx_post_type` (`post_type`),
  KEY `idx_feed_id` (`feed_id`),
  KEY `idx_image_id` (`image_id`),
  KEY `idx_latest_category_posts` (`is_scheduled`,`visibility`,`status`,`category_id`,`created_at`),
  KEY `idx_posts_optimized` (`lang_id`,`is_scheduled`,`visibility`,`status`,`category_id`,`user_id`),
  KEY `idx_posts_profile` (`lang_id`,`is_scheduled`,`visibility`,`status`,`user_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `lang_id`, `title`, `slug`, `title_hash`, `keywords`, `summary`, `content`, `category_id`, `image_id`, `optional_url`, `pageviews`, `comment_count`, `need_auth`, `slider_order`, `featured_order`, `is_scheduled`, `visibility`, `show_right_column`, `post_type`, `video_path`, `video_storage`, `image_url`, `video_url`, `video_embed_code`, `user_id`, `status`, `feed_id`, `post_url`, `show_post_url`, `image_description`, `show_item_numbers`, `is_poll_public`, `link_list_style`, `recipe_info`, `post_data`, `updated_at`, `created_at`) VALUES
(1, 1, 'Монгол Улсын Их Хурал шинэ хуулийн төслийг хэлэлцэж эхэллээ', 'mongol-ulsyn-ikh-khural-shine-khuliin-tosliyg-kheleltsej-ekhlellee', '137908a23cbe244f2f20a9055ad6dbd7', 'улс төр, их хурал, хууль', 'Монгол Улсын Их Хурал өнөөдөр хуралдаж, боловсролын шинэчлэлийн тухай хуулийн төслийг анхны хэлэлцүүлэгт оруулав.', '<p>Монгол Улсын Их Хурал өнөөдөр намрын ээлжит чуулганы хүрээнд боловсролын шинэчлэлийн тухай хуулийн төслийг анхны хэлэлцүүлэгт оруулав.</p><p>Тус хуулийн төсөл нь ерөнхий боловсролын сургуулиудын сургалтын чанарыг дээшлүүлэх, багш нарын цалин хөлсийг нэмэгдүүлэх, цахим сургалтын дэд бүтцийг бэхжүүлэх зэрэг асуудлыг хамарч байна.</p><p>Боловсрол, шинжлэх ухааны сайд хэлэлцүүлгийн үеэр үг хэлж, энэхүү хуулийн төсөл батлагдсанаар Монголын боловсролын салбарт эерэг өөрчлөлт гарах болно гэдгийг онцлов.</p><p>Гишүүдийн ихэнх нь төслийг дэмжиж, зарим заалтад нэмэлт өөрчлөлт оруулах саналаа илэрхийлэв.</p>', 1, NULL, NULL, 1250, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-24 01:00:00'),
(2, 1, 'Ерөнхийлөгч Хятадын төрийн тэргүүнтэй уулзлаа', 'eronkhiilogch-khyatadyn-toriin-terguuntei-uulzlaa', 'bfbe1b8af7260c22ef74f97c282864f3', 'ерөнхийлөгч, хятад, гадаад харилцаа', 'Монгол Улсын Ерөнхийлөгч Хятадын төрийн тэргүүнтэй албан ёсны уулзалт хийж, хоёр талын харилцааг хөгжүүлэх асуудлаар ярилцав.', '<p>Монгол Улсын Ерөнхийлөгч өнөөдөр Бээжин хотод Хятадын төрийн тэргүүнтэй албан ёсны уулзалт хийлээ.</p><p>Уулзалтын үеэр хоёр тал худалдаа, эдийн засгийн хамтын ажиллагааг өргөжүүлэх, тээвэр логистикийн салбарт хамтран ажиллах, соёл боловсролын солилцоог нэмэгдүүлэх зэрэг асуудлаар ярилцав.</p><p>Мөн хил дамнасан төмөр замын төслийн явцыг хурдасгах тухай хоёр тал тохиролцсон бөгөөд энэ нь Монголын экспортын боломжийг нэмэгдүүлэх ач холбогдолтой юм.</p>', 1, NULL, NULL, 2340, 0, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 06:30:00'),
(3, 1, 'Засгийн газар цахим засаглалын шинэ хөтөлбөр баталлаа', 'zasgiin-gazar-tsakhim-zasaglalyn-shine-khotolbor-batallaa', '1753523ad808fd9e5bb3b35f5e5d4b10', 'засгийн газар, цахим засаглал', 'Засгийн газрын хуралдаанаар цахим засаглалын шинэ хөтөлбөрийг баталж, 2027 он гэхэд бүх төрийн үйлчилгээг цахимжуулахаар төлөвлөв.', '<p>Засгийн газрын ээлжит хуралдаанаар \"Цахим Монгол 2027\" хөтөлбөрийг баталлаа. Энэхүү хөтөлбөрийн хүрээнд бүх төрийн үйлчилгээг цахим хэлбэрт шилжүүлэх юм.</p><p>Хөтөлбөрийн гол зорилго нь иргэдэд түргэн шуурхай, ил тод үйлчилгээ үзүүлэх бөгөөд авлига, хүнд суртлыг бууруулахад чиглэгдэж байна.</p><p>Нийт 500 гаруй төрийн үйлчилгээг нэг цонхны зарчмаар цахимаар авах боломжтой болно. Үүний тулд 50 тэрбум төгрөгийн хөрөнгө оруулалт шаардлагатай гэж тооцоолжээ.</p>', 1, NULL, NULL, 890, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-22 03:15:00'),
(4, 1, 'Орон нутгийн сонгуулийн бэлтгэл ажил эхэллээ', 'oron-nutgiin-songuuliin-beltgel-ajil-ekhlellee', '60daa1e684b73c119bd9827c8f9d262c', 'сонгууль, орон нутаг, ардчилал', 'Сонгуулийн ерөнхий хорооноос орон нутгийн сонгуулийн бэлтгэл ажлыг албан ёсоор эхлүүлснээ зарлалаа.', '<p>Сонгуулийн ерөнхий хорооны дарга өнөөдөр мэдээлэл хийж, орон нутгийн сонгуулийн бэлтгэл ажлыг албан ёсоор эхлүүлснээ зарлалаа.</p><p>Энэ удаагийн сонгуульд цахим санал хураалтын системийг нэвтрүүлэх бөгөөд сонгогчдын бүртгэлийг шинэчилж байна.</p><p>Нийт 21 аймаг, 9 дүүргийн иргэдийн төлөөлөгчдийн хурлын сонгууль болох бөгөөд идэвхтэй иргэдийн оролцоог хангахыг уриалж байна.</p>', 1, NULL, NULL, 670, 2, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-21 08:45:00'),
(5, 1, 'Төгрөгийн ханш тогтворжиж, эдийн засагт эерэг дохио өгч байна', 'togrogiin-khansh-togtovorjij-ediin-zasagt-eereg-dokhio-ogch-baina', '7ae96acc8a1c43bbef4708017a0ae83f', 'төгрөг, ханш, эдийн засаг', 'Монгол банкны мэдээлснээр төгрөгийн ам.доллартай харьцах ханш сүүлийн 3 сарын хугацаанд тогтвортой байна.', '<p>Монгол банкны мэдээлснээр төгрөгийн ам.доллартай харьцах ханш сүүлийн 3 сарын хугацаанд тогтвортой байдлаа хадгалж байна.</p><p>Энэ нь уул уурхайн экспортын орлого нэмэгдсэн, гадаадын шууд хөрөнгө оруулалт өссөн зэрэг хүчин зүйлстэй холбоотой юм.</p><p>Эдийн засагчид энэ жилийн ДНБ-ий өсөлт 6.2 хувьд хүрнэ гэж урьдчилан таамаглаж байна. Инфляцийн түвшин мөн буурч, иргэдийн худалдан авах чадвар сайжрах хандлагатай байна.</p>', 2, NULL, NULL, 1890, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-24 02:30:00'),
(6, 1, 'Оюу толгойн далд уурхайн үйлдвэрлэл бүрэн хүчин чадлаар ажиллаж эхэллээ', 'oyuu-tolgoin-dald-uurkhain-uildverlel-buren-khuchin-chadlaar-ajillaj-ekhlellee', '9553918114ca251d40ff6a49c2d6cbea', 'оюу толгой, уул уурхай, зэс', 'Оюу толгой далд уурхай бүрэн хүчин чадлаар ажиллаж эхэлснээр Монголын эдийн засагт томоохон түлхэц болж байна.', '<p>Оюу толгойн далд уурхайн үйлдвэрлэл бүрэн хүчин чадлаар ажиллаж эхэлсэн тухай Рио Тинто компаниас мэдэгдлээ.</p><p>Далд уурхайгаас жилд 500,000 тонн зэсийн баяжмал олборлох бөгөөд энэ нь Монгол Улсын нийт экспортын орлогын 30 гаруй хувийг бүрдүүлнэ.</p><p>Энэхүү ололт амжилт нь олон мянган ажлын байр бий болгож, бүс нутгийн хөгжилд ихээхэн хувь нэмэр оруулна гэж засгийн газраас мэдэгдэв.</p>', 2, NULL, NULL, 3210, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 00:00:00'),
(7, 1, 'Монголын хөрөнгийн бирж дээд амжилт тогтоолоо', 'mongolyn-khorongiin-birj-deed-amjilt-togtoologh', '982c1ceab0d9fd63bd6f6e1b36bfc546', 'хөрөнгийн бирж, хувьцаа, санхүү', 'Монголын хөрөнгийн биржийн TOP-20 индекс шинэ дээд амжилт тогтоож, хөрөнгө оруулагчдын итгэлийг нэмэгдүүлэв.', '<p>Монголын хөрөнгийн биржийн TOP-20 индекс өнөөдөр шинэ дээд амжилт тогтоож, 50,000 оноог давлаа.</p><p>Уул уурхай, банк санхүүгийн салбарын хувьцаанууд хамгийн идэвхтэй арилжаалагдаж байгаа бөгөөд гадаадын хөрөнгө оруулагчдын сонирхол нэмэгдэж байна.</p><p>Санхүүгийн зохицуулах хорооноос хөрөнгийн зах зээлийн хөгжлийг дэмжих шинэ зохицуулалтын орчныг бүрдүүлж байгааг мэдэгдлээ.</p>', 2, NULL, NULL, 1560, 2, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-22 05:00:00'),
(8, 1, 'Гадаадын шууд хөрөнгө оруулалт 40 хувиар өслөө', 'gadaadyn-shuud-khorongo-oruulalt-40-khuviar-osloo', 'a8509b05ca24c235e15d709f9b9dd6e4', 'хөрөнгө оруулалт, гадаад, эдийн засаг', 'Энэ оны эхний улиралд Монгол Улсад орж ирсэн гадаадын шууд хөрөнгө оруулалт өмнөх оны мөн үеэс 40 хувиар өсжээ.', '<p>Үндэсний статистикийн хорооноос гаргасан мэдээллээр 2026 оны эхний улиралд Монгол Улсад орж ирсэн гадаадын шууд хөрөнгө оруулалт өмнөх оны мөн үеэс 40 хувиар өсчээ.</p><p>Хөрөнгө оруулалтын гол чиглэл нь уул уурхай, дэд бүтэц, сэргээгдэх эрчим хүчний салбарууд байна.</p><p>Засгийн газраас хөрөнгө оруулалтын таатай орчин бүрдүүлэхэд анхаарч, хууль эрх зүйн орчныг шинэчилж байгаа нь энэхүү өсөлтөд нөлөөлсөн гэж шинжээчид дүгнэж байна.</p>', 2, NULL, NULL, 920, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-20 07:30:00'),
(9, 1, 'Улаанбаатар хотын агаарын чанар сайжирч байна', 'ulaanbaatar-khotyn-agaaryn-chanar-saijirch-baina', '7aa9a909d06e0a2589f637442a2fcee2', 'агаарын бохирдол, улаанбаатар, байгаль орчин', 'Улаанбаатар хотын агаарын бохирдлын түвшин өмнөх оноос 35 хувиар буурсан байна.', '<p>Агаарын чанарын мэдээллийн системийн мэдээгээр Улаанбаатар хотын агаарын бохирдлын түвшин өмнөх оны мөн үеэс 35 хувиар буурсан байна.</p><p>Энэ нь гэр хорооллын дулаан хангамжийн төсөл амжилттай хэрэгжиж, цахилгаан халаагуур ашиглах иргэдийн тоо нэмэгдсэнтэй холбоотой юм.</p><p>Нийслэлийн засаг даргын ажлын алба нь ногоон бүсийг өргөжүүлэх, нийтийн тээврийг цахилгаан автобусаар солих зэрэг төлөвлөгөөтэй байгаагаа мэдэгдлээ.</p>', 3, NULL, NULL, 2100, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 23:30:00'),
(10, 1, 'Монгол хүүхдүүд олон улсын математикийн олимпиадад алтан медаль хүртлээ', 'mongol-khuukhdued-olon-ulsyn-matematikiin-olimpiadd-altan-medal-khurtlee', 'e14430c5851a5bf58adcab13b08c2aca', 'математик, олимпиад, боловсрол', 'Монголын сурагчид олон улсын математикийн олимпиадад амжилттай оролцож, 3 алтан медаль хүртлээ.', '<p>Олон улсын математикийн олимпиадад Монголын багийн 6 гишүүнээс 3 нь алтан, 2 нь мөнгөн медаль хүртэж, багийн дүнгээр 8-р байранд шалгарлаа.</p><p>Энэ нь Монголын математикийн боловсролын түвшин олон улсын хэмжээнд өрсөлдөх чадвартай болсныг харуулж байна.</p><p>Боловсрол, шинжлэх ухааны яамнаас авьяаслаг сурагчдыг дэмжих тусгай хөтөлбөр боловсруулж байгааг мэдэгдлээ.</p>', 3, NULL, NULL, 4501, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 03:00:00'),
(11, 1, 'Шинэ хүүхдийн эмнэлэг ашиглалтад орлоо', 'shine-khuukhdiin-emneleg-ashiglaltad-orloo', '496543783414321d3b69e43040eb05b5', 'эрүүл мэнд, эмнэлэг, хүүхэд', 'Олон улсын стандартад нийцсэн 350 ортой шинэ хүүхдийн эмнэлэг Улаанбаатар хотод нээлтээ хийлээ.', '<p>Олон улсын стандартад нийцсэн 350 ортой шинэ хүүхдийн төв эмнэлэг Улаанбаатар хотод нээлтээ хийлээ.</p><p>Тус эмнэлэг нь хүүхдийн мэс засал, эрчимт эмчилгээ, нярайн тусламж зэрэг бүх төрлийн тусламж үйлчилгээг үзүүлэх чадвартай бөгөөд орчин үеийн тоног төхөөрөмжөөр бүрэн тоноглогдсон.</p><p>Монгол, Японы хамтарсан төслийн хүрээнд баригдсан энэхүү эмнэлэг нь хүүхдийн эрүүл мэндийн тусламж үйлчилгээний чанарыг эрс сайжруулна.</p>', 3, NULL, NULL, 1780, 2, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-21 01:30:00'),
(12, 1, 'Монголд анх удаа цахим иргэний үнэмлэх нэвтрүүллээ', 'mongold-ankh-udaa-tsakhim-irgeniii-unemlekh-nevtruullee', 'af7db42ed01e81495d46fa51b644e1aa', 'цахим, иргэний үнэмлэх, технологи', 'Монгол Улсад анх удаа цахим иргэний үнэмлэхийг нэвтрүүлж, ухаалаг гар утаснаас ашиглах боломжтой болголоо.', '<p>Монгол Улсын иргэд анх удаа цахим иргэний үнэмлэхийг ухаалаг гар утасныхаа аппликэйшнээр дамжуулан ашиглах боломжтой боллоо.</p><p>Улсын бүртгэлийн ерөнхий газраас мэдэгдсэнээр цахим иргэний үнэмлэх нь биометрик мэдээлэл агуулсан, хуурамчаар үйлдэхэд хэцүү бөгөөд төрийн болон хувийн хэвшлийн үйлчилгээнүүдэд ашиглах бүрэн боломжтой юм.</p><p>Эхний ээлжинд 18-30 насны иргэдэд олгож эхэлсэн бөгөөд жилийн дотор бүх насны иргэдэд хүртээмжтэй болгоно.</p>', 3, NULL, NULL, 3100, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-20 06:00:00'),
(13, 1, 'Монголын бөхчүүд дэлхийн аварга шалгаруулах тэмцээнд амжилттай оролцов', 'mongolyn-bokhchued-delkhiin-avarga-shalgaruulakh-temtseend-amjilttai-oroltsov', '2ab0aba4af5dcf9a3949e3534acacdee', 'бөх, барилдаан, дэлхийн аварга', 'Монголын чөлөөт бөхийн баг дэлхийн аварга шалгаруулах тэмцээнд 5 медаль хүртлээ.', '<p>Монголын чөлөөт бөхийн шигшээ баг Белград хотод болсон дэлхийн аварга шалгаруулах тэмцээнд амжилттай оролцож, 2 алт, 1 мөнгө, 2 хүрэл медаль хүртлээ.</p><p>65 кг-ийн жинд өрсөлдсөн Б.Батболд дэлхийн аваргын алтан медалийг хүртэж, Монголын бөхийн түүхэнд шинэ хуудас нэмлээ.</p><p>Энэхүү амжилт нь Монголын бөхийн спортын хөгжилд томоохон алхам бөгөөд 2028 оны Лос Анжелесийн олимпод медаль авах найдвар улам бэхжиж байна.</p>', 4, NULL, NULL, 5601, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-24 04:00:00'),
(14, 1, 'Монголын хөл бөмбөгийн лиг шинэ улиранд бэлэн боллоо', 'mongolyn-khol-bombogiin-lig-shine-ulirand-belen-bolloo', '0168d14e599a0b0c5af0bcf00af3e02f', 'хөл бөмбөг, лиг, спорт', 'Монголын хөл бөмбөгийн дээд лиг 2026 оны шинэ улирлын нээлтээ ирэх долоо хоногт хийхээр боллоо.', '<p>Монголын хөл бөмбөгийн дээд лигийн шинэ улирал ирэх долоо хоногт нээлтээ хийнэ. Энэ жил нийт 12 баг өрсөлдөх бөгөөд шинээр 2 баг нэмэгдсэн.</p><p>Тэмцээний зохион байгуулагчид стадионуудын нөхцлийг сайжруулж, шууд дамжуулалтын технологийг шинэчилсэн гэж мэдэгдэв.</p><p>Хөл бөмбөгийн холбооны ерөнхийлөгч энэ жилийн тэмцээн олон сонирхолтой тоглолтуудтай байх болно гэж найдаж байгаагаа илэрхийллээ.</p>', 4, NULL, NULL, 1340, 2, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 07:00:00'),
(15, 1, 'Монгол хүүхдүүд олон улсын шатрын тэмцээнд шалгарлаа', 'mongol-khuukhdued-olon-ulsyn-shatryn-temtseend-shalgarlaa', '3328bb9139b685e22b2ded82d6e8201e', 'шатар, хүүхэд, олон улс', 'Ази тивийн хүүхдийн шатрын аварга шалгаруулах тэмцээнд Монголын баг багийн дүнгээр тэргүүллээ.', '<p>Ази тивийн хүүхдийн шатрын аварга шалгаруулах тэмцээнд Монголын баг багийн дүнгээр тэргүүлж, 4 хувийн медаль хүртсэн амжилттай тэмцээн боллоо.</p><p>10 наснаас доош ангиллын хөвгүүдийн төрөлд Д.Тэмүүлэн алтан медаль хүртэж, шатрын ирээдүйн од болохоо харуулав.</p><p>Шатрын холбооноос хүүхдийн шатрын сургалтыг бүх аймагт тэлж, авьяаслаг хүүхдүүдийг олон улсын тэмцээнд тогтмол оролцуулах төлөвлөгөөтэй байгааг мэдэгдлээ.</p>', 4, NULL, NULL, 2200, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-22 02:00:00'),
(16, 1, 'Монголын сагсан бөмбөгийн шигшээ баг Азийн аварга шалгаруулах тэмцээнд оролцоно', 'mongolyn-sagsan-bombogiin-shigshee-bag-aziin-avarga', 'eb5f56786a967511a5d5ab80d37b11f1', 'сагсан бөмбөг, ази, тэмцээн', 'Монголын сагсан бөмбөгийн шигшээ баг Азийн аварга шалгаруулах тэмцээний хэсгийн шатанд оролцохоор бэлтгэж байна.', '<p>Монголын эрэгтэй сагсан бөмбөгийн шигшээ баг Азийн аварга шалгаруулах тэмцээний хэсгийн шатны тоглолтуудад бэлтгэж байна.</p><p>Дасгалжуулагч Б.Ганбаатар багийн бүрэлдэхүүнийг зарлаж, гадаадад тоглож буй 3 тоглогчийг дуудсан гэдгийг мэдэгдлээ.</p><p>Баг энэ сараас эхлэн бэлтгэл сургуулилтыг эрчимжүүлж байгаа бөгөөд бүлгийн шатанд Японы болон Филиппиний багуудтай тоглоно.</p>', 4, NULL, NULL, 980, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-19 09:00:00'),
(17, 1, 'Монголын анхны хиймэл дагуул амжилттай хөөргөлөө', 'mongolyn-ankhny-khiimel-daguul-amjilttai-khoorgolloo', '2430baab58aec774ccdf77b37c5d51a6', 'хиймэл дагуул, сансар, технологи', 'Монгол Улсын анхны гэрэл зургийн хиймэл дагуул амжилттай сансарт хөөрч, ажиллаж эхэллээ.', '<p>Монгол Улсын анхны гэрэл зургийн хиймэл дагуул \"Монсат-1\" өнөөдөр амжилттай сансарт хөөрч, төлөвлөсөн замналдаа орлоо.</p><p>Энэхүү хиймэл дагуул нь Монголын нутаг дэвсгэрийн байгалийн нөөц, уур амьсгалын өөрчлөлт, газрын хөрсний хүчин зүйлүүдийг судлахад ашиглагдана.</p><p>Тус дагуул нь Монгол-Японы хамтарсан төслийн хүрээнд хөгжүүлэгдсэн бөгөөд 5 жилийн хугацаатай ажиллана.</p>', 5, NULL, NULL, 7800, 2, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 22:00:00'),
(18, 1, 'Монголын стартап компани олон улсын хөрөнгө оруулалт татлаа', 'mongolyn-startup-kompani-olon-ulsyn-khorongo-oruulalt-tatlaa', '78f1bfdb510db2f6593faedac93e5c2f', 'стартап, хөрөнгө оруулалт, технологи', 'Монголын \"НомадТех\" стартап компани 5 сая ам.долларын хөрөнгө оруулалт татаж чадлаа.', '<p>Монголын \"НомадТех\" стартап компани Сингапурт болсон технологийн хөрөнгө оруулалтын чуулганд оролцож, 5 сая ам.долларын серия А хөрөнгө оруулалт татаж чадлаа.</p><p>Тус компани малчдад зориулсан мал аж ахуйн цахим менежментийн систем хөгжүүлдэг бөгөөд одоогоор 10,000 гаруй малчин ашиглаж байна.</p><p>Хөрөнгө оруулагчид Монголын нүүдлийн соёлыг технологитой хослуулсан энэхүү шийдлийг өвөрмөц гэж үнэлсэн юм.</p>', 5, NULL, NULL, 3400, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 01:00:00'),
(19, 1, 'Хиймэл оюун ухааны төв Улаанбаатарт нээгдлээ', 'khiimel-oyuun-ukhaany-tov-ulaanbaatart-neegdlee', 'df02a156727ac323293301e5359b2a0a', 'хиймэл оюун ухаан, AI, инноваци', 'Монголын анхны хиймэл оюун ухааны судалгаа, хөгжүүлэлтийн төв Улаанбаатар хотод нээлтээ хийлээ.', '<p>Монголын анхны хиймэл оюун ухааны судалгаа, хөгжүүлэлтийн төв \"AI Mongolia Hub\" Улаанбаатар хотод нээлтээ хийлээ.</p><p>Тус төв нь залуу программистуудад хиймэл оюун ухааны чиглэлээр мэдлэг олгох, стартап компаниудыг дэмжих, олон улсын хамтын ажиллагааг хөгжүүлэх зорилготой юм.</p><p>Нээлтийн үйл ажиллагаанд Мэдээлэл технологийн сайд оролцож, засгийн газраас AI салбарт 10 тэрбум төгрөг хөрөнгө оруулна гэдгийг зарлалаа.</p>', 5, NULL, NULL, 2600, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-21 05:30:00'),
(20, 1, '5G сүлжээ Монголд бүрэн нэвтэрлээ', '5g-suljee-mongold-buren-nevterlee', '9b0cdf168c469d16dbdc4d0740f98f08', '5G, интернет, харилцаа холбоо', 'Монголын гурван том оператор компани 5G сүлжээг Улаанбаатар хотод бүрэн нэвтрүүлснээ зарлалаа.', '<p>Монголын гурван том мобайл оператор компани 5G сүлжээг Улаанбаатар хотод бүрэн нэвтрүүлснээ хамтран зарлалаа.</p><p>5G сүлжээний хурд 4G-ээс 10-20 дахин хурдан бөгөөд ухаалаг хот, алсын зайн эмчилгээ, боловсрол зэрэг салбарт шинэ боломж нээж байна.</p><p>Ирэх жилийн дотор аймгийн төвүүдэд ч 5G сүлжээг хүргэхээр төлөвлөж байгааг Харилцаа холбооны зохицуулах хорооноос мэдэгдлээ.</p>', 5, NULL, NULL, 4100, 0, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-19 00:30:00'),
(21, 1, 'Монгол кино олон улсын кино наадамд шагнал хүртлээ', 'mongol-kino-olon-ulsyn-kino-naadamd-shagnal-khurtlee', '8aa617a64d6c0b7b2120ef42652455d7', 'кино, соёл урлаг, шагнал', '\"Тэнгэрийн хүү\" Монгол кино Берлиний олон улсын кино наадамд тусгай шагнал хүртлээ.', '<p>\"Тэнгэрийн хүү\" Монгол кино Берлиний олон улсын кино наадамд тусгай шагнал хүртэж, Монголын кино урлагийг дэлхийд сурталчиллаа.</p><p>Кино найруулагч Б.Бямбасүрэн нүүдэлчин малчны амьдралыг уран сайхны өндөр түвшинд буулгаж, олон улсын шүүгчдийн өндөр үнэлгээ авсан юм.</p><p>Энэхүү амжилт нь Монголын кино урлаг олон улсын тавцанд гарах томоохон алхам болсон бөгөөд цаашид кино үйлдвэрлэлийг дэмжих хөтөлбөрүүд хэрэгжинэ.</p>', 6, NULL, NULL, 3300, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-24 06:00:00'),
(22, 1, 'Хөгжмийн \"Тэнгэр\" наадам зохион байгуулагдана', 'khogjmiin-tenger-naadam-zokhion-baiguulagdana', '27b1517dc8b680af6cff8b787ff2da43', 'хөгжим, наадам, соёл', 'Монголын хамгийн том хөгжмийн наадам \"Тэнгэр-2026\" ирэх сард Улаанбаатарт болно.', '<p>Монголын хамгийн том хөгжмийн наадам \"Тэнгэр-2026\" ирэх сард Төв цэнгэлдэх хүрээлэнд зохион байгуулагдана.</p><p>Энэ жилийн наадамд дотоодын 50 гаруй хөгжмийн хамтлаг, дуучид оролцохоос гадна Солонгос, Японоос урилгаар ирсэн уран бүтээлчид тоглолт үзүүлнэ.</p><p>Тасалбарын борлуулалт эхэлсэн бөгөөд эхний өдрийн тасалбар бүгд зарагдсан гэж зохион байгуулагчид мэдэгдэв.</p>', 6, NULL, NULL, 2800, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-22 08:00:00'),
(23, 1, 'Үндэсний номын сангийн шинэ барилга нээлтээ хийлээ', 'undesni-nomyn-sangiin-shine-barilga-neeltee-khiilee', '8bb5c701fa6bc3047c4afad7c1677fa0', 'номын сан, соёл, боловсрол', 'Орчин үеийн бүх тоног төхөөрөмжөөр тоноглогдсон Үндэсний номын сангийн шинэ барилга нээлтээ хийлээ.', '<p>Монгол Улсын Үндэсний номын сангийн шинэ барилга өнөөдөр нээлтээ хийлээ. Шинэ барилга нь 5 давхартай, 500 суудалтай унших заалтай, цахим ном уншлагын өрөөтэй.</p><p>Номын санд 2 сая гаруй ном хадгалагдах бөгөөд цахим каталоги, 24 цагийн ном буцаах систем, хурлын заал зэрэг орчин үеийн бүх тоног төхөөрөмжөөр тоноглогдсон.</p><p>Нээлтийн арга хэмжээнд Ерөнхийлөгч оролцож, номын соёлыг түгээх нь үндэсний хөгжлийн суурь гэдгийг онцолсон юм.</p>', 6, NULL, NULL, 1900, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-20 03:00:00'),
(24, 1, 'НҮБ-ын Ерөнхий Ассамблейд Монголын төлөөлөгчид оролцов', 'nub-yn-eronkhii-assembleid-mongolyn-toloologchid-oroltsov', '87c5c3a365d1f64150d3cec0515d35ee', 'НҮБ, олон улс, дипломат', 'Монгол Улсын Гадаад хэргийн сайд НҮБ-ын Ерөнхий Ассамблейн чуулганд оролцож, уг уулзалтад илтгэл тавилаа.', '<p>Монгол Улсын Гадаад хэргийн сайд НҮБ-ын Ерөнхий Ассамблейн 81 дэх чуулганд оролцож, уур амьсгалын өөрчлөлт, тогтвортой хөгжлийн сэдвээр илтгэл тавилаа.</p><p>Илтгэлдээ Монгол Улс нь далайд гарцгүй орны хувьд уур амьсгалын өөрчлөлтөд хамгийн их өртөмтгий бөгөөд олон улсын хамтын ажиллагаа зайлшгүй шаардлагатай гэдгийг онцолсон.</p><p>Түүнчлэн хоёр хөрш орны дунд байрлах Монголын стратегийн ач холбогдлыг тодотгож, энхийг дэмжигч бодлогоо үргэлжлүүлнэ гэдгийг нотлов.</p>', 7, NULL, NULL, 1601, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-24 00:00:00'),
(25, 1, 'Европын холбоо Монголтой худалдааны шинэ гэрээ байгууллаа', 'evropyn-kholboo-mongoltoi-khudaldaany-shine-geree-baiguullaa', '6777c8e9ae647831e71d33aac1177ef3', 'европын холбоо, худалдаа, гэрээ', 'Европын холбоо Монгол Улстай худалдааны давуу эрхийн шинэ гэрээ байгуулж, экспортын боломжийг нэмэгдүүллээ.', '<p>Европын холбооны төлөөлөгчид Улаанбаатар хотод зочлон, Монгол Улстай худалдааны давуу эрхийн шинэ гэрээ байгууллаа.</p><p>Энэхүү гэрээний дагуу Монголын ноос, ноолуур, арьс шир зэрэг бүтээгдэхүүнүүд Европын зах зээлд бага тарифтай нэвтрэх боломжтой болно.</p><p>Энэ нь Монголын хөнгөн үйлдвэрлэлийн салбарт ажиллагсдад томоохон боломж олгож байгааг Худалдаа, промышленности яамнаас онцолж байна.</p>', 7, NULL, NULL, 1100, 3, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-22 01:00:00'),
(26, 1, 'Солонгос Монголын иргэдэд визний хөнгөлөлт үзүүлнэ', 'solongos-mongolyn-irgedeed-viznii-khongololt-uzuulne', '6e495854886fdcf3448b31b28108f0ba', 'солонгос, виз, гадаад', 'БНСУ-ын засгийн газар Монголын иргэдэд зорчих визний журмыг хөнгөвчилсөн шинэ бодлого хэрэгжүүлж эхэллээ.', '<p>Бүгд Найрамдах Солонгос Улсын засгийн газар Монголын иргэдэд зорчих визний журмыг хөнгөвчилсөн шинэ бодлого хэрэгжүүлж эхэллээ.</p><p>Шинэ журмын дагуу аялал жуулчлалын визийг онлайнаар мэдүүлэх, шийдвэрлэх хугацааг 3 хоног болгон богиносгосон байна.</p><p>Энэ нь хоёр орны иргэдийн харилцааг бэхжүүлж, аялал жуулчлал, боловсролын солилцоог нэмэгдүүлэх ач холбогдолтой юм.</p>', 7, NULL, NULL, 6200, 2, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-21 02:00:00'),
(27, 1, 'Монголын аялал жуулчлалын улирал эхэллээ', 'mongolyn-ayalal-juulchlalyn-uliral-ekhlellee', '73bc651235759a48f0af65759e54a34a', 'аялал жуулчлал, Монгол, байгаль', 'Хавар ирснээр Монголын аялал жуулчлалын гол улирал эхэлж, гадаадын жуулчдын захиалга нэмэгдэж байна.', '<p>Хавар ирснээр Монголын аялал жуулчлалын гол улирал эхэлж, аялал жуулчлалын компаниуд идэвхтэй бэлдэж байна.</p><p>Энэ жил гадаадын жуулчдын тоо 30 хувиар өсөх төлөвтэй байгаа бөгөөд Говийн бүс, Хөвсгөл нуур, Тэрэлж зэрэг газрууд хамгийн их эрэлттэй байна.</p><p>Аялал жуулчлалын газраас экологийн аялал жуулчлалыг хөгжүүлэх тусгай хөтөлбөр хэрэгжүүлж, байгаль орчинд ээлтэй аялалыг дэмжиж байна.</p>', 8, NULL, NULL, 2901, 4, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-24 23:00:00'),
(28, 1, 'Улаанбаатарт шинэ органик хоолны зах нээгдлээ', 'ulaanbaatart-shine-organik-khoolny-zakh-neegdlee', '0ecc14940b07ffa73c54b8ebee7367a5', 'органик хоол, эрүүл хоол, амьдралын хэв маяг', 'Улаанбаатар хотод шинэ органик хоолны зах нээгдэж, эрүүл хоололтыг дэмжих алхам хийв.', '<p>Улаанбаатар хотын төвд шинэ органик хоолны зах нээлтээ хийлээ. Тус зах нь 50 гаруй жижиг дунд фермерүүдийн бүтээгдэхүүнийг худалдаалж байна.</p><p>Органик хүнсний бүтээгдэхүүний эрэлт сүүлийн жилүүдэд эрс нэмэгдсэн бөгөөд иргэд эрүүл хоололтод анхаарч эхэлсэн нь энэхүү захын нээлтэд нөлөөллөө.</p><p>Зах 7 хоногийн бүх өдөр 08:00-20:00 цагийн хооронд ажиллах бөгөөд гэрийн хүргэлтийн үйлчилгээ ч байна.</p>', 8, NULL, NULL, 1700, 2, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-23 04:00:00'),
(29, 1, 'Монгол ардын хоолны шинэ чиг хандлага', 'mongol-ardyn-khoolny-shine-chig-khandlaga', '45030f1bf267a02cb6413f3673ccc3df', 'хоол, уламжлал, гастрономи', 'Монгол ардын уламжлалт хоолыг орчин үеийн хэлбэрээр бэлтгэх чиг хандлага тархаж байна.', '<p>Монгол ардын уламжлалт хоолыг орчин үеийн хэлбэрээр бэлтгэх \"шинэ монгол хоол\" чиг хандлага сүүлийн үед тэргүүлэгч ресторануудад тархаж байна.</p><p>Бууз, хуушуур, цуйван зэрэг уламжлалт хоолыг замын дагуу олон улсын стандартаар бэлтгэж, шинэ амт нэмж, гоёмсог хэлбэрээр үйлчилж байна.</p><p>Энэхүү чиг хандлага нь гадаадын жуулчдын дунд ихээхэн сонирхол татаж, Монгол хоолны соёлыг дэлхийд таниулахад тусалж байна.</p>', 8, NULL, NULL, 2400, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-20 07:00:00'),
(30, 1, 'Хөвсгөл нуур дэлхийн байгалийн өвд бүртгэгдлээ', 'khovsgol-nuur-delkhiin-baigaliin-ovd-burtgegdlee', 'a7bf019ff0377a3c91dcee2aad6c430b', 'хөвсгөл, юнеско, байгаль', 'ЮНЕСКО Хөвсгөл нуурыг дэлхийн байгалийн өвийн жагсаалтад бүртгэлээ.', '<p>ЮНЕСКО-оос Хөвсгөл нуурыг дэлхийн байгалийн өвийн жагсаалтад бүртгэсэн шийдвэр гаргалаа. Энэ нь Монголын аялал жуулчлал, байгаль хамгааллын салбарт томоохон ач холбогдолтой юм.</p><p>Хөвсгөл нуур нь цэвэр усны нөөцөөрөө дэлхийд 2-т ордог бөгөөд өвөрмөц биологийн олон янз байдлаараа алдартай.</p><p>Засгийн газраас нуурын орчныг хамгаалах тусгай бүсийн менежментийн төлөвлөгөөг батлуулж, жуулчдын тоог зохицуулах арга хэмжээ авч байна.</p>', 8, NULL, NULL, 5100, 1, 0, 1, 1, 0, 1, 1, 'post', NULL, 'local', NULL, NULL, NULL, 1, 1, NULL, NULL, 1, NULL, 1, 0, NULL, NULL, NULL, NULL, '2026-03-18 01:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `post_audios`
--

DROP TABLE IF EXISTS `post_audios`;
CREATE TABLE IF NOT EXISTS `post_audios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `audio_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`),
  KEY `idx_audio_id` (`audio_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_files`
--

DROP TABLE IF EXISTS `post_files`;
CREATE TABLE IF NOT EXISTS `post_files` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `file_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`),
  KEY `idx_file_id` (`file_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_gallery_items`
--

DROP TABLE IF EXISTS `post_gallery_items`;
CREATE TABLE IF NOT EXISTS `post_gallery_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_general_ci,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_large` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_description` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `item_order` smallint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_images`
--

DROP TABLE IF EXISTS `post_images`;
CREATE TABLE IF NOT EXISTS `post_images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `image_big` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_default` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_item_images`
--

DROP TABLE IF EXISTS `post_item_images`;
CREATE TABLE IF NOT EXISTS `post_item_images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_type` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '''quiz''',
  `image_default` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_small` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `image_mime` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'jpg',
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_item_type` (`item_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_list_items`
--

DROP TABLE IF EXISTS `post_list_items`;
CREATE TABLE IF NOT EXISTS `post_list_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_general_ci,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_large` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_description` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `item_order` smallint DEFAULT NULL,
  `parent_link_num` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_pageviews_month`
--

DROP TABLE IF EXISTS `post_pageviews_month`;
CREATE TABLE IF NOT EXISTS `post_pageviews_month` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `post_user_id` int DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `reward_amount` double NOT NULL DEFAULT '0',
  `visit_hash` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_post_user_id` (`post_user_id`),
  KEY `idx_user_rewards` (`post_user_id`,`reward_amount`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post_pageviews_month`
--

INSERT INTO `post_pageviews_month` (`id`, `post_id`, `post_user_id`, `ip_address`, `reward_amount`, `visit_hash`, `created_at`) VALUES
(1, 10, 1, '::1', 0, '46337c263a8329316d9d827d19ec3479', '2026-03-25 01:10:46'),
(2, 27, 1, '::1', 0, '40688edcc4c55851a7a93cc8ab316411', '2026-03-25 01:11:00'),
(3, 24, 1, '::1', 0, 'f762847e6f51a7955a824c4612ee5264', '2026-03-25 01:12:24'),
(4, 13, 1, '::1', 0, 'f0a218dc6e09777e2d0921645e9e7865', '2026-03-25 01:14:46');

-- --------------------------------------------------------

--
-- Table structure for table `post_poll_votes`
--

DROP TABLE IF EXISTS `post_poll_votes`;
CREATE TABLE IF NOT EXISTS `post_poll_votes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `question_id` int DEFAULT NULL,
  `answer_id` int DEFAULT NULL,
  `user_id` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`),
  KEY `idx_question_id` (`question_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_answer_id` (`answer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_selections`
--

DROP TABLE IF EXISTS `post_selections`;
CREATE TABLE IF NOT EXISTS `post_selections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `selection_type` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post_selections`
--

INSERT INTO `post_selections` (`id`, `post_id`, `selection_type`) VALUES
(1, 17, 'slider'),
(2, 26, 'slider'),
(3, 13, 'slider'),
(4, 30, 'slider'),
(5, 10, 'slider'),
(8, 20, 'featured'),
(9, 18, 'featured'),
(10, 21, 'featured'),
(11, 6, 'featured'),
(12, 12, 'featured'),
(15, 27, 'breaking'),
(16, 21, 'breaking'),
(17, 13, 'breaking'),
(18, 17, 'recommended'),
(19, 26, 'recommended'),
(20, 13, 'recommended'),
(21, 30, 'recommended'),
(22, 10, 'recommended'),
(23, 20, 'recommended'),
(24, 18, 'recommended'),
(25, 21, 'recommended');

-- --------------------------------------------------------

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
CREATE TABLE IF NOT EXISTS `post_tags` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tag_id` int DEFAULT NULL,
  `post_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`),
  KEY `idx_tag_post` (`tag_id`,`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post_tags`
--

INSERT INTO `post_tags` (`id`, `tag_id`, `post_id`) VALUES
(17, 1, 9),
(22, 1, 11),
(24, 1, 12),
(26, 1, 14),
(34, 1, 19),
(37, 1, 22),
(45, 1, 28),
(1, 2, 1),
(4, 2, 2),
(6, 2, 3),
(10, 3, 5),
(13, 3, 7),
(11, 4, 6),
(2, 5, 1),
(19, 5, 10),
(28, 5, 15),
(38, 5, 23),
(21, 6, 11),
(46, 6, 28),
(27, 7, 14),
(30, 8, 17),
(33, 8, 19),
(43, 9, 27),
(48, 9, 29),
(49, 9, 30),
(18, 10, 9),
(40, 10, 24),
(44, 10, 27),
(50, 10, 30),
(7, 11, 4),
(9, 12, 5),
(12, 12, 6),
(14, 12, 7),
(16, 12, 8),
(20, 13, 10),
(25, 13, 13),
(29, 13, 16),
(36, 14, 21),
(8, 15, 4),
(3, 17, 2),
(15, 17, 8),
(39, 17, 24),
(41, 17, 25),
(42, 17, 26),
(5, 19, 3),
(23, 19, 12),
(31, 19, 17),
(32, 19, 18),
(35, 19, 20),
(47, 20, 29);

-- --------------------------------------------------------

--
-- Table structure for table `quiz_answers`
--

DROP TABLE IF EXISTS `quiz_answers`;
CREATE TABLE IF NOT EXISTS `quiz_answers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_id` int DEFAULT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `answer_text` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT NULL,
  `assigned_result_id` int DEFAULT '0',
  `total_votes` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_question_id` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_questions`
--

DROP TABLE IF EXISTS `quiz_questions`;
CREATE TABLE IF NOT EXISTS `quiz_questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `question` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `description` text COLLATE utf8mb4_general_ci,
  `question_order` int DEFAULT '1',
  `answer_format` varchar(30) COLLATE utf8mb4_general_ci DEFAULT 'small_image',
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_results`
--

DROP TABLE IF EXISTS `quiz_results`;
CREATE TABLE IF NOT EXISTS `quiz_results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `result_title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `description` text COLLATE utf8mb4_general_ci,
  `min_correct_count` mediumint DEFAULT NULL,
  `max_correct_count` mediumint DEFAULT NULL,
  `result_order` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reactions`
--

DROP TABLE IF EXISTS `reactions`;
CREATE TABLE IF NOT EXISTS `reactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `re_like` int DEFAULT '0',
  `re_dislike` int DEFAULT '0',
  `re_love` int DEFAULT '0',
  `re_funny` int DEFAULT '0',
  `re_angry` int DEFAULT '0',
  `re_sad` int DEFAULT '0',
  `re_wow` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reactions`
--

INSERT INTO `reactions` (`id`, `post_id`, `re_like`, `re_dislike`, `re_love`, `re_funny`, `re_angry`, `re_sad`, `re_wow`) VALUES
(1, 1, 58, 1, 22, 14, 0, 4, 7),
(2, 2, 23, 3, 20, 9, 1, 4, 20),
(3, 3, 40, 2, 16, 8, 2, 0, 7),
(4, 4, 48, 1, 27, 2, 1, 4, 17),
(5, 5, 14, 1, 13, 8, 2, 4, 22),
(6, 6, 13, 2, 28, 11, 0, 2, 6),
(7, 7, 33, 4, 11, 5, 0, 2, 6),
(8, 8, 29, 2, 5, 10, 1, 0, 9),
(9, 9, 22, 1, 25, 8, 2, 2, 19),
(10, 10, 42, 4, 13, 12, 1, 2, 21),
(11, 11, 24, 3, 26, 7, 0, 2, 22),
(12, 12, 32, 1, 34, 1, 1, 3, 21),
(13, 13, 26, 4, 20, 13, 2, 3, 19),
(14, 14, 18, 1, 34, 14, 2, 4, 8),
(15, 15, 54, 3, 23, 2, 2, 4, 8),
(16, 16, 31, 1, 16, 12, 0, 0, 7),
(17, 17, 52, 2, 32, 0, 1, 3, 16),
(18, 18, 25, 2, 25, 12, 0, 0, 3),
(19, 19, 59, 4, 9, 3, 2, 4, 10),
(20, 20, 18, 3, 10, 9, 1, 1, 8),
(21, 21, 49, 0, 31, 4, 2, 4, 8),
(22, 22, 56, 3, 33, 8, 2, 4, 20),
(23, 23, 36, 0, 24, 2, 2, 0, 13),
(24, 24, 29, 2, 34, 8, 0, 2, 6),
(25, 25, 35, 4, 14, 11, 2, 3, 7),
(26, 26, 11, 2, 6, 14, 2, 3, 9),
(27, 27, 34, 2, 8, 14, 1, 1, 8),
(28, 28, 44, 3, 33, 14, 0, 2, 6),
(29, 29, 30, 2, 16, 4, 1, 1, 17),
(30, 30, 12, 0, 7, 3, 2, 4, 19);

-- --------------------------------------------------------

--
-- Table structure for table `reading_lists`
--

DROP TABLE IF EXISTS `reading_lists`;
CREATE TABLE IF NOT EXISTS `reading_lists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_post_id` (`post_id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_name` text COLLATE utf8mb4_general_ci,
  `permissions` text COLLATE utf8mb4_general_ci,
  `is_default` tinyint(1) DEFAULT '0',
  `is_super_admin` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `role_name`, `permissions`, `is_default`, `is_super_admin`) VALUES
(1, 'a:1:{i:0;a:2:{s:7:\"lang_id\";s:1:\"1\";s:4:\"name\";s:11:\"Super Admin\";}}', '', 1, 1),
(2, 'a:1:{i:0;a:2:{s:7:\"lang_id\";s:1:\"1\";s:4:\"name\";s:6:\"Author\";}}', 'add_post,admin_panel', 1, 0),
(3, 'a:1:{i:0;a:2:{s:7:\"lang_id\";s:1:\"1\";s:4:\"name\";s:6:\"Member\";}}', '', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `rss_feeds`
--

DROP TABLE IF EXISTS `rss_feeds`;
CREATE TABLE IF NOT EXISTS `rss_feeds` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `feed_name` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `feed_url` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `post_limit` smallint DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `image_saving_method` varchar(30) COLLATE utf8mb4_general_ci DEFAULT 'url',
  `auto_update` tinyint(1) DEFAULT '1',
  `read_more_button` tinyint(1) DEFAULT '1',
  `read_more_button_text` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'Read More',
  `user_id` int DEFAULT NULL,
  `add_posts_as_draft` tinyint(1) DEFAULT '0',
  `is_cron_updated` tinyint(1) DEFAULT '0',
  `generate_keywords_from_title` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int NOT NULL DEFAULT '1',
  `site_title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `home_title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'Index',
  `site_description` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `keywords` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `application_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `primary_font` smallint DEFAULT '20',
  `secondary_font` smallint DEFAULT '10',
  `tertiary_font` smallint DEFAULT '34',
  `social_media_data` text COLLATE utf8mb4_general_ci,
  `optional_url_button_name` varchar(500) COLLATE utf8mb4_general_ci DEFAULT 'Click Here To See More',
  `about_footer` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_text` text COLLATE utf8mb4_general_ci,
  `contact_address` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_phone` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `copyright` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cookies_warning` tinyint(1) DEFAULT '0',
  `cookies_warning_text` text COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `lang_id`, `site_title`, `home_title`, `site_description`, `keywords`, `application_name`, `primary_font`, `secondary_font`, `tertiary_font`, `social_media_data`, `optional_url_button_name`, `about_footer`, `contact_text`, `contact_address`, `contact_email`, `contact_phone`, `copyright`, `cookies_warning`, `cookies_warning_text`) VALUES
(1, 1, 'ОДОД Мэдээ', 'Нүүр хуудас', 'Монголын хамгийн шинэ мэдээ, мэдээлэл, нийтлэл, спорт, технологи, амьдралын хэв маяг', 'монгол мэдээ, мэдээлэл, нийтлэл, спорт, технологи, улс төр, эдийн засаг', 'ОДОД Мэдээ', 20, 10, 34, NULL, 'Дэлгэрэнгүй', 'ОДОД Мэдээ нь Монголын тэргүүлэгч мэдээллийн сайт бөгөөд танд хамгийн шинэ, бодит мэдээллийг хүргэж байна.', 'Бидэнтэй холбогдох бол доорх маягтыг бөглөнө үү.', 'Улаанбаатар хот, Сүхбаатар дүүрэг, Энхтайвны өргөн чөлөө 15', 'info@odod.mn', '+976-7011-1234', '© 2026 ОДОД Мэдээ. Бүх эрх хуулиар хамгаалагдсан.', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

DROP TABLE IF EXISTS `subscribers`;
CREATE TABLE IF NOT EXISTS `subscribers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `token` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `email`, `token`, `created_at`) VALUES
(1, 'dulguun@mail.mn', '3e2785c89973b9b47e4779de4e38a921', '2026-02-23 01:04:47'),
(2, 'enkhtuya@mail.mn', '060c4f0987516ac3b1516f05dbca2f07', '2026-02-28 01:04:47'),
(3, 'boldbaatar@mail.mn', '786c30a122b351111285a55e1d35dd45', '2026-03-05 01:04:47'),
(4, 'ariunzaya@mail.mn', 'e42cf0c0b9ae403d0f1c1fe900b2063c', '2026-03-10 01:04:47'),
(5, 'munkhjargal@mail.mn', '17725986c50c6264be8ce5af43ce6dad', '2026-03-15 01:04:47'),
(6, 'bayarmaa@mail.mn', 'ca9e394fd78b5c4e26dd881fa11d5ed8', '2026-03-18 01:04:47'),
(7, 'temuulen@mail.mn', '7a95672b183ef7c1912b622196f0fe37', '2026-03-20 01:04:47'),
(8, 'narantsetseg@mail.mn', '25055e9b17c3efa8ccace723c90dacd7', '2026-03-22 01:04:47'),
(9, 'ganzorig@mail.mn', '38d14b1d9b95061b12208f4b0f59e023', '2026-03-24 01:04:47'),
(10, 'sarnai@mail.mn', '353881dd3c45e9c2dbc113bf95df1a8c', '2026-03-25 01:04:47');

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
CREATE TABLE IF NOT EXISTS `tags` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tag` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tag_slug` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `lang_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_tag_slug` (`tag_slug`),
  KEY `idx_lang_id` (`lang_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `tag`, `tag_slug`, `lang_id`) VALUES
(1, 'Улаанбаатар', 'ulaanbaatar', 1),
(2, 'Засгийн газар', 'zasgiin-gazar', 1),
(3, 'Монгол банк', 'mongol-bank', 1),
(4, 'Уул уурхай', 'uul-uurkhai', 1),
(5, 'Боловсрол', 'bolovsrol', 1),
(6, 'Эрүүл мэнд', 'eruul-mend', 1),
(7, 'Хөл бөмбөг', 'khol-bombog', 1),
(8, 'Хиймэл оюун ухаан', 'khiimel-oyuun-ukhaan', 1),
(9, 'Аялал жуулчлал', 'ayalal-juulchlal', 1),
(10, 'Уур амьсгал', 'uur-amisgal', 1),
(11, 'Сонгууль', 'songuuli', 1),
(12, 'Төгрөг', 'togrog', 1),
(13, 'Олимп', 'olimp', 1),
(14, 'Кино урлаг', 'kino-urlag', 1),
(15, 'Монгол ардын нам', 'mongol-ardyn-nam', 1),
(16, 'Ардчилсан нам', 'ardchilsan-nam', 1),
(17, 'Гадаад харилцаа', 'gadaad-khariltsaa', 1),
(18, 'Хүний эрх', 'khunii-erkh', 1),
(19, 'Цахим шилжилт', 'tsakhim-shiljilt', 1),
(20, 'Хөдөө аж ахуй', 'khodoo-aj-akhui', 1);

-- --------------------------------------------------------

--
-- Table structure for table `themes`
--

DROP TABLE IF EXISTS `themes`;
CREATE TABLE IF NOT EXISTS `themes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `theme` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `theme_folder` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `theme_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `theme_color` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `block_color` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mega_menu_color` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `themes`
--

INSERT INTO `themes` (`id`, `theme`, `theme_folder`, `theme_name`, `theme_color`, `block_color`, `mega_menu_color`, `is_active`) VALUES
(1, 'magazine', 'magazine', 'Magazine', '#2d65fe', '#161616', '#f9f9f9', 1),
(2, 'news', 'magazine', 'News', '#0f88f1', '#101010', '#1e1e1e', 0),
(3, 'classic', 'classic', 'Classic', '#19bc9c', '#161616', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '''name@domain.com''',
  `email_status` tinyint(1) DEFAULT '0',
  `token` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role_id` int DEFAULT '3',
  `user_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '''registered''',
  `google_id` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `facebook_id` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `vk_id` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cover_image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `social_media_data` text COLLATE utf8mb4_general_ci,
  `status` tinyint(1) DEFAULT '1',
  `about_me` varchar(5000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_seen` timestamp NULL DEFAULT NULL,
  `show_email_on_profile` tinyint(1) DEFAULT '1',
  `show_rss_feeds` tinyint(1) DEFAULT '1',
  `reward_system_enabled` tinyint(1) DEFAULT '0',
  `balance` double DEFAULT '0',
  `total_pageviews` int DEFAULT '0',
  `payout_methods` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_reward_system_enabled` (`reward_system_enabled`),
  KEY `idx_reward_balance` (`balance`),
  KEY `idx_slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `slug`, `email`, `email_status`, `token`, `password`, `role_id`, `user_type`, `google_id`, `facebook_id`, `vk_id`, `avatar`, `cover_image`, `social_media_data`, `status`, `about_me`, `last_seen`, `show_email_on_profile`, `show_rss_feeds`, `reward_system_enabled`, `balance`, `total_pageviews`, `payout_methods`, `created_at`) VALUES
(1, 'admin', 'admin', 'btsbodi@gmail.com', 1, '69c32f53be0223-60146544-49183882', '$2y$10$f4m4vIjPUeFFnkkzAlDZxOB6F43uN5e/xfAKTrwWKdc8BmY2PKrKi', 1, 'registered', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-03-25 01:15:16', 1, 1, 0, 0, 0, NULL, '2026-03-25 00:41:55');

-- --------------------------------------------------------

--
-- Table structure for table `videos`
--

DROP TABLE IF EXISTS `videos`;
CREATE TABLE IF NOT EXISTS `videos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `video_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `video_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `storage` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'local',
  `user_id` int DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `widgets`
--

DROP TABLE IF EXISTS `widgets`;
CREATE TABLE IF NOT EXISTS `widgets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lang_id` int DEFAULT '1',
  `title` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_general_ci,
  `type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `widget_order` int DEFAULT '1',
  `visibility` int DEFAULT '1',
  `is_custom` int DEFAULT '1',
  `display_category_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `widgets`
--

INSERT INTO `widgets` (`id`, `lang_id`, `title`, `content`, `type`, `widget_order`, `visibility`, `is_custom`, `display_category_id`, `created_at`) VALUES
(1, 1, 'Биднийг дагаарай', NULL, 'follow-us', 2, 1, 0, NULL, '2025-02-17 12:01:25'),
(2, 1, 'Эрэлттэй нийтлэлүүд', NULL, 'popular-posts', 1, 1, 0, NULL, '2025-02-17 12:01:25'),
(3, 1, 'Санал болгох нийтлэлүүд', NULL, 'recommended-posts', 3, 1, 0, NULL, '2025-02-17 12:01:25'),
(4, 1, 'Түгээмэл шошгууд', NULL, 'tags', 4, 1, 0, NULL, '2025-02-17 12:01:25'),
(5, 1, 'Санал асуулга', NULL, 'poll', 5, 1, 0, NULL, '2025-02-17 12:01:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `posts`
--
ALTER TABLE `posts` ADD FULLTEXT KEY `idx_fulltext` (`title`,`summary`,`content`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
