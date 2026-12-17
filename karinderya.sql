-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2026 at 03:27 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `karinderya`
--

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` varchar(150) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `job_position` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`id`, `username`, `password`, `address`, `contact_number`, `job_position`) VALUES
(1, 'Admin', 'Admin12345_', 'PUP Sta. Mesa', '09940240746', 'Manager');

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(30) NOT NULL,
  `image` varchar(100) NOT NULL,
  `price` decimal(8,2) NOT NULL DEFAULT 0.00,
  `stock` int(11) NOT NULL DEFAULT 20,
  `ingredients` varchar(255) DEFAULT NULL,
  `allergens` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id`, `name`, `category`, `image`, `price`, `stock`, `ingredients`, `allergens`) VALUES
(1, 'GINILING', 'Meat', 'giniling.jpg', 60.00, 0, 'Ground pork, potato, carrot, green peas, tomato sauce, garlic, onion, raisins', 'Soy, raisin'),
(2, 'CHICKEN ADOBO', 'Meat', 'chicken adoboo.jpg', 60.00, 6, 'Chicken, soy sauce, vinegar, garlic, onioin, bay leaf, peppercorn, brown sugar', 'Soy'),
(3, 'MENUDO', 'Meat', 'menudoo.jpg', 60.00, 13, 'Pork, pork liver, potato, carrot, bell pepper, tomato sauce, soy sauce, bell pepper, peppercorn, sugar', 'Soy'),
(4, 'BOPIS', 'Meat', 'bopiss.jpg', 60.00, 17, 'Pork lungs and heart, bell pepper, chili, vinegar, onion, garlic, bay leaves, carrots', 'Soy'),
(5, 'SISIG', 'Meat', 'sisig.jpg', 60.00, 15, 'Pork liempo, onion, chili, calamansi, liver, egg, ground black pepper', 'Soy, Egg'),
(6, 'ADOBONG KANGKONG', 'Vegetables', 'kangkong na adobo.jpg', 30.00, 18, 'Water spinach, soy sauce, vinegar, garlic, pork, ground black pepper', 'Soy'),
(7, 'CHAPSUY', 'Vegetables', 'chapsuy.jpg', 30.00, 17, 'Cabbage, carrot, cauliflower, snow peas, pork, string beans, bell pepper, garlic, onion, oyster sauce, quail egg', 'Shellfish, Soy, egg'),
(8, 'GINISANG AMPLAYA', 'Vegetables', 'ginisang ampalaya.jpg', 30.00, 20, 'bitter melon, tomato, egg, pork, garlic, onion', 'egg'),
(9, 'GINISANG PETCHAY', 'Vegetables', 'ginisang petchay.jpg', 30.00, 19, 'Pechay, garlic, onion, tomato, fish sauce, pork', 'Soy, Fish'),
(10, 'LANGKA', 'Vegetables', 'langka.jpg', 30.00, 18, 'Young jackfruit, coconut milk, pork, chili, garlic, ginger, anchovies', 'Shellfish, coconut'),
(11, 'HOTDOG & EGG', 'Fried Dish', 'hotdog and egg.jpg', 30.00, 17, 'Hotdog, egg, cooking oil', 'Egg'),
(12, 'PRITONG TILAPIA', 'Fried Dish', 'tilapia.jpg', 40.00, 16, 'Tilapia, salt, cooking oil', 'Fish'),
(13, 'PRITONG GALUNGGONG', 'Fried Dish', 'pritong galunggong.jpg', 40.00, 18, 'Galunggong, salt, cooking oil', 'Fish'),
(14, 'LUMPIA', 'Fried Dish', 'lumpia.jpg', 25.00, 17, 'Ground pork, carrot, onion, garlic, spring roll wrapper', 'Wheat, Soy, Egg'),
(15, 'SINIGANG NA BABOY', 'Soup', 'sinigang na baboy.jpg', 60.00, 13, 'Pork, tamarind, tomato, radish, kangkong, fish sauce, onion', 'Fish, soy\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `order_date` timestamp NULL DEFAULT current_timestamp(),
  `total` decimal(10,2) DEFAULT NULL,
  `payment` decimal(10,2) DEFAULT NULL,
  `change_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `payment_method` varchar(20) DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL DEFAULT 'Walk-in'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `order_date`, `total`, `payment`, `change_amount`, `status`, `payment_method`, `customer_name`) VALUES
(1, '2026-12-17 09:42:02', 270.00, NULL, NULL, 'Pending', 'Cash', 'JJohnC'),
(2, '2026-12-17 09:42:48', 420.00, NULL, NULL, 'Pending', 'Online Payment', 'JJohnC');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `menu_id` int(11) DEFAULT NULL,
  `dish` varchar(100) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`item_id`, `order_id`, `menu_id`, `dish`, `qty`, `price`, `subtotal`) VALUES
(1, 1, 2, NULL, 1, 60.00, NULL),
(2, 1, 3, NULL, 3, 60.00, NULL),
(3, 1, 7, NULL, 1, 30.00, NULL),
(4, 2, 2, NULL, 3, 60.00, NULL),
(5, 2, 4, NULL, 2, 60.00, NULL),
(6, 2, 7, NULL, 2, 30.00, NULL),
(7, 2, 15, NULL, 1, 60.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` varchar(150) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `address`, `contact_number`) VALUES
(1, 'EunieceA', 'Yonzi_', 'Quezon City', '09479771609'),
(2, 'JewelF', 'Jewel_', 'Manila', '09460408141'),
(3, 'JasmineK', 'Jas_', 'Pasig', '09489910706'),
(4, 'JJohnC', 'Jjohn_', 'Taytay', '09953834028');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `username_2` (`username`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `username_2` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
