-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 21, 2024 at 04:13 PM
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
-- Database: `vahsa_aisha`
--

-- --------------------------------------------------------

--
-- Table structure for table `additional_fee`
--

CREATE TABLE `additional_fee` (
  `id` int(11) NOT NULL,
  `fee_name` varchar(100) NOT NULL,
  `additional_fee` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `additional_fee`
--

INSERT INTO `additional_fee` (`id`, `fee_name`, `additional_fee`) VALUES
(1, 'research ', 350.00);

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `reset_expiry` int(11) DEFAULT NULL,
  `otp_expiry` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `reset_code` varchar(10) DEFAULT NULL,
  `question_1` text DEFAULT NULL,
  `question_2` text DEFAULT NULL,
  `question_3` text DEFAULT NULL,
  `answer_1` text DEFAULT NULL,
  `answer_2` text DEFAULT NULL,
  `answer_3` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `reset_expiry`, `otp_expiry`, `email`, `phone_number`, `reset_code`, `question_1`, `question_2`, `question_3`, `answer_1`, `answer_2`, `answer_3`, `created_at`, `updated_at`) VALUES
(1, 'Ronaldo', '$2y$10$ZSEVgg/NkhtX5lGZtgTVgOByPfqn16hE/07RN5q1jGFoYKAbtQQLG', 1729268943, NULL, 'KondwaniTshuma@gmail.com', '0614837013', '631338', 'what is your pets first name?', 'What is your made up persona name ?', 'Who is your favourite soccer player ', 'fifi', 'Tiamant ', 'ronaldo', '2024-10-17 00:32:20', '2024-10-18 16:23:11');

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `id` int(11) NOT NULL,
  `training_theme` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `fee` float(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `num_delegates` int(11) DEFAULT NULL,
  `training_date` datetime DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`id`, `training_theme`, `description`, `fee`, `image`, `num_delegates`, `training_date`, `user_id`) VALUES
(2, 'Bobo', 'gfretre', 7555.00, 'mission icon.png', 3, NULL, 24),
(3, 'gdg', 'dfg', 8555.00, 'logo.jpg', 17, NULL, NULL),
(4, 'Bugs bunny', 'ewrw', 70000.00, 'VAHSA LOGO 2 (1) (3).jpg', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `claimsqueries`
--

CREATE TABLE `claimsqueries` (
  `query_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `query_type` varchar(255) NOT NULL,
  `diagnosis_code` varchar(255) DEFAULT NULL,
  `procedure_code` varchar(255) DEFAULT NULL,
  `query_description` text DEFAULT NULL,
  `medical_aid_scheme_name` varchar(255) DEFAULT NULL,
  `medical_aid_scheme_plan` varchar(255) DEFAULT NULL,
  `claim_reference_number` varchar(255) DEFAULT NULL,
  `reason_of_rejection` text DEFAULT NULL,
  `date_of_service` date DEFAULT NULL,
  `amount_billed` decimal(10,2) DEFAULT NULL,
  `amount_paid` decimal(10,2) DEFAULT NULL,
  `reason_for_partial_payment_or_nonpayment` varchar(255) DEFAULT NULL,
  `pmb_conditions` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `file` varchar(255) DEFAULT NULL,
  `clinical_code_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `claimsqueries`
--

INSERT INTO `claimsqueries` (`query_id`, `user_id`, `query_type`, `diagnosis_code`, `procedure_code`, `query_description`, `medical_aid_scheme_name`, `medical_aid_scheme_plan`, `claim_reference_number`, `reason_of_rejection`, `date_of_service`, `amount_billed`, `amount_paid`, `reason_for_partial_payment_or_nonpayment`, `pmb_conditions`, `created_at`, `file`, `clinical_code_id`) VALUES
(25, 1, 'Non Payment', '88888', '999999', 'hihi', '1', '1', 'a', NULL, '2024-10-08', 500.00, 600.00, '', NULL, '2024-10-13 08:38:59', 'WhatsApp Image 2024-10-10 at 20.09.36.jpeg', NULL),
(26, 24, 'Scenario', 'cxzc', 'xzc', 'zcz', '', '', '', 'xczsc', NULL, NULL, NULL, NULL, NULL, '2024-10-13 10:57:48', 'Query Types and fee.pdf', NULL),
(27, 24, '', 'cxzc', 'xzc', 'zcz', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 11:05:03', 'Query Types and fee.pdf', NULL),
(28, 24, 'Scenario', 'cxzc', 'xzc', 'ewdw', '', '', '', 'dfwe', NULL, NULL, NULL, NULL, NULL, '2024-10-13 11:55:40', '2025-ADVERT-BULAWAYO-POLYTECHNIC-final-pdf-1.pdf', NULL),
(29, 24, '2', 'cxzc', 'xzc', 'zcz', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 12:24:11', 'Query Types and fee.pdf', NULL),
(30, 24, 'Unique Clinical Codes', 'cxzc', 'xzc', 'zcz', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 12:48:43', 'Query Types and fee.pdf', NULL),
(31, 24, 'Unique Clinical Codes', 'cxzc', 'xzc', 'zcz', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 12:57:15', 'Query Types and fee.pdf', NULL),
(32, 24, 'Scenarios', 'cxzc', 'xzc', 'zcz', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 12:58:39', '2025-ADVERT-BULAWAYO-POLYTECHNIC-final-pdf-1.pdf', NULL),
(33, 24, 'Scenarios', 'cxzc', 'xzc', 'zcz', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 13:03:10', '2025-ADVERT-BULAWAYO-POLYTECHNIC-final-pdf-1.pdf', NULL),
(34, 24, 'PMB Query', 'cxzc', 'xzc', 'ooi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 13:03:34', 'Query Types and fee.pdf', NULL),
(35, 24, 'Unique Clinical Codes', 'cxzc', 'xzc', 'zcz', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 13:08:45', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(36, 24, 'Unique Clinical Codes', 'cxzc', 'xzc', '123', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 13:47:34', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(37, 24, 'Unique Clinical Codes', 'cxzc', 'xzc', 'sdfewf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 13:54:57', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(38, 24, 'Unique Clinical Codes', 'cxzc', 'xzc', 'ssss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 13:59:54', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(39, 59, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'A treatment of headaches ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 14:05:18', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(40, 59, 'Scenarios', '1a25aw', 'a84s5aw', 'dfew', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 14:11:32', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(41, 59, 'Scenarios', '1a25aw', 'a84s5aw', 'asas', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 14:46:44', '2025-ADVERT-BULAWAYO-POLYTECHNIC-final-pdf-1.pdf', NULL),
(42, 59, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'fwf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 15:05:47', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(43, 59, 'Scenarios', '1a25aw', 'a84s5aw', 'dfs', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 15:16:56', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(44, 59, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'silver ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 17:35:08', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(45, 59, 'PMB Query', '1a25aw', 'a84s5aw', '5h5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 17:36:40', '2025-ADVERT-BULAWAYO-POLYTECHNIC-final-pdf-1.pdf', NULL),
(46, 59, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'jhhj', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 22:20:54', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(47, 59, 'Scenarios', '1a25aw', 'a84s5aw', 'rgweg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-13 23:18:42', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(48, 59, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', '12343', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 00:03:16', 'Query Types and fee.pdf', NULL),
(49, 59, 'Partial Payment', '1a25aw', 'a84s5aw', 'efw', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 00:17:58', 'Query Types and fee.pdf', NULL),
(50, 59, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'wr', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 00:58:35', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(51, 59, 'Scenarios', '1a25aw', 'a84s5aw', 'hgf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 01:35:52', 'Query Types and fee.pdf', NULL),
(52, 59, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', '1234', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 01:56:08', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(53, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'fgdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 02:01:47', 'Query Types and fee.pdf', NULL),
(54, 24, 'Non Payment', '1a25aw', 'a84s5aw', 'fgdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 02:15:40', '2025-ADVERT-BULAWAYO-POLYTECHNIC-final-pdf-1.pdf', NULL),
(55, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'dfsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 09:28:57', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(56, 24, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', '123', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 09:38:54', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(57, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'sd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 09:52:04', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(58, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'fgdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 10:11:18', 'Query Types and fee.pdf', NULL),
(59, 24, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'AS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 10:40:15', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(60, 24, 'Non Payment', '1a25aw', 'a84s5aw', 'SFD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 10:58:20', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(61, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'S', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 10:59:44', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(62, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'cv', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 11:04:55', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(63, 24, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'edew', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 11:29:10', 'Query Types and fee.pdf', NULL),
(64, 24, 'Scenarios', '1a25aw', 'a84s5aw', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 11:44:56', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(65, 24, 'PMB Query', '1a25aw', 'a84s5aw', 'pnj', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 12:31:14', 'Query Types and fee.pdf', NULL),
(66, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'ff', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 15:36:15', 'Query Types and fee.pdf', NULL),
(67, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'sss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 16:36:19', 'Query Types and fee.pdf', NULL),
(68, 24, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'dd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 16:51:30', 'Query Types and fee.pdf', NULL),
(69, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'aa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 16:53:05', 'Query Types and fee.pdf', NULL),
(70, 24, 'PMB Query', '1a25aw', 'a84s5aw', 'jbnkoj', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 18:03:44', 'PLUMTREE-pOLY-12_1.jpg', NULL),
(71, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'jbnkoj', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 23:15:45', 'Query Types and fee.pdf', NULL),
(72, 24, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'SS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-14 23:21:41', 'Query Types and fee.pdf', NULL),
(73, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'hrfgh', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-15 16:52:55', 'VAHSA LOGO 2 (1).jpg', NULL),
(74, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'sf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-15 17:59:31', 'medico_legal_10 (1).pdf', NULL),
(75, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'dfg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-16 06:53:07', 'VAHSA LOGO 2 (1).jpg', NULL),
(76, 24, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'as', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-16 07:51:04', 'VAHSA LOGO 2 (1) (2).jpg', NULL),
(77, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'gg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-17 13:30:28', 'Publication2.pdf', NULL),
(78, 24, 'PMB Query', '1a25aw', 'a84s5aw', 'ss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-18 16:25:55', 'Dilverable 3.docx', NULL),
(79, 24, 'Scenarios', '1a25aw', 'a84s5aw', 'ss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 09:46:49', 'ITPJA3-34 Project – Deliverable 3 – Prototype Block 3 2024 (V1.0).pdf', NULL),
(80, 24, 'Unique Clinical Codes', '1a25aw', 'a84s5aw', 'ss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 10:19:45', 'ITPJA3-34 Project – Deliverable 3 – Prototype Block 3 2024 (V1.0).pdf', NULL),
(81, 24, 'Partial Payment', 'KN2200', 'P6000', 'Clincal code error, payment been rejected by medical aid scheme', 'KTMED', 'PREMIUM', 'CK0001', NULL, '2024-10-20', 0.00, 8000.00, 'Incorrect/unknown coding', NULL, '2024-10-20 10:26:08', 'ITPJA3-34 Project – Deliverable 3 – Prototype Block 3 2024 (V1.0).pdf', NULL),
(82, 24, 'Unique Clinical Codes', 'KT111', 'PT111', 'Testing to see if it inserts into the database', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 10:42:18', 'ITPJA3-34 Project – Deliverable 3 – Prototype Block 3 2024 (V1.0).pdf', NULL),
(83, 110, 'Unique Clinical Codes', 'KT111', 'PT111', 'sss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 11:20:53', 'ITPJA3-34 Project – Deliverable 3 – Prototype Block 3 2024 (V1.0).pdf', NULL),
(84, 110, 'Unique Clinical Codes', 'KT111', 'PT111', 'sss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 11:22:40', 'ITPJA3-34 Project – Deliverable 3 – Prototype Block 3 2024 (V1.0).pdf', NULL),
(85, 110, 'Unique Clinical Codes', 'KT111', 'PT111', 'sss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 11:41:12', 'cocktail2.jpg', NULL),
(86, 110, 'Unique Clinical Codes', 'KT111', 'PT111', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 11:43:58', 'cocktail1.jpeg', NULL),
(87, 110, 'Partial Payment', 'KT111', 'PT111', 'ass', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 11:54:31', '1461679817-shot-1-151-1529878519.jpg', NULL),
(88, 110, 'PMB Query', 'KT111', 'PT111', 'sss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 11:57:59', '1461679817-shot-1-151-1529878519.jpg', NULL),
(89, 110, 'Unique Clinical Codes', 'KT111', 'PT111', 'ss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 12:17:09', 'cocktail1.jpeg', NULL),
(90, 110, 'Unique Clinical Codes', 'KT111', 'PT111', 'ss', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-20 12:50:41', 'cocktail1.jpeg', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `invoice_id` int(11) NOT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `billing_first_name` varchar(100) DEFAULT NULL,
  `billing_last_name` varchar(100) DEFAULT NULL,
  `billing_address` text DEFAULT NULL,
  `billing_city` varchar(100) DEFAULT NULL,
  `billing_postal_code` varchar(10) DEFAULT NULL,
  `billing_province` varchar(100) DEFAULT NULL,
  `billing_country` varchar(100) DEFAULT NULL,
  `query_name` varchar(100) DEFAULT NULL,
  `query_price` decimal(10,2) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `payment_status` varchar(50) DEFAULT NULL,
  `invoice_pdf` longblob DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`invoice_id`, `user_email`, `billing_first_name`, `billing_last_name`, `billing_address`, `billing_city`, `billing_postal_code`, `billing_province`, `billing_country`, `query_name`, `query_price`, `total_price`, `payment_status`, `invoice_pdf`, `created_at`) VALUES
(10, 'KondwaniTshuma@gmail.com', 'Kondwani', 'Tshuma', '36b West Road, Glen Austin AH, Midrand, South Africa', 'Johannesburg', '2192', 'gauteng', 'South Africa', 'Unique Clinical Codes', NULL, 700.00, 'Paid', 0x696d616765732f696e766f6963655f313732393432343530362e706466, '2024-10-20 11:41:46'),
(11, 'KondwaniTshuma@gmail.com', 'Kondwani', 'Tshuma', '36b West Road, Glen Austin AH, Midrand, South Africa', 'Johannesburg', '2192', 'gauteng', 'South Africa', 'Unique Clinical Codes', NULL, 700.00, 'Paid', 0x696d616765732f696e766f6963655f313732393432343637332e706466, '2024-10-20 11:44:33'),
(12, 'KondwaniTshuma@gmail.com', 'Kondwani', 'Tshuma', '36b West Road, Glen Austin AH, Midrand, South Africa', 'Johannesburg', '2192', 'gauteng', 'South Africa', 'Partial Payment', NULL, 800.00, 'Paid', 0x696d616765732f726563656970745f313732393432353330322e706466, '2024-10-20 11:55:02'),
(13, 'KondwaniTshuma@gmail.com', 'Kondwani', 'Tshuma', '36b West Road, Glen Austin AH, Midrand, South Africa', 'Johannesburg', '2192', 'gauteng', 'South Africa', 'PMB Query', NULL, 788.00, 'Paid', 0x696d616765732f726563656970745f313732393432353531332e706466, '2024-10-20 11:58:33');

-- --------------------------------------------------------

--
-- Table structure for table `manageclinicalcode`
--

CREATE TABLE `manageclinicalcode` (
  `id` int(11) NOT NULL,
  `query_name` varchar(255) DEFAULT NULL,
  `price` float(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manageclinicalcode`
--

INSERT INTO `manageclinicalcode` (`id`, `query_name`, `price`) VALUES
(1, 'Unique Clinical Codes', 350.00),
(2, 'Scenarios', 500.00),
(3, 'PMB Query', 788.00),
(4, 'Non Payment', 800.00),
(5, 'Partial Payment', 800.00),
(6, 'Fraud', 850000.00),
(7, 'Fraud', 850000.00);

-- --------------------------------------------------------

--
-- Table structure for table `medicolegal`
--

CREATE TABLE `medicolegal` (
  `query_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `query_type` varchar(100) DEFAULT NULL,
  `case_description` text DEFAULT NULL,
  `fee` decimal(10,2) DEFAULT 0.00,
  `file` varchar(255) DEFAULT NULL,
  `required_service_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicolegal`
--

INSERT INTO `medicolegal` (`query_id`, `user_id`, `query_type`, `case_description`, `fee`, `file`, `required_service_id`) VALUES
(6, NULL, 'Fraud', NULL, 2500.00, NULL, NULL),
(7, NULL, 'Abuse', NULL, 800.00, NULL, NULL),
(8, NULL, 'suscpiction of wastefull resources', NULL, 800.00, NULL, NULL),
(14, 1, 'Fraud', 'ccc', 2500.00, 'VAHSA LOGO 2 (1).jpg', 1),
(15, 1, 'Abuse', 'dfge', 800.00, 'VAHSA LOGO 2 (1).jpg', 2),
(16, 1, 'Abuse', 'dfge', 800.00, 'VAHSA LOGO 2 (1).jpg', 2),
(17, 1, 'Abuse', 'xxx', 800.00, 'medico_legal_5 (2).pdf', 1),
(18, 1, 'Fraud', 'ss', 2500.00, 'VAHSA LOGO 2 (1) (2).jpg', 1),
(19, 1, 'Fraud', 'cc', 2500.00, 'medico_legal_14 (1).pdf', 1),
(20, 1, 'Fraud', 'ss', 2500.00, 'VAHSA LOGO 2 (1) (1).jpg', 1),
(21, 1, 'Fraud', 'ss', 2500.00, 'VAHSA LOGO 2 (1) (1).jpg', 1),
(22, 1, 'Fraud', 'ss', 2500.00, 'VAHSA LOGO 2 (1) (1).jpg', 1),
(23, 1, 'Fraud', 'cc', 2500.00, 'medico_legal_14 (1).pdf', 2);

-- --------------------------------------------------------

--
-- Table structure for table `m_query`
--

CREATE TABLE `m_query` (
  `id` int(11) NOT NULL,
  `query_type` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `m_query`
--

INSERT INTO `m_query` (`id`, `query_type`, `price`) VALUES
(1, 'Fraud', 4000.00),
(2, 'Abuse', 800.00),
(3, 'Suspicion of wasteful resources', 800.00);

-- --------------------------------------------------------

--
-- Table structure for table `pmb_conditions`
--

CREATE TABLE `pmb_conditions` (
  `id` int(11) NOT NULL,
  `pmb_condition` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pmb_conditions`
--

INSERT INTO `pmb_conditions` (`id`, `pmb_condition`) VALUES
(1, 'Condition 1'),
(2, 'Condition 2'),
(22, 'condition 3'),
(23, 'condition 3');

-- --------------------------------------------------------

--
-- Table structure for table `reasons_for_partial_or_nonpayment`
--

CREATE TABLE `reasons_for_partial_or_nonpayment` (
  `id` int(11) NOT NULL,
  `reason` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reasons_for_partial_or_nonpayment`
--

INSERT INTO `reasons_for_partial_or_nonpayment` (`id`, `reason`) VALUES
(1, 'Incorrect/unknown coding'),
(2, 'Service not covered'),
(7, 'Lack of pre Authorisation '),
(8, 'Lack of pre Authorisation ');

-- --------------------------------------------------------

--
-- Table structure for table `required_services`
--

CREATE TABLE `required_services` (
  `id` int(11) NOT NULL,
  `required_service` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `required_services`
--

INSERT INTO `required_services` (`id`, `required_service`) VALUES
(1, 'Defense Resonse'),
(2, 'Advice'),
(3, 'legal knowledge');

-- --------------------------------------------------------

--
-- Table structure for table `unique_clinical_codes`
--

CREATE TABLE `unique_clinical_codes` (
  `id` int(11) NOT NULL,
  `query_id` int(11) DEFAULT NULL,
  `additional_diagnosis_code` varchar(255) DEFAULT NULL,
  `additional_procedure_code` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `unique_clinical_codes`
--

INSERT INTO `unique_clinical_codes` (`id`, `query_id`, `additional_diagnosis_code`, `additional_procedure_code`) VALUES
(23, 30, '', NULL),
(24, 30, NULL, ''),
(25, 31, '11', NULL),
(26, 31, NULL, '11'),
(27, 35, '', NULL),
(28, 35, NULL, ''),
(29, 36, 'THST11', NULL),
(30, 36, NULL, 'wr333'),
(31, 37, '', NULL),
(32, 37, NULL, ''),
(33, 38, '', NULL),
(34, 38, NULL, ''),
(35, 39, '', NULL),
(36, 39, NULL, ''),
(37, 42, '12122', '1122'),
(38, 44, '1122', '1122'),
(39, 46, 'THST11', 'wr333'),
(40, 48, '12334', '12332'),
(41, 50, '123', '123'),
(42, 52, '1234', '1234'),
(43, 56, '123', '123'),
(44, 59, 'AS', 'AS'),
(45, 63, 'ewr', 'ewr'),
(46, 68, 'dd', 'dd'),
(47, 72, 'SS', 'SS'),
(48, 76, 'as', 'as'),
(49, 80, 'ss', 'ss'),
(50, 89, 'ss', 'ss'),
(51, 90, 'testing', 'testing');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `title` varchar(10) DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `bhf_number` varchar(20) DEFAULT NULL,
  `practice_type` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `reset_code` varchar(255) DEFAULT NULL,
  `OTP` varchar(10) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `email_verified` tinyint(1) DEFAULT 0,
  `reset_expiry` int(11) DEFAULT NULL,
  `otp_expiry` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `title`, `first_name`, `last_name`, `bhf_number`, `practice_type`, `telephone`, `email`, `password_hash`, `specialization`, `address`, `reset_code`, `OTP`, `created_at`, `updated_at`, `email_verified`, `reset_expiry`, `otp_expiry`) VALUES
(1, 'Dr', 'AM', 'Anat', '9999999', 'Radiologist', '0810778616', 'ayathinks@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-11 21:55:36', '2024-10-13 08:38:59', 0, NULL, NULL),
(2, 'Dr', 'Aya', 'aya', '111111111', 'General Practice', '0810778616', 'aya@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-11 22:01:34', '2024-10-11 22:01:34', 0, NULL, NULL),
(5, 'Mrs', 'muna', 'muna', '9999999', 'Radiologist', '0910778616', 'muna@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-12 11:49:34', '2024-10-12 11:49:34', 0, NULL, NULL),
(6, 'Miss', 'ay', 'ay', '11111111', 'Specialist', '0810778618', 'ay@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-12 11:51:43', '2024-10-12 11:51:43', 0, NULL, NULL),
(9, 'Other', 'sham', 'shan', '8888888', 'Radiologist', '0810778619', 'sham@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-13 06:59:39', '2024-10-13 06:59:39', 0, NULL, NULL),
(10, 'Dr', 'An', 'Ana', '9999999', 'Specialist', '0810778619', 'ana@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-13 07:02:09', '2024-10-13 07:02:09', 0, NULL, NULL),
(11, 'Dr', 'moha', 'moha', '2222222', 'Physiotherapist', '0810778677', 'moha@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-13 07:04:20', '2024-10-13 07:04:20', 0, NULL, NULL),
(12, 'Mr', 'abdul', 'abdul', '11111111', 'Specialist', '0810778699', 'abdul@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-13 07:07:55', '2024-10-13 07:07:55', 0, NULL, NULL),
(24, '', 'Kondwani', 'Tshuma', 'ND4555', 'General Practice', '0614837013', 'ambrosetshuma26.ka@gmail.com', NULL, NULL, NULL, NULL, NULL, '2024-10-13 10:57:48', '2024-10-20 09:46:49', 0, NULL, NULL),
(110, 'Mr', 'Kondwani', 'Tshuma', 'TTSIUUA', 'techSavvy', '0614837013', 'KondwaniTshuma@gmail.com', '$2y$10$sO7BT5FBWViZHAnsl3LJFerUUxahD.1mn.gSxPnHLjxPoydWS1wMS', 'Radiologist ', '36b West Road, Glen Austin AH, Midrand, South Africa', NULL, '699363', '2024-10-16 14:57:16', '2024-10-18 06:03:43', 1, 1729232130, 1729090816),
(113, 'Dr', 'Philani ', 'Tshuma', 'PT01', 'General Practioner', '0614837013', 'philani.lesleyt@gmail.com', '$2y$10$/TIpgkYUtmaWw4V6UFi7IO8FqDgRNz1jvOW6FIslg75xBdMBd68DS', 'Radiologist ', '36b West Road, Glen Austin AH, Midrand, South Africa', NULL, '277304', '2024-10-18 16:09:25', '2024-10-18 16:09:49', 1, NULL, 1729267945);

-- --------------------------------------------------------

--
-- Table structure for table `user_engagement`
--

CREATE TABLE `user_engagement` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `visit_time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_engagement`
--

INSERT INTO `user_engagement` (`id`, `user_id`, `visit_time`) VALUES
(1, 110, '2024-10-17 01:26:17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `additional_fee`
--
ALTER TABLE `additional_fee`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `claimsqueries`
--
ALTER TABLE `claimsqueries`
  ADD PRIMARY KEY (`query_id`),
  ADD KEY `fk_clinical_code` (`clinical_code_id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`invoice_id`);

--
-- Indexes for table `manageclinicalcode`
--
ALTER TABLE `manageclinicalcode`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `medicolegal`
--
ALTER TABLE `medicolegal`
  ADD PRIMARY KEY (`query_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `required_service_id` (`required_service_id`);

--
-- Indexes for table `m_query`
--
ALTER TABLE `m_query`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `query_type` (`query_type`);

--
-- Indexes for table `pmb_conditions`
--
ALTER TABLE `pmb_conditions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reasons_for_partial_or_nonpayment`
--
ALTER TABLE `reasons_for_partial_or_nonpayment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `required_services`
--
ALTER TABLE `required_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unique_clinical_codes`
--
ALTER TABLE `unique_clinical_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `query_id` (`query_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_engagement`
--
ALTER TABLE `user_engagement`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `additional_fee`
--
ALTER TABLE `additional_fee`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `claimsqueries`
--
ALTER TABLE `claimsqueries`
  MODIFY `query_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `invoice_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `manageclinicalcode`
--
ALTER TABLE `manageclinicalcode`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `medicolegal`
--
ALTER TABLE `medicolegal`
  MODIFY `query_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `m_query`
--
ALTER TABLE `m_query`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pmb_conditions`
--
ALTER TABLE `pmb_conditions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `reasons_for_partial_or_nonpayment`
--
ALTER TABLE `reasons_for_partial_or_nonpayment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `required_services`
--
ALTER TABLE `required_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `unique_clinical_codes`
--
ALTER TABLE `unique_clinical_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT for table `user_engagement`
--
ALTER TABLE `user_engagement`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `claimsqueries`
--
ALTER TABLE `claimsqueries`
  ADD CONSTRAINT `fk_clinical_code` FOREIGN KEY (`clinical_code_id`) REFERENCES `manageclinicalcode` (`id`);

--
-- Constraints for table `medicolegal`
--
ALTER TABLE `medicolegal`
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `medicolegal_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medicolegal_ibfk_2` FOREIGN KEY (`required_service_id`) REFERENCES `required_services` (`id`);

--
-- Constraints for table `unique_clinical_codes`
--
ALTER TABLE `unique_clinical_codes`
  ADD CONSTRAINT `unique_clinical_codes_ibfk_1` FOREIGN KEY (`query_id`) REFERENCES `claimsqueries` (`query_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_engagement`
--
ALTER TABLE `user_engagement`
  ADD CONSTRAINT `user_engagement_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
