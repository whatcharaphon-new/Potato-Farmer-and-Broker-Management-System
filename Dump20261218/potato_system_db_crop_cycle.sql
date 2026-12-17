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
-- Table structure for table `crop_cycle`
--

DROP TABLE IF EXISTS `crop_cycle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crop_cycle` (
  `cyleId` int(11) NOT NULL AUTO_INCREMENT,
  `cycleName` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `endHarvestDate` date DEFAULT NULL,
  `endRegDate` date NOT NULL,
  `harvestDate` date NOT NULL,
  `maxpeople` int(11) NOT NULL,
  `openRegDate` date NOT NULL,
  `plantDate` date NOT NULL,
  `potatoType` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `purchasePrice` decimal(10,2) NOT NULL,
  `status` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`cyleId`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crop_cycle`
--

LOCK TABLES `crop_cycle` WRITE;
/*!40000 ALTER TABLE `crop_cycle` DISABLE KEYS */;
INSERT INTO `crop_cycle` VALUES (20,'รอบที่ 4/2569',NULL,'2026-09-26','2027-01-11',20,'2026-09-11','2026-10-03','แอตแลนติก',25.00,'PROGRESS'),(21,'รอบที่ 3/2569',NULL,'2026-09-28','2027-01-13',10,'2026-09-13','2026-10-05','แอตแลนติก',24.99,'CLOSE'),(22,'รอบที่ 5/2569 (ฤดูหนาว)',NULL,'2026-11-05','2027-02-13',20,'2026-10-21','2026-11-05','แอตแลนติก',20.00,'OPEN'),(23,'รอบ 1/2568',NULL,'2024-07-16','2025-01-18',6,'2024-07-01','2024-10-10','แอตแลนติก',15.00,'CLOSE'),(24,'รอบที่ 2/2569 ',NULL,'2026-11-14','2027-03-10',5,'2026-10-29','2026-11-21','แอตแลนติก',15.00,'CLOSE');
/*!40000 ALTER TABLE `crop_cycle` ENABLE KEYS */;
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
