CREATE DATABASE  IF NOT EXISTS `ecommerce_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ecommerce_db`;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ecommerce_db
-- ------------------------------------------------------
-- Server version	8.0.36

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `address_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `address` text NOT NULL,
  `postcode` varchar(10) NOT NULL,
  `city` varchar(20) NOT NULL,
  `state` varchar(20) NOT NULL,
  `default_address` tinyint(1) DEFAULT '1',
  `trash` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`address_id`),
  KEY `FK_address_customer_id` (`customer_id`),
  CONSTRAINT `address_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `FK_address_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,1,'12, Jalan Ampang','50000','Kuala Lumpur','Perlis',0,1,'2025-04-30 02:31:17','2025-04-30 02:33:18'),(2,1,'25, Jalan SS15/4B','47500','Subang Jaya','Selangor',1,1,'2025-04-30 02:31:51','2025-04-30 02:33:34'),(3,1,'13, Jalan Ampang','50000','Kuala Lumpur','Perlis',0,0,'2025-04-30 02:33:29','2025-04-30 02:33:29'),(4,1,'25, Jalan SS15/4B','47500','Subang Jaya','Selangor',0,0,'2025-04-30 02:35:33','2025-04-30 02:35:51'),(5,1,'18, Jalan Bukit Bintang','55100','Kuala Lumpur','Kuala Lumpur',1,0,'2025-04-30 02:35:51','2025-04-30 02:35:51'),(6,3,'5, Jalan Tun Abdul Razak','80000','Johor Bahru','Johor',0,0,'2025-04-30 02:47:49','2025-04-30 02:47:49'),(7,3,'88, Jalan Gaya','88000','Kota Kinabalu,','Sarawak',0,1,'2025-04-30 02:49:22','2025-04-30 02:49:40'),(8,3,'88, Jalan Gaya','88000','Kota Kinabalu','Sarawak',0,0,'2025-04-30 02:49:52','2025-04-30 02:49:52'),(9,5,'No. 88, Jalan Wong Ah Fook','80000','Johor Bahru','Johor',0,0,'2025-04-30 11:49:13','2025-04-30 11:49:13'),(10,8,'No. 3, Jalan Song Ban Kheng','14000','Bukit Mertajam','Penang',0,0,'2025-04-30 11:49:59','2025-04-30 11:49:59'),(11,11,'123, Jalan Sultan Zainal Abidin','20000','Kuala Terengganu','Terengganu',0,0,'2025-04-30 11:50:27','2025-04-30 11:50:27'),(12,16,'Lot 22, Jalan Sultan Tengah','93050','Kuching','Sarawak',0,0,'2025-04-30 11:50:53','2025-04-30 11:50:53'),(13,6,'Tingkat 2, Bangunan MARA, Jalan DatoÃ¢ÂÂ Sheikh Ahmad','70000','Seremban','Negeri Sembilan',0,0,'2025-04-30 11:51:20','2025-04-30 11:51:20'),(14,19,'No. 29, Jalan Medan Ipoh 1','31400','Ipoh','Perak',0,0,'2025-04-30 11:52:03','2025-04-30 11:52:03'),(15,18,'No. 17, Lorong Delima 3','11600','Gelugor','Penang',0,0,'2025-04-30 11:52:35','2025-04-30 11:52:35'),(16,15,'Lot 13, Jalan Tun Razak','50400','Kuala Lumpur','Kuala Lumpur',0,0,'2025-04-30 11:54:50','2025-04-30 11:54:50'),(17,22,'23,Lorong Sekinchang','11111','Klang','Kuala Lumpur',0,0,'2025-04-30 13:27:06','2025-05-01 13:09:07'),(18,22,'42A Lorong Delima 4B ,Bandar Parkland','13333','KLANG','Selangor',0,0,'2025-04-30 13:27:17','2025-04-30 13:27:17'),(19,20,'42A Lorong Delima 4B ,Bandar Parkland','42940','KLANG','Selangor',0,0,'2025-04-30 14:32:50','2025-04-30 14:40:52'),(20,20,'123, Jalan 456','41200','KLANG','Selangor',1,0,'2025-04-30 14:35:13','2025-04-30 14:40:52'),(21,9,'123, Jalan batu nilam 22','41200','KLANG','Selangor',0,0,'2025-05-01 09:10:15','2025-05-01 09:10:15'),(22,10,'36,Jalan Batu Nilam','14326','BANDAR PENAWAR','Kedah',0,0,'2025-05-01 09:26:09','2025-05-01 09:26:09'),(23,12,'14,Jalan Subang 25','41390','Bandar Sunway','Selangor',0,0,'2025-05-01 09:40:18','2025-05-01 09:40:18');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `customer_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`,`product_id`),
  KEY `FK_CART_product_id` (`product_id`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `FK_CART_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `FK_CART_product_id` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (20,38,6,'2025-05-01 10:02:44','2025-05-01 10:06:42');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(30) NOT NULL,
  `category_description` varchar(2000) DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `trash` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`),
  KEY `fk_parent_category` (`parent_id`),
  CONSTRAINT `fk_parent_category` FOREIGN KEY (`parent_id`) REFERENCES `category` (`category_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (6,'Stationary','Pen,Color Pencil,Notebook,Eraser,Sharpener .....',NULL,0,'2025-04-14 10:17:10','2025-04-14 10:20:03'),(7,'Book','',NULL,0,'2025-04-14 13:32:47','2025-04-14 13:32:47'),(8,'Pen','Smooth and reliable writing tools available in various types including ballpoint, gel, and fountain pens.',6,0,'2025-04-14 13:40:56','2025-04-14 14:41:37'),(9,'Marker Pen','Fine and vivid colours,create art on a variety of surfaces',6,0,'2025-04-14 13:43:28','2025-04-15 15:38:37'),(11,'Colour Pencil','Rich and brilliant coloured pencils in hexagonal shape with good laydown on paper.',6,0,'2025-04-15 15:52:44','2025-04-15 15:52:44'),(12,'Notebook','Perfect for note-taking, journaling, or studying; available in different sizes and formats.',6,0,'2025-04-15 15:54:03','2025-04-15 15:54:03'),(13,'Correction Tape','A tape-based correction tool that provides instant, dry coverage for written errors.',6,1,'2025-04-15 15:56:45','2025-05-01 08:49:25'),(14,'Crime & Thriller','Heart-racing stories filled with suspense, mystery, and high-stakes investigations. Perfect for readers who love twists, tension, and unexpected endings.',7,0,'2025-04-15 16:00:07','2025-04-15 16:00:07'),(15,'Family & Friendship','Heartfelt stories that explore the deep bonds between loved onesâcelebrating connection, loyalty, and the moments that bring people closer.',7,0,'2025-04-15 16:00:29','2025-04-30 06:40:05'),(16,'General Fiction','A broad collection of everyday stories, emotions, and relationships. Great for readers who enjoy realistic storytelling and relatable characters.',7,0,'2025-04-15 16:01:07','2025-04-29 15:03:32'),(18,'Action & Adventure','Action & Adventure features thrilling stories full of excitement, intense challenges, daring heroes, and fast-paced action. Expect high-stakes missions, epic battles, and nonstop adventure that keeps you hooked from start to finish.',7,0,'2025-04-27 08:59:41','2025-04-27 08:59:41'),(19,'Fantasy','Imaginative worlds full of magic, mythical creatures, and epic adventures. Dive into stories where anything is possible and legends come to life.',7,0,'2025-04-27 10:33:28','2025-04-30 06:36:31'),(20,'ytry','ff',6,1,'2025-04-29 15:02:49','2025-04-30 15:34:30'),(21,'fdvdfvdf','vdvxcv',6,1,'2025-04-30 13:28:52','2025-04-30 13:28:58'),(22,'ytry','',7,1,'2025-05-01 07:59:23','2025-05-01 08:49:04');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `name` varchar(30) NOT NULL,
  `contact_number` varchar(15) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(30) NOT NULL,
  `trash` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `gender` varchar(1) DEFAULT NULL,
  `question_id` int NOT NULL,
  `security_answer` varchar(255) NOT NULL,
  `birthdate` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `username` (`username`),
  KEY `FK_CUSTOMER_question_id` (`question_id`),
  CONSTRAINT `FK_CUSTOMER_question_id` FOREIGN KEY (`question_id`) REFERENCES `securityquestion` (`question_id`),
  CONSTRAINT `FK_Customer_SecurityQuestion` FOREIGN KEY (`question_id`) REFERENCES `securityquestion` (`question_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'jeennie607','Lim Jeennie','01128908833','jeeenielim@gmail.com','20006070',0,'2025-04-30 02:29:15','2025-04-30 02:29:15','F',1,'Rose Tan','2000-07-06 00:00:00'),(2,'Ahmad#00002','Ahma','1111','faiz22al.ahmad@email.com','Ahmad00002',0,'2025-04-30 02:38:41','2025-04-30 14:24:16','F',4,'123','1995-12-21 00:00:00'),(3,'Lim#00003','Lim Siew Mei','0198765432','siewmeilim@email.com','Lim#00003',0,'2025-04-30 02:39:37','2025-04-30 02:40:02','F',1,'Lim#00003','1998-02-03 00:00:00'),(5,'daniel.wong','Daniel Wong','0187788991','daniel.wong@email.com','121212op',0,'2025-04-30 11:29:30','2025-04-30 11:29:30','M',1,'Rawang','2003-08-31 00:00:00'),(6,'noraini','Noraini Hassan','0142233445','noraini.h@email.com','12121212@',0,'2025-04-30 11:32:39','2025-04-30 11:32:39','F',1,'Norazlina','1992-06-05 00:00:00'),(7,'Tan#00007','Tan Wei Jie','0175566778','tan.weijie@email.com','Tan#00007',1,'2025-04-30 11:33:39','2025-04-30 11:53:55','M',1,'Tan#00007','2005-09-18 00:00:00'),(8,'Thivya#00008','Thivya Ramachandran','0147788442','thivya.rama@email.com','Thivya#00008',0,'2025-04-30 11:34:27','2025-04-30 11:55:22','M',1,'Thivya#00008','1998-10-11 00:00:00'),(9,'Aisyah#00009','Aisyah Zulkifli','0196655443','aisyah.z@email.com','Aisyah#00009',0,'2025-04-30 11:35:15','2025-04-30 11:35:15','F',1,'Aisyah#00009','2004-12-01 00:00:00'),(10,'Chong#00010','Chong Mei Ling','0123344556','meiling.chong@email.com','Chong#00010',0,'2025-04-30 11:36:16','2025-04-30 11:36:16','F',1,'Chong#00010','1978-01-11 00:00:00'),(11,'jiaen','Lee Jia En','0149233456','jia.en.lee95@gmail.com','014-2233456',0,'2025-04-30 11:39:18','2025-04-30 11:39:18','F',6,'Sushi','1995-09-21 00:00:00'),(12,'Ariff#00012','Ariff Hakimi','0123456711','ariff.hakimi88@gmail.com','Ariff#00012',0,'2025-04-30 11:39:58','2025-04-30 11:39:58','M',1,'Ariff#00012','1994-03-18 00:00:00'),(13,'noraina14','Nor Aina','0137789922','nor.aina14@gmail.com','013-7789922',0,'2025-04-30 11:41:01','2025-04-30 11:41:01','F',1,'Bella','1998-02-14 00:00:00'),(14,'Lim#00014','Lim Wei Jian','0189933210','wj.lim96@mail.com','Lim#00014',0,'2025-04-30 11:42:04','2025-04-30 11:42:04','M',1,'Lim#00014','1996-11-09 00:00:00'),(15,'hafizah_omar','Hafizah Binti Omar','0136677889','hafizah.omar93@gmail.com',': 013-6677889',1,'2025-04-30 11:44:50','2025-04-30 11:55:08','F',1,'San Yuk','1993-06-03 00:00:00'),(16,'tannyuheng','Tan Yu Heng','0123344551','tan.yh89@mail.com',' 012-3344556',0,'2025-04-30 11:46:11','2025-04-30 11:46:11','M',1,'Chen Mei Li','1989-01-15 00:00:00'),(17,'amani.zhr','Amani Zahra','01155443329','amani.zahra2000@hotmail.com','011-5544332',0,'2025-04-30 11:47:21','2025-04-30 11:47:21','F',5,'Kota Damansara','2000-04-30 00:00:00'),(18,'farid_m','Muhammad Farid','0178844112','farid.m92@gmail.com','017-8844112',1,'2025-04-30 11:48:03','2025-04-30 11:53:11','M',6,'Ramly Burger','1992-10-22 00:00:00'),(19,'Yap#00019','Yap Shi Wen','0192211009','yap.sw97@outlook.com','Yap#00019',1,'2025-04-30 11:48:30','2025-04-30 13:23:00','F',1,'Yap#00019','1997-08-08 00:00:00'),(20,'ethan','Ethan Tan Wai Lun','0104022045','wailun.wt@gmail.com','ethan123',0,'2025-04-30 12:50:21','2025-04-30 12:50:21','F',1,'bibi','2000-11-15 00:00:00'),(21,'Ethan#00021','Ethan Tan Wai Lun','0122222045','waileeeeun.wt@gmail.com','Ethan#00021',1,'2025-04-30 13:24:49','2025-04-30 13:24:56','F',1,'Ethan#00021','1950-01-01 00:00:00'),(22,'Ethan11#00021','Ethan','0101111145','wasdfsdn.wt@gmail.com','Ethan11#00021',1,'2025-04-30 13:25:47','2025-04-30 13:27:51','M',1,'Ethan11#00021','1950-01-01 00:00:00');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discounts`
--

DROP TABLE IF EXISTS `discounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discounts` (
  `discount_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(50) DEFAULT NULL,
  `description` text,
  `discount_type` varchar(20) NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `min_spend` decimal(10,2) DEFAULT '0.00',
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`discount_id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts`
--

LOCK TABLES `discounts` WRITE;
/*!40000 ALTER TABLE `discounts` DISABLE KEYS */;
INSERT INTO `discounts` VALUES (7,'NEWUSER10','RM10 off for new users. Min spend RM25. One-time use only.','fixed',10.00,25.00,'2025-04-29 00:00:00','2025-12-31 00:00:00',1,'2025-04-29 17:05:20','2025-04-29 17:05:20'),(8,'BIRTHDAY2025','RM10  birthday discount. Min spend RM50. Valid month of birthday.','birthday',10.00,50.00,'2025-01-01 00:00:00','2025-12-31 00:00:00',1,'2025-04-29 17:08:16','2025-04-30 06:34:38'),(9,'SPEND100','10 % discount, Min spend RM100.','percentage',10.00,100.00,'2025-04-30 00:00:00','2025-06-30 00:00:00',1,'2025-04-29 17:10:44','2025-04-29 17:10:44'),(10,'DISCOUNT20','Disocunt RM20 ,min spend 200','fixed',20.00,200.00,'2025-04-01 00:00:00','2025-05-30 00:00:00',1,'2025-04-29 17:16:36','2025-04-30 13:52:58'),(11,'MOTHER88','15% discount,min spend rm30','percentage',15.00,30.00,'2025-05-01 00:00:00','2025-05-31 00:00:00',1,'2025-04-30 06:31:11','2025-04-30 06:31:11'),(13,'FDGS','HF','percentage',1.00,1.00,'2025-04-02 00:00:00','2025-05-01 00:00:00',0,'2025-04-30 13:56:06','2025-05-01 08:53:47');
/*!40000 ALTER TABLE `discounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_details` (
  `order_details_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_rated` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`order_details_id`),
  KEY `FK_order_details_product_id` (`product_id`),
  KEY `FK_order_details_order_id` (`order_id`),
  CONSTRAINT `FK_order_details_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `FK_order_details_product_id` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=486 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details`
--

LOCK TABLES `order_details` WRITE;
/*!40000 ALTER TABLE `order_details` DISABLE KEYS */;
INSERT INTO `order_details` VALUES (447,169,62,1,39.90,'2025-04-30 13:43:29','2025-04-30 13:43:29',0),(448,170,24,1,4.90,'2025-04-30 13:45:31','2025-04-30 14:19:11',1),(449,170,57,1,59.90,'2025-04-30 13:45:31','2025-04-30 13:45:31',0),(450,172,35,1,145.00,'2025-04-30 13:57:41','2025-04-30 13:57:41',0),(451,173,38,5,282.50,'2025-04-30 14:36:49','2025-04-30 14:36:49',0),(452,173,39,4,215.60,'2025-04-30 14:36:49','2025-04-30 14:36:49',0),(453,173,41,4,239.60,'2025-04-30 14:36:49','2025-04-30 14:36:49',0),(454,174,40,1,65.90,'2025-04-30 14:41:22','2025-05-01 13:29:52',1),(455,174,43,1,44.90,'2025-04-30 14:41:22','2025-05-01 13:31:20',1),(456,174,47,1,84.95,'2025-04-30 14:41:22','2025-05-01 13:31:44',1),(457,175,38,6,339.00,'2025-04-30 14:43:44','2025-05-01 13:27:59',1),(458,176,66,2,111.80,'2025-04-30 15:15:22','2025-05-01 13:27:27',1),(459,177,48,7,419.65,'2025-04-30 15:33:01','2025-05-01 13:25:39',1),(460,178,50,4,235.60,'2025-04-30 15:35:42','2025-05-01 13:32:25',1),(461,178,53,3,197.70,'2025-04-30 15:35:42','2025-05-01 13:33:39',1),(462,179,44,1,63.95,'2025-04-30 15:37:41','2025-05-01 13:34:52',1),(463,180,42,1,56.50,'2025-04-30 15:40:24','2025-05-01 13:35:20',1),(464,181,43,1,44.90,'2025-05-01 04:41:47','2025-05-01 04:41:47',0),(465,182,42,1,56.50,'2025-05-01 04:51:20','2025-05-01 04:51:20',0),(466,182,49,1,59.95,'2025-05-01 04:51:20','2025-05-01 04:51:20',0),(467,183,43,3,134.70,'2025-05-01 08:41:16','2025-05-01 10:00:42',1),(468,184,38,1,56.50,'2025-05-01 08:50:44','2025-05-01 08:50:44',0),(469,184,39,1,53.90,'2025-05-01 08:50:44','2025-05-01 08:50:44',0),(470,184,40,1,65.90,'2025-05-01 08:50:44','2025-05-01 08:50:44',0),(471,184,41,1,59.90,'2025-05-01 08:50:44','2025-05-01 08:50:44',0),(472,185,44,1,63.95,'2025-05-01 08:52:24','2025-05-01 08:52:24',0),(473,185,45,1,61.50,'2025-05-01 08:52:24','2025-05-01 08:52:24',0),(474,185,46,1,59.90,'2025-05-01 08:52:24','2025-05-01 08:52:24',0),(475,186,56,1,30.00,'2025-05-01 09:12:26','2025-05-01 09:12:26',0),(476,186,57,7,419.30,'2025-05-01 09:12:26','2025-05-01 09:12:26',0),(477,186,58,1,52.90,'2025-05-01 09:12:26','2025-05-01 09:12:26',0),(478,186,59,1,59.90,'2025-05-01 09:12:26','2025-05-01 09:12:26',0),(479,187,57,1,59.90,'2025-05-01 09:26:39','2025-05-01 09:26:39',0),(480,187,63,1,39.90,'2025-05-01 09:26:39','2025-05-01 09:26:39',0),(481,187,64,1,59.90,'2025-05-01 09:26:39','2025-05-01 09:26:39',0),(482,187,65,1,69.90,'2025-05-01 09:26:39','2025-05-01 09:26:39',0),(483,187,66,1,55.90,'2025-05-01 09:26:39','2025-05-01 09:26:39',0),(484,188,25,1,16.90,'2025-05-01 09:36:11','2025-05-01 09:38:02',1),(485,189,25,1,16.90,'2025-05-01 09:40:33','2025-05-01 09:41:41',1);
/*!40000 ALTER TABLE `order_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `payment_method` varchar(30) NOT NULL,
  `shipping_address` text NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `shipping_fee` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) NOT NULL,
  `discount_code` varchar(50) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `remark` varchar(45) NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `FK_orders_customer_id` (`customer_id`),
  KEY `shipping_address` (`shipping_address`(4)),
  CONSTRAINT `FK_orders_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=190 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (169,1,'Select Method','42A Lorong Delima 4B ,Bandar Parkland, 11111, KLANG, Selangor',39.90,25.00,39.90,NULL,'Cancelled','2025-04-30 13:43:29','2025-04-30 13:48:38',''),(170,2,'E-Wallets','42A Lorong Delima 4B ,Bandar Parkland, 11111, KLANG, Selangor',64.80,25.00,0.00,NULL,'Delivered','2025-04-29 13:45:31','2025-04-30 15:26:03',''),(172,1,'E-Wallets','42A Lorong Delima 4B ,Bandar Parkland, 11111, KLANG, Selangor',145.00,0.00,0.00,NULL,'Cancelled','2025-04-30 13:57:41','2025-04-30 13:57:48',''),(173,20,'Cash On Delivery','42A Lorong Delima 4B ,Bandar Parkland, 42940, KLANG, Selangor',762.70,0.00,0.00,NULL,'Cancelled','2025-04-30 14:36:49','2025-04-30 14:38:45',''),(174,20,'Cash On Delivery','42A Lorong Delima 4B ,Bandar Parkland, 42940, KLANG, Selangor',220.75,0.00,0.00,NULL,'Delivered','2025-04-29 14:41:22','2025-04-30 15:31:41','GDGDFG'),(175,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',364.00,0.00,0.00,NULL,'Delivered','2025-04-29 14:43:44','2025-04-30 15:31:41',''),(176,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',136.80,25.00,0.00,NULL,'Delivered','2025-04-29 15:15:22','2025-04-30 15:31:41',''),(177,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',444.65,25.00,0.00,NULL,'Delivered','2025-04-29 15:33:01','2025-04-30 15:38:25',''),(178,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',458.30,25.00,0.00,NULL,'Delivered','2025-04-28 15:35:42','2025-04-30 15:38:25',''),(179,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',88.95,25.00,0.00,NULL,'Delivered','2025-04-27 15:37:41','2025-04-30 15:38:25',''),(180,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',81.50,25.00,0.00,NULL,'Delivered','2025-04-26 15:40:24','2025-04-30 15:40:49',''),(181,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',69.90,25.00,0.00,NULL,'Delivered','2025-05-01 04:41:47','2025-05-01 09:58:00',''),(182,6,'Cash On Delivery','Tingkat 2, Bangunan MARA, Jalan DatoÃÂ¢ÃÂÃÂ Sheikh Ahmad, 70000, Seremban, Negeri Sembilan',141.45,25.00,0.00,NULL,'Delivered','2025-05-01 04:51:20','2025-05-01 09:57:55',''),(183,20,'Cash On Delivery','123, Jalan 456, 41200, KLANG, Selangor',149.70,25.00,10.00,'NEWUSER10','Delivered','2025-05-01 08:41:16','2025-05-01 09:57:49',''),(184,3,'E-Wallets','5, Jalan Tun Abdul Razak, 80000, Johor Bahru, Johor',261.20,25.00,0.00,NULL,'Delivered','2025-05-01 08:50:44','2025-05-01 09:57:37',''),(185,6,'E-Wallets','Tingkat 2, Bangunan MARA, Jalan DatoÃÂ¢ÃÂÃÂ Sheikh Ahmad, 70000, Seremban, Negeri Sembilan',210.35,25.00,0.00,NULL,'Delivered','2025-05-01 08:52:24','2025-05-01 09:57:28',''),(186,9,'E-Wallets','123, Jalan batu nilam 22, 41200, KLANG, Selangor',556.69,25.00,30.41,'MOTHER88','Delivered','2025-05-01 09:12:26','2025-05-01 09:57:20',''),(187,10,'Cash On Delivery','36,Jalan Batu Nilam, 14326, BANDAR PENAWAR, Kedah',310.50,25.00,0.00,NULL,'Delivered','2025-05-01 09:26:39','2025-05-01 09:57:14',''),(188,11,'Cash On Delivery','123, Jalan Sultan Zainal Abidin, 20000, Kuala Terengganu, Terengganu',41.90,25.00,0.00,NULL,'Delivered','2025-05-01 09:36:11','2025-05-01 09:36:46',''),(189,12,'Cash On Delivery','14,Jalan Subang 25, 41390, Bandar Sunway, Selangor',41.90,25.00,0.00,NULL,'Delivered','2025-05-01 09:40:33','2025-05-01 09:41:02','');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(60) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `product_description` varchar(2000) DEFAULT NULL,
  `product_image` varchar(100) DEFAULT NULL,
  `product_quantity` int NOT NULL DEFAULT '0',
  `product_author` varchar(45) DEFAULT NULL,
  `product_category_id` int NOT NULL,
  `trash` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `FK_product_product_category_id` (`product_category_id`),
  CONSTRAINT `FK_product_product_category_id` FOREIGN KEY (`product_category_id`) REFERENCES `category` (`category_id`),
  CONSTRAINT `product_ibfk_1` FOREIGN KEY (`product_category_id`) REFERENCES `category` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (22,'ZEBRA Sarasa Clip 1.0mm JJE15-RD',4.90,'Super smooth writing gel pen from Zebra Japan. Essential stationery for everyday use. The pen is equipped with waterproof and fadeproof ink, and a special designed binder clip to allow attachment to pocket and book cover. Comes in 0.5mm, 0.7mm and 1.0mm','/images/upload/zebra_sarasa_clip_10mm_jje15-rd_1744991301397.png',32,'Zebra',8,0,NULL,'2025-05-01 14:19:46'),(23,'ZEBRA Sarasa Clip 1.0mm JJE15-BL',4.90,'Super smooth writing gel pen from Zebra Japan. Essential stationery for everyday use. The pen is equipped with waterproof and fadeproof ink, and a special designed binder clip to allow attachment to pocket and book cover. Comes in 0.5mm, 0.7mm and 1.0mm','/images/upload/zebra_sarasa_clip_10mm_jje15-bl_1744908432194.png',98,'Zebra',8,0,NULL,'2025-05-01 08:34:12'),(24,'ZEBRA Sarasa Clip 1.0mm JJE15-BK',4.90,'Super smooth writing gel pen from Zebra Japan. Essential stationery for everyday use. The pen is equipped with waterproof and fadeproof ink, and a special designed binder clip to allow attachment to pocket and book cover. Comes in 0.5mm, 0.7mm and 1.0mm','/images/upload/zebra_sarasa_clip_10mm_jje15-bk_1744908489337.png',98,'Zebra',8,0,'2025-04-15 16:48:09','2025-04-30 13:45:31'),(25,'UNICORN UAM-6CC Arcylic Marker - 6 Pastel Colours',16.90,'Unicorn Stationery 6 Colours Acrylic Paint Marker Pen in Pastel Colour Set C. Fine and vivid colour, create art on a variety of, surfaces, non toxic, bright colours, quick dry, low-odor ink, waterproof, strong tip, water based','/images/upload/unicorn_uam-6cc_arcylic_marker_1744957995001.png',97,'Unicorn',9,0,'2025-04-17 16:47:12','2025-05-01 09:40:33'),(26,'UNICORN UAM-6CB Arcylic Marker - 6 Basic Colours',16.90,'Unicorn Stationery 6 Colours Acrylic Paint Marker Pen in Basic Colour Set B. Fine and vivid colour, create art on a variety of, surfaces, non toxic, bright colours, quick dry, low-odor ink, waterproof, strong tip, water based','/images/upload/unicorn_uam-6cb_arcylic_marker_-_6_basic_colours_1744958196448.png',95,'Unicorn',9,0,'2025-04-18 06:36:36','2025-04-27 08:09:46'),(27,'UNICORN UAM-6CA Arcylic Marker 6 Basic Colours',16.90,'Unicorn stationery 6 colours acrylic paint marker pen in basic colour set A. Fine and vivid colour, create art on a variety of, surfaces, non toxic, bright colours, quick dry,low-odor ink, waterproof, strong tip, water based','/images/upload/unicorn_uam-6ca_arcylic_marker_6_basic_colours_1745132957777.png',101,'Unicorn',9,0,NULL,'2025-04-23 06:59:32'),(28,'UNICORN UAM-24COB Dual Tip Art Marker (24 Colours)',69.90,'Unicorn stationery triangular grip 24 vibrant colour dual tip sketch art marker. vibrant & smooth. suitable for home, school, tuition, art class, college, university, workplace, office and etc.\r\n\r\nDual tip : \r\n\r\nFine ( 1mm )\r\nBroad ( 7mm )','/images/upload/unicorn_uam-24cob_dual_tip_art_marker_24_colours_1745134576524.png',100,'Unicorn',9,0,'2025-04-20 07:36:17','2025-04-20 07:36:17'),(29,'UNICORN UAM-12COB Dual Tip Art Marker (12 Colours)',36.90,'Unicorn stationery triangular grip 12 vibrant colour dual tip sketch art marker. vibrant & smooth. suitable for home, school, tuition, art class, college, university, workplace, office and etc. Dual tip :\r\n Fine ( 1mm )Broad ( 7mm )','/images/upload/unicorn_uam-12cob_dual_tip_art_marker_12_colours_1745134698639.png',0,'Unicorn',9,0,NULL,'2025-05-01 14:19:37'),(30,'STAEDTLER Luna Colour Pencil 48\'C (L) - 136C4810TH',29.90,'Rich and brilliant coloured pencils in hexagonal shape with good laydown on paper.\r\nFade resistant smooth soft leads.\r\nBreak resistant leads due to extra bonding.\r\nEasy to sharpen.\r\nComes with FREE plastic Sharpener.\r\nAvailable in 48 assorted colours.\r\nWood from FSC - certified, sustainably managed forests','/images/upload/staedtler_luna_colour_pencil_48c_l_-_136c4810th_1745134841609.png',101,' Staedtler',11,0,NULL,'2025-04-23 06:59:09'),(31,'STAEDTLER Luna Colour Pencil 36\'C (L) - 136C3610TH',23.80,'Rich and brilliant coloured pencils in hexagonal shape with good laydown on paper.\r\nFade resistant smooth soft leads.\r\nBreak resistant leads due to extra bonding.\r\nEasy to sharpen.\r\n Comes with FREE plastic Sharpener.\r\n Available in 36 assorted colours.\r\nWood from FSC - certified, sustainably managed forests','/images/upload/staedtler_luna_colour_pencil_36c_l_-_136c3610th_1745134915191.png',100,'Staedtler',11,0,NULL,'2025-05-01 14:14:45'),(32,'STAEDTLER Luna Colour Pencil 24\'C (L) - 136C2410TH',15.80,'Rich and brilliant coloured pencils in hexagonal shape with good laydown on paper.\r\nFade resistant smooth soft leads.\r\nBreak resistant leads due to extra bonding.\r\nEasy to sharpen.\r\nComes with FREE plastic Sharpener.\r\nAvailable in 24 assorted colours.\r\nWood from FSC - certified, sustainably managed forests','/images/upload/staedtler_luna_colour_pencil_24c_l_-_136c2410th_1745134972580.png',99,' Staedtler',11,0,NULL,'2025-04-27 08:09:46'),(33,'STAEDTLER Luna Colour Pencil 12\'C (S) - 13601C1210TH',4.80,'Rich and brilliant coloured pencils in hexagonal shape with good laydown on paper.\r\nFade resistant smooth soft leads.\r\nHalf size so ideal for small hands.\r\nBreak resistant leads due to extra bonding.\r\nEasy to sharpen.\r\nAvailable in 12 assorted colours.\r\nWood from FSC - certified, sustainably managed forests','/images/upload/staedtler_luna_colour_pencil_12c_s_-_13601c1210th_1745135117993.png',99,' Staedtler',11,0,NULL,'2025-04-27 08:09:46'),(34,'MOLESKINE Notebook Large Ruled Black Harcover',145.00,'Moleskine notebooks continue the legacy of renowned notebooks cherished by creatives and intellectuals such as Vincent van Gogh, Pablo Picasso, Ernest Hemingway, and Bruce Chatwin. These Moleskine Objects serve as a blank canvas for all, from past artistic geniuses to future generations.\r\n\r\nPaper Quality:\r\n\r\nFSC certified 70 g acid free / unique ivory colored paper used in Moleskine products are delicately tuned to provide a warm canvas that highlights all words. The smooth texture of this paper intentionally balances the feel and body, giving you an exceptionally clear, yet smooth quiet sound when flipping the page.\r\n\r\nAccessories: Bookmark cord, elastic band, expansion pocket on winding end, sticker.\r\n\r\nPage Layout: Ruled 240 pages','/images/upload/moleskine_notebook_large_ruled_black_harcover_1745135359023.png',100,'Moleskine',12,0,NULL,'2025-05-01 14:21:12'),(35,'MOLESKINE - Notebook Large Ruled Sapphire Blue Hardcover',145.00,'Moleskine\'s classic notebooks are ideal for writing journals, keeping a daily diary, or taking notes in college classes or meetings. These notebooks have a slim design that is adored by travelers and bullet journalists alike.\r\n\r\nDurable cover & elastic closure:\r\n\r\nHold writing projects & notes in your Moleskine notebook with an elastic closure band & inner storage folders. Leather-like classic Moleskine cover & thick, ivory paper pages are perfect for writing with fountain pens.\r\n\r\nGift quality notebooks:\r\n\r\nMoleskine planners, journals and notebooks come in hardcover or softcover and colors like black, red, blue, green and brown. The binding and cover have a durable finish, designed for daily journaling, writing and sketching.\r\n\r\nDeluxe quality pages:\r\n\r\nMoleskine\'s thick, ivory paper pages in a hardcover Moleskine notebook, softcover Moleskine notebook, cahier or volant journal, or Moleskine planner are perfectly textured for writing with a ballpoint pen, fountain pen, or pencil.','/images/upload/moleskine_-_notebook_large_ruled_sapphire_blue_hardcover_1745135466219.png',100,'Moleskine',12,0,'2025-04-20 07:51:06','2025-04-30 13:57:48'),(36,'MOLESKINE Notebook Pocket Size Ruled Myrtle Green Hardcover',97.00,'This enduring notebook is a dependable companion for your travels, ideal for jotting down your musings and exchanging messages, making it highly desired by creative experts and writing enthusiasts. Each Moleskine notebook features a thread-bound design, rounded corner cover, acid-free paper, bookmark, elastic closure, and expandable inner pocket that holds Moleskine\'s rich history.\r\n\r\nAccessories: Bookmark cord, elastic band, expansion pocket on the winding end\r\nPaper Quality: FSC certified 70g acid free paper.\r\n\r\nSize: Width 3.5 inches (9 cm) x Height 5.5 inches (14 cm);\r\nWeight:136 gram\r\nNumber of Pages:192\r\nPage Layout: Ruled','/images/upload/moleskine_notebook_pocket_size_ruled_myrtle_green_hardcover_1745135583658.png',100,'Moleskine',12,0,NULL,'2025-05-01 14:21:38'),(38,'That Weekend',56.50,'Three best friends. A lake house. A secret trip. What could go wrong?\r\nClaire wakes up alone and bloodied on a trail, with no memory of the past 48 hours and her best friends, Kat and Jesse, are missing. As Claire searches for answers, she realizes that everyone has secrets... even the people she trusts most.','/images/upload/that_weekend_reprint_1745744427445.png',89,'Kara Thomas',18,0,NULL,'2025-05-01 14:21:55'),(39,'How We Fall Apart',53.90,'Nancy Luo is shocked when her former best friend, Jamie Ruan, goes missing and is later found dead. When an anonymous figure called \"the Proctor\" accuses Nancy and her friends, they must uncover the real killer before their darkest secrets are exposed and their futures destroyed.','/images/upload/how_we_fall_apart_1745749467432.png',99,'Katie Zhao',18,0,NULL,'2025-05-01 14:22:05'),(40,'Mary Shelley Club',65.90,'New girl Rachel Chavez finds comfort in horror movies over her new life at Manhattan Prep. When she\'s recruited by the Mary Shelley Club to pull off terrifying Fear Tests, the pranks turn deadly and Rachel realizes she\'s trapped in a real-life horror story she might not survive.','/images/upload/mary_shelley_club_1745749598561.png',98,'Goldy Moldavsky',18,0,NULL,'2025-05-01 14:22:17'),(41,'Bad Girls with Perfect Faces',59.90,'When Sasha\'s best friend reunites with his cheating ex, she creates a fake online persona to break them up. But her plan spirals out of control, and Sasha discovers that pretending to be someone else can have deadly consequences.','/images/upload/bad_girls_with_perfect_faces_1745749686275.png',99,'Lynn Weingarten',18,0,NULL,'2025-05-01 14:22:28'),(42,'We Are Not Free',56.50,'Fourteen Nisei teens from San Francisco\'s Japantown are torn from their homes during World War II and forced into incarceration camps. Amid racism and injustice, they must fight to hold onto their community, their dreams, and each other.','/images/upload/we_are_not_free_1745749784613.png',98,'Traci Chee',18,0,NULL,'2025-05-01 14:22:36'),(43,'The Book of Lost Things',44.90,'Taking refuge in fairy tales after the loss of his mother, twelve-year-old David finds himself violently propelled into an imaginary land in which the boundaries of fantasy and reality are disturbingly melded.','/images/upload/the_book_of_lost_things_1745749886079.png',95,'John Connolly',18,0,'2025-04-27 10:31:26','2025-05-01 08:41:16'),(44,'Song of Silver, Flame like Night',63.95,'In a fallen kingdom, Lan carries a hidden mark and a forgotten past. When she meets Zen, a magician tied to ancient magic, their fates intertwine. Together, they hold the power to free their land-or destroy it forever.','/images/upload/song_of_silver_flame_like_night_1745750136866.png',98,'Amelie Wen Zhao',19,0,'2025-04-27 10:35:37','2025-05-01 08:52:24'),(45,'Gods & Monsters',61.50,'In the epic conclusion to the Serpent & Dove trilogy, Lou must return home to face Morgane and reclaim whatâs hers. But with darkness growing inside her, it will take more than love to save who she once was.','/images/upload/gods_monsters_1745750504978.png',96,'Shelby Mahurin',19,0,'2025-04-27 10:41:45','2025-05-01 08:52:24'),(46,'Catching Fire (Hunger Games #2)',59.90,'Against all odds, Katniss Everdeen has won the annual Hunger Games with fellow district tribute Peeta Mellark. But it was a victory won by defiance of the Capitol and their harsh rules. The Capitol is angry. The Capitol wants revenge. Suzanne Collins continues the amazing story of Katniss Everdeen in Catching Fire, the second novel of the phenomenal Hunger Games trilogy. Read Chapters one and two to find out what happens next.\r\nShare','/images/upload/catching_fire_hunger_games_2_1745750591755.png',98,'SUZANNE COLLINS',19,0,'2025-04-27 10:43:12','2025-05-01 08:52:24'),(47,'Where the Dark Stands Still',84.95,'In this gothic fairytale romance, Liska Radost, a young woman from a village near a haunted forest, unwittingly unleashes her own magic and is caught by the demon warden, the Leszy. She must serve him for a year in exchange for a wish, but as she uncovers secrets about the manor and its past, Liska realizes surviving the year might be the greatest challenge of all.','/images/upload/where_the_dark_stands_still_1745750691372.png',91,'A.B. Poranek',19,0,'2025-04-27 10:44:51','2025-04-30 14:41:22'),(48,'These Deadly Prophecies',59.95,'As an apprentice to the famous sorcerer Solomon, Tabatha Zeng never expected to solve a murder. But when her boss predicts his own death & and it happens Tabatha becomes a prime suspect. With the help of Solomon\'s son, Callum, she must unravel the mystery, all while navigating a web of magic, lies, and family secrets.','/images/upload/these_deadly_prophecies_1745750770099.png',94,'Andrea Tang',19,0,NULL,'2025-04-30 15:48:50'),(49,'The Eternal Ones (The Gilded Ones #3)',59.95,'In the stunning finale of the Gilded Ones series, Deka must unlock the source of her divinity to defeat the gods threatening her empire. But with her body breaking down, Deka faces an impossible choice: become a god and lose everything she loves, or bring about the world\'s end.','/images/upload/the_eternal_ones_the_gilded_ones_3_1745750861342.png',98,'Namina Forna',19,0,NULL,'2025-05-01 14:23:35'),(50,'You\'ve Reached Sam',58.90,'After her boyfriend Sam dies, Julie\'s world falls apart. In a moment of heartbreak, she calls his phone just to hear his voice-only for Sam to pick up. Blending love, loss, and a touch of magic, this emotional story explores second chances, grief, and the kind of friendship that helps you heal.','/images/upload/youve_reached_sam_1745995437357.png',81,'Dustin Thao',15,0,'2025-04-30 06:43:57','2025-04-30 15:35:42'),(51,'All This Time',59.90,'Kyle\'s perfect life shatters when a tragic accident takes Kimberly\'s life and leaves him with a brain injury. Struggling with grief, he meets Marley, who carries her own pain. As they help each other heal, a deep connection forms-but Kyle fears heartbreak may strike again just as he starts to recover. A touching story of love, loss, and second chances.','/images/upload/all_this_time_1745995586211.png',75,'Mikki Daughtry & Rachael Lippincott',15,0,NULL,'2025-05-01 14:23:52'),(52,'Today Tonight Tomorrow',72.50,'Academic rivals Rowan and Neil team up for one final senior-year game-and sparks fly. Over 24 hours, their rivalry turns into something more in this witty, romantic, and unforgettable love story.','/images/upload/today_tonight_tomorrow_1745995688855.png',88,'Rachel Lynn Solomon',15,0,'2025-04-30 06:48:09','2025-04-30 06:48:09'),(53,'The Weight of Our Sky',65.90,'Sixteen-year-old Melati battles OCD and a djinn in her mind as Kuala Lumpur erupts into race riots. Separated from her mother, she must survive the chaos-and her inner demons-to reunite with her. A powerful story of courage, grief, and hope.','/images/upload/the_weight_of_our_sky_1745995789586.png',91,'Hanna Alkaf',15,0,'2025-04-30 06:49:50','2025-04-30 15:35:42'),(54,'Bright',60.90,'K-pop star Rachel Kim is living her dream-global fame, fashion fame, and fierce ambition. But when she meets Alex, love threatens to break all the rules. As betrayal shakes her world, Rachel must decide what truly matters most.','/images/upload/bright_1745995864292.png',88,'Jessica Jung',15,0,'2025-04-30 06:51:04','2025-04-30 06:51:04'),(55,'Tokyo Dreaming',53.90,'Izumi Tanaka has it all-a royal title, a perfect boyfriend, and a life in Tokyo. But when her parents\' engagement faces opposition and her relationship with her boyfriend hits a crossroads, Izumi must balance her duty as a princess with her desire for true happiness. Will she sacrifice her dreams to save her family\'s?','/images/upload/tokyo_dreaming_1745995951293.png',45,'Emiko Jean',15,0,'2025-04-30 06:52:31','2025-04-30 06:52:31'),(56,'Will You Stay?',30.00,'Dr. Amy, a 30-year-old doctor, balances her faith and friendships until an unexpected connection stirs up emotions she had never dared to dream of. As love and faith intertwine, Amy\'s journey becomes one of discovering what it truly means to love with compassion, mercy, and devotion-leading her back to God.','/images/upload/will_you_stay_1745996172301.png',34,'Norhafsah Hamid',16,0,'2025-04-30 06:56:12','2025-05-01 09:12:26'),(57,'Ugly Love',59.90,'Tate and Miles enter into a no-strings-attached arrangement, drawn together by mutual attraction. With strict rules in place-no talk of the past, no expectations for the future-they think they can keep it simple. But emotions get in the way, hearts are broken, and love turns out to be messier than they ever imagined.','/images/upload/ugly_love_1745996259048.png',16,'Colleen Hoover',16,0,'2025-04-30 06:57:39','2025-05-01 09:26:39'),(58,'Love on the Brain',52.90,'Bee Koenigswasser, an ambitious scientist, is thrilled when NASA offers her a dream neuroengineering project-until she finds out she has to co-lead with her former grad school enemy, Levi Ward. As they navigate their professional rivalry, sparks fly, and Bee begins to question if there\'s more to their relationship than just antagonism. But with her career on the line, Bee must decide: will she risk her heart for a chance at love?','/images/upload/love_on_the_brain_1745996342500.png',21,'Ali Hazelwood',16,0,NULL,'2025-05-01 14:26:29'),(59,'The Flatshare',59.90,'Tiffy and Leon share a flat, a bed, and their lives-but theyâve never actually met. With their unconventional living arrangement, Tiffy gets a cheap place, and Leon earns extra cash working nights. But as their worlds collide through notes and unexpected encounters, theyâll discover that sometimes the best relationships defy all expectations.','/images/upload/the_flatshare_1745996430900.png',32,'Beth O\'Leary',16,0,'2025-04-30 07:00:31','2025-05-01 09:12:26'),(60,'Love Your Life',49.90,'Ava heads to a retreat in Italy to escape the world of online dating, not expecting to fall for a charming, anonymous stranger. Their whirlwind romance is filled with passion and secrecy-but when reality sets in, they discover that while they love each other, they struggle to love each other\'s lives. Can they bridge the gap and create a life together, quirks and all?','/images/upload/love_your_life_1745996582981.png',33,'Beth O\'Leary',16,0,NULL,'2025-05-01 14:26:41'),(61,'King of Pride (Kings of Sin #2)',62.90,'Kai Young is all control, and Isabella Valencia is chaos incarnate. Despite their differences, the chemistry between them is undeniable. As they try to resist their forbidden attraction, they find themselves on a dangerous path where desire threatens everything theyâve worked for.','/images/upload/king_of_pride_kings_of_sin_2_1745996704559.png',33,'Ana Huang',16,0,'2025-04-30 07:05:05','2025-04-30 07:05:05'),(62,'Livid',39.90,'Dr. Kay Scarpetta, a medical examiner, becomes a key witness in a high-profile murder trial. When the judge\'s sister is found dead under mysterious circumstances, Scarpetta uncovers unsettling clues, leading her to a deadly force from her past. Time is running out to catch the killer.','/images/upload/livid_1746011859921.png',0,'Patricia Cornwell',14,0,NULL,'2025-05-01 14:18:58'),(63,'The It Girl',39.90,'Ten years after her glamorous Oxford friend April was murdered, Hannahs life is upended when new evidence suggests the wrong man may have been convicted. As she digs into the past, she discovers her old friends might be hiding deadly secrets-including the truth about Aprils death.','/images/upload/the_it_girl_1746013181269.png',11,'Ruth Ware',14,0,NULL,'2025-05-01 14:27:22'),(64,'Rabbit Hole',59.90,'Former police officer Alice Armitage, now a psychiatric patient battling PTSD and addiction, investigates a fellow patient\'s murder from within the ward. But as her grip on reality slips, she begins to question everyone around her-including herself-in this gripping psychological thriller.','/images/upload/rabbit_hole_1746013325081.png',79,'Mark Billingham',14,0,NULL,'2025-05-01 14:27:32'),(65,'The Family Remains',69.90,'In this gripping sequel to The Family Upstairs, a set of bones found along the Thames reopens a decades-old murder case, pulling in detective Samuel Owusu, grieving widow Rachel Rimmer, and Lucy Lamb, whos returned to London after fleeing a past tragedy. As their lives unexpectedly intertwine, long-buried secrets threaten to unravel everything.','/images/upload/the_family_remains_1746013400809.png',93,'Lisa Jewell',14,0,NULL,'2025-05-01 14:27:42'),(66,'Caught',55.90,'Reporter Wendy Tynes exposes alleged predator Dan Mercer on live TV-but when a teen girl goes missing, everything changes. As shocking truths unravel, Wendy must question who\'s guilty, who\'s innocent, and how far she\'s willing to go for justice and redemption.','/images/upload/caught_1746013487917.png',65,'Harlan Coben',14,0,NULL,'2025-05-01 14:27:54'),(67,'Such A Quiet Place',79.90,'In the once-peaceful Hollow\'s Edge, a convicted murderer returns after her conviction is overturned-sparking paranoia, suspicion, and fear. As secrets unravel and lies resurface, one woman must uncover the truth before another tragedy strikes.','/images/upload/such_a_quiet_place_1746013603869.png',69,'Megan Miranda',14,0,'2025-04-30 11:44:48','2025-05-01 08:42:02');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rating`
--

DROP TABLE IF EXISTS `rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rating` (
  `rating_id` int NOT NULL AUTO_INCREMENT,
  `order_details_id` int NOT NULL,
  `rating` int DEFAULT NULL,
  `trash` tinyint(1) DEFAULT '0',
  `comment` text,
  `status` tinyint(1) DEFAULT '0',
  `reply` text,
  `replied_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`rating_id`),
  KEY `order_details_id` (`order_details_id`),
  KEY `fk_replied_by` (`replied_by`),
  CONSTRAINT `fk_replied_by` FOREIGN KEY (`replied_by`) REFERENCES `user` (`user_id`),
  CONSTRAINT `rating_ibfk_2` FOREIGN KEY (`order_details_id`) REFERENCES `order_details` (`order_details_id`),
  CONSTRAINT `rating_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=1318 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rating`
--

LOCK TABLES `rating` WRITE;
/*!40000 ALTER TABLE `rating` DISABLE KEYS */;
INSERT INTO `rating` VALUES (1296,448,4,0,'Very good',1,'Appreciate your opinion!',1264,'2025-04-30 14:19:11','2025-05-01 13:55:33'),(1297,484,5,0,'Beautiful pastel colours and smooth ink flow. Perfect for journaling and DIY projects. Doesn\'t bleed through paper!',1,'Thank you for the great review! ',1264,'2025-05-01 09:38:02','2025-05-01 13:49:41'),(1298,485,4,1,'Lovely soft tones and very easy to use. The ink dries quickly, though the yellow is a bit light on some papers.',1,'Thank you for your feedback! ',1264,'2025-05-01 09:41:41','2025-05-01 14:26:42'),(1299,467,4,0,'Good pacing and colorful pictures. Some pages had small print, but overall a wonderful read.',1,'Thank you for your review! We\'re glad you enjoyed the pacing and colorful pictures. We appreciate your feedback on the small print and will consider it for future editions.',1264,'2025-05-01 10:00:42','2025-05-01 13:50:42'),(1300,468,3,0,'Attractive book, I love it!',1,'Thank you for your kind words! We\'re so happy to hear you love the book. Enjoy reading!',1264,'2025-05-01 13:30:54','2025-05-01 13:50:56'),(1301,469,2,0,'A boring story...',1,'We\'re sorry to hear the story didnât resonate with you. We appreciate your feedback, thank you!',1264,'2025-05-01 13:31:10','2025-05-01 13:51:18'),(1302,470,3,0,'So creative!!!!',1,'Thank you so much! We\'re thrilled you found it creativeâyour enthusiasm means a lot to us!',1264,'2025-05-01 13:31:24','2025-05-01 13:51:30'),(1303,471,4,0,'I love this author so much! Brilliant!',1,'That\'s awesome to hear! We\'re so glad you love the authorâit\'s always great to find a writer who truly resonates with you!',1264,'2025-05-01 13:31:53','2025-05-01 13:51:39'),(1304,472,4,0,'A beautifully written and culturally rich fantasy with a unique magic system, though the pacing could be tighter in parts. Interesting!',1,'Thank you for your thoughtful review! We\'re glad you found it interesting. ',1264,'2025-05-01 13:35:40','2025-05-01 13:51:52'),(1305,474,5,0,'Absolutely gripping from start to finish; the twists, the tension, and that cliffhanger ending had me completely hooked!',1,'Weâre so glad you were hooked! The twists and cliffhanger definitely keep you on the edge of your seat. Thanks for sharing your excitement!',1264,'2025-05-01 13:38:20','2025-05-01 13:52:06'),(1306,466,4,0,'A strong and action-packed finale with powerful themes, though a few plot threads felt a bit too neatly tied up.',0,NULL,NULL,'2025-05-01 13:38:49','2025-05-01 13:38:49'),(1307,465,5,0,'Powerful and heartbreaking, with a beautifully diverse cast of voices that brought so much depth to a painful chapter of history.',0,NULL,NULL,'2025-05-01 13:38:58','2025-05-01 13:38:58'),(1308,473,4,0,'Loved the emotional intensity and high stakes, but some parts felt a bit rushedâstill a satisfying end to the series!',1,'Thank you for your feedback! ',1264,'2025-05-01 13:39:18','2025-05-01 13:53:49'),(1309,475,4,0,'A heartwarming and emotional story that beautifully explores love, loss, and healing, though some moments felt a bit predictable.',1,'Thank you for your thoughtful review! We\'re so glad you found the story heartwarming and emotional. We appreciate your feedback on the predictability and will keep that in mind for future reads.',1264,'2025-05-01 13:40:20','2025-05-01 13:53:06'),(1310,476,4,0,'So emotional and raw! The chemistry between the characters is intense, but the switching timelines threw me off a bit. Still, a great read!',0,NULL,NULL,'2025-05-01 13:40:43','2025-05-01 13:40:43'),(1311,477,4,0,'Super fun and quirky with great banter, but the slow burn romance felt a little predictable at times. Still, a super enjoyable read!',0,NULL,NULL,'2025-05-01 13:40:58','2025-05-01 13:40:58'),(1312,478,3,0,'Charming, heartwarming, and full of quirky moments! The unique premise and the slow-burn romance made it impossible to put down.',0,NULL,NULL,'2025-05-01 13:41:08','2025-05-01 13:41:08'),(1313,479,3,0,'So emotional and intense! The slow unraveling of the characters\' pasts kept me hooked, but some parts felt a bit heavy-handed. Still, a really compelling story.',1,'Thank you for your insightful review! We\'re thrilled you were hooked by the emotional depth and character development. ',1264,'2025-05-01 13:41:58','2025-05-01 13:52:47'),(1314,480,4,0,'A gripping mystery with twists and turns, but the pacing felt a bit slow at times. The characters are complex, making it a solid read despite a few lulls.',0,NULL,NULL,'2025-05-01 13:42:13','2025-05-01 13:42:13'),(1315,482,4,0,'A chilling and suspenseful follow-up that deepens the mystery, though some plot points felt predictable. Still, a solid continuation of the story.',1,'Thank you for sharing your thoughts! We\'re glad you enjoyed the suspense and mystery. ',1264,'2025-05-01 13:42:49','2025-05-01 13:52:32'),(1316,481,3,0,'Intriguing and thought-provoking, but the story\'s heavy themes and slow pacing may not be for everyone. Still, it leaves you reflecting long after you finish.',0,NULL,NULL,'2025-05-01 13:43:01','2025-05-01 13:43:01'),(1317,483,3,0,'A fast-paced and thrilling read with plenty of twists, though the ending left a few things unanswered. Overall, a gripping page-turner!',1,'Thank you for your feedback! We\'re glad you found it thrilling and full of twists. ',1264,'2025-05-01 13:43:15','2025-05-01 13:52:20');
/*!40000 ALTER TABLE `rating` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `securityquestion`
--

DROP TABLE IF EXISTS `securityquestion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `securityquestion` (
  `question_id` int NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL,
  `trash` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`question_id`),
  UNIQUE KEY `question` (`question`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `securityquestion`
--

LOCK TABLES `securityquestion` WRITE;
/*!40000 ALTER TABLE `securityquestion` DISABLE KEYS */;
INSERT INTO `securityquestion` VALUES (1,'What was the name of your first pet?',0),(2,'What is your mother’s name?',0),(3,'What was the model of your first car?',0),(4,'What was the name of your primary school?',0),(5,'In what city were you born?',0),(6,'What is your favorite food?',0);
/*!40000 ALTER TABLE `securityquestion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `slideshow`
--

DROP TABLE IF EXISTS `slideshow`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slideshow` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text,
  `image_url` varchar(500) NOT NULL,
  `link_url` varchar(500) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slideshow`
--

LOCK TABLES `slideshow` WRITE;
/*!40000 ALTER TABLE `slideshow` DISABLE KEYS */;
INSERT INTO `slideshow` VALUES (9,'About Us','UNPOPULAR BOOKSTORE was born out of a belief that every book -- even the underrated, the overlooked, and the unexpected -- has the power to inspire. In a world flooded with bestsellers and hype, we offer something different: a cozy place where you can discover the unknown, rediscover the forgotten, and fall in love with the quiet charm of hidden stories....','/images/slideshow/about-us-1745995378801.jpg','/index?action=aboutUs',NULL,NULL,'2025-04-30 06:42:59','2025-04-30 06:45:50',1),(10,'Welcome Offer!','New here? Use code NEWUSER10 at checkout and enjoy RM10 off your first order (min. spend RM25). Don\'t miss out--limited time only!','/images/slideshow/welcome-offer--save-rm10-1745995957886.png','',NULL,NULL,'2025-04-30 06:52:38','2025-04-30 06:59:23',1),(11,'Celebrate Birthday!','It\'s your special month! Use code BIRTHDAY2025 and enjoy RM15 off your purchase (min. spend RM50). Treat yourself--you deserve it!','/images/slideshow/celebrate-your-birthday-1745996424817.png','',NULL,NULL,'2025-04-30 07:00:25','2025-04-30 07:00:37',1),(12,'Today S\'f\'s\'f\'s\'d','Sfsfsd','/images/slideshow/today-sfsfsd-1746021716761.png','','2025-04-30','2025-05-11','2025-04-30 14:01:57','2025-04-30 14:02:15',0);
/*!40000 ALTER TABLE `slideshow` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `name` varchar(30) NOT NULL,
  `position` varchar(200) NOT NULL,
  `role` enum('M','S') NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `trash` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `resetPasswordId` int DEFAULT NULL,
  `resetPasswordKeyword` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=1284 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1263,'ethan123','Ethan Tan','Manager','M','ethan123',0,'2025-04-30 12:01:47','2025-05-01 14:38:35',1,'cat'),(1264,'brian333','Brian Lee','Digital Marketing Analyst','S','abc123X',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',2,'john'),(1265,'qqnie124','Queenie Ho','Digital Marketing Analyst','S','qrs234J',0,'2025-04-30 12:02:59','2025-04-30 13:19:07',2,'daniel'),(1266,'chloe666','Chloe Tan','IT Support Specialist','S','xyz789L',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',3,'reading'),(1267,'derek623','Derek Chan','Systems Administrator','S','def456Q',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',1,'dog'),(1268,'ryan15','Ryan Tay','IT Support Specialist','S','tuv456I',1,'2025-04-30 12:02:59','2025-04-30 12:02:59',3,'swimming'),(1269,'lim129','Evelyn Lim','Recruitment Specialist','S','ghi321M',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',2,'david'),(1270,'felix44','Felix Koh','Supply Chain Coordinator','S','jkl654N',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',3,'painting'),(1271,'grace02','Grace Teo','Customer Support Representative','S','mno987O',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',1,'hamster'),(1272,'sharon10','Sharon Wee','Financial Analyst','S','wxy567H',1,'2025-04-30 12:02:59','2025-04-30 12:02:59',1,'hamster'),(1273,'henry11','Henry Ong','Accountant','S','pqr321P',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',2,'michael'),(1274,'yeoxi24','Isabel Yeo','Financial Analyst','S','stu123Z',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',3,'drawing'),(1275,'jack56','Jack Neo','Digital Marketing Analyst','S','vwx456T',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',1,'rabbit'),(1276,'sim0722','Kelly Sim','IT Support Specialist','S','yza654R',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',2,'william'),(1277,'tomj23','Tommy Yee','Customer Support Representative','S','zab678G',1,'2025-04-30 12:02:59','2025-04-30 12:02:59',3,'gaming'),(1278,'foo568','Leon Foo','Systems Administrator','S','bcd789V',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',3,'coding'),(1279,'man120','Mandy Goh','Recruitment Specialist','S','efg987U',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',1,'parrot'),(1280,'nicky127','Nicky Lam','Supply Chain Coordinator','S','hij321S',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',2,'peter'),(1281,'han24','Olive Han','Customer Support Representative','S','klm123K',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',3,'dancing'),(1282,'petrw3','Peter Loh','Accountant','S','nop789W',0,'2025-04-30 12:02:59','2025-04-30 12:02:59',1,'fish'),(1283,'Jeff1234','Jeff Wong Wei Quan','Supply Chain Coordinator','S','Jeff1234',1,'2025-04-30 13:18:21','2025-04-30 13:18:48',NULL,NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-01 22:41:47
