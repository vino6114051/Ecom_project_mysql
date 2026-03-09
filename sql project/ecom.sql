-- MySQL dump 10.13  Distrib 8.0.29, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: mydb
-- ------------------------------------------------------
-- Server version	8.0.29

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
-- Table structure for table `admin1`
--

DROP TABLE IF EXISTS `admin1`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin1` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `admin_name` varchar(100) DEFAULT NULL,
  `email` varchar(105) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin1`
--

LOCK TABLES `admin1` WRITE;
/*!40000 ALTER TABLE `admin1` DISABLE KEYS */;
INSERT INTO `admin1` VALUES (1,'Admin1','admin1@gmail.com','admin123','2026-03-09 12:47:01'),(2,'Admin2','admin2@gmail.com','admin123','2026-03-09 12:47:01'),(3,'Admin3','admin3@gmail.com','admin123','2026-03-09 12:47:01'),(4,'Admin4','admin4@gmail.com','admin123','2026-03-09 12:47:01'),(5,'Admin5','admin5@gmail.com','admin123','2026-03-09 12:47:01');
/*!40000 ALTER TABLE `admin1` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brands3`
--

DROP TABLE IF EXISTS `brands3`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands3` (
  `brand_id` int NOT NULL AUTO_INCREMENT,
  `Brand_name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`brand_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands3`
--

LOCK TABLES `brands3` WRITE;
/*!40000 ALTER TABLE `brands3` DISABLE KEYS */;
INSERT INTO `brands3` VALUES (1,'Samsung'),(2,'Apple'),(3,'OnePlus'),(4,'Xiaomi'),(5,'Realme');
/*!40000 ALTER TABLE `brands3` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart6`
--

DROP TABLE IF EXISTS `cart6`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart6` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `user_id_idx` (`user_id`),
  CONSTRAINT `fk_user_cart` FOREIGN KEY (`user_id`) REFERENCES `users2` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart6`
--

LOCK TABLES `cart6` WRITE;
/*!40000 ALTER TABLE `cart6` DISABLE KEYS */;
INSERT INTO `cart6` VALUES (1,1,'2026-03-09 12:49:00'),(2,2,'2026-03-09 12:49:00'),(3,3,'2026-03-09 12:49:00'),(4,4,'2026-03-09 12:49:00'),(5,5,'2026-03-09 12:49:00');
/*!40000 ALTER TABLE `cart6` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items7`
--

DROP TABLE IF EXISTS `cart_items7`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items7` (
  `cart_item_id` int NOT NULL AUTO_INCREMENT,
  `cart_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cart_item_id`),
  KEY `fk_cart` (`cart_id`),
  KEY `fk_cart_product` (`product_id`),
  CONSTRAINT `fk_cart` FOREIGN KEY (`cart_id`) REFERENCES `cart6` (`cart_id`),
  CONSTRAINT `fk_cart_product` FOREIGN KEY (`product_id`) REFERENCES `products5` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items7`
--

LOCK TABLES `cart_items7` WRITE;
/*!40000 ALTER TABLE `cart_items7` DISABLE KEYS */;
INSERT INTO `cart_items7` VALUES (1,1,1,1),(2,2,2,2),(3,3,3,1),(4,4,4,1),(5,5,5,3);
/*!40000 ALTER TABLE `cart_items7` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories4`
--

DROP TABLE IF EXISTS `categories4`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories4` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories4`
--

LOCK TABLES `categories4` WRITE;
/*!40000 ALTER TABLE `categories4` DISABLE KEYS */;
INSERT INTO `categories4` VALUES (1,'Smartphone'),(2,'Laptop'),(3,'Tablet'),(4,'Smartwatch'),(5,'Accessories');
/*!40000 ALTER TABLE `categories4` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items9`
--

DROP TABLE IF EXISTS `order_items9`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items9` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `fk_orderitems_order` (`order_id`),
  KEY `fk_orderitems_product` (`product_id`),
  CONSTRAINT `fk_orderitems_order` FOREIGN KEY (`order_id`) REFERENCES `orders8` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items9`
--

LOCK TABLES `order_items9` WRITE;
/*!40000 ALTER TABLE `order_items9` DISABLE KEYS */;
INSERT INTO `order_items9` VALUES (1,1,1,1,75000.00),(2,2,2,2,90000.00),(3,3,3,1,65000.00),(4,4,4,1,50000.00),(5,5,5,3,40000.00);
/*!40000 ALTER TABLE `order_items9` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders8`
--

DROP TABLE IF EXISTS `orders8`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders8` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `order_date` datetime DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `order_status` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `User_id_idx` (`user_id`),
  CONSTRAINT `User_id` FOREIGN KEY (`user_id`) REFERENCES `users2` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders8`
--

LOCK TABLES `orders8` WRITE;
/*!40000 ALTER TABLE `orders8` DISABLE KEYS */;
INSERT INTO `orders8` VALUES (1,1,'2026-03-09 12:50:10',75000.00,'Delivered'),(2,2,'2026-03-09 12:50:10',180000.00,'Processing'),(3,3,'2026-03-09 12:50:10',65000.00,'Shipped'),(4,4,'2026-03-09 12:50:10',50000.00,'Delivered'),(5,5,'2026-03-09 12:50:10',120000.00,'Pending');
/*!40000 ALTER TABLE `orders8` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments10`
--

DROP TABLE IF EXISTS `payments10`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments10` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `payment_method` varchar(45) DEFAULT NULL,
  `payment_status` varchar(45) DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `order_id_idx` (`order_id`),
  CONSTRAINT `order_id` FOREIGN KEY (`order_id`) REFERENCES `orders8` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments10`
--

LOCK TABLES `payments10` WRITE;
/*!40000 ALTER TABLE `payments10` DISABLE KEYS */;
INSERT INTO `payments10` VALUES (1,1,'Credit Card','Completed','2026-03-09 12:59:30'),(2,2,'Debit Card','Completed','2026-03-09 12:59:30'),(3,3,'UPI','Completed','2026-03-09 12:59:30'),(4,4,'Net Banking','Completed','2026-03-09 12:59:30'),(5,5,'Cash on Delivery','Pending','2026-03-09 12:59:30');
/*!40000 ALTER TABLE `payments10` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products5`
--

DROP TABLE IF EXISTS `products5`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products5` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(45) DEFAULT NULL,
  `brand_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `ram` varchar(45) DEFAULT NULL,
  `storage` varchar(45) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `fk_brand` (`brand_id`),
  KEY `fk_category` (`category_id`),
  CONSTRAINT `fk_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands3` (`brand_id`),
  CONSTRAINT `fk_category` FOREIGN KEY (`category_id`) REFERENCES `categories4` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products5`
--

LOCK TABLES `products5` WRITE;
/*!40000 ALTER TABLE `products5` DISABLE KEYS */;
INSERT INTO `products5` VALUES (1,'Samsung Galaxy S23',1,1,75000.00,'8GB','256GB',10,'2026-03-09 12:48:45'),(2,'iPhone 14',2,1,90000.00,'6GB','128GB',8,'2026-03-09 12:48:45'),(3,'OnePlus 11',3,1,65000.00,'12GB','256GB',7,'2026-03-09 12:48:45'),(4,'Xiaomi Mi 13',4,1,50000.00,'8GB','128GB',12,'2026-03-09 12:48:45'),(5,'Realme GT',5,1,40000.00,'8GB','128GB',15,'2026-03-09 12:48:45');
/*!40000 ALTER TABLE `products5` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews11`
--

DROP TABLE IF EXISTS `reviews11`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews11` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `comment` text,
  `review_date` datetime DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `fk_reviews_user` (`user_id`),
  KEY `fk_reviews_product` (`product_id`),
  CONSTRAINT `fk_reviews_user` FOREIGN KEY (`user_id`) REFERENCES `users2` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews11`
--

LOCK TABLES `reviews11` WRITE;
/*!40000 ALTER TABLE `reviews11` DISABLE KEYS */;
INSERT INTO `reviews11` VALUES (1,1,1,5,'Excellent phone','2026-03-09 12:59:58'),(2,2,2,4,'Very good performance','2026-03-09 12:59:58'),(3,3,3,5,'Amazing camera','2026-03-09 12:59:58'),(4,4,4,4,'Good value','2026-03-09 12:59:58'),(5,5,5,3,'Average battery','2026-03-09 12:59:58');
/*!40000 ALTER TABLE `reviews11` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users2`
--

DROP TABLE IF EXISTS `users2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users2` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(105) DEFAULT NULL,
  `mail` varchar(105) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `city` varchar(45) DEFAULT NULL,
  `password` varchar(145) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `mail` (`mail`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users2`
--

LOCK TABLES `users2` WRITE;
/*!40000 ALTER TABLE `users2` DISABLE KEYS */;
INSERT INTO `users2` VALUES (1,'Rahul','rahul@gmail.com',NULL,NULL,'12345','2026-03-09 12:47:50'),(2,'Priya','priya@gmail.com',NULL,NULL,'12345','2026-03-09 12:47:50'),(3,'Arun','arun@gmail.com',NULL,NULL,'12345','2026-03-09 12:47:50'),(4,'Sneha','sneha@gmail.com',NULL,NULL,'12345','2026-03-09 12:47:50'),(5,'Karthik','karthik@gmail.com',NULL,NULL,'12345','2026-03-09 12:47:50');
/*!40000 ALTER TABLE `users2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist12`
--

DROP TABLE IF EXISTS `wishlist12`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist12` (
  `wishlist_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  PRIMARY KEY (`wishlist_id`),
  KEY `user_id_idx` (`user_id`),
  KEY `fk_wishlist_product` (`product_id`),
  CONSTRAINT `fk_wishlist_user` FOREIGN KEY (`user_id`) REFERENCES `users2` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist12`
--

LOCK TABLES `wishlist12` WRITE;
/*!40000 ALTER TABLE `wishlist12` DISABLE KEYS */;
INSERT INTO `wishlist12` VALUES (1,1,2),(2,2,3),(3,3,1),(4,4,5),(5,5,4);
/*!40000 ALTER TABLE `wishlist12` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-09 15:28:00
