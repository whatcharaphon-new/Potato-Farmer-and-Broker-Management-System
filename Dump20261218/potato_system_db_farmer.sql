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
-- Table structure for table `farmer`
--

DROP TABLE IF EXISTS `farmer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmer` (
  `farmerId` int(11) NOT NULL AUTO_INCREMENT,
  `address` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `firstname` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `lastname` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `password` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `phoneNumber` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `userName` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `profileImagePath` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `onboardingCompleted` bit(1) NOT NULL,
  PRIMARY KEY (`farmerId`),
  UNIQUE KEY `UK_ppbmsm40hhsl498f0tb6snaun` (`userName`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmer`
--

LOCK TABLES `farmer` WRITE;
/*!40000 ALTER TABLE `farmer` DISABLE KEYS */;
INSERT INTO `farmer` VALUES (1,'หมู่ 1 ต.สะลวง อ.แม่ริม จ.เชียงใหม่','สมชาย','ใจดี','123456','1234567890','farmer3','1792607360922_farm-3.jpg',_binary ''),(2,'หมู่ 3 ต.แม่แรม อ.แม่ริม จ.เชียงใหม่','สุภาวดี','คำปัน','123546','1234567890','jane1','1792609204112_images (2).jpeg',_binary ''),(3,'หมู่ 5 ต.โป่งแยง อ.แม่ริม จ.เชียงใหม่','ธนกฤต','วงศ์คำ','123456','0843728832','jane2','1792607537169_ChatGPT Image 30 มี.ค. 2569 23_23_55.png',_binary ''),(4,'หมู่ 2 ต.ริมใต้ อ.แม่ริม จ.เชียงใหม่','กิตติพงษ์','แสงแก้ว','123456','1234567890','new','1792608661947_images (1).jpeg',_binary ''),(5,'หมู่ 4 ต.สันโป่ง อ.แม่ริม จ.เชียงใหม่','ณัฐวุฒิ','อินทร์แก้ว','123456','1234567890','baitong','1792610747897_images (5).jpeg',_binary ''),(6,'หมู่ 6 ต.ขี้เหล็ก อ.แม่ริม จ.เชียงใหม่','พัชราภรณ์','บุญมา','123456','1234567890','new2','1792618756785_images (1).jpeg',_binary ''),(7,'หมู่ 7 ต.ห้วยทราย อ.แม่ริม จ.เชียงใหม่','วิชัย','ศรีคำ','123456','0843728832','farmer4',NULL,_binary '\0'),(8,'หมู่ 2 ต.เหมืองแก้ว อ.แม่ริม จ.เชียงใหม่','อนุชา','คำหล้า','123456','1234567890','new_farmer','1783442179955_ChatGPT Image 30 มี.ค. 2569 23_23_55.png',_binary ''),(9,'หมู่ 3 ต.ดอนแก้ว อ.แม่ริม จ.เชียงใหม่','จิราพร','แก้วมณี','123456','0843728832','asdfasdf','1787857469226_farm-3.jpg',_binary ''),(10,'หมู่ 5 ต.ริมเหนือ อ.แม่ริม จ.เชียงใหม่','ศุภชัย','นันตา','123456','1234567890','new_farmer2','default-profile.png',_binary ''),(11,'หมู่ 4 ต.แม่สา อ.แม่ริม จ.เชียงใหม่','พรทิพย์','วงศ์ใหญ่','123456','0843728832','new123','default-profile.png',_binary ''),(12,'หมู่ 8 ต.บ้านโฮ่ง อ.บ้านโฮ่ง จ.ลำพูน','สมชาย','ใจดี','123456','1234567890','newfarmer123','1792581366789_ChatGPT Image 30 มี.ค. 2569 23_23_55.png',_binary ''),(13,'thailand','สมชาย','ใจดี','123456','0843728832','new_farmer_4','1793211833896_images (5).jpeg',_binary ''),(14,'1234567890','ฟหกฟหกasdas','ฟหกฟหก','asdasd','1234567890','asdfasdfasdas','default-profile.png',_binary '\0'),(15,'91/1 หมู่ 1 ต.ทุ่งหัวช้าง อ.ทุ่งหัวช้าง จ.ลำพูน','จันจิรา','ใจดี','123456','0841234567','Janjira123','default-profile.png',_binary '');
/*!40000 ALTER TABLE `farmer` ENABLE KEYS */;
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
