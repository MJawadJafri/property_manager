-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 21, 2022 at 06:14 AM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 7.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `property_manager`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `nationality` varchar(300) NOT NULL,
  `phone_no` varchar(250) NOT NULL,
  `adress` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `nationality`, `phone_no`, `adress`, `email`, `password`) VALUES
(1, 'jawad', 'pakistani', '0320-7209549', 'wazirabad,punjab.pakistan', 'jawad@property.com', '123456');

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `aid` int(11) NOT NULL,
  `asset_type` varchar(50) NOT NULL,
  `assets_name` varchar(300) NOT NULL,
  `assets_area` varchar(250) NOT NULL,
  `assets_city` varchar(500) NOT NULL,
  `assets_adress` varchar(500) NOT NULL,
  `reg` varchar(400) DEFAULT NULL,
  `tax_paper` varchar(200) DEFAULT NULL,
  `is_approve` tinyint(4) DEFAULT 0,
  `pid` int(11) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `assets`
--

INSERT INTO `assets` (`aid`, `asset_type`, `assets_name`, `assets_area`, `assets_city`, `assets_adress`, `reg`, `tax_paper`, `is_approve`, `pid`, `date`) VALUES
(1, 'shops', 'jawad shop', '12h,12w,12l', 'lahore', 'main bazar lahore', 'download.png', 'asd.jpg', 1, 1, '2022-04-05 08:58:28'),
(2, 'shops', 'lion shop', '12h,12w,12l', 'lahore', 'sarai alamgir', 'download.png', 'asd.jpg', 1, 14, '2022-04-06 10:57:18'),
(14, 'plots', 'jawad pizza', '12h,12w,12l', 'wazirabad', 'GT Road Gujrat', 'download.png', 'asd.jpg', 1, 14, '2022-04-25 12:34:52'),
(17, 'appartments', 'king master', '90h,90w,90l', 'lahore', 'sarai alamgir lahore', '<FileStorage: \'asd.jpg\' (\'image/jpeg\')>', '<FileStorage: \'images.png\' (\'image/png\')>', 1, 14, '2022-05-09 02:04:13'),
(21, 'shops', 'lion king shop', '320h,120l,340w', 'wazirabad', 'main bazar ', 'images.png', 'li.jpg', NULL, 14, '2022-05-23 10:01:14'),
(22, 'shops', 'lion king shop', '320h,120l,340w', 'wazirabad', 'main bazar ', 'images.png', 'li.jpg', NULL, 14, '2022-05-23 10:03:57'),
(23, 'appartments', 'fang songs', '320h,120l,340w', 'karachi', 'main bazar ', 'asd (5).jpg', 'qw.drawio (1).png', NULL, 14, '2022-05-30 12:05:36'),
(24, 'plots', 'lion king shop', '320h,120l,340w', 'lahore', 'main bazar lahore', 'asd (4).jpg', 'download (7).png', 0, 14, '2022-05-30 12:08:17'),
(26, 'plots', 'lion king shop', '320h,120l,340w', 'lahore', 'main bazar lahore', 'asd (4).jpg', 'download (7).png', 1, 14, '2022-05-30 12:09:55'),
(28, 'appartments', 'king master', '12h,12w,12l', 'lahore', 'main bazar lahore', 'Desktop - 1.png', 'Desktop - 1 (1).png', 1, 14, '2022-06-07 02:21:54'),
(29, 'appartments', 'king master', '12h,12w,12l', 'lahore', 'main bazar lahore', 'Desktop - 1.png', 'Desktop - 1 (1).png', 1, 14, '2022-06-07 02:23:43'),
(30, 'appartments', 'king master', '12h,12w,12l', 'lahore', 'main bazar lahore', 'Desktop - 1.png', 'Desktop - 1 (1).png', NULL, 14, '2022-06-07 02:24:15'),
(31, 'appartments', 'king master', '12h,12w,12l', 'lahore', 'main bazar lahore', 'Desktop - 1.png', 'Desktop - 1 (1).png', NULL, 14, '2022-06-07 02:26:03'),
(32, 'appartments', 'jawad house', '12h,12w,12l', 'lahore', 'main bazar lahore', 'li.jpg', 'images.png', NULL, 14, '2022-06-07 09:52:37'),
(33, 'shops', 'king master', '90h,90w,90l', 'lahore', 'main bazar lahore', 'li.jpg', 'Desktop - 1 (1) (1).png', NULL, 14, '2022-06-07 14:11:02');

-- --------------------------------------------------------

--
-- Table structure for table `complain`
--

CREATE TABLE `complain` (
  `cid` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `subject` varchar(30) NOT NULL,
  `your_complain` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `complain`
--

INSERT INTO `complain` (`cid`, `name`, `subject`, `your_complain`) VALUES
(1, 'hamza', 'lack intractive', 'dear i face problem to upload a file in python'),
(2, 'jawad', 'lack intractive', 'qwert6y7u8i8o'),
(3, 'jawad', 'navigation bar', 'peter pen\r\n\r\n'),
(4, 'jawad', 'lacking in deshboard', 'qwertyuiopasdfghjklxcvbnm,xxgkxhjhjfshkdgd9udfjkiudfgiud'),
(5, 'jawad', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `pid` int(11) NOT NULL,
  `firstname` varchar(200) NOT NULL,
  `lastname` varchar(300) NOT NULL,
  `age` int(11) NOT NULL,
  `phone_no` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `country_of_stay` varchar(300) NOT NULL,
  `city` varchar(200) NOT NULL,
  `is_approve` tinyint(1) NOT NULL DEFAULT 0,
  `adress` varchar(200) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password` varchar(120) NOT NULL,
  `pic` varchar(20) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`pid`, `firstname`, `lastname`, `age`, `phone_no`, `gender`, `country_of_stay`, `city`, `is_approve`, `adress`, `email`, `password`, `pic`, `date`) VALUES
(1, 'hamza', 'ali', 24, '12345678', 'male', 'pakistan', 'wazirabad', 1, 'qwertyuio', 'abc@yahoo.com\r\n', '123', '', '2022-04-04 13:59:31'),
(14, 'jawad', 'ali', 25, '12345678', 'male', 'pakistan', 'wazirabad', 1, 'jaffria colony wazirabad', 'jawad@yahoo.com', '52923', 'mj.png', '2022-04-05 12:08:22'),
(35, 'zain', 'ali', 24, '1234567890', 'male', 'pakistan', 'wazirabad', 0, 'qwertyuio', 'ab@yahoo.com', '12345', '<FileStorage: \'card.', '2022-06-07 01:14:49'),
(37, 'hamza', 'ul islam', 22, '1234-3212332', 'male', 'pakistan', 'wazirabad', 56, 'qwertyuio', 'ab@yahoo.com', '56', '<FileStorage: \'downl', '2022-06-07 01:41:43'),
(40, 'jawad', 'asad', 24, '1234567890', 'male', 'pakistan', 'wazirabad', 123, 'qwertyuio', 'jawad@yahoo.com', '123', '<FileStorage: \'Deskt', '2022-06-07 01:49:05'),
(41, 'jawad', 'asad', 24, '1234567890', 'male', 'pakistan', 'wazirabad', 123, 'qwertyuio', 'jawad@yahoo.com', '123', '<FileStorage: \'Deskt', '2022-06-07 01:50:50'),
(42, 'imran', 'imran', 34, '1234567890', 'male', 'pakistan', 'wazirabad', 123, 'qwertyuio', 'abc@yahoo.com', '123', '<FileStorage: \'asd (', '2022-06-07 01:52:34'),
(43, 'jawad', 'ali', 34, '1234567890', 'male', 'pakistan', 'wazirabad', 12, 'qwertyuio', 'ab@yahoo.com', '12', '<FileStorage: \'downl', '2022-06-07 10:29:31'),
(44, 'imran', 'sarar', 25, '1234567890', 'male', 'pakistan', 'gujrat', 123, 'qwertyuio', 'adnan_jafri@yahoo.com', '123', '<FileStorage: \'downl', '2022-06-07 13:59:20');

-- --------------------------------------------------------

--
-- Table structure for table `rented_property`
--

CREATE TABLE `rented_property` (
  `srid` int(11) NOT NULL,
  `agreementstart` date NOT NULL,
  `agrementend` date NOT NULL,
  `advance` varchar(120) NOT NULL,
  `agreement` varchar(200) NOT NULL,
  `aid` int(11) NOT NULL,
  `tid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `rented_property`
--

INSERT INTO `rented_property` (`srid`, `agreementstart`, `agrementend`, `advance`, `agreement`, `aid`, `tid`) VALUES
(14, '2022-06-01', '2022-07-01', '90000', 'download (8).png', 2, 44),
(15, '2022-07-12', '2022-06-15', '120000', 'download (10).png', 28, 44);

-- --------------------------------------------------------

--
-- Table structure for table `rent_received`
--

CREATE TABLE `rent_received` (
  `rrid` int(11) NOT NULL,
  `asset_rent` int(11) NOT NULL,
  `Rent_month` varchar(411) DEFAULT NULL,
  `date` date NOT NULL,
  `aid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `rent_received`
--

INSERT INTO `rent_received` (`rrid`, `asset_rent`, `Rent_month`, `date`, `aid`) VALUES
(1, 12000, NULL, '2022-04-01', 1),
(2, 20000, NULL, '2022-04-01', 1),
(3, 1900, NULL, '1996-07-31', 1),
(4, 12000, NULL, '2021-04-01', 2),
(5, 1200, NULL, '2021-11-11', 1),
(6, 90000, NULL, '2019-11-11', 1),
(7, 12000, NULL, '2022-04-13', 1),
(8, 12000, NULL, '2012-05-01', 2),
(9, 12000, NULL, '2022-05-27', 2),
(10, 12000, '0000', '2022-05-04', 2),
(11, 12000, '2022-05', '2022-05-05', 17),
(12, 11, '2022-01', '2022-01-05', 22),
(13, 12000, '2022-05', '2022-05-27', 14),
(14, 12000, '2022-05', '2022-05-01', 14),
(15, 12000, '2022-05', '2022-05-02', 26),
(16, 12000, '2022-07', '2022-07-14', 30),
(17, 12000, '2022-07', '2022-07-14', 30);

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `tid` int(11) NOT NULL,
  `firstname` varchar(200) NOT NULL,
  `lastname` varchar(300) NOT NULL,
  `age` int(11) NOT NULL,
  `tenant_picture` varchar(400) NOT NULL,
  `phone_no` varchar(200) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `country_of_stay` varchar(30) NOT NULL,
  `city` varchar(150) NOT NULL,
  `adress` varchar(150) NOT NULL,
  `cnic_no` varchar(150) NOT NULL,
  `cnic_pic` varchar(150) NOT NULL,
  `pid` int(11) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tenants`
--

INSERT INTO `tenants` (`tid`, `firstname`, `lastname`, `age`, `tenant_picture`, `phone_no`, `gender`, `country_of_stay`, `city`, `adress`, `cnic_no`, `cnic_pic`, `pid`, `date`) VALUES
(28, 'hadi', 'ali', 25, '', '1234567890', 'male', 'pakistan', 'wazirabad', 'dfkjkjgkjhfk', '99999888777', 'great-vibes.zip', 1, '2022-04-13 10:07:33'),
(44, 'hadi', 'hussain', 25, 'asd (6).jpg', '1234-3212332', 'male', 'pakistan', 'qwerty', 'wertyu', '3520234285087', 'download.png', 14, '2022-05-30 15:18:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`aid`),
  ADD KEY `assets_ibfk_1` (`pid`);

--
-- Indexes for table `complain`
--
ALTER TABLE `complain`
  ADD PRIMARY KEY (`cid`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`pid`);

--
-- Indexes for table `rented_property`
--
ALTER TABLE `rented_property`
  ADD PRIMARY KEY (`srid`),
  ADD KEY `tid` (`tid`),
  ADD KEY `aid` (`aid`);

--
-- Indexes for table `rent_received`
--
ALTER TABLE `rent_received`
  ADD PRIMARY KEY (`rrid`),
  ADD KEY `aid` (`aid`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`tid`),
  ADD KEY `pid` (`pid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `aid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `complain`
--
ALTER TABLE `complain`
  MODIFY `cid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `register`
--
ALTER TABLE `register`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `rented_property`
--
ALTER TABLE `rented_property`
  MODIFY `srid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `rent_received`
--
ALTER TABLE `rent_received`
  MODIFY `rrid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tenants`
--
ALTER TABLE `tenants`
  MODIFY `tid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assets`
--
ALTER TABLE `assets`
  ADD CONSTRAINT `assets_ibfk_1` FOREIGN KEY (`pid`) REFERENCES `register` (`pid`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `rented_property`
--
ALTER TABLE `rented_property`
  ADD CONSTRAINT `rented_property_ibfk_1` FOREIGN KEY (`tid`) REFERENCES `tenants` (`tid`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `rented_property_ibfk_2` FOREIGN KEY (`aid`) REFERENCES `assets` (`aid`);

--
-- Constraints for table `rent_received`
--
ALTER TABLE `rent_received`
  ADD CONSTRAINT `rent_received_ibfk_1` FOREIGN KEY (`aid`) REFERENCES `assets` (`aid`);

--
-- Constraints for table `tenants`
--
ALTER TABLE `tenants`
  ADD CONSTRAINT `tenants_ibfk_1` FOREIGN KEY (`pid`) REFERENCES `register` (`pid`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
