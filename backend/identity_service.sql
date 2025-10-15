-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 15, 2025 at 06:38 AM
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
-- Database: `identity_service`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `logo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`, `logo`) VALUES
(1, 'Porsche', 'Mẫu xe sang trọng', '2025-10-04 13:34:14', 'http://localhost:8888/api/v1/file/media/download/829c301d-a78a-4564-8986-731fc9b44047.png'),
(2, 'Mercedes', 'Mercedes-Benz (gọi tắt là Mec) là thương hiệu ô tô hạng sang đến từ Đức', '2025-10-04 07:04:06', 'http://localhost:8888/api/v1/file/media/download/8e6d691c-adee-464b-bd8a-16ff41cec736.png'),
(3, 'Toyota', 'Toyota là hãng xe nổi tiếng của Nhật Bản, được biết đến với độ bền, tiết kiệm nhiên liệu và chất lượng ổn định.', '2025-10-10 21:42:17', 'http://localhost:8888/api/v1/file/media/download/943c8e99-5173-4d87-a53f-f82ed88c41d7.png'),
(4, 'Honda', 'Honda là thương hiệu ô tô và xe máy hàng đầu Nhật Bản, nổi tiếng với các dòng xe tiết kiệm nhiên liệu và động cơ bền bỉ.', '2025-10-10 21:42:47', 'http://localhost:8888/api/v1/file/media/download/01a0de6f-9ea2-4e37-9e4b-b6f39e77a95e.png'),
(5, 'BMW', 'BMW (Bayerische Motoren Werke) là hãng xe sang đến từ Đức, nổi tiếng với khả năng vận hành mạnh mẽ và thiết kế thể thao.', '2025-10-10 21:43:05', 'http://localhost:8888/api/v1/file/media/download/7bd8e168-2300-444a-a7c9-516d13dad36a.png'),
(6, 'Audi', 'Audi là thương hiệu xe sang của Đức, nổi tiếng với công nghệ tiên tiến và thiết kế hiện đại.', '2025-10-10 21:44:01', 'http://localhost:8888/api/v1/file/media/download/42b82741-98ef-49bf-a69e-641cb1adf93d.png'),
(7, 'Hyundai', 'Hyundai là hãng xe hàng đầu Hàn Quốc, cung cấp nhiều dòng xe phổ thông và hiện đại, có mặt rộng rãi tại Việt Nam.', '2025-10-10 21:44:45', 'http://localhost:8888/api/v1/file/media/download/42f9c43a-6cac-4491-98b8-2901e816a5f9.png'),
(8, 'Ford', 'Ford là hãng xe đến từ Mỹ, nổi bật với các dòng xe bán tải, SUV và xe thể thao mạnh mẽ.', '2025-10-10 21:45:09', 'http://localhost:8888/api/v1/file/media/download/612bac8f-3268-4309-be91-29f5421b07e0.png'),
(9, 'Mazda', 'Mazda là hãng xe Nhật Bản được yêu thích nhờ thiết kế Kodo và công nghệ động cơ SkyActiv tiết kiệm nhiên liệu.', '2025-10-10 21:45:25', 'http://localhost:8888/api/v1/file/media/download/2f2b53da-1d9d-4fd3-9bb3-e9633b8e5167.png'),
(10, 'Ferrari', 'Ferrari là thương hiệu siêu xe đến từ Ý, biểu tượng của tốc độ, hiệu suất và đẳng cấp.', '2025-10-10 21:45:56', 'http://localhost:8888/api/v1/file/media/download/38c98d77-9a6e-4009-b7d9-bbf468b203d9.png');

-- --------------------------------------------------------

--
-- Table structure for table `chat_message`
--

CREATE TABLE `chat_message` (
  `id` bigint(20) NOT NULL,
  `conversation_id` varchar(255) NOT NULL,
  `sender_id` bigint(20) NOT NULL,
  `message` text NOT NULL,
  `created_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_message`
--

INSERT INTO `chat_message` (`id`, `conversation_id`, `sender_id`, `message`, `created_date`) VALUES
(26, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'vao ddi', '2025-08-30 09:00:57'),
(27, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'đợi xiu pro', '2025-08-30 09:03:34'),
(28, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'nhanh', '2025-08-30 09:05:23'),
(29, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 's', '2025-08-30 09:08:01'),
(30, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'đợi', '2025-08-30 09:35:11'),
(31, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'e', '2025-08-30 09:40:32'),
(32, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'nhanh', '2025-08-30 09:43:11'),
(33, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'đợi', '2025-08-30 09:44:25'),
(34, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'sds', '2025-08-30 09:53:11'),
(35, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 's', '2025-08-30 09:59:27'),
(36, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'sdas', '2025-08-30 09:59:40'),
(37, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 's', '2025-08-30 11:31:03'),
(38, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'ss', '2025-08-30 12:14:54'),
(39, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'sao đất', '2025-08-30 12:14:59'),
(40, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'Hôm này chời đẹp thế không ra ngoài chơi à', '2025-08-30 12:17:46'),
(41, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'dsa', '2025-08-30 12:20:49'),
(42, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'dsa', '2025-08-30 12:20:50'),
(43, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'Hôm nay chời đẹp thật ', '2025-08-30 12:23:59'),
(44, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'Hôm nay chời đẹp thật ', '2025-08-30 12:27:12'),
(45, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'Hôm nay chời đẹp thật ', '2025-08-30 12:28:30'),
(46, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'đâu đấy', '2025-08-30 12:33:37'),
(47, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'đâu đấy', '2025-08-30 12:33:37'),
(48, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'ơi', '2025-08-30 12:33:59'),
(49, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'ơi', '2025-08-30 12:33:59'),
(50, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'Chơi đê', '2025-08-30 12:34:47'),
(51, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'Đơi', '2025-08-30 12:37:03'),
(52, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'gì', '2025-08-30 12:37:09'),
(53, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 's', '2025-08-30 12:58:20'),
(54, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'ơi', '2025-08-30 12:58:24'),
(55, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 's', '2025-08-30 13:03:59'),
(56, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'Đi đầu đấy', '2025-08-30 13:05:11'),
(57, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'chịu thôi', '2025-08-30 13:05:44'),
(58, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'lo', '2025-08-30 13:29:32'),
(59, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 's', '2025-08-30 13:35:48'),
(60, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'chụ chet roi', '2025-08-30 13:35:55'),
(61, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'e', '2025-08-30 14:12:54'),
(62, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 's', '2025-08-30 14:12:59'),
(63, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'sda', '2025-08-30 14:13:03'),
(64, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'e', '2025-08-30 14:14:05'),
(65, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'sd', '2025-08-30 14:16:30'),
(66, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'dsa', '2025-08-30 14:16:45'),
(67, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 's', '2025-08-30 14:23:11'),
(68, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'ơi', '2025-08-30 14:23:25'),
(69, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'bạn ơi', '2025-08-30 14:24:21'),
(70, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'ơi', '2025-08-30 14:25:20'),
(71, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'e', '2025-08-30 14:27:18'),
(72, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'gì đấy', '2025-08-30 14:27:38');

-- --------------------------------------------------------

--
-- Table structure for table `conversation`
--

CREATE TABLE `conversation` (
  `id` varchar(36) NOT NULL,
  `type` varchar(20) NOT NULL,
  `participants_hash` varchar(255) NOT NULL,
  `created_date` datetime(6) NOT NULL,
  `modified_date` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `conversation`
--

INSERT INTO `conversation` (`id`, `type`, `participants_hash`, `created_date`, `modified_date`) VALUES
('53bdb93a-f353-48e6-929a-1e28a1dffe58', 'DIRECT', '56_58', '2025-08-28 06:11:55.000000', '2025-08-28 06:11:55.000000'),
('95468964-51e6-4752-8bc8-9f6650888f33', 'DIRECT', '49_58', '2025-08-28 06:11:55.000000', '2025-08-28 06:11:55.000000'),
('f6a57871-a2bf-4256-a584-d4896ec7ab61', 'DIRECT', '49_56', '2025-08-29 06:05:04.000000', '2025-08-29 06:05:04.000000');

-- --------------------------------------------------------

--
-- Table structure for table `conversation_participant`
--

CREATE TABLE `conversation_participant` (
  `id` bigint(20) NOT NULL,
  `conversation_id` varchar(64) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'MEMBER',
  `joined_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `conversation_participant`
--

INSERT INTO `conversation_participant` (`id`, `conversation_id`, `user_id`, `role`, `joined_at`) VALUES
(33, '53bdb93a-f353-48e6-929a-1e28a1dffe58', 58, 'MEMBER', '2025-08-27 23:11:55'),
(34, '95468964-51e6-4752-8bc8-9f6650888f33', 58, 'MEMBER', '2025-08-27 23:11:55'),
(35, '53bdb93a-f353-48e6-929a-1e28a1dffe58', 56, 'MEMBER', '2025-08-27 23:11:55'),
(36, '95468964-51e6-4752-8bc8-9f6650888f33', 49, 'MEMBER', '2025-08-27 23:11:55'),
(37, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 49, 'MEMBER', '2025-08-28 23:05:04'),
(38, 'f6a57871-a2bf-4256-a584-d4896ec7ab61', 56, 'MEMBER', '2025-08-28 23:05:04');

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` varchar(100) NOT NULL,
  `owner_id` bigint(100) NOT NULL,
  `content_type` varchar(255) DEFAULT NULL,
  `size` bigint(20) NOT NULL,
  `md5_checksum` varchar(64) DEFAULT NULL,
  `path` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `owner_id`, `content_type`, `size`, `md5_checksum`, `path`) VALUES
('01a0de6f-9ea2-4e37-9e4b-b6f39e77a95e.png', 49, 'image/png', 188984, '01aec4e8e2225fddb50c875d957543f6', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\01a0de6f-9ea2-4e37-9e4b-b6f39e77a95e.png'),
('03678c65-a2a9-4c7b-b1ab-cddb177e11b7.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\03678c65-a2a9-4c7b-b1ab-cddb177e11b7.png'),
('042a592a-2fe5-4a1f-9684-48ebc99caf57.png', 49, 'image/png', 8640, 'ec3a60c8c6539a07eb70b52f6737ea6e', 'D:\\Spring boot\\OtoProject\\uploads\\042a592a-2fe5-4a1f-9684-48ebc99caf57.png'),
('07cff769-706b-4986-8f15-1af2b0acee9a.png', 58, 'image/png', 412022, '23dbb82f0cf555d955b4299920fbd1e5', 'D:\\Spring boot\\OtoProject\\uploads\\07cff769-706b-4986-8f15-1af2b0acee9a.png'),
('08dc5c77-80fc-4fbf-9b27-e98d38f707fb.jpg', 58, 'image/jpeg', 19655, '3c2d20c1fb8718836c7512e6e89de7ff', 'D:\\Spring boot\\OtoProject\\uploads\\08dc5c77-80fc-4fbf-9b27-e98d38f707fb.jpg'),
('0a85a3d4-5ecc-4c9f-a75a-399369713098.jpg', 49, 'image/jpeg', 242505, 'a7ead6c2a7a9ea14b5bfc982039f16b3', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\0a85a3d4-5ecc-4c9f-a75a-399369713098.jpg'),
('0fd01a02-2671-45b7-a5e2-80c39e4238db.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject\\uploads\\0fd01a02-2671-45b7-a5e2-80c39e4238db.jpg'),
('1bcda295-6edb-425e-b578-c093312e5a1c.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\1bcda295-6edb-425e-b578-c093312e5a1c.png'),
('1cc9eb89-19e8-498f-b36f-38b931e6d9fc.jpg', 49, 'image/jpeg', 19655, '3c2d20c1fb8718836c7512e6e89de7ff', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\1cc9eb89-19e8-498f-b36f-38b931e6d9fc.jpg'),
('1dca3e18-df94-4c84-bfde-2128d5017455.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\1dca3e18-df94-4c84-bfde-2128d5017455.jpg'),
('1e9d7de1-3111-4d64-a6bb-e72522cbd456.jpg', 49, 'image/jpeg', 105045, '9a51b12ac758ae2413a731fb271423ce', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\1e9d7de1-3111-4d64-a6bb-e72522cbd456.jpg'),
('2113efe1-7708-4e3c-b9a6-ff6a48421b4d.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\2113efe1-7708-4e3c-b9a6-ff6a48421b4d.png'),
('234286ee-5ca5-46aa-93f6-36c64c51097c.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\234286ee-5ca5-46aa-93f6-36c64c51097c.png'),
('25bceecb-93b1-4771-b331-f5deea4f21ad.jpg', 49, 'image/jpeg', 138251, '7a059646e13e1e9b540843ea2516e1d8', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\25bceecb-93b1-4771-b331-f5deea4f21ad.jpg'),
('274fd180-1994-4558-be2b-02323a894b7f.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\274fd180-1994-4558-be2b-02323a894b7f.png'),
('28219abf-4c86-44be-9442-f20c96100acf.jpg', 58, 'image/jpeg', 19655, '3c2d20c1fb8718836c7512e6e89de7ff', 'D:\\Spring boot\\OtoProject\\uploads\\28219abf-4c86-44be-9442-f20c96100acf.jpg'),
('2993dd93-30ec-4379-9a21-8ce1c90390c1.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\2993dd93-30ec-4379-9a21-8ce1c90390c1.png'),
('2af23b61-2ae6-40d1-bc21-3f535ee70942.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\2af23b61-2ae6-40d1-bc21-3f535ee70942.png'),
('2f2b53da-1d9d-4fd3-9bb3-e9633b8e5167.png', 49, 'image/png', 211494, 'de59626cb2202200e1515da5fdad2e80', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\2f2b53da-1d9d-4fd3-9bb3-e9633b8e5167.png'),
('2f59cb93-0c06-4de0-a241-cbb0438b5382.jpg', 49, 'image/jpeg', 6471, 'e4b5a91a951bd3e935945ef74f0edadb', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\2f59cb93-0c06-4de0-a241-cbb0438b5382.jpg'),
('3235795d-06fb-4729-a3b3-6dacf97f01ea.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\3235795d-06fb-4729-a3b3-6dacf97f01ea.png'),
('326b9223-1666-4db0-bc41-646de277415e.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\326b9223-1666-4db0-bc41-646de277415e.jpg'),
('3669d67e-e811-4072-bb7f-1fd50b06a860.png', 58, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject\\uploads\\3669d67e-e811-4072-bb7f-1fd50b06a860.png'),
('36d34ee5-a3ca-4725-b236-2c58f4700b67.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\36d34ee5-a3ca-4725-b236-2c58f4700b67.png'),
('38c98d77-9a6e-4009-b7d9-bbf468b203d9.png', 49, 'image/png', 314213, '0344fe101b599f25c8edb1525258a260', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\38c98d77-9a6e-4009-b7d9-bbf468b203d9.png'),
('3a358f8d-5cd0-4872-b955-c4b96d257b41.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\3a358f8d-5cd0-4872-b955-c4b96d257b41.png'),
('3f3c3522-4a5e-4c7b-b62d-f2e8e67c269c.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\3f3c3522-4a5e-4c7b-b62d-f2e8e67c269c.png'),
('40792063-aa5e-4810-8d30-eba6fc4014fa.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject\\uploads\\40792063-aa5e-4810-8d30-eba6fc4014fa.jpg'),
('42b82741-98ef-49bf-a69e-641cb1adf93d.png', 49, 'image/png', 79569, 'fbe5d7258aa32264cb95ded4fdc15a38', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\42b82741-98ef-49bf-a69e-641cb1adf93d.png'),
('42f9c43a-6cac-4491-98b8-2901e816a5f9.png', 49, 'image/png', 137009, '13f42a8e342231c2ac8d0fa181e87418', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\42f9c43a-6cac-4491-98b8-2901e816a5f9.png'),
('4399d08e-66a0-4622-87a1-0c6169dc78e8.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\4399d08e-66a0-4622-87a1-0c6169dc78e8.jpg'),
('4497aab0-8a26-49c1-b350-22f345b4eb87.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\4497aab0-8a26-49c1-b350-22f345b4eb87.png'),
('45dea234-9b35-4d3d-900c-a3fee68b81db.jpg', 49, 'image/jpeg', 30406, '04718b78b08c1deff7e454e87d189ba6', 'D:\\Spring boot\\OtoProject\\uploads\\45dea234-9b35-4d3d-900c-a3fee68b81db.jpg'),
('46a3bf67-d462-4294-a113-2b565245ac12.png', 58, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject\\uploads\\46a3bf67-d462-4294-a113-2b565245ac12.png'),
('472d27ab-529b-4b47-ae07-b5642f49de1f.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\472d27ab-529b-4b47-ae07-b5642f49de1f.jpg'),
('4c57adab-6cc9-451b-b171-4ca0ade66af7.jpg', 58, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject\\uploads\\4c57adab-6cc9-451b-b171-4ca0ade66af7.jpg'),
('4cbed6f3-6091-40bc-a5d3-f741b95fb199.jpg', 49, 'image/jpeg', 19655, '3c2d20c1fb8718836c7512e6e89de7ff', 'D:\\Spring boot\\OtoProject\\uploads\\4cbed6f3-6091-40bc-a5d3-f741b95fb199.jpg'),
('4e9ff31d-234d-44bb-8f9f-eca8a0fe3ddf.png', 49, 'image/png', 8640, 'ec3a60c8c6539a07eb70b52f6737ea6e', 'D:\\Spring boot\\OtoProject\\uploads\\4e9ff31d-234d-44bb-8f9f-eca8a0fe3ddf.png'),
('4f2bbcd5-0c22-413e-b02b-78c754b03354.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\4f2bbcd5-0c22-413e-b02b-78c754b03354.png'),
('4f6c94ff-9697-4867-8804-f74fbcd07f1c.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\4f6c94ff-9697-4867-8804-f74fbcd07f1c.jpg'),
('509f203e-39ad-44f4-a373-061a2128be09.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\509f203e-39ad-44f4-a373-061a2128be09.png'),
('52d2c7b3-4749-495a-85e4-38f1a0d3696b.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\52d2c7b3-4749-495a-85e4-38f1a0d3696b.png'),
('5377ca43-44e5-4653-88aa-1928f0c9de0a.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\5377ca43-44e5-4653-88aa-1928f0c9de0a.png'),
('5ae437ce-f0b8-4fbf-b6b7-643df7ed20a9.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\5ae437ce-f0b8-4fbf-b6b7-643df7ed20a9.png'),
('612bac8f-3268-4309-be91-29f5421b07e0.png', 49, 'image/png', 192506, 'f0f25942642afd5e0d8594df3f95bd63', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\612bac8f-3268-4309-be91-29f5421b07e0.png'),
('63d33841-a9da-40c1-bcae-d04654d71bfb.png', 56, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\63d33841-a9da-40c1-bcae-d04654d71bfb.png'),
('67083a44-638d-4964-a4bb-e35fffe50708.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\67083a44-638d-4964-a4bb-e35fffe50708.png'),
('6a0415f6-19e4-47ee-9c9c-ce7993fe1ae9.png', 58, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\6a0415f6-19e4-47ee-9c9c-ce7993fe1ae9.png'),
('6ce46bd6-2fb2-4008-9609-c44288e66b10.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\6ce46bd6-2fb2-4008-9609-c44288e66b10.png'),
('73a4aa20-bb33-47bb-b20a-8587ed0f6a02.jpg', 49, 'image/jpeg', 672586, '581dd303dcd162a0eb314c7834a65071', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\73a4aa20-bb33-47bb-b20a-8587ed0f6a02.jpg'),
('73db30aa-281f-4649-b7b6-bb857d5c11c2.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject\\uploads\\73db30aa-281f-4649-b7b6-bb857d5c11c2.jpg'),
('7439a653-ed40-4a99-98d5-e65610536f34.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\7439a653-ed40-4a99-98d5-e65610536f34.png'),
('776c4892-87f6-4116-8df5-beb93657a550.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\776c4892-87f6-4116-8df5-beb93657a550.png'),
('78d351fa-7b74-45b6-9c27-dd2378c518fb.jpg', 58, 'image/jpeg', 69951, '7bed2c3c7c0b2dd29ca5ab7dc84ffb8e', 'D:\\Spring boot\\OtoProject\\uploads\\78d351fa-7b74-45b6-9c27-dd2378c518fb.jpg'),
('7bd8e168-2300-444a-a7c9-516d13dad36a.png', 49, 'image/png', 212809, '870c9e1936a68e7b27d9d9a6a3775478', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\7bd8e168-2300-444a-a7c9-516d13dad36a.png'),
('7d03d832-c587-47f0-9447-f204ddf49314.jpg', 49, 'image/jpeg', 672586, '581dd303dcd162a0eb314c7834a65071', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\7d03d832-c587-47f0-9447-f204ddf49314.jpg'),
('800602ee-cd89-4920-88cd-ec33ff530314', 49, NULL, 0, 'd41d8cd98f00b204e9800998ecf8427e', 'D:\\Spring boot\\OtoProject\\uploads\\800602ee-cd89-4920-88cd-ec33ff530314'),
('829c301d-a78a-4564-8986-731fc9b44047.png', 49, 'image/png', 421958, 'a606c22792db7a76fdcc1209ca6fd052', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\829c301d-a78a-4564-8986-731fc9b44047.png'),
('83bde9c5-579b-4f70-80c2-6b934e57d4fe.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\83bde9c5-579b-4f70-80c2-6b934e57d4fe.png'),
('84738b24-5639-48aa-a685-49b4119b3a24.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\84738b24-5639-48aa-a685-49b4119b3a24.jpg'),
('84989e5f-0cc6-482b-9fed-30fe9c03faff.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\84989e5f-0cc6-482b-9fed-30fe9c03faff.png'),
('862a1c8b-c280-4ed8-b194-923d9953988a.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\862a1c8b-c280-4ed8-b194-923d9953988a.png'),
('8aae83db-d811-4257-a722-cb2cce36aa25.png', 58, 'image/png', 8640, 'ec3a60c8c6539a07eb70b52f6737ea6e', 'D:\\Spring boot\\OtoProject\\uploads\\8aae83db-d811-4257-a722-cb2cce36aa25.png'),
('8b500929-d889-433f-ba71-4ab9bac47d4e.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\8b500929-d889-433f-ba71-4ab9bac47d4e.png'),
('8cca294d-5947-4567-b2ad-403ea307a7c7.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject\\uploads\\8cca294d-5947-4567-b2ad-403ea307a7c7.png'),
('8e35d457-340d-4978-b715-a42959490792.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\8e35d457-340d-4978-b715-a42959490792.png'),
('8e6d691c-adee-464b-bd8a-16ff41cec736.png', 49, 'image/png', 71693, '52401f04ab66b033e8e352cbd506b41f', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\8e6d691c-adee-464b-bd8a-16ff41cec736.png'),
('943c8e99-5173-4d87-a53f-f82ed88c41d7.png', 49, 'image/png', 167960, 'c74be98f8179082c74493845ea5593ff', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\943c8e99-5173-4d87-a53f-f82ed88c41d7.png'),
('9482bbab-4f80-4588-b21d-2af09b8486bc.png', 49, 'image/png', 712323, 'c05292989edf60d2f8aaf4a82a5da1f7', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\9482bbab-4f80-4588-b21d-2af09b8486bc.png'),
('94de823e-53fc-4d71-8398-591310b1bd35.jpg', 49, 'image/jpeg', 19655, '3c2d20c1fb8718836c7512e6e89de7ff', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\94de823e-53fc-4d71-8398-591310b1bd35.jpg'),
('9679d4fa-c10a-406e-a0e6-b1a2865e9e74.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\9679d4fa-c10a-406e-a0e6-b1a2865e9e74.png'),
('9ac162a5-2af3-4c9c-bfbf-817bd13c34e4.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\9ac162a5-2af3-4c9c-bfbf-817bd13c34e4.png'),
('9b205cf5-398f-4f56-9cb1-449fbb52030c.jpg', 49, 'image/jpeg', 69951, '7bed2c3c7c0b2dd29ca5ab7dc84ffb8e', 'D:\\Spring boot\\OtoProject\\uploads\\9b205cf5-398f-4f56-9cb1-449fbb52030c.jpg'),
('9c1af209-1156-417a-8d82-da6806af4911.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject\\uploads\\9c1af209-1156-417a-8d82-da6806af4911.png'),
('a155ee6d-884c-4f7e-bc06-ebcc21a45e15.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\a155ee6d-884c-4f7e-bc06-ebcc21a45e15.png'),
('a2768d3b-bc60-4554-8582-258b312616ef.jpg', 49, 'image/jpeg', 69951, '7bed2c3c7c0b2dd29ca5ab7dc84ffb8e', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\a2768d3b-bc60-4554-8582-258b312616ef.jpg'),
('a7f27435-6efd-4906-9f19-1f94a4198d84.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\a7f27435-6efd-4906-9f19-1f94a4198d84.png'),
('a898386b-25e7-47c1-b4a4-f4e2c8275e0f.png', 56, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\a898386b-25e7-47c1-b4a4-f4e2c8275e0f.png'),
('abec48f9-9e84-4b46-b1b1-7120b0c5cff0.jpg', 49, 'image/jpeg', 19655, '3c2d20c1fb8718836c7512e6e89de7ff', 'D:\\Spring boot\\OtoProject\\uploads\\abec48f9-9e84-4b46-b1b1-7120b0c5cff0.jpg'),
('ae8593f4-6c8d-4d26-9222-fff4b22a1a51.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\ae8593f4-6c8d-4d26-9222-fff4b22a1a51.png'),
('af4a723a-d962-4b67-adc5-b3603865353a.jpg', 49, 'image/jpeg', 30406, '04718b78b08c1deff7e454e87d189ba6', 'D:\\Spring boot\\OtoProject\\uploads\\af4a723a-d962-4b67-adc5-b3603865353a.jpg'),
('b04ed6b2-5a8a-46af-be2e-ac890cdaa5c0.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject\\uploads\\b04ed6b2-5a8a-46af-be2e-ac890cdaa5c0.jpg'),
('b9625209-23fa-4651-8497-f57efd4c5cdd.png', 49, 'image/png', 8640, 'ec3a60c8c6539a07eb70b52f6737ea6e', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\b9625209-23fa-4651-8497-f57efd4c5cdd.png'),
('c4bea7f8-deba-468a-bf20-23a0f4e28920.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\c4bea7f8-deba-468a-bf20-23a0f4e28920.jpg'),
('c7856c41-44d4-42ec-92c8-43a501a80f4e.png', 58, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\c7856c41-44d4-42ec-92c8-43a501a80f4e.png'),
('c908920a-cfbf-45dd-9add-af438de01fb6.jpg', 49, 'image/jpeg', 30406, '04718b78b08c1deff7e454e87d189ba6', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\c908920a-cfbf-45dd-9add-af438de01fb6.jpg'),
('caa3bb80-f033-4894-9736-a28daa1bf046.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\caa3bb80-f033-4894-9736-a28daa1bf046.png'),
('cbb3b976-91e2-4da2-876e-e87a8753c13f.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\cbb3b976-91e2-4da2-876e-e87a8753c13f.jpg'),
('cbe6a49e-4297-46bf-910a-05ccb683755b.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\cbe6a49e-4297-46bf-910a-05ccb683755b.png'),
('cc248c05-d9ab-47f8-ad63-f63d4b23fbb9.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\cc248c05-d9ab-47f8-ad63-f63d4b23fbb9.jpg'),
('ceb13c86-aa2c-4d35-bede-0cb470b576f1.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\ceb13c86-aa2c-4d35-bede-0cb470b576f1.png'),
('d1351105-b843-4866-af8a-74745c3dba11.png', 49, 'image/png', 8640, 'ec3a60c8c6539a07eb70b52f6737ea6e', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\d1351105-b843-4866-af8a-74745c3dba11.png'),
('d985793c-63fd-4155-b85a-a8a72a41ab96.jpg', 49, 'image/jpeg', 6034, 'fd1989bf8dc19077cba224bcd2ae0244', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\d985793c-63fd-4155-b85a-a8a72a41ab96.jpg'),
('de159eb1-a36e-4781-b6f9-9432b3cb9425.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\de159eb1-a36e-4781-b6f9-9432b3cb9425.png'),
('de3123c8-804e-4ff4-96f6-198cddc401c4.png', 1, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\de3123c8-804e-4ff4-96f6-198cddc401c4.png'),
('dfec72a2-0fb3-413f-81ad-b9e235b37d99.png', 49, 'image/png', 8640, 'ec3a60c8c6539a07eb70b52f6737ea6e', 'D:\\Spring boot\\OtoProject\\uploads\\dfec72a2-0fb3-413f-81ad-b9e235b37d99.png'),
('e054a821-f3b9-401f-934e-79d4aa4b69d1.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\e054a821-f3b9-401f-934e-79d4aa4b69d1.png'),
('e0a3fc9d-3c39-468e-a6e7-8d4c365f7a09.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\e0a3fc9d-3c39-468e-a6e7-8d4c365f7a09.png'),
('e0ed3885-1a82-4125-b8dd-b58c8c65e5dd.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\e0ed3885-1a82-4125-b8dd-b58c8c65e5dd.jpg'),
('e1f97057-aac4-4305-971f-235b1309602f.jpg', 49, 'image/jpeg', 29058, 'ef035661dc66654e78b9dc824b08fbac', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\e1f97057-aac4-4305-971f-235b1309602f.jpg'),
('e895b810-e839-4876-817b-7c9f133f93bd.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject\\uploads\\e895b810-e839-4876-817b-7c9f133f93bd.jpg'),
('e9e94b60-1b4f-48dd-87b2-30aad3591293.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\e9e94b60-1b4f-48dd-87b2-30aad3591293.png'),
('ea5eb13e-4932-4f62-b2fc-28d4c1602342.jpg', 49, 'image/jpeg', 30406, '04718b78b08c1deff7e454e87d189ba6', 'D:\\Spring boot\\OtoProject\\uploads\\ea5eb13e-4932-4f62-b2fc-28d4c1602342.jpg'),
('ee6b6306-58c3-470f-8b4b-33c7ea554cc3.jpg', 55, 'image/jpeg', 30406, '04718b78b08c1deff7e454e87d189ba6', 'D:\\Spring boot\\OtoProject\\uploads\\ee6b6306-58c3-470f-8b4b-33c7ea554cc3.jpg'),
('ee7e149f-a6fa-4d7f-9cb8-11d50661c1c9.png', 49, 'image/png', 334510, '2443998a17f4d53a17ea2b2a5d4fb244', 'D:\\Spring boot\\OtoProject\\uploads\\ee7e149f-a6fa-4d7f-9cb8-11d50661c1c9.png'),
('ee9f5fd8-0ce2-4e6b-8d8e-aafd329ddf6a.jpg', 49, 'image/jpeg', 1395730, 'cb7d7fa0b6b53df4b0319c29e8df4fcb', 'D:\\Spring boot\\OtoProject\\uploads\\ee9f5fd8-0ce2-4e6b-8d8e-aafd329ddf6a.jpg'),
('ef20280b-35a5-40cb-befc-ff09e568943f.png', 49, 'image/png', 412022, '23dbb82f0cf555d955b4299920fbd1e5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\ef20280b-35a5-40cb-befc-ff09e568943f.png'),
('f072d9f1-880d-4816-8213-bc61b62cda7a.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\f072d9f1-880d-4816-8213-bc61b62cda7a.jpg'),
('f1078c1f-5d32-4334-b93b-186c074416ae.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject\\uploads\\f1078c1f-5d32-4334-b93b-186c074416ae.png'),
('f18f8ca2-4b66-4d0b-9c31-dd5abb45d98e.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\f18f8ca2-4b66-4d0b-9c31-dd5abb45d98e.png'),
('f39092b1-586a-4c1a-aaf2-3945ad3c4edf.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\f39092b1-586a-4c1a-aaf2-3945ad3c4edf.png'),
('f6d6184e-572f-48f2-b70f-01a95613abd6.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\f6d6184e-572f-48f2-b70f-01a95613abd6.jpg'),
('f9f4ac66-b2f3-4e36-8da4-4da7366b772d.jpg', 49, 'image/jpeg', 33511, '976cb61c5729aed60c73d562c3899357', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\f9f4ac66-b2f3-4e36-8da4-4da7366b772d.jpg'),
('fc01334e-fa7a-428d-8d6b-28daec6d4613.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\fc01334e-fa7a-428d-8d6b-28daec6d4613.jpg'),
('fc0a73c1-942a-49d3-ab92-7eea9acad807.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\fc0a73c1-942a-49d3-ab92-7eea9acad807.png'),
('fc4eb172-bdf4-4245-a15c-8562d4d6b416.png', 49, 'image/png', 626899, 'a541415ed8f11ce128c660d76470a228', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\fc4eb172-bdf4-4245-a15c-8562d4d6b416.png'),
('fdb9668f-cc9f-4fe2-a0eb-d67cfa3bf02f.png', 49, 'image/png', 75654, 'de17db05b08c37de5bf67642feef3741', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\fdb9668f-cc9f-4fe2-a0eb-d67cfa3bf02f.png'),
('ff10ea31-c90d-4bdb-af07-0cfc89e73605.png', 49, 'image/png', 56998, '51951426996e6b80cd50eeda91096c74', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\ff10ea31-c90d-4bdb-af07-0cfc89e73605.png'),
('ff429a85-6e91-4474-99cd-0bcdaf89b287.jpg', 49, 'image/jpeg', 50891, '15e02a0a872034bb99cf2060e4ae3dd5', 'D:\\Spring boot\\OtoProject1\\OtoProject\\uploads\\ff429a85-6e91-4474-99cd-0bcdaf89b287.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `invalidated_token`
--

CREATE TABLE `invalidated_token` (
  `id` varchar(225) NOT NULL,
  `expirytime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invalidated_token`
--

INSERT INTO `invalidated_token` (`id`, `expirytime`) VALUES
('330d5522-7f08-4558-90c7-43a17681060c', '2025-08-08 16:21:13'),
('5e714d79-abd9-4032-9eeb-0f6f4a21cb18', '2025-08-08 18:02:20'),
('5f648eb6-bf76-4f17-8c93-1e256ede4dca', '2025-08-08 19:15:48'),
('6bd8432a-566f-4922-8dea-ee44bbc19a8c', '2025-08-08 18:42:57'),
('6ea85c10-cbe6-414d-8305-5ded99a3369f', '2025-08-08 17:51:44'),
('82b390e5-569c-4f63-8b9a-19f1699402d0', '2025-08-13 18:22:21'),
('90e797ca-cf21-458c-9fb3-cadab474b16e', '2025-08-08 16:51:46'),
('e52fb4a2-a7a3-444c-9085-34e96089057e', '2025-08-09 07:49:20');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `description`) VALUES
(2, 'APPROVE_POST', 'Approve a post'),
(3, 'UPDATE_DATA', 'Update data permission'),
(4, 'CREATE_DATA', 'Create data permission'),
(7, 'VIEW_PROFILE', 'Xem thông tin cá nhân');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) NOT NULL,
  `users_id` bigint(20) NOT NULL,
  `context` text DEFAULT NULL,
  `media_url` varchar(255) DEFAULT NULL,
  `privacy` enum('PUBLIC','FRIENDS','PRIVATE') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `modified_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `users_id`, `context`, `media_url`, `privacy`, `created_at`, `modified_date`) VALUES
(1, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/fc0a73c1-942a-49d3-ab92-7eea9acad807.png', 'PUBLIC', '2025-10-03 00:49:25', '2025-10-03 00:49:25'),
(2, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/a7f27435-6efd-4906-9f19-1f94a4198d84.png', 'PUBLIC', '2025-10-03 00:51:39', '2025-10-03 00:51:39'),
(3, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/84989e5f-0cc6-482b-9fed-30fe9c03faff.png', 'PUBLIC', '2025-10-03 00:51:57', '2025-10-03 00:51:57'),
(4, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/9679d4fa-c10a-406e-a0e6-b1a2865e9e74.png', 'PUBLIC', '2025-10-03 00:52:31', '2025-10-03 00:52:31'),
(5, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/274fd180-1994-4558-be2b-02323a894b7f.png', 'PUBLIC', '2025-10-03 00:53:30', '2025-10-03 00:53:30'),
(6, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/ff10ea31-c90d-4bdb-af07-0cfc89e73605.png', 'PUBLIC', '2025-10-03 00:53:51', '2025-10-03 00:53:51'),
(7, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/d1351105-b843-4866-af8a-74745c3dba11.png', 'PUBLIC', '2025-10-03 00:54:33', '2025-10-03 00:54:33'),
(8, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/2af23b61-2ae6-40d1-bc21-3f535ee70942.png', 'PUBLIC', '2025-10-03 00:55:17', '2025-10-03 00:55:17'),
(9, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/8b500929-d889-433f-ba71-4ab9bac47d4e.png', 'PUBLIC', '2025-10-03 01:18:58', '2025-10-03 01:18:58'),
(10, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/36d34ee5-a3ca-4725-b236-2c58f4700b67.png', 'PUBLIC', '2025-10-03 01:19:23', '2025-10-03 01:19:23'),
(11, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/e0a3fc9d-3c39-468e-a6e7-8d4c365f7a09.png', 'PUBLIC', '2025-10-03 01:19:31', '2025-10-03 01:19:31'),
(12, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/fc4eb172-bdf4-4245-a15c-8562d4d6b416.png', 'PUBLIC', '2025-10-03 01:45:18', '2025-10-03 01:45:18'),
(13, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/e054a821-f3b9-401f-934e-79d4aa4b69d1.png', 'PUBLIC', '2025-10-03 01:59:12', '2025-10-03 01:59:12'),
(14, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/03678c65-a2a9-4c7b-b1ab-cddb177e11b7.png', 'PUBLIC', '2025-10-03 02:02:21', '2025-10-03 02:02:21'),
(15, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/3f3c3522-4a5e-4c7b-b62d-f2e8e67c269c.png', 'PUBLIC', '2025-10-03 02:05:09', '2025-10-03 02:05:09'),
(16, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/f18f8ca2-4b66-4d0b-9c31-dd5abb45d98e.png', 'PUBLIC', '2025-10-03 02:08:27', '2025-10-03 02:08:27'),
(17, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/ae8593f4-6c8d-4d26-9222-fff4b22a1a51.png', 'PUBLIC', '2025-10-03 02:10:52', '2025-10-03 02:10:52'),
(18, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/67083a44-638d-4964-a4bb-e35fffe50708.png', 'PUBLIC', '2025-10-03 02:11:07', '2025-10-03 02:11:07'),
(19, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/4f2bbcd5-0c22-413e-b02b-78c754b03354.png', 'PUBLIC', '2025-10-03 02:12:38', '2025-10-03 02:12:38'),
(20, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/e9e94b60-1b4f-48dd-87b2-30aad3591293.png', 'PUBLIC', '2025-10-03 02:14:30', '2025-10-03 02:14:30'),
(21, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/776c4892-87f6-4116-8df5-beb93657a550.png', 'PUBLIC', '2025-10-03 02:22:22', '2025-10-03 02:22:22'),
(22, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/de159eb1-a36e-4781-b6f9-9432b3cb9425.png', 'PUBLIC', '2025-10-03 02:22:26', '2025-10-03 02:22:26'),
(23, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/ef20280b-35a5-40cb-befc-ff09e568943f.png', 'PUBLIC', '2025-10-03 02:22:35', '2025-10-03 02:22:35'),
(24, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/326b9223-1666-4db0-bc41-646de277415e.jpg', 'PUBLIC', '2025-10-03 02:23:09', '2025-10-03 02:23:09'),
(25, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/9482bbab-4f80-4588-b21d-2af09b8486bc.png', 'PUBLIC', '2025-10-03 02:23:20', '2025-10-03 02:23:20'),
(26, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/9ac162a5-2af3-4c9c-bfbf-817bd13c34e4.png', 'PUBLIC', '2025-10-03 02:23:30', '2025-10-03 02:23:30'),
(27, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/caa3bb80-f033-4894-9736-a28daa1bf046.png', 'PUBLIC', '2025-10-03 02:23:35', '2025-10-03 02:23:35'),
(28, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/509f203e-39ad-44f4-a373-061a2128be09.png', 'PUBLIC', '2025-10-03 02:23:39', '2025-10-03 02:23:39'),
(29, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/2993dd93-30ec-4379-9a21-8ce1c90390c1.png', 'PUBLIC', '2025-10-03 23:46:19', '2025-10-03 23:46:19'),
(30, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/862a1c8b-c280-4ed8-b194-923d9953988a.png', 'PUBLIC', '2025-10-03 23:46:43', '2025-10-03 23:46:43'),
(31, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/472d27ab-529b-4b47-ae07-b5642f49de1f.jpg', 'PUBLIC', '2025-10-03 23:46:55', '2025-10-03 23:46:55'),
(32, 49, 'vector', 'http://localhost:8888/api/v1/file/media/download/a2768d3b-bc60-4554-8582-258b312616ef.jpg', 'PUBLIC', '2025-10-03 23:47:29', '2025-10-03 23:47:29');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `category_id` bigint(20) DEFAULT NULL,
  `users_id` bigint(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `update_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `image_url`, `category_id`, `users_id`, `created_at`, `update_at`) VALUES
(28, 'Porsche AG', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/e0ed3885-1a82-4125-b8dd-b58c8c65e5dd.jpg', 1, 49, '2025-10-11 00:56:40', '2025-10-11 00:56:40'),
(29, 'Toyota Vios', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/7d03d832-c587-47f0-9447-f204ddf49314.jpg', 3, 49, '2025-10-11 00:58:23', '2025-10-11 00:58:23'),
(30, 'Audi A4', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/0a85a3d4-5ecc-4c9f-a75a-399369713098.jpg', 6, 49, '2025-10-11 01:00:15', '2025-10-11 01:00:15'),
(31, 'Ferrari Roma', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/1e9d7de1-3111-4d64-a6bb-e72522cbd456.jpg', 10, 49, '2025-10-11 01:01:00', '2025-10-11 01:01:00'),
(32, 'Ford Ranger', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/f9f4ac66-b2f3-4e36-8da4-4da7366b772d.jpg', 8, 49, '2025-10-11 01:02:38', '2025-10-11 01:02:38'),
(33, 'Porsche Macan', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/2f59cb93-0c06-4de0-a241-cbb0438b5382.jpg', 1, 49, '2025-10-11 01:03:16', '2025-10-11 01:03:16'),
(34, 'Mazda 2', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/e1f97057-aac4-4305-971f-235b1309602f.jpg', 9, 49, '2025-10-11 01:04:01', '2025-10-11 01:04:01'),
(35, 'Honda City', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/25bceecb-93b1-4771-b331-f5deea4f21ad.jpg', 4, 49, '2025-10-11 01:05:04', '2025-10-11 01:05:04'),
(36, 'Hyundai Accent', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/fdb9668f-cc9f-4fe2-a0eb-d67cfa3bf02f.png', 7, 49, '2025-10-11 01:05:38', '2025-10-11 01:05:38'),
(37, 'Mercedes C - Class', 3500000000.00, 'http://localhost:8888/api/v1/file/media/download/d985793c-63fd-4155-b85a-a8a72a41ab96.jpg', 2, 49, '2025-10-11 01:06:49', '2025-10-11 01:06:49');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'ADMIN'),
(2, 'USER'),
(3, 'NhanVien');

-- --------------------------------------------------------

--
-- Table structure for table `roles_permissions`
--

CREATE TABLE `roles_permissions` (
  `role_id` bigint(20) NOT NULL,
  `permissions_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles_permissions`
--

INSERT INTO `roles_permissions` (`role_id`, `permissions_id`) VALUES
(1, 7),
(2, 7),
(3, 2),
(3, 3),
(3, 7);

-- --------------------------------------------------------

--
-- Table structure for table `search_history`
--

CREATE TABLE `search_history` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `query_text` varchar(255) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `search_history`
--

INSERT INTO `search_history` (`id`, `user_id`, `query_text`, `deleted`, `created_at`) VALUES
(1, 49, 'Vinfast VF8', 1, '2025-10-12 21:06:41'),
(2, 49, 'Vinfast VF8 sds ', 0, '2025-10-12 21:07:59'),
(3, 49, 'Phuong q ', 0, '2025-10-12 22:59:39'),
(4, 49, 'Phuong q q ', 0, '2025-10-12 23:00:41'),
(5, 49, 'ok b ơi ', 1, '2025-10-14 01:24:41'),
(6, 49, 'Toyota', 1, '2025-10-14 01:32:41');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `google_id`) VALUES
(1, 'admin', '$2a$10$R9U4vGSHd0/1ktCFx/EaAeR7Dldq0oqCnPmBdBi5mOWmbW4kwuRaC', NULL, NULL),
(12, 'PhuongQuyen', '$2a$10$z2992Xob/3gr/1zqOvALVund9NNSTZ0z5azw6ZGs3ssxd6D1sBUMe', NULL, NULL),
(49, 'khanhcb', '$2a$10$IpqKlkpLxBVMHjxYSVKhpur3Twv6qYpm2I6ilcYfkZQJYRNIBLxEm', NULL, NULL),
(55, 'khanh6', '$2a$10$UBqYW9Zqd0ZRy4p4GCdS2..hiUJiyeLRCcP2YO7HxJ1IosTMyHBk6', NULL, NULL),
(56, 'khanh7', '$2a$10$BBrud4kNpiTA.xP6NGYgD.5h9vPQL1XFB8XrqmrnaEG1i.w7Pyxji', NULL, NULL),
(58, 'Mineondorp SKT', NULL, 'comoquyen@gmail.com', '115653780931668500491');

-- --------------------------------------------------------

--
-- Table structure for table `user_profile`
--

CREATE TABLE `user_profile` (
  `id` varchar(255) NOT NULL,
  `firstname` varchar(255) DEFAULT NULL,
  `lastname` varchar(255) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_profile`
--

INSERT INTO `user_profile` (`id`, `firstname`, `lastname`, `dob`, `city`, `user_id`, `avatar`) VALUES
('00aa44fd-57b8-4939-bd31-942781cfdc83', 'puonhqw', 'Doe', '1995-08-13', 'Hanoi', 56, 'http://localhost:8888/api/v1/file/media/download/a898386b-25e7-47c1-b4a4-f4e2c8275e0f.png'),
('1b53053b-22e5-47a3-9895-e6bbc2615c43', 'John', 'Doe', '1995-08-13', 'Hanoi', 55, 'http://localhost:8888/api/v1/file/media/download/ee6b6306-58c3-470f-8b4b-33c7ea554cc3.jpg'),
('a7d93fc9-67c0-4c58-9def-92319d45fb84', 'Phương ', 'Quyền', '1995-08-29', 'okok', 49, 'http://localhost:8888/api/v1/file/media/download/0fd01a02-2671-45b7-a5e2-80c39e4238db.jpg'),
('cce2ee43-238f-41cd-a61f-a31720683fe4', 'PhuongQuyen', 'Khánh', '2025-08-06', 'Hưng Yên', 58, 'http://localhost:8888/api/v1/file/media/download/78d351fa-7b74-45b6-9c27-dd2378c518fb.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `user_id` bigint(20) NOT NULL,
  `role_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(12, 2),
(12, 3),
(49, 2),
(55, 2),
(56, 2),
(58, 2);

-- --------------------------------------------------------

--
-- Table structure for table `web_socket_session`
--

CREATE TABLE `web_socket_session` (
  `id` varchar(36) NOT NULL,
  `socket_session_id` varchar(255) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `web_socket_session`
--

INSERT INTO `web_socket_session` (`id`, `socket_session_id`, `user_id`, `created_at`) VALUES
('1eaa4711-3f4c-4306-89c9-d6e97a542bc7', '5b9be102-398d-4432-b59a-407586a61358', 49, '2025-08-30 19:57:55.000000'),
('217b4724-4128-4c3f-8a74-0cd15b9b7c1c', 'a70e50de-d6ba-40b5-924e-d09d2b13dd6a', 49, '2025-08-30 19:57:55.000000'),
('f2aa7ba8-bd86-4000-a632-b6473302e319', '30cf8895-51a5-4f7d-9588-6e5059f63afd', 49, '2025-08-30 15:17:28.000000');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `chat_message`
--
ALTER TABLE `chat_message`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_conversation` (`conversation_id`),
  ADD KEY `idx_sender` (`sender_id`),
  ADD KEY `idx_createdDate` (`created_date`);

--
-- Indexes for table `conversation`
--
ALTER TABLE `conversation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_participants_hash` (`participants_hash`);

--
-- Indexes for table `conversation_participant`
--
ALTER TABLE `conversation_participant`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_conversation` (`conversation_id`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `invalidated_token`
--
ALTER TABLE `invalidated_token`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `users_id` (`users_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `users_id` (`users_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles_permissions`
--
ALTER TABLE `roles_permissions`
  ADD PRIMARY KEY (`role_id`,`permissions_id`),
  ADD KEY `permissions_id` (`permissions_id`);

--
-- Indexes for table `search_history`
--
ALTER TABLE `search_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `google_id` (`google_id`);

--
-- Indexes for table `user_profile`
--
ALTER TABLE `user_profile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`user_id`,`role_id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `web_socket_session`
--
ALTER TABLE `web_socket_session`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_socket_session_id` (`socket_session_id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `chat_message`
--
ALTER TABLE `chat_message`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `conversation_participant`
--
ALTER TABLE `conversation_participant`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `search_history`
--
ALTER TABLE `search_history`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `files`
--
ALTER TABLE `files`
  ADD CONSTRAINT `files_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `roles_permissions`
--
ALTER TABLE `roles_permissions`
  ADD CONSTRAINT `roles_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `roles_permissions_ibfk_2` FOREIGN KEY (`permissions_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_profile`
--
ALTER TABLE `user_profile`
  ADD CONSTRAINT `user_profile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `web_socket_session`
--
ALTER TABLE `web_socket_session`
  ADD CONSTRAINT `web_socket_session_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
