-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Feb 25, 2026 at 09:32 AM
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
-- Database: `farasisokogarden`
--

-- --------------------------------------------------------

--
-- Table structure for table `product_details`
--

CREATE TABLE `product_details` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_description` text NOT NULL,
  `product_cost` int(11) NOT NULL,
  `product_photo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `product_details`
--

INSERT INTO `product_details` (`product_id`, `product_name`, `product_description`, `product_cost`, `product_photo`) VALUES
(9, 'Mountain Bike', 'built for off-road riding.', 35000, 'mountain.jpeg'),
(10, 'Road Bike', 'designed for performance on paved roads.', 45000, 'roadbikes.jpeg'),
(11, 'Hybrid Bike', 'combines features of road and mountain bikes. ', 40000, 'hybridbike.jpeg'),
(12, 'Gravel Bike', 'designed for mixed-terrain ', 75000, 'gravelbike.jpeg'),
(13, 'Touring Bike', 'Built for long-distance and multi-day rides. ', 40000, 'tourbikes.jpeg'),
(14, 'Fold Bike', 'engineered for portability and storage. ', 45000, 'foldbike.jpeg'),
(15, 'BMX Bike', 'designed for tricks, jumps, and street riding. ', 20000, 'bmx.jpeg'),
(16, 'Cargo Bike', 'designed with extended frames to haul heavy loads.', 50000, 'cargobikes.jpeg'),
(17, 'Fixed-gear Bike', 'pedals are directly connected to the rear wheel.', 45000, 'fixedgear.jpeg'),
(18, 'Electric Bike', 'designed with a motor.', 60000, 'elecbikes.jpeg'),
(19, 'Recumbent Bike', 'provides excellent back support and reduces strain.', 55000, 'recumbent.jpeg'),
(20, 'Honda Motorcycle', 'fuel-saving and budget-friendly 110cc', 150000, 'honda.jpeg'),
(21, 'TVS Motorcycle', 'designed for best mileage and affordable', 155000, 'tvs.jpeg'),
(22, 'Boxer Motorcycle', 'designed for rugged daily commuting', 150000, 'boxer.jpeg'),
(23, 'Skygo Motorcycle', 'features a 12-liter fuel tank', 154000, 'skygo.jpeg'),
(24, 'Yamaha Street Bike', 'YZF-R15, with 155cc water-cooled single-cylinder engine', 280000, 'yamaha.jpeg'),
(25, 'Suzuki Street Bike', '12-liter fuel tank with a reserve of approximately 2.4 liters.', 320000, 'suzuki.jpeg'),
(26, 'KTM Duke Street Bike', 'High-performance 399cc engine pumping out 46 PS with a power-to-weight ratio that dominates its class.', 360000, 'ktmbike.jpeg'),
(27, 'Taro sports bike', 'is a 250cc entry-level sportbike', 385000, 'taro.jpeg'),
(28, 'Kawasaki sports bike', 'comfortable riding position suitable for both daily commutes and spirited weekend rides.', 580000, 'kawasaki.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `email`, `phone`) VALUES
(32, 'Peter', '67890', 'petergmail.com', '254735877963'),
(33, 'Mary', '89012', 'marygmail.com', '254791045681');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `product_details`
--
ALTER TABLE `product_details`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `product_details`
--
ALTER TABLE `product_details`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;