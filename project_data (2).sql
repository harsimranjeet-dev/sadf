-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 03, 2025 at 05:45 AM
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
-- Database: `project_data`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `productID` int(10) NOT NULL,
  `productName` varchar(100) NOT NULL,
  `color` varchar(30) NOT NULL,
  `size` int(10) NOT NULL,
  `price` int(10) NOT NULL,
  `pic_path` varchar(100) NOT NULL,
  `userID` varchar(25) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `Category` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`Category`) VALUES
('Men'),
('Women');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderID` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  `customerName` varchar(255) NOT NULL,
  `customerPhone` varchar(20) NOT NULL,
  `customerAddress` text NOT NULL,
  `productDetails` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`productDetails`)),
  `totalPrice` decimal(10,2) NOT NULL,
  `paymentMethod` varchar(50) NOT NULL,
  `cardLastFour` varchar(4) DEFAULT NULL,
  `orderStatus` varchar(50) DEFAULT 'Confirmed',
  `orderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orderID`, `userID`, `customerName`, `customerPhone`, `customerAddress`, `productDetails`, `totalPrice`, `paymentMethod`, `cardLastFour`, `orderStatus`, `orderDate`, `quantity`) VALUES
(3, 1, 'vishal yadav', '987654321', 'dugri phase-1', '[{\"id\":\"2\",\"name\":\"Fashion Feet Shoes\",\"price\":1824.27,\"image\":\"http://localhost/PROJECT/product/Fashion_Feet_Shoes_2.png\",\"color\":\"white\",\"size\":\"8\",\"quantity\":1,\"uniqueId\":\"2-white-8\"}]', 1824.27, 'COD', NULL, 'Confirmed', '2025-09-29 08:17:32', 1),
(4, 1, 'vishal yadav', '987654321', '#101 city enclave ', '[{\"id\":\"3\",\"name\":\"The Beau\",\"price\":3120,\"image\":\"http:\\/\\/localhost\\/PROJECT\\/product\\/The_Beau_3.png\",\"color\":\"white\",\"size\":\"8\",\"quantity\":1,\"uniqueId\":\"3-white-8\"}]', 3120.00, 'COD', NULL, 'out for delivery', '2025-09-30 03:12:01', 1),
(5, 1, 'vishal yadav', '987654321', 'DUGRI PHASE ONE', '[{\"id\":\"3\",\"name\":\"The Beau\",\"price\":3120,\"image\":\"http:\\/\\/localhost\\/PROJECT\\/product\\/The_Beau_3.png\",\"color\":\"white\",\"size\":\"8\",\"quantity\":4,\"uniqueId\":\"3-white-8\"}]', 12480.00, 'COD', NULL, 'shipped', '2025-09-30 03:42:58', 4),
(6, 1, 'vishal yadav', '12345678', 'HELLO', '[{\"id\":\"4\",\"name\":\"orion sneaker\",\"price\":3399.15,\"image\":\"http:\\/\\/localhost\\/PROJECT\\/product\\/orion_sneaker_4.png\",\"color\":\"white\",\"size\":\"8\",\"quantity\":1,\"uniqueId\":\"4-white-8\"}]', 3399.15, 'ONLINE', NULL, 'Confirmed', '2025-09-30 03:48:39', 1),
(7, 1, 'jhon doe', '1234567892', 'dugri phase one main market', '[{\"id\":\"3\",\"name\":\"The Beau\",\"price\":3120,\"image\":\"http:\\/\\/localhost\\/PROJECT\\/product\\/The_Beau_3.png\",\"color\":\"white\",\"size\":\"8\",\"quantity\":1,\"uniqueId\":\"3-white-8\"}]', 3120.00, 'COD', NULL, 'Confirmed', '2025-09-30 04:14:07', 1),
(8, 1, 'rahul', '12345', 'find address', '[{\"id\":\"1\",\"name\":\"Relive V2\",\"price\":1766.38,\"image\":\"http:\\/\\/localhost\\/PROJECT\\/product\\/Relive_V2_1.png\",\"color\":\"white\",\"size\":\"8\",\"quantity\":1,\"uniqueId\":\"1-white-8\"}]', 1766.38, 'COD', NULL, 'Confirmed', '2025-09-30 05:40:03', 1),
(9, 1, 'vishal yadav', '12345678', 'city enclave', '[{\"id\":\"7\",\"name\":\"female shoes\",\"price\":2850,\"image\":\"http:\\/\\/localhost\\/PROJECT\\/product\\/female_shoes_7.png\",\"color\":\"white\",\"size\":\"8\",\"quantity\":1,\"uniqueId\":\"7-white-8\"}]', 2850.00, 'ONLINE', NULL, 'Confirmed', '2025-09-30 05:58:18', 1);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `productID` int(10) NOT NULL,
  `productName` varchar(100) NOT NULL,
  `Discount` varchar(20) NOT NULL,
  `discount_amt` decimal(10,0) NOT NULL,
  `price` int(10) NOT NULL,
  `rating` decimal(10,0) NOT NULL,
  `category` varchar(100) NOT NULL,
  `pic_path` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`productID`, `productName`, `Discount`, `discount_amt`, `price`, `rating`, `category`, `pic_path`) VALUES
(1, 'Relive V2', '38', 0, 2849, 5, 'Men', 'product/Relive_V2_1.png'),
(2, 'Fashion Feet Shoes', '27', 0, 2499, 5, 'Men', 'product/Fashion_Feet_Shoes_2.png'),
(3, 'The Beau', '22', 0, 4000, 5, 'Men', 'product/The_Beau_3.png'),
(4, 'orion sneaker', '15', 0, 3999, 5, 'Men', 'product/orion_sneaker_4.png'),
(5, 'new shoe', '50', 0, 5000, 4, 'Men', 'product/new_shoe_5.png'),
(6, 'random shoe', '20', 0, 2500, 4, 'Men', 'product/random_shoe_6.png'),
(7, 'female shoes', '5', 0, 3000, 5, 'Women', 'product/female_shoes_7.png');

-- --------------------------------------------------------

--
-- Table structure for table `user_data`
--

CREATE TABLE `user_data` (
  `fname` varchar(20) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `dob` date NOT NULL,
  `tpassword` varchar(50) NOT NULL,
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_data`
--

INSERT INTO `user_data` (`fname`, `lname`, `email`, `dob`, `tpassword`, `id`) VALUES
('vishal', 'yadav', 'vishal123@gmail.com', '2025-09-22', 'vishal123', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderID`);

--
-- Indexes for table `user_data`
--
ALTER TABLE `user_data`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `user_data`
--
ALTER TABLE `user_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
