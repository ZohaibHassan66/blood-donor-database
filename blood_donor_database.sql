-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 06, 2026 at 02:56 PM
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
-- Database: `blood donor database`
--

-- --------------------------------------------------------

--
-- Table structure for table `blood`
--

CREATE TABLE `blood` (
  `Blood_ID_Number` int(11) NOT NULL,
  `Blood_Group` varchar(120) NOT NULL,
  `Cost` int(11) NOT NULL,
  `Donor_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blood`
--

INSERT INTO `blood` (`Blood_ID_Number`, `Blood_Group`, `Cost`, `Donor_ID`) VALUES
(1, 'O-', 33000, 1),
(2, 'A+', 20000, 2),
(3, 'AB', 25000, 3),
(4, 'A+,O-', 35000, 4),
(5, 'O-', 33000, 5);

-- --------------------------------------------------------

--
-- Table structure for table `blood_bank`
--

CREATE TABLE `blood_bank` (
  `Blood_Bank_ID` int(11) NOT NULL,
  `Branch_Name` varchar(100) NOT NULL,
  `Orders` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blood_bank`
--

INSERT INTO `blood_bank` (`Blood_Bank_ID`, `Branch_Name`, `Orders`) VALUES
(1, 'Victoria', 10),
(2, 'Chughtai', 20),
(3, 'Civil', 22),
(4, 'Sheikh Zayd', 29),
(5, 'Agha Khan', 10);

-- --------------------------------------------------------

--
-- Table structure for table `blood_bank_blood_types`
--

CREATE TABLE `blood_bank_blood_types` (
  `id` int(11) NOT NULL,
  `Blood_Bank_ID` int(11) NOT NULL,
  `Blood_Type` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blood_bank_blood_types`
--

INSERT INTO `blood_bank_blood_types` (`id`, `Blood_Bank_ID`, `Blood_Type`) VALUES
(1, 1, 'A+'),
(2, 1, 'B+'),
(3, 2, 'AB'),
(4, 2, 'B+'),
(5, 3, 'O+'),
(6, 3, 'O-'),
(7, 4, 'O+'),
(8, 5, 'A+'),
(9, 5, 'O+');

-- --------------------------------------------------------

--
-- Table structure for table `blood_bank_manager`
--

CREATE TABLE `blood_bank_manager` (
  `Employee_ID` int(11) NOT NULL,
  `Name` varchar(150) NOT NULL,
  `Contact_Number` int(11) NOT NULL,
  `blood_bank_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blood_bank_manager`
--

INSERT INTO `blood_bank_manager` (`Employee_ID`, `Name`, `Contact_Number`, `blood_bank_id`) VALUES
(1, 'Zohaib Hassan', 222333111, 1),
(2, 'Ahmad Shehzad', 444111000, 2),
(3, 'Khurram Shehzad', 444777111, 3),
(4, 'Hammad', 444777000, 4),
(5, 'Haris', 444777999, 5);

-- --------------------------------------------------------

--
-- Table structure for table `blood_order`
--

CREATE TABLE `blood_order` (
  `Order_ID` int(11) NOT NULL,
  `Patient_ID` int(11) DEFAULT NULL,
  `Hospital_ID` int(11) DEFAULT NULL,
  `Blood_ID_Number` int(11) DEFAULT NULL,
  `Blood_Bank_ID` int(11) DEFAULT NULL,
  `Order_Date` date DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blood_order`
--

INSERT INTO `blood_order` (`Order_ID`, `Patient_ID`, `Hospital_ID`, `Blood_ID_Number`, `Blood_Bank_ID`, `Order_Date`, `Status`, `Quantity`) VALUES
(1, 1, 1, 1, 1, '2024-01-15', 'Delivered', 2),
(2, 2, 2, 2, 2, '2024-02-20', 'Pending', 1),
(3, 3, 3, 3, 3, '2024-03-10', 'Delivered', 3),
(4, 4, 1, 4, 4, '2024-04-05', 'Cancelled', 1),
(5, 5, 2, 5, 5, '2024-05-18', 'Pending', 2);

-- --------------------------------------------------------

--
-- Table structure for table `donor`
--

CREATE TABLE `donor` (
  `Donor_ID` int(11) NOT NULL,
  `Donor_Name` varchar(150) NOT NULL,
  `Cell_No` int(11) NOT NULL,
  `Age` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donor`
--

INSERT INTO `donor` (`Donor_ID`, `Donor_Name`, `Cell_No`, `Age`) VALUES
(1, 'Zohaib Hassan', 222333444, 18),
(2, 'Muhammad Arham', 333444888, 18),
(3, 'Mehtab Khan', 555888999, 21),
(4, 'Afyab Khan', 555888000, 29),
(5, 'Zubair', 555888111, 28);

-- --------------------------------------------------------

--
-- Table structure for table `hospital`
--

CREATE TABLE `hospital` (
  `Hospital_ID` int(11) NOT NULL,
  `Hospital_Name` varchar(150) NOT NULL,
  `Address` varchar(200) NOT NULL,
  `Contact_Number` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hospital`
--

INSERT INTO `hospital` (`Hospital_ID`, `Hospital_Name`, `Address`, `Contact_Number`) VALUES
(1, 'Victoria Hospital', 'Bahawalpur', 555333222),
(2, 'PIMS Hospital', 'Islamabad', 333222666),
(3, 'Services Hospital', 'Lahore', 666111000);

-- --------------------------------------------------------

--
-- Table structure for table `patient`
--

CREATE TABLE `patient` (
  `Patient_ID` int(11) NOT NULL,
  `Patient_Name` varchar(100) NOT NULL,
  `Contact_Number` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient`
--

INSERT INTO `patient` (`Patient_ID`, `Patient_Name`, `Contact_Number`) VALUES
(1, 'Adeel', 555333999),
(2, 'Areeb', 333111000),
(3, 'Daud', 555111000),
(4, 'Tuba', 555111333),
(5, 'Malaika', 555111222);

-- --------------------------------------------------------

--
-- Table structure for table `receptionist`
--

CREATE TABLE `receptionist` (
  `Employee_ID` int(11) NOT NULL,
  `Employee_Name` varchar(100) NOT NULL,
  `Contact_Number` int(11) NOT NULL,
  `Donor_ID` int(11) DEFAULT NULL,
  `Blood_Bank_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `receptionist`
--

INSERT INTO `receptionist` (`Employee_ID`, `Employee_Name`, `Contact_Number`, `Donor_ID`, `Blood_Bank_ID`) VALUES
(1, 'Sheraz Hussain', 777000111, 1, 1),
(2, 'Muhammad Nauman', 111666444, 2, 2),
(3, 'Farhan Bilal', 333000222, 3, 3),
(4, 'Tahir ', 333000444, 4, 4),
(5, 'Sabir', 333999444, 5, 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blood`
--
ALTER TABLE `blood`
  ADD PRIMARY KEY (`Blood_ID_Number`),
  ADD KEY `Donor_ID` (`Donor_ID`);

--
-- Indexes for table `blood_bank`
--
ALTER TABLE `blood_bank`
  ADD PRIMARY KEY (`Blood_Bank_ID`);

--
-- Indexes for table `blood_bank_blood_types`
--
ALTER TABLE `blood_bank_blood_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Blood_Bank_ID` (`Blood_Bank_ID`);

--
-- Indexes for table `blood_bank_manager`
--
ALTER TABLE `blood_bank_manager`
  ADD PRIMARY KEY (`Employee_ID`),
  ADD KEY `blood_bank_manager_ibfk_1` (`blood_bank_id`);

--
-- Indexes for table `blood_order`
--
ALTER TABLE `blood_order`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Hospital_ID` (`Hospital_ID`),
  ADD KEY `Blood_ID_Number` (`Blood_ID_Number`),
  ADD KEY `Blood_Bank_ID` (`Blood_Bank_ID`);

--
-- Indexes for table `donor`
--
ALTER TABLE `donor`
  ADD PRIMARY KEY (`Donor_ID`);

--
-- Indexes for table `hospital`
--
ALTER TABLE `hospital`
  ADD PRIMARY KEY (`Hospital_ID`);

--
-- Indexes for table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`Patient_ID`);

--
-- Indexes for table `receptionist`
--
ALTER TABLE `receptionist`
  ADD PRIMARY KEY (`Employee_ID`),
  ADD KEY `Donor_ID` (`Donor_ID`),
  ADD KEY `Blood_Bank_ID` (`Blood_Bank_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blood_bank_blood_types`
--
ALTER TABLE `blood_bank_blood_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blood`
--
ALTER TABLE `blood`
  ADD CONSTRAINT `blood_ibfk_1` FOREIGN KEY (`Donor_ID`) REFERENCES `donor` (`Donor_ID`);

--
-- Constraints for table `blood_bank_blood_types`
--
ALTER TABLE `blood_bank_blood_types`
  ADD CONSTRAINT `blood_bank_blood_types_ibfk_1` FOREIGN KEY (`Blood_Bank_ID`) REFERENCES `blood_bank` (`Blood_Bank_ID`);

--
-- Constraints for table `blood_bank_manager`
--
ALTER TABLE `blood_bank_manager`
  ADD CONSTRAINT `blood_bank_manager_ibfk_1` FOREIGN KEY (`blood_bank_id`) REFERENCES `blood_bank` (`Blood_Bank_ID`);

--
-- Constraints for table `blood_order`
--
ALTER TABLE `blood_order`
  ADD CONSTRAINT `blood_order_ibfk_1` FOREIGN KEY (`Patient_ID`) REFERENCES `patient` (`Patient_ID`),
  ADD CONSTRAINT `blood_order_ibfk_2` FOREIGN KEY (`Hospital_ID`) REFERENCES `hospital` (`Hospital_ID`),
  ADD CONSTRAINT `blood_order_ibfk_3` FOREIGN KEY (`Blood_ID_Number`) REFERENCES `blood` (`Blood_ID_Number`),
  ADD CONSTRAINT `blood_order_ibfk_4` FOREIGN KEY (`Blood_Bank_ID`) REFERENCES `blood_bank` (`Blood_Bank_ID`);

--
-- Constraints for table `receptionist`
--
ALTER TABLE `receptionist`
  ADD CONSTRAINT `receptionist_ibfk_1` FOREIGN KEY (`Donor_ID`) REFERENCES `donor` (`Donor_ID`),
  ADD CONSTRAINT `receptionist_ibfk_2` FOREIGN KEY (`Blood_Bank_ID`) REFERENCES `blood_bank` (`Blood_Bank_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
