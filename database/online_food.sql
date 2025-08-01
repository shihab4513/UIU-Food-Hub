-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 09, 2025 at 05:30 AM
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
-- Database: `online_food`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `username`, `password`, `email`) VALUES
(1, 'Admin', 'admin', 'admin', 'admin@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `banner`
--

CREATE TABLE `banner` (
  `id` int(11) NOT NULL,
  `image` varchar(100) NOT NULL,
  `heading` varchar(500) NOT NULL,
  `sub_heading` varchar(500) NOT NULL,
  `link` varchar(100) NOT NULL,
  `link_txt` varchar(100) NOT NULL,
  `order_number` int(11) NOT NULL,
  `added_on` datetime NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `banner`
--

INSERT INTO `banner` (`id`, `image`, `heading`, `sub_heading`, `link`, `link_txt`, `order_number`, `added_on`, `status`) VALUES
(4, '810861834_canteen1.jpg', 'Khans Kitchen', 'Delicious Fast Food and Traditional Favorites  Fast food items Khichuri, Paratha, Rice Tea and Coffee Occasional delights: Singara', 'shop', 'Order Now', 2, '2025-01-04 07:02:59', 1),
(5, '779997096_canteen2.jpg', 'Olympic Cafe', 'Fast Food and Sweet Temptations  Fast food items Traditional meals: Khichuri, Paratha, Rice Tea and Coffee Desserts: Chocolate Cake and more', 'shop', 'Order Now', 3, '2025-01-04 07:10:39', 1),
(6, '331327407_canteen3.jpg', 'Neptune', 'Affordable and Tasty Delights for Everyone  Traditional meals: Paratha, Khichuri, Rice Singara, Biscuits, Cold Drinks Fast food at budget-friendly prices', 'shop', 'Order Now', 4, '2025-01-04 07:28:03', 1),
(7, '166234385_canteen4.jpg', 'Campus Brew Cafe', 'Premium Coffee and Indulgent Treats  Cappuccino, Latte, and Specialty Coffees Brownies and high-quality desserts Exclusive and premium dining experience', 'shop', 'Order Now', 5, '2025-01-04 07:28:23', 1),
(8, '631627783_canteen5.jpg', 'CP Five Star', 'The Ultimate Destination for Chicken Lovers  Chicken nuggets and fries Special chicken-based snacks', 'shop', 'Order Now', 6, '2025-01-04 07:29:04', 1);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `category` varchar(50) NOT NULL,
  `order_number` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `category`, `order_number`, `status`, `added_on`) VALUES
(6, 'Breakfast ', 1, 1, '2025-01-05 10:03:25'),
(7, 'Launch', 2, 1, '2025-01-05 10:03:43'),
(8, 'Drinks', 3, 1, '2025-01-05 10:03:58'),
(9, 'Snacks', 4, 1, '2025-01-05 10:04:08'),
(10, 'Fast-food ', 5, 1, '2025-01-05 10:04:29'),
(11, 'Desi local food', 6, 1, '2025-01-05 10:05:31'),
(12, 'Desserts ', 7, 1, '2025-01-05 11:11:48');

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

CREATE TABLE `contact_us` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_code`
--

CREATE TABLE `coupon_code` (
  `id` int(11) NOT NULL,
  `coupon_code` varchar(20) NOT NULL,
  `coupon_type` enum('P','F') NOT NULL,
  `coupon_value` int(11) NOT NULL,
  `cart_min_value` int(11) NOT NULL,
  `expired_on` date NOT NULL,
  `status` int(11) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `coupon_code`
--

INSERT INTO `coupon_code` (`id`, `coupon_code`, `coupon_type`, `coupon_value`, `cart_min_value`, `expired_on`, `status`, `added_on`) VALUES
(1, 'FIRST50', 'P', 10, 50, '2020-08-20', 1, '2020-06-20 05:31:03'),
(2, 'FRIDAY', 'F', 200, 200, '2020-07-15', 1, '2020-07-10 10:38:43');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_boy`
--

CREATE TABLE `delivery_boy` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `mobile` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `status` int(11) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `delivery_boy`
--

INSERT INTO `delivery_boy` (`id`, `name`, `mobile`, `password`, `status`, `added_on`) VALUES
(3, 'Shihab Uddin', '01632600330', 'amit', 1, '2025-01-02 05:27:25');

-- --------------------------------------------------------

--
-- Table structure for table `dish`
--

CREATE TABLE `dish` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `dish` varchar(100) NOT NULL,
  `dish_detail` text NOT NULL,
  `image` varchar(100) NOT NULL,
  `type` enum('Khans-Kitchen','Cafe-e-Neptune','CP-Five-Star','Brew-Cafe') NOT NULL,
  `status` int(11) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `dish`
--

INSERT INTO `dish` (`id`, `category_id`, `dish`, `dish_detail`, `image`, `type`, `status`, `added_on`) VALUES
(5, 4, 'Ice cream', 'testing', '187398823_gettyimages-157472912-612x612.jpg', '', 1, '2020-07-06 12:00:24'),
(6, 11, 'Singara', 'Singara is a crispy, deep-fried pastry filled with spiced potatoes, peas, and vegetables, offering a perfect balance of savory and spicy flavors. It\'s a popular South Asian snack, best enjoyed hot with chutney or tea.', '325019798_singara.jpg', 'Cafe-e-Neptune', 1, '2025-01-05 10:34:15'),
(7, 12, 'Cup Cake', 'fhaksfhakl', '209900648_472177684_614408588212723_4674352490833742612_n.jpg', 'Cafe-e-Neptune', 1, '2025-01-05 11:12:48'),
(8, 8, 'Mojo', '', '511112766_mojo.jpg', 'Cafe-e-Neptune', 1, '2025-01-05 02:01:09'),
(9, 7, 'Khichori with chicken', '', '967385169_khichori.jpg', 'Cafe-e-Neptune', 1, '2025-01-05 02:02:53'),
(10, 7, 'Chicken Biriyani ', '', '860326674_chicken_biriyani.jpg', 'Khans-Kitchen', 1, '2025-01-05 02:14:08'),
(11, 7, 'Mutton Biriyani ', '', '668579738_Mutton biriyani.jpg', 'Khans-Kitchen', 1, '2025-01-05 02:15:37'),
(12, 10, 'Swarma', '', '942128008_swarma.jpg', 'Khans-Kitchen', 1, '2025-01-05 02:17:22'),
(13, 9, 'Mr twist Chips', '', '421166937_mr_twist.jpg', 'Cafe-e-Neptune', 1, '2025-01-05 02:18:38'),
(14, 8, 'Ice cream chocolate coffee', '', '747919765_Ice_cream_c_coffee.jpg', 'Brew-Cafe', 1, '2025-01-05 02:21:40'),
(15, 9, 'Energy Biscuits ', '', '646569257_energy_bis.jpg', 'Cafe-e-Neptune', 1, '2025-01-05 02:22:48'),
(16, 10, 'Chicken Nugget', '', '652294159_Chicken_nugget.jpg', 'CP-Five-Star', 1, '2025-01-05 02:24:22');

-- --------------------------------------------------------

--
-- Table structure for table `dish_cart`
--

CREATE TABLE `dish_cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `dish_detail_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `dish_cart`
--

INSERT INTO `dish_cart` (`id`, `user_id`, `dish_detail_id`, `qty`, `added_on`) VALUES
(3, 2, 6, 2, '2020-07-21 09:18:31'),
(5, 6, 6, 3, '2025-01-02 04:41:56'),
(6, 6, 2, 17, '2025-01-02 04:41:56');

-- --------------------------------------------------------

--
-- Table structure for table `dish_details`
--

CREATE TABLE `dish_details` (
  `id` int(11) NOT NULL,
  `dish_id` int(11) NOT NULL,
  `attribute` varchar(100) NOT NULL,
  `price` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `dish_details`
--

INSERT INTO `dish_details` (`id`, `dish_id`, `attribute`, `price`, `status`, `added_on`) VALUES
(1, 3, 'Full', 300, 1, '2020-06-19 10:25:47'),
(2, 3, 'Half', 170, 1, '2020-06-19 10:49:45'),
(6, 1, 'Per Piece', 40, 1, '2020-06-20 00:00:00'),
(8, 4, 'Half', 250, 0, '2020-06-27 12:50:50'),
(9, 4, 'Full', 410, 1, '2020-06-27 12:50:50'),
(11, 5, 'Test1', 100, 1, '2020-07-06 12:00:24'),
(12, 5, 'Test2', 200, 0, '2020-07-06 12:00:24'),
(13, 6, 'One Piece', 10, 1, '2025-01-05 10:34:15'),
(14, 7, 'One Piece', 60, 1, '2025-01-05 11:12:48'),
(15, 8, '1 liter', 100, 1, '2025-01-05 02:01:09'),
(16, 10, 'Half', 120, 1, '2025-01-05 02:14:08'),
(17, 10, 'Full', 200, 1, '2025-01-05 02:14:08'),
(18, 11, 'half', 150, 1, '2025-01-05 02:15:37'),
(19, 11, 'full', 300, 1, '2025-01-05 02:15:37'),
(20, 12, '1 pcs', 50, 1, '2025-01-05 02:17:22'),
(21, 13, '1pcs', 15, 1, '2025-01-05 02:18:38'),
(22, 14, '1 cup', 150, 1, '2025-01-05 02:21:40'),
(23, 15, '1 pkt', 25, 1, '2025-01-05 02:22:48'),
(24, 16, '1 pcs', 100, 1, '2025-01-05 02:24:22');

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `dish_details_id` int(11) NOT NULL,
  `price` float NOT NULL,
  `qty` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`id`, `order_id`, `dish_details_id`, `price`, `qty`) VALUES
(1, 1, 6, 40, 6),
(2, 2, 6, 40, 4),
(3, 3, 6, 40, 3),
(4, 4, 9, 410, 18),
(5, 5, 6, 40, 16),
(6, 6, 6, 40, 15),
(7, 7, 6, 40, 16),
(8, 8, 11, 100, 17),
(9, 9, 1, 300, 19),
(10, 10, 6, 40, 3),
(11, 11, 13, 10, 5),
(12, 12, 11, 100, 5),
(13, 13, 11, 100, 8);

-- --------------------------------------------------------

--
-- Table structure for table `order_master`
--

CREATE TABLE `order_master` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile` varchar(50) NOT NULL,
  `address` text NOT NULL,
  `total_price` float NOT NULL,
  `coupon_code` varchar(20) NOT NULL,
  `final_price` float NOT NULL,
  `zipcode` varchar(10) NOT NULL,
  `delivery_boy_id` int(11) NOT NULL,
  `payment_status` varchar(20) NOT NULL,
  `payment_type` varchar(10) NOT NULL,
  `payment_id` varchar(100) NOT NULL,
  `order_status` int(11) NOT NULL,
  `cancel_by` enum('user','admin') NOT NULL,
  `cancel_at` datetime NOT NULL,
  `added_on` datetime NOT NULL,
  `delivered_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_master`
--

INSERT INTO `order_master` (`id`, `user_id`, `name`, `email`, `mobile`, `address`, `total_price`, `coupon_code`, `final_price`, `zipcode`, `delivery_boy_id`, `payment_status`, `payment_type`, `payment_id`, `order_status`, `cancel_by`, `cancel_at`, `added_on`, `delivered_on`) VALUES
(11, 7, 'Shihab Uddin', 'r@g.com', '123', 'yuiuiou', 50, '', 50, '8689', 3, 'success', 'wallet', '', 4, 'user', '0000-00-00 00:00:00', '2025-01-05 10:51:03', '0000-00-00 00:00:00'),
(12, 7, 'Shihab Uddin', 'r@g.com', '123', 'tsdfsdfs', 500, '', 500, '534534', 3, 'pending', 'cod', '', 4, 'user', '0000-00-00 00:00:00', '2025-01-05 11:01:22', '2025-01-05 11:32:59'),
(13, 7, 'Shihab Uddin', 'r@g.com', '123', 'asgfasdf', 800, '', 800, '4234', 3, 'success', 'wallet', '', 4, 'user', '0000-00-00 00:00:00', '2025-01-05 11:56:36', '2025-01-05 11:59:00');

-- --------------------------------------------------------

--
-- Table structure for table `order_status`
--

CREATE TABLE `order_status` (
  `id` int(11) NOT NULL,
  `order_status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `order_status`
--

INSERT INTO `order_status` (`id`, `order_status`) VALUES
(1, 'Pending'),
(2, 'Cooking '),
(3, 'On the Way'),
(4, 'Delivered'),
(5, 'Cancel');

-- --------------------------------------------------------

--
-- Table structure for table `rating`
--

CREATE TABLE `rating` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `dish_detail_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `rating`
--

INSERT INTO `rating` (`id`, `user_id`, `order_id`, `dish_detail_id`, `rating`) VALUES
(1, 1, 6, 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `setting`
--

CREATE TABLE `setting` (
  `id` int(11) NOT NULL,
  `cart_min_price` int(11) NOT NULL,
  `cart_min_price_msg` varchar(250) NOT NULL,
  `website_close` int(11) NOT NULL,
  `wallet_amt` int(11) NOT NULL,
  `website_close_msg` varchar(250) NOT NULL,
  `referral_amt` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `setting`
--

INSERT INTO `setting` (`id`, `cart_min_price`, `cart_min_price_msg`, `website_close`, `wallet_amt`, `website_close_msg`, `referral_amt`) VALUES
(1, 40, 'Cart min price will be 50 Tk', 0, 0, 'Website Closed for today', 50);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `password` varchar(100) NOT NULL,
  `status` int(11) NOT NULL,
  `email_verify` int(11) NOT NULL,
  `rand_str` varchar(20) NOT NULL,
  `referral_code` varchar(20) NOT NULL,
  `from_referral_code` varchar(20) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `email`, `mobile`, `password`, `status`, `email_verify`, `rand_str`, `referral_code`, `from_referral_code`, `added_on`) VALUES
(6, 'Shihab Uddin', 's@g.com', '123', '$2y$10$ubcmQFOw3mYmaHbNmkFew.2boEJHZjjlaybzzZLtIV3ZSKvhBSAae', 1, 0, 'qroanhkmuopuhvf', 'npgeforcvpshhka', '', '2025-01-02 02:50:15'),
(7, 'Shihab Uddin', 'r@g.com', '123', '$2y$10$rssp2hWFsOBBeuiS6MgwdOjSg3dvRWz3nD2TNQ9Ji9G7yeBPsNuDm', 1, 0, 'loyzahguewiqmoj', 'jkdrvjmfoneuhut', '', '2025-01-02 02:50:27'),
(8, 'Shihab Uddin', 'shihab4513.uiu@gmail.com', '123', '$2y$10$dCmpemc96pma6X/.DWNg9OaY/C.A2JAOztPsav4yBqyW9GytFMTwa', 1, 0, 'wqjhoflkvqzdjpi', 'fwucgomkrdoqxin', '', '2025-01-02 02:51:14'),
(9, 'Shihab Uddin', 'sk@k.com', '01632600330', '$2y$10$WgjTgNkcbiMSUbsGB332ReOztytmQbpi0wwfJOZ8D96t1TAUSt5nG', 1, 0, 'uozcrkgvhejpqcb', 'vgoxchrnqrhvubo', '', '2025-01-02 02:55:38'),
(10, 'Shihab Uddin', 'shihab4513@gmail.com', '222222222222222', '$2y$10$I4FItCWWBeGdDcV.ARmU3udVrQRsMZhY6gBRMiXQopZTrydFUPBzW', 1, 0, 'tkzzenyhxclnfgp', 'bugnyqiqpixyftm', '', '2025-01-02 04:35:47');

-- --------------------------------------------------------

--
-- Table structure for table `wallet`
--

CREATE TABLE `wallet` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amt` int(11) NOT NULL,
  `msg` varchar(500) NOT NULL,
  `type` enum('in','out') NOT NULL,
  `payment_id` varchar(50) NOT NULL,
  `added_on` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `wallet`
--

INSERT INTO `wallet` (`id`, `user_id`, `amt`, `msg`, `type`, `payment_id`, `added_on`) VALUES
(2, 2, 50, 'Registration', 'in', '', '2020-07-18 05:11:38'),
(4, 2, 50, 'Shoping', 'out', '', '0000-00-00 00:00:00'),
(5, 2, 100, 'Added', 'in', '', '0000-00-00 00:00:00'),
(7, 2, 100, 'Added', 'in', '', '2020-07-18 05:58:29'),
(8, 2, 20, 'Added', 'in', '', '2020-07-18 05:59:02'),
(9, 2, 15, 'Added', 'in', '', '2020-07-18 06:00:35'),
(10, 2, 30, 'Added', 'in', '', '2020-07-18 06:01:17'),
(11, 2, 10, 'Added', 'in', '20200718111212800110168602301710786', '2020-07-18 06:04:04'),
(13, 2, 160, 'Order Id-2', 'out', '', '2020-07-18 06:09:59'),
(14, 2, 800, 'Added', 'in', '20200718111212800110168644701732407', '2020-07-18 06:17:19'),
(15, 3, 0, 'Register', 'in', '', '2020-07-18 08:00:53'),
(16, 2, 200, 'Order Id-3', 'out', '', '2020-07-19 04:29:04'),
(17, 2, 200, 'Order Id-4', 'out', '', '2020-07-19 04:30:51'),
(18, 3, 100, 'Test msg', 'in', '', '2020-07-21 08:22:33'),
(19, 2, 200, 'Test Msg', 'in', '', '2020-07-21 08:22:46'),
(22, 2, 50, 'Referral Amt from phpvishal@gmail.com', 'in', '', '2020-07-23 09:12:28'),
(23, 9, 2147483647, 'good luch', 'in', '', '2025-01-02 04:47:56'),
(24, 9, 600, 'Order Id-6', 'out', '', '2025-01-02 04:54:01'),
(25, 9, 640, 'Order Id-7', 'out', '', '2025-01-02 04:55:37'),
(26, 0, 50, 'Referral Amt from sk@k.com', 'in', '', '2025-01-02 05:29:57'),
(27, 0, 50, 'Referral Amt from sk@k.com', 'in', '', '2025-01-02 05:30:09'),
(28, 0, 50, 'Referral Amt from sk@k.com', 'in', '', '2025-01-02 05:30:13'),
(29, 0, 50, 'Referral Amt from r@g.com', 'in', '', '2025-01-02 05:35:05'),
(30, 6, 2147483647, '\'k\'k', 'in', '', '2025-01-02 06:17:32'),
(31, 7, 1000000000, 'lorem', 'in', '', '2025-01-04 09:32:59'),
(32, 7, 120, 'Order Id-10', 'out', '', '2025-01-04 10:05:58'),
(33, 7, 50, 'Order Id-11', 'out', '', '2025-01-05 10:51:03'),
(34, 0, 50, 'Referral Amt from r@g.com', 'in', '', '2025-01-05 11:04:15'),
(35, 7, 800, 'Order Id-13', 'out', '', '2025-01-05 11:56:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banner`
--
ALTER TABLE `banner`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_us`
--
ALTER TABLE `contact_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupon_code`
--
ALTER TABLE `coupon_code`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `delivery_boy`
--
ALTER TABLE `delivery_boy`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dish`
--
ALTER TABLE `dish`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dish_cart`
--
ALTER TABLE `dish_cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dish_details`
--
ALTER TABLE `dish_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_master`
--
ALTER TABLE `order_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_status`
--
ALTER TABLE `order_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `setting`
--
ALTER TABLE `setting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wallet`
--
ALTER TABLE `wallet`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `banner`
--
ALTER TABLE `banner`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `contact_us`
--
ALTER TABLE `contact_us`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `coupon_code`
--
ALTER TABLE `coupon_code`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `delivery_boy`
--
ALTER TABLE `delivery_boy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `dish`
--
ALTER TABLE `dish`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `dish_cart`
--
ALTER TABLE `dish_cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `dish_details`
--
ALTER TABLE `dish_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `order_detail`
--
ALTER TABLE `order_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `order_master`
--
ALTER TABLE `order_master`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `order_status`
--
ALTER TABLE `order_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `rating`
--
ALTER TABLE `rating`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `setting`
--
ALTER TABLE `setting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `wallet`
--
ALTER TABLE `wallet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
