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
-- Table structure for table `crop_monitoring_image`
--

DROP TABLE IF EXISTS `crop_monitoring_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crop_monitoring_image` (
  `imageId` int(11) NOT NULL AUTO_INCREMENT,
  `imagePath` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `monitoring_id` int(11) NOT NULL,
  PRIMARY KEY (`imageId`),
  KEY `FK29tnrorixfiaoynt50p2bwlgy` (`monitoring_id`),
  CONSTRAINT `FK29tnrorixfiaoynt50p2bwlgy` FOREIGN KEY (`monitoring_id`) REFERENCES `crop_monitoring` (`monitoring_id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crop_monitoring_image`
--

LOCK TABLES `crop_monitoring_image` WRITE;
/*!40000 ALTER TABLE `crop_monitoring_image` DISABLE KEYS */;
INSERT INTO `crop_monitoring_image` VALUES (42,'c75a84fb-f2ce-4f4e-892f-411bd8d66450.png',16),(43,'5ddba5c1-243a-45c7-975c-51bf4d5cf361.png',16),(44,'33d54da3-f8d6-4fa6-a50f-6a0469b2e14f.png',17),(45,'1febb0d0-0382-4f2c-b6e6-83e32538e08b.png',17),(46,'69152887-3b02-4e70-bfac-941bdc2a0349.png',18),(47,'0d594533-ad7e-49b9-bc0b-dd0d39030b24.png',19),(48,'19b6755a-03b0-460a-98fb-408883544c90.jpeg',20),(49,'927c1cfd-88f2-45fb-b54c-ececc9086f99.jpeg',21),(50,'d1790953-b6a2-48b0-a6a0-a2d3c68cc570.jpeg',22),(51,'25fdfe57-92e3-43fd-9371-83234bfa47d0.jpeg',23),(52,'7e5b73f8-a911-4026-a6ac-0800385d8d66.jpg',24),(53,'b22cdb32-3ff4-4be4-b118-5c67a2d852ff.jpeg',25),(54,'d1458291-1fb1-46d1-aa5f-681cf35587fe.jpg',26),(55,'7e9568c0-51df-404e-9dd0-f03da0018563.jpeg',27);
/*!40000 ALTER TABLE `crop_monitoring_image` ENABLE KEYS */;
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
