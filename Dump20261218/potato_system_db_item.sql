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
-- Table structure for table `item`
--

DROP TABLE IF EXISTS `item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item` (
  `itemId` int(11) NOT NULL AUTO_INCREMENT,
  `itemName` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `itemType` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `unit` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `unitPrice` decimal(10,2) NOT NULL,
  PRIMARY KEY (`itemId`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item`
--

LOCK TABLES `item` WRITE;
/*!40000 ALTER TABLE `item` DISABLE KEYS */;
INSERT INTO `item` VALUES (1,'หัวพันธุ์มันฝรั่ง แอตแลนติก','SEED','กก.',35.00),(2,'ปุ๋ยสูตร 15-15-15','FERTILIZER','กระสอบ',850.00),(3,'สารป้องกันโรคใบไหม้','CHEMICAL','ขวด',650.00),(4,'หัวพันธุ์มันฝรั่งแอตแลนติก','SEED','กก.',40.00),(5,'ปุ๋ยสูตร 15-15-15','FERTILIZER','กระสอบ',850.00),(6,'ปุ๋ยสูตร 13-13-21','FERTILIZER','กระสอบ',950.00),(7,'ปุ๋ยสูตร 46-0-0','FERTILIZER','กระสอบ',1050.00),(8,'สารป้องกันโรคใบไหม้แมนโคเซบ','CHEMICAL','ซอง',280.00),(9,'สารป้องกันโรคใบไหม้เมทาแลกซิล-เอ็ม','CHEMICAL','ซอง',450.00),(10,'สารป้องกันโรคใบจุดอะซอกซีสโตรบิน','CHEMICAL','ขวด',750.00),(11,'สารป้องกันโรครากเน่าฟอสอีทิล-อะลูมิเนียม','CHEMICAL','ซอง',520.00),(12,'สารกำจัดเพลี้ยอะซีทามิพริด','CHEMICAL','ซอง',180.00),(13,'สารกำจัดหนอนอีมาเมกตินเบนโซเอต','CHEMICAL','ซอง',250.00),(14,'สารกำจัดแมลงสไปโนแซด','CHEMICAL','ขวด',690.00),(15,'สารกำจัดไรอะบาเมกติน','CHEMICAL','ขวด',380.00),(16,'สารควบคุมวัชพืชเมทริบูซิน','CHEMICAL','ซอง',320.00),(17,'สารป้องกันโรคพืชคอปเปอร์ไฮดรอกไซด์','CHEMICAL','กระปุก',490.00),(18,'สารกำจัดวัชพืชเพนดิเมทาลิน','CHEMICAL','ขวด',450.00),(19,'สารกำจัดวัชพืชคลีโทดิม','CHEMICAL','ขวด',580.00),(20,'สารกำจัดวัชพืชเซทอกซิดิม','CHEMICAL','ขวด',520.00),(21,'สารกำจัดวัชพืชริมซัลฟูรอน','CHEMICAL','ซอง',390.00),(22,'สารกำจัดวัชพืชเอส-เมโทลาคลอร์','CHEMICAL','ขวด',480.00),(23,'ฮอร์โมนพืชจิบเบอเรลลิน GA3','CHEMICAL','ขวด',350.00),(24,'ฮอร์โมนพืชไซโตไคนิน 6-BA','CHEMICAL','ขวด',420.00),(25,'ฮอร์โมนพืชออกซิน IAA','CHEMICAL','ขวด',290.00),(26,'สารควบคุมการเจริญเติบโต IBA','CHEMICAL','ขวด',320.00),(27,'ฮอร์โมนพืชกรดแอบไซซิก ABA','CHEMICAL','ขวด',550.00);
/*!40000 ALTER TABLE `item` ENABLE KEYS */;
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
