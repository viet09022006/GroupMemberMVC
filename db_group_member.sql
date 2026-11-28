-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 28, 2026 lúc 03:59 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `db_group_member`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `accounts`
--

CREATE TABLE `accounts` (
  `account_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('USER','ADMIN') NOT NULL DEFAULT 'USER',
  `status` enum('ACTIVE','LOCKED') NOT NULL DEFAULT 'ACTIVE',
  `member_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `accounts`
--

INSERT INTO `accounts` (`account_id`, `username`, `password_hash`, `role`, `status`, `member_id`, `created_at`) VALUES
(1, 'admin', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'ADMIN', 'ACTIVE', 1, '2026-11-28 08:53:38'),
(2, 'namtv', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'USER', 'ACTIVE', 2, '2026-11-28 08:53:38'),
(3, 'lanpt', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'USER', 'ACTIVE', 3, '2026-11-28 08:53:38');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `group_info`
--

CREATE TABLE `group_info` (
  `id` int(11) NOT NULL DEFAULT 1,
  `group_name` varchar(150) NOT NULL,
  `goal` text NOT NULL,
  `field` varchar(150) NOT NULL,
  `project_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `group_info`
--

INSERT INTO `group_info` (`id`, `group_name`, `goal`, `field`, `project_description`) VALUES
(1, 'Nhóm Phát Triển Hệ Thống Web MVC', 'Xây dựng web cá nhân của nhóm', 'Công nghệ Web', 'Website giới thiệu thành viên nhóm');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `members`
--

CREATE TABLE `members` (
  `member_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `avatar` varchar(255) NOT NULL DEFAULT 'default-avatar.png',
  `position` varchar(100) NOT NULL,
  `job_role` varchar(150) NOT NULL,
  `bio` text DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `is_email_public` enum('PUBLIC','MEMBERS','PRIVATE') NOT NULL DEFAULT 'PUBLIC',
  `phone` varchar(20) DEFAULT NULL,
  `is_phone_public` enum('PUBLIC','MEMBERS','PRIVATE') NOT NULL DEFAULT 'PRIVATE',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `members`
--

INSERT INTO `members` (`member_id`, `full_name`, `avatar`, `position`, `job_role`, `bio`, `address`, `email`, `is_email_public`, `phone`, `is_phone_public`, `is_deleted`, `created_at`) VALUES
(1, 'Lê Duy Việt', 'default-avatar.png', 'Trưởng nhóm', 'Kiến trúc hệ thống & Backend Java', 'Sinh viên CNTT định hướng phát triển Web và Bảo mật.', 'Đà Nẵng', 'viet.ld@dut.udn.vn', 'PUBLIC', '43243123', '', 0, '2026-11-28 08:53:38'),
(2, 'Trần Phương Huy', 'uploads/avatars/avatar_2_1795872699017.jpg', 'Thành viên', 'Thiết kế CSDL & Frontend JSP', 'Phụ trách giao diện người dùng và tối ưu truy vấn MySQL.', 'Đà Nẵng', 'abc@dut.udn.vn', 'PRIVATE', 'aaaaaa', 'PRIVATE', 0, '2026-11-28 08:53:38'),
(3, 'Lê Quang Huy', 'default-avatar.png', 'Thành viên', 'Kiểm thử & Tài liệu đặc tả', 'Phụ trách viết test-case phân quyền và kiểm thử bảo mật.', 'Quảng Trị', 'abccd@dut.udn.vn', 'PRIVATE', '000', 'MEMBERS', 0, '2026-11-28 08:53:38');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`account_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `member_id` (`member_id`);

--
-- Chỉ mục cho bảng `group_info`
--
ALTER TABLE `group_info`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`member_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `accounts`
--
ALTER TABLE `accounts`
  MODIFY `account_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `members`
--
ALTER TABLE `members`
  MODIFY `member_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `accounts`
--
ALTER TABLE `accounts`
  ADD CONSTRAINT `fk_account_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
