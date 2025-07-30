-- phpMyAdmin SQL Dump
-- version 4.6.5.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 07, 2021 at 11:01 AM
-- Server version: 5.6.21
-- PHP Version: 5.6.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `attendancemsystem`
--

-- --------------------------------------------------------

CREATE TABLE `tblactivity`(
`Id` int(10) NOT NULL,
`activityname` VARCHAR(200) NOT NULL,
`activitydate` DATE NOT NULL,
`activitydescription` VARCHAR(250) NOT NULL
)ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `activity`
--

INSERT INTO `tblactivity` (`Id`, `activityname`, `activitydate`, `activitydescription`) VALUES
(1, 'Drawing', '2024-03-23', 'Draw a peacock with give a color');

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `Id` int(10) NOT NULL,
  `firstName` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `emailAddress` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`Id`, `firstName`, `lastName`, `emailAddress`, `password`) VALUES
(1, 'Admin', 'admin', 'admin@gmail.com', 'D00F5D5217896FB7FD601412CB890830');

-- --------------------------------------------------------

--
-- Table structure for table `tblattendance`
--

CREATE TABLE `tblattendance` (
  `Id` int(10) NOT NULL,
  `admissionNo` varchar(255) NOT NULL,
  `classId` varchar(10) NOT NULL,
  `classArmId` varchar(10) NOT NULL,
  `sessionTermId` varchar(10) NOT NULL,
  `status` varchar(10) NOT NULL,
  `dateTimeTaken` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblattendance`
--

INSERT INTO `tblattendance` (`Id`, `admissionNo`, `classId`, `classArmId`, `sessionTermId`, `status`, `dateTimeTaken`) VALUES
(162, 'KC01', '1', '2', '1', '1', '2024-01-01'),
(163, 'KC02', '1', '2', '1', '1', '2024-01-01'),
(164, 'KC03', '1', '2', '1', '1', '2024-01-01'),
(172, 'KC04', '1', '4', '1', '1', '2024-01-01'),
(171, 'KC05', '1', '4', '1', '0', '2024-01-01'),
(170, 'KC06', '1', '4', '1', '1', '2024-01-01'),
(173, 'KC07', '1', '2', '1', '1', '2024-01-19'),
(174, 'KC08', '1', '2', '1', '1', '2024-01-19'),
(175, 'KC09', '1', '2', '1', '1', '2024-01-19'),
(176, 'KC010', '1', '4', '1', '0', '2024-02-15'),
(177, 'KC011', '1', '4', '1', '0', '2024-02-15'),
(178, 'KC012', '1', '4', '1', '0', '2024-02-15'),
(179, 'KC013', '1', '2', '1', '0', '2024-02-18'),
(180, 'KC014', '1', '2', '1', '1', '2024-02-18'),
(181, 'KC015', '1', '2', '1', '1', '2024-02-18'),
(182, 'KC016', '1', '2', '1', '0', '2024-02-20'),
(183, 'KC017', '1', '2', '1', '0', '2024-02-20'),
(184, 'KC018', '1', '2', '1', '1', '2024-02-20'),
(185, 'KC019', '1', '2', '1', '0', '2024-02-21'),
(186, 'KC020', '1', '2', '1', '0', '2024-03-07'),
(187, 'KC021', '1', '2', '1', '0', '2024-03-07'),
(188, 'KC022', '4', '6', '1', '0', '2024-03-08'),
(189, 'KC023', '4', '6', '1', '0', '2024-03-08'),
(190, 'KC024', '4', '6', '1', '0', '2024-03-08'),
(191, 'KC025', '4', '6', '1', '0', '2024-03-16'),
(192, 'KC026', '4', '6', '1', '0', '2024-03-16'),
(193, 'KC027', '4', '6', '1', '0', '2024-03-21'),
(194, 'KC028', '4', '6', '1', '0', '2024-03-21'),
(195, 'KC029', '4', '6', '1', '0', '2024-03-21');

-- --------------------------------------------------------

--
-- Table structure for table `tblclass`
--

CREATE TABLE `tblclass` (
  `Id` int(10) NOT NULL,
  `className` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblclass`
--

INSERT INTO `tblclass` (`Id`, `className`) VALUES
(1, 'LKG'),
(3, 'UKG'),
(4, 'First');

-- --------------------------------------------------------

--
-- Table structure for table `tblclassarms`
--

CREATE TABLE `tblclassarms` (
  `Id` int(10) NOT NULL,
  `classId` varchar(10) NOT NULL,
  `classArmName` varchar(255) NOT NULL,
  `isAssigned` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblclassarms`
--

INSERT INTO `tblclassarms` (`Id`, `classId`, `classArmName`, `isAssigned`) VALUES
(2, '1', 'lkg1', '1'),
(4, '1', 'lkg2', '1'),
(5, '3', 'ukg1', '1'),
(6, '4', 'first1', '1');

-- --------------------------------------------------------

--
-- Table structure for table `tblclassteacher`
--

CREATE TABLE `tblclassteacher` (
  `Id` int(10) NOT NULL,
  `firstName` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `emailAddress` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phoneNo` varchar(50) NOT NULL,
  `classId` varchar(10) NOT NULL,
  `classArmId` varchar(10) NOT NULL,
  `dateCreated` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblclassteacher`
--

INSERT INTO `tblclassteacher` (`Id`, `firstName`, `lastName`, `emailAddress`, `password`, `phoneNo`, `classId`, `classArmId`, `dateCreated`) VALUES
(1, 'Dhomas', 'Henry', 'dh@gmail.com', '32250170a0dca92d53ec9624f336ca24', '9089898999', '1', '2', '2024-01-01'),
(4, 'Merlin', 'Packiyam', 'mp@gmail.com', '32250170a0dca92d53ec9624f336ca24', '9672002882', '1', '4', '2024-01-19'),
(5, 'Russia', 'begam', 'begam@gmail.com', '32250170a0dca92d53ec9624f336ca24', '7014560000', '3', '5', '2024-02-15'),
(6, 'jeba', 'john', 'john@gmail.com', '32250170a0dca92d53ec9624f336ca24', '9800440030', '4', '6', '2024-03-21');

-- --------------------------------------------------------

--
-- Table structure for table `tblsessionterm`
--

CREATE TABLE `tblsessionterm` (
  `Id` int(10) NOT NULL,
  `sessionName` varchar(50) NOT NULL,
  `termId` varchar(50) NOT NULL,
  `isActive` varchar(10) NOT NULL,
  `dateCreated` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblsessionterm`
--

INSERT INTO `tblsessionterm` (`Id`, `sessionName`, `termId`, `isActive`, `dateCreated`) VALUES
(1, '2023/2024', '1', '1', '2024-01-30'),
(3, '2023/2024', '2', '0', '2024-02-28');

-- --------------------------------------------------------

--
-- Table structure for table `tblstudents`
--

CREATE TABLE `tblstudents` (
  `Id` int(10) NOT NULL,
  `firstName` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `emailAddress` varchar(255) NOT NULL,
  `admissionNumber` varchar(255) NOT NULL,
  `password` varchar(50) NOT NULL,
  `classId` varchar(10) NOT NULL,
  `classArmId` varchar(10) NOT NULL,
  `dateCreated` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblstudents`
--

INSERT INTO `tblstudents` (`Id`, `firstName`, `lastName`, `emailAddress`, `admissionNumber`, `password`, `classId`, `classArmId`, `dateCreated`) VALUES
(1, 'Thomas', 'G', 'tg@gmail.com', 'KC01', '32250170a0dca92d53ec9624f336ca24', '1', '2', '2023-10-31'),
(3, 'Samuel', 'R', 'sr@gmail.com', 'KC02', '32250170a0dca92d53ec9624f336ca24', '1', '2', '2023-10-31'),
(4, 'Mercy', 'L', 'ml@gmail.com', 'KC03', '32250170a0dca92d53ec9624f336ca24', '1', '2', '2023-10-31'),
(5, 'Lilly', 'A', 'la@gmail.com', 'KC04', '32250170a0dca92d53ec9624f336ca24', '1', '4', '2023-10-31'),
(6, 'Sandra', 'S', 'ss@gmail.com', 'KC05', '32250170a0dca92d53ec9624f336ca24', '1', '4', '2023-10-31'),
(7, 'Smith', 'M', 'sm@gmail.com', 'KC06', '32250170a0dca92d53ec9624f336ca24', '1', '4', '2024-10-31'),
(8, 'Juliana', 'D', 'jd@gmail.com', 'KC07', '32250170a0dca92d53ec9624f336ca24', '3', '5', '2024-10-31'),
(9, 'Richard', 'G', 'rg@gmail.com', 'KC08', '32250170a0dca92d53ec9624f336ca24', '3', '5', '2024-10-31'),
(10, 'Jon', 'B', 'jb@gmail.com', 'KC09', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07'),
(11, 'Aida', 'H', 'ah@gmail.com', 'KC010', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07'),
(12, 'Miguel', 'B', 'mb@gmail.com', 'KC011', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07'),
(13, 'Sergio', 'H', 'sh@gmail.com', 'KC012', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07'),
(14, 'Lyn', 'R', 'lr@gmail.com', 'KC013', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07'),
(15, 'James', 'A', 'ja@gmail.com', 'KC014', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07'),
(16, 'Ethel', 'Q', 'eq@gmail.com', 'KC015', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07'),
(17, 'Roland', 'E', 're@gmail.com', 'KC016', '32250170a0dca92d53ec9624f336ca24', '4', '6', '2024-10-07');

-- --------------------------------------------------------

--
-- Table structure for table `tblterm`
--

CREATE TABLE `tblterm` (
  `Id` int(10) NOT NULL,
  `termName` varchar(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblterm`
--

INSERT INTO `tblterm` (`Id`, `termName`) VALUES
(1, 'First'),
(2, 'Second'),
(3, 'Third');

--
-- Indexes for dumped tables
--
--
-- Indexes for table `tblactivity`
--
ALTER TABLE `tblactivity`
  ADD PRIMARY KEY (`Id`);
--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tblattendance`
--
ALTER TABLE `tblattendance`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tblclass`
--
ALTER TABLE `tblclass`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tblclassarms`
--
ALTER TABLE `tblclassarms`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tblclassteacher`
--
ALTER TABLE `tblclassteacher`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tblsessionterm`
--
ALTER TABLE `tblsessionterm`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tblstudents`
--
ALTER TABLE `tblstudents`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `tblterm`
--
ALTER TABLE `tblterm`
  ADD PRIMARY KEY (`Id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tblactivity`
--
ALTER TABLE `tblactivity`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `tblattendance`
--
ALTER TABLE `tblattendance`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=196;
--
-- AUTO_INCREMENT for table `tblclass`
--
ALTER TABLE `tblclass`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `tblclassarms`
--
ALTER TABLE `tblclassarms`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT for table `tblclassteacher`
--
ALTER TABLE `tblclassteacher`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT for table `tblsessionterm`
--
ALTER TABLE `tblsessionterm`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT for table `tblstudents`
--
ALTER TABLE `tblstudents`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
--
-- AUTO_INCREMENT for table `tblterm`
--
ALTER TABLE `tblterm`
  MODIFY `Id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
