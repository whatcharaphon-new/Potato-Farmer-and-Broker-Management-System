-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: potato_system_db
-- ------------------------------------------------------
-- Server version	5.7.10-log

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
-- Table structure for table `purchase_order`
--

DROP TABLE IF EXISTS `purchase_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_order` (
  `purchaseId` int(11) NOT NULL AUTO_INCREMENT,
  `purchaseDate` date NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `totalprice` decimal(10,2) NOT NULL,
  `register_id` int(11) DEFAULT NULL,
  `net_quantity` decimal(10,2) NOT NULL,
  `waste_quantity` decimal(10,2) NOT NULL,
  PRIMARY KEY (`purchaseId`),
  KEY `FK9tq4x9mldrt9n42x86ei6i1lc` (`register_id`),
  CONSTRAINT `FK9tq4x9mldrt9n42x86ei6i1lc` FOREIGN KEY (`register_id`) REFERENCES `cycle_register` (`registerId`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_order`
--

LOCK TABLES `purchase_order` WRITE;
/*!40000 ALTER TABLE `purchase_order` DISABLE KEYS */;
INSERT INTO `purchase_order` VALUES (7,'2026-09-04',10364.00,243850.00,NULL,9754.00,610.00),(11,'2026-10-14',4500.00,102459.00,40,4100.00,400.00),(12,'2026-10-22',2500.00,30000.00,46,2000.00,500.00),(13,'2026-10-22',1900.00,25500.00,45,1700.00,200.00),(14,'2026-10-22',1500.00,21000.00,44,1400.00,100.00),(15,'2026-10-22',3500.00,43500.00,43,2900.00,600.00),(16,'2026-10-22',1000.00,15000.00,42,1000.00,0.00),(17,'2026-10-22',1000.00,11250.00,42,750.00,250.00),(18,'2026-10-22',2000.00,22500.00,48,1500.00,500.00),(19,'2026-11-04',1000.00,11250.00,50,750.00,250.00),(20,'2026-11-04',1200.00,15750.00,51,1050.00,150.00);
/*!40000 ALTER TABLE `purchase_order` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18  3:20:33
