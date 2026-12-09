-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 07, 2025 at 01:09 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cee_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_acc`
--

CREATE TABLE `admin_acc` (
  `admin_id` int(11) NOT NULL,
  `admin_user` varchar(1000) NOT NULL,
  `admin_pass` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin_acc`
--

INSERT INTO `admin_acc` (`admin_id`, `admin_user`, `admin_pass`) VALUES
(1, 'admin@username', 'admin@password'),
(2, 'emmajulienne63@gmail.com', '123456'),
(3, 'admin@me', 'emma');

-- --------------------------------------------------------

--
-- Table structure for table `course_tbl`
--

CREATE TABLE `course_tbl` (
  `cou_id` int(11) NOT NULL,
  `cou_name` varchar(1000) NOT NULL,
  `cou_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `course_tbl`
--

INSERT INTO `course_tbl` (`cou_id`, `cou_name`, `cou_created`) VALUES
(68, 'MARKETING', '2025-03-12 11:19:40'),
(69, 'ALGORITHM', '2025-03-12 19:47:22'),
(70, 'ENGINEERING MATHS 1', '2025-03-20 17:29:17'),
(71, 'ENGINEERING MATHS 2', '2025-03-20 17:29:37'),
(73, 'ENGINEERING MATHS 3', '2025-03-20 17:29:54'),
(75, 'ENGINEERING MATHS 4', '2025-03-20 17:30:12'),
(77, 'ECONOMICS', '2025-03-20 17:31:02'),
(78, 'PROJECT MANAGEMENT', '2025-03-20 17:31:20'),
(79, 'DATABASE AND AND ALGORITHM', '2025-03-20 17:32:41'),
(80, 'LEGAL REGULATIONS', '2025-03-20 17:33:52'),
(82, 'ADVANCED DATA STRUCTURES', '2025-03-20 17:36:23');

-- --------------------------------------------------------

--
-- Table structure for table `examinee_tbl`
--

CREATE TABLE `examinee_tbl` (
  `exmne_id` int(11) NOT NULL,
  `exmne_fullname` varchar(1000) NOT NULL,
  `exmne_course` varchar(1000) NOT NULL,
  `exmne_gender` varchar(1000) NOT NULL,
  `exmne_birthdate` varchar(1000) NOT NULL,
  `exmne_year_level` varchar(1000) NOT NULL,
  `exmne_email` varchar(1000) NOT NULL,
  `exmne_password` varchar(1000) NOT NULL,
  `exmne_status` varchar(1000) NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `examinee_tbl`
--

INSERT INTO `examinee_tbl` (`exmne_id`, `exmne_fullname`, `exmne_course`, `exmne_gender`, `exmne_birthdate`, `exmne_year_level`, `exmne_email`, `exmne_password`, `exmne_status`) VALUES
(4, 'Rogz Nunezsss', '26', 'male', '2019-11-15', 'third year', 'rogz.nunez2013@gmail.com', 'rogz', 'active'),
(5, 'Jane Rivera', '25', 'female', '2019-11-14', 'second year', 'jane@gmail.com', 'jane', 'active'),
(6, 'Glenn Duerme', '26', 'female', '2019-12-24', 'third year', 'glenn@gmail.com', 'glenn', 'active'),
(7, 'Maria Duerme', '26', 'female', '2018-11-25', 'second year', 'maria@gmail.com', 'maria', 'active'),
(8, 'Dave Limasac', '26', 'female', '2019-12-21', 'second year', 'dave@gmail.com', 'dave', 'active'),
(9, 'Emma', '68', 'female', '2025-03-12', 'first year', 'emma@gmail.com', 'emma', 'active'),
(10, 'BIG FUU', '69', 'female', '2005-04-09', 'second year', 'bigfuu@gmail.com', '2222', 'active'),
(11, 'LEHNY', '69', 'female', '2007-02-10', 'first year', 'ritalehnyonga@gmail.com', '4444', 'active'),
(12, 'Gwanmesia Emma Julienne', '68', 'female', '2025-03-13', 'second year', 'admin@gmail.com', '123', 'active'),
(13, 'Gwanmesia Rita', '68', 'female', '2007-04-10', 'first year', 'rita@gmail.com', '1234', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `exam_answers`
--

CREATE TABLE `exam_answers` (
  `exans_id` int(11) NOT NULL,
  `axmne_id` int(11) NOT NULL,
  `exam_id` int(11) NOT NULL,
  `quest_id` int(11) NOT NULL,
  `exans_answer` varchar(1000) NOT NULL,
  `exans_status` varchar(1000) NOT NULL DEFAULT 'new',
  `exans_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `attempt_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `exam_answers`
--

INSERT INTO `exam_answers` (`exans_id`, `axmne_id`, `exam_id`, `quest_id`, `exans_answer`, `exans_status`, `exans_created`, `attempt_id`) VALUES
(295, 4, 12, 25, 'Diode, inverted, pointer', 'old', '2019-12-07 02:52:14', NULL),
(296, 4, 12, 16, 'Data Block', 'old', '2019-12-07 02:52:14', NULL),
(297, 6, 12, 18, 'Programmable Logic Controller', 'old', '2019-12-05 12:59:47', NULL),
(298, 6, 12, 9, '1850s', 'old', '2019-12-05 12:59:47', NULL),
(299, 6, 12, 24, '1976', 'old', '2019-12-05 12:59:47', NULL),
(300, 6, 12, 14, 'Operating System', 'old', '2019-12-05 12:59:47', NULL),
(301, 6, 12, 19, 'WAN (Wide Area Network)', 'old', '2019-12-05 12:59:47', NULL),
(302, 6, 11, 28, 'fds', 'new', '2019-12-05 12:04:28', NULL),
(303, 6, 11, 29, 'sd', 'new', '2019-12-05 12:04:28', NULL),
(304, 6, 12, 15, 'David Filo & Jerry Yang', 'new', '2019-12-05 12:59:47', NULL),
(305, 6, 12, 17, 'System file', 'new', '2019-12-05 12:59:47', NULL),
(306, 6, 12, 10, 'Field', 'new', '2019-12-05 12:59:47', NULL),
(307, 6, 12, 9, '1880s', 'new', '2019-12-05 12:59:47', NULL),
(308, 6, 12, 21, 'Temporary file', 'new', '2019-12-05 12:59:47', NULL),
(309, 4, 11, 28, 'q1', 'new', '2019-12-05 13:30:21', NULL),
(310, 4, 11, 29, 'dfg', 'new', '2019-12-05 13:30:21', NULL),
(311, 4, 12, 16, 'Data Block', 'new', '2019-12-07 02:52:14', NULL),
(312, 4, 12, 20, 'Plancks radiation', 'new', '2019-12-07 02:52:14', NULL),
(313, 4, 12, 10, 'Report', 'new', '2019-12-07 02:52:14', NULL),
(314, 4, 12, 24, '1976', 'new', '2019-12-07 02:52:14', NULL),
(315, 4, 12, 9, '1930s', 'new', '2019-12-07 02:52:14', NULL),
(316, 8, 12, 18, 'Programmable Lift Computer', 'new', '2020-01-05 03:18:35', NULL),
(317, 8, 12, 14, 'Operating System', 'new', '2020-01-05 03:18:35', NULL),
(318, 8, 12, 20, 'Einstein oscillation', 'new', '2020-01-05 03:18:35', NULL),
(319, 8, 12, 21, 'Temporary file', 'new', '2020-01-05 03:18:35', NULL),
(320, 8, 12, 25, 'Diode, inverted, pointer', 'new', '2020-01-05 03:18:35', NULL),
(321, 7, 12, 25, 'Pointer, diode, CD', 'new', '2025-03-09 13:56:09', NULL),
(322, 7, 12, 14, 'Operating System', 'new', '2025-03-09 13:56:10', NULL),
(323, 7, 12, 17, 'Image Color Matching Profile file', 'new', '2025-03-09 13:56:10', NULL),
(324, 7, 12, 21, 'Temporary file', 'new', '2025-03-09 13:56:10', NULL),
(325, 7, 12, 19, 'LAN (Local Area Network)', 'new', '2025-03-09 13:56:10', NULL),
(326, 7, 11, 30, 'fgh', 'new', '2025-03-09 13:56:54', NULL),
(327, 7, 11, 28, 'q1', 'new', '2025-03-09 13:56:54', NULL),
(328, 9, 26, 36, 'ASDFGHJK', 'new', '2025-03-12 11:23:41', NULL),
(329, 12, 26, 36, 'ASDFGHJK', 'new', '2025-03-20 17:08:37', NULL),
(330, 13, 30, 39, 'A and B are correct', 'new', '2025-03-20 18:05:21', NULL),
(331, 13, 30, 38, 'A way of online marketing', 'new', '2025-03-20 18:05:22', NULL),
(332, 13, 30, 40, 'All of the above', 'new', '2025-03-20 18:05:22', NULL),
(333, 9, 30, 38, 'A source tool for marketing', 'new', '2025-03-28 09:17:46', NULL),
(334, 9, 30, 39, 'A and B are correct', 'new', '2025-03-28 09:17:46', NULL),
(335, 9, 30, 40, 'All of the above', 'new', '2025-03-28 09:17:46', NULL),
(336, 9, 30, 38, 'A source tool for marketing', 'new', '2025-03-28 09:54:17', 61),
(337, 9, 30, 39, 'It is the advertisement of goods and services', 'new', '2025-03-28 09:54:17', 61),
(338, 9, 30, 40, 'All of the above', 'new', '2025-03-28 09:54:17', 61),
(339, 9, 26, 36, 'ASDFGHJK', 'new', '2025-03-28 09:55:35', 62),
(340, 9, 30, 38, 'A source tool for marketing', 'new', '2025-03-28 10:18:43', 63),
(341, 9, 30, 40, 'All of the above', 'new', '2025-03-28 10:18:43', 63),
(342, 9, 30, 39, 'A and B are correct', 'new', '2025-03-28 10:18:43', 63),
(343, 9, 30, 38, 'Its a job', 'new', '2025-04-01 18:09:54', 64),
(344, 9, 30, 39, 'it is a type of exchange', 'new', '2025-04-01 18:09:54', 64),
(345, 9, 30, 40, 'All of the abovev', 'new', '2025-04-01 18:09:54', 64),
(346, 9, 26, 36, 'ASDFGHJ', 'new', '2025-04-01 18:57:56', 65),
(347, 9, 26, 36, 'ASDFGHJK', 'new', '2025-04-02 12:18:05', 66);

-- --------------------------------------------------------

--
-- Table structure for table `exam_attempt`
--

CREATE TABLE `exam_attempt` (
  `examat_id` int(11) NOT NULL,
  `exmne_id` int(11) NOT NULL,
  `exam_id` int(11) NOT NULL,
  `examat_status` varchar(1000) NOT NULL DEFAULT 'used',
  `attempt_time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `exam_attempt`
--

INSERT INTO `exam_attempt` (`examat_id`, `exmne_id`, `exam_id`, `examat_status`, `attempt_time`) VALUES
(51, 6, 12, 'used', '2025-03-28 10:53:51'),
(52, 4, 11, 'used', '2025-03-28 10:53:51'),
(53, 4, 12, 'used', '2025-03-28 10:53:51'),
(54, 8, 12, 'used', '2025-03-28 10:53:51'),
(55, 7, 12, 'used', '2025-03-28 10:53:51'),
(56, 7, 11, 'used', '2025-03-28 10:53:51'),
(57, 9, 26, 'used', '2025-03-28 10:53:51'),
(58, 12, 26, 'used', '2025-03-28 10:53:51'),
(59, 13, 30, 'used', '2025-03-28 10:53:51'),
(60, 9, 30, 'used', '2025-03-28 10:53:51'),
(61, 9, 30, 'used', '2025-03-28 10:54:17'),
(62, 9, 26, 'used', '2025-03-28 10:55:35'),
(63, 9, 30, 'used', '2025-03-28 11:18:43'),
(64, 9, 30, 'used', '2025-04-01 20:09:54'),
(65, 9, 26, 'used', '2025-04-01 20:57:56'),
(66, 9, 26, 'used', '2025-04-02 14:18:04');

-- --------------------------------------------------------

--
-- Table structure for table `exam_question_tbl`
--

CREATE TABLE `exam_question_tbl` (
  `eqt_id` int(11) NOT NULL,
  `exam_id` int(11) NOT NULL,
  `exam_question` varchar(1000) NOT NULL,
  `exam_ch1` varchar(1000) NOT NULL,
  `exam_ch2` varchar(1000) NOT NULL,
  `exam_ch3` varchar(1000) NOT NULL,
  `exam_ch4` varchar(1000) NOT NULL,
  `exam_answer` varchar(1000) NOT NULL,
  `exam_status` varchar(1000) NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `exam_question_tbl`
--

INSERT INTO `exam_question_tbl` (`eqt_id`, `exam_id`, `exam_question`, `exam_ch1`, `exam_ch2`, `exam_ch3`, `exam_ch4`, `exam_answer`, `exam_status`) VALUES
(9, 12, 'In which decade was the American Institute of Electrical Engineers (AIEE) founded?', '1850s', '1880s', '1930s', '1950s', '1880s', 'active'),
(10, 12, 'What is part of a database that holds only one type of information?', 'Report', 'Field', 'Record', 'File', 'Field', 'active'),
(14, 12, 'OS computer abbreviation usually means ?', 'Order of Significance', 'Open Software', 'Operating System', 'Optical Sensor', 'Operating System', 'active'),
(15, 12, 'Who developed Yahoo?', 'Dennis Ritchie & Ken Thompson', 'David Filo & Jerry Yang', 'Vint Cerf & Robert Kahn', 'Steve Case & Jeff Bezos', 'David Filo & Jerry Yang', 'active'),
(16, 12, 'DB computer abbreviation usually means ?', 'Database', 'Double Byte', 'Data Block', 'Driver Boot', 'Database', 'active'),
(17, 12, '.INI extension refers usually to what kind of file?', 'Image file', 'System file', 'Hypertext related file', 'Image Color Matching Profile file', 'System file', 'active'),
(18, 12, 'What does the term PLC stand for?', 'Programmable Lift Computer', 'Program List Control', 'Programmable Logic Controller', 'Piezo Lamp Connector', 'Programmable Logic Controller', 'active'),
(19, 12, 'What do we call a network whose elements may be separated by some distance? It usually involves two or more small networks and dedicated high-speed telephone lines.', 'URL (Universal Resource Locator)', 'LAN (Local Area Network)', 'WAN (Wide Area Network)', 'World Wide Web', 'WAN (Wide Area Network)', 'active'),
(20, 12, 'After the first photons of light are produced, which process is responsible for amplification of the light?', 'Blackbody radiation', 'Stimulated emission', 'Plancks radiation', 'Einstein oscillation', 'Stimulated emission', 'active'),
(21, 12, '.TMP extension refers usually to what kind of file?', 'Compressed Archive file', 'Image file', 'Temporary file', 'Audio file', 'Temporary file', 'active'),
(22, 12, 'What do we call a collection of two or more computers that are located within a limited distance of each other and that are connected to each other directly or indirectly?', 'Inernet', 'Interanet', 'Local Area Network', 'Wide Area Network', 'Local Area Network', 'active'),
(24, 12, '	 In what year was the \"@\" chosen for its use in e-mail addresses?', '1976', '1972', '1980', '1984', '1972', 'active'),
(25, 12, 'What are three types of lasers?', 'Gas, metal vapor, rock', 'Pointer, diode, CD', 'Diode, inverted, pointer', 'Gas, solid state, diode', 'Gas, solid state, diode', 'active'),
(27, 15, 'asdasd', 'dsf', 'sd', 'yui', 'sdf', 'yui', 'active'),
(28, 11, 'Question 1', 'q1', 'asd', 'fds', 'ytu', 'q1', 'active'),
(29, 11, 'Question 2', 'asd', 'sd', 'q2', 'dfg', 'q2', 'active'),
(30, 11, 'Question 3', 'sd', 'q3', 'asd', 'fgh', 'q3', 'active'),
(31, 25, 'ASDFGHJKL', 'ZXCVBN', 'ZXCVBN', 'XCVBN', 'ZXCVB', 'ZXCVB', 'active'),
(32, 25, 'SDFGHJK', 'TY', 'TU', 'TI', 'TO', 'TO', 'active'),
(33, 25, 'DFGH', 'CVB', 'XCVB', 'XCVB', 'XCV', 'D', 'active'),
(34, 25, 'XCVB', 'CVB', ' V', 'CVB', 'CVB', 'V', 'active'),
(35, 25, 'dfghj', 'vbn', 'vbn', 'vbn', 'cvb', 'cvb', 'active'),
(36, 26, 'What is digital marketing', 'ASDFGHJK', 'ASDFGHJ', 'XCVBN', 'WERTYU', 'XCVBN', 'active'),
(37, 29, 'What is an algorithm', 'Set of instructions solving a problem', 'Sequence or pattern ', 'Problem solver', 'None of the above ', 'Set of instructions solving a problem', 'active'),
(38, 30, 'What is Digital Marketing', 'A source tool for marketing', 'A way of online marketing', 'Sharing contents online ', 'Its a job', 'A way of online marketing', 'active'),
(39, 30, 'What is Marketing', 'It is the advertisement of goods and services', 'it is a type of exchange', 'A and B are correct', 'None of the above', 'It is the advertisement of goods and services', 'active'),
(40, 30, 'What is a market?', 'Exchange of goods and services', 'Physical location of buying and selling', 'Digital location for buying and selling goods and services', 'All of the abovev', 'All of the above', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `exam_tbl`
--

CREATE TABLE `exam_tbl` (
  `ex_id` int(11) NOT NULL,
  `cou_id` int(11) NOT NULL,
  `ex_title` varchar(1000) NOT NULL,
  `ex_time_limit` varchar(1000) NOT NULL,
  `ex_questlimit_display` int(11) NOT NULL,
  `ex_description` varchar(1000) NOT NULL,
  `ex_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `exam_tbl`
--

INSERT INTO `exam_tbl` (`ex_id`, `cou_id`, `ex_title`, `ex_time_limit`, `ex_questlimit_display`, `ex_description`, `ex_created`) VALUES
(11, 26, 'Duerms', '1', 2, 'qwe', '2019-12-05 12:03:21'),
(12, 26, 'Another Exam', '1', 5, 'Mabilisang Exam', '2019-12-04 15:19:18'),
(13, 26, 'Exam Again', '5', 0, 'again and again\r\n', '2019-11-30 08:24:54'),
(24, 67, 'Programming 2', '10', 1, 'no phones allowed', '2025-03-04 11:14:54'),
(25, 26, 'Database and algorithm 1', '10', 5, 'no begging', '2025-03-09 14:00:19'),
(26, 68, 'Digital MARKETING', '10', 10, 'No phones allowed', '2025-03-12 11:20:30'),
(27, 69, 'ALGORITHM', '30', 10, 'ANSWER ALL QUESTIONS', '2025-03-12 19:49:26'),
(28, 69, 'ALGORITHM EVALUATION', '30', 10, 'ANSWER ALL QUESTIONS', '2025-03-12 19:51:00'),
(29, 69, 'ALGORITHM EVALUATION', '30', 10, 'ANSWER ALL QUESTIONS', '2025-03-12 19:51:00'),
(30, 68, 'Marketing Expenses', '10', 5, 'No phones allowed', '2025-03-20 17:38:18');

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks_tbl`
--

CREATE TABLE `feedbacks_tbl` (
  `fb_id` int(11) NOT NULL,
  `exmne_id` int(11) NOT NULL,
  `fb_exmne_as` varchar(1000) NOT NULL,
  `fb_feedbacks` varchar(1000) NOT NULL,
  `fb_date` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `feedbacks_tbl`
--

INSERT INTO `feedbacks_tbl` (`fb_id`, `exmne_id`, `fb_exmne_as`, `fb_feedbacks`, `fb_date`) VALUES
(4, 6, 'Glenn Duerme', 'Gwapa kay Miss Pam', 'December 05, 2019'),
(5, 6, 'Anonymous', 'Lageh, idol na nako!', 'December 05, 2019'),
(6, 4, 'Rogz Nunezsss', 'Yes', 'December 08, 2019'),
(7, 4, '', '', 'December 08, 2019'),
(8, 4, '', '', 'December 08, 2019'),
(9, 8, 'Anonymous', 'dfsdf', 'January 05, 2020'),
(10, 5, 'Anonymous', 'nice', 'November 20, 2024'),
(11, 0, '', '', 'November 20, 2024'),
(12, 7, 'Anonymous', 'vbnmvbnmvbnmbhjbjb bn hbhbhjbmnbgg', 'March 09, 2025');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_acc`
--
ALTER TABLE `admin_acc`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `course_tbl`
--
ALTER TABLE `course_tbl`
  ADD PRIMARY KEY (`cou_id`);

--
-- Indexes for table `examinee_tbl`
--
ALTER TABLE `examinee_tbl`
  ADD PRIMARY KEY (`exmne_id`);

--
-- Indexes for table `exam_answers`
--
ALTER TABLE `exam_answers`
  ADD PRIMARY KEY (`exans_id`);

--
-- Indexes for table `exam_attempt`
--
ALTER TABLE `exam_attempt`
  ADD PRIMARY KEY (`examat_id`);

--
-- Indexes for table `exam_question_tbl`
--
ALTER TABLE `exam_question_tbl`
  ADD PRIMARY KEY (`eqt_id`);

--
-- Indexes for table `exam_tbl`
--
ALTER TABLE `exam_tbl`
  ADD PRIMARY KEY (`ex_id`);

--
-- Indexes for table `feedbacks_tbl`
--
ALTER TABLE `feedbacks_tbl`
  ADD PRIMARY KEY (`fb_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_acc`
--
ALTER TABLE `admin_acc`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `course_tbl`
--
ALTER TABLE `course_tbl`
  MODIFY `cou_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `examinee_tbl`
--
ALTER TABLE `examinee_tbl`
  MODIFY `exmne_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `exam_answers`
--
ALTER TABLE `exam_answers`
  MODIFY `exans_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=348;

--
-- AUTO_INCREMENT for table `exam_attempt`
--
ALTER TABLE `exam_attempt`
  MODIFY `examat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `exam_question_tbl`
--
ALTER TABLE `exam_question_tbl`
  MODIFY `eqt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `exam_tbl`
--
ALTER TABLE `exam_tbl`
  MODIFY `ex_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `feedbacks_tbl`
--
ALTER TABLE `feedbacks_tbl`
  MODIFY `fb_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
