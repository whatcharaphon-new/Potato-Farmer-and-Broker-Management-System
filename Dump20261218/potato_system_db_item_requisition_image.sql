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
-- Table structure for table `item_requisition_image`
--

DROP TABLE IF EXISTS `item_requisition_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_requisition_image` (
  `imageId` int(11) NOT NULL AUTO_INCREMENT,
  `imagePath` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `requisition_id` int(11) NOT NULL,
  PRIMARY KEY (`imageId`),
  KEY `FKe1l1uubdkefe1ju82n5wc0g7l` (`requisition_id`),
  CONSTRAINT `FKe1l1uubdkefe1ju82n5wc0g7l` FOREIGN KEY (`requisition_id`) REFERENCES `item_requisition` (`requisitionId`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_requisition_image`
--

LOCK TABLES `item_requisition_image` WRITE;
/*!40000 ALTER TABLE `item_requisition_image` DISABLE KEYS */;
INSERT INTO `item_requisition_image` VALUES (1,'b180d5df-4779-46da-a3f2-58b47eb97d67.png',32),(2,'3883471f-779b-46bf-b76b-eadda8fec4b1.png',32),(3,'25f36f2a-ada1-4c80-bc35-169b68c8c163.png',32),(4,'cfec0c4c-048f-4325-8e63-58a6addc906c.png',33),(5,'84af10df-1cb7-4e04-baa9-fc8921313850.png',33),(6,'29a54b66-c6a8-4e81-a864-be7b158b020f.png',33),(7,'a5b1f55d-a642-45e5-a4e5-181af5b53434.jpeg',34),(9,'c332f1e4-350a-444b-aada-67ab64cf7809.webp',36),(10,'d99ff8c0-5586-4898-85bb-0e440d373154.webp',42),(11,'c776d2ad-2524-4b3c-a179-0f87523c5b8a.jpeg',42),(12,'2912a671-23f0-4e55-9e78-25550de1ea75.webp',43),(13,'648fdea2-26c6-466f-8b6d-7271a82a62af.webp',44),(14,'81f2fd18-8498-47d1-b473-710e19681d2f.webp',45),(15,'2356eef5-7665-409a-b5f7-8d70046592bc.jpg',46),(16,'b2c6c22a-5ef2-42eb-8860-813f4654543b.jpeg',47),(17,'460a9bc5-1071-470c-a388-59ec7de35ae4.jpg',50),(18,'7f9f262d-35d9-4041-b4e7-a58615167f4b.jpg',52),(19,'196bb867-262c-4911-abd1-0025d09363ef.jpeg',52),(20,'fc7f4564-043d-4f76-8a7d-abc727638f02.webp',53);
/*!40000 ALTER TABLE `item_requisition_image` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18  3:20:32
