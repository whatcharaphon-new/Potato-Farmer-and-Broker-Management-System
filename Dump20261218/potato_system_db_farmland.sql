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
-- Table structure for table `farmland`
--

DROP TABLE IF EXISTS `farmland`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmland` (
  `landId` int(11) NOT NULL AUTO_INCREMENT,
  `location` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `ngan` decimal(4,2) NOT NULL,
  `rai` decimal(6,2) NOT NULL,
  `squreWah` decimal(6,2) NOT NULL,
  `titleDeedImagePath` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `titleDeedNo` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `titleDeedBackImagePath` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`landId`),
  KEY `FKktvjt18h0n9iwpk8peknl5lfy` (`farmer_id`),
  CONSTRAINT `FKktvjt18h0n9iwpk8peknl5lfy` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmerId`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmland`
--

LOCK TABLES `farmland` WRITE;
/*!40000 ALTER TABLE `farmland` DISABLE KEYS */;
INSERT INTO `farmland` VALUES (1,'1',1.00,1.00,1.00,'1781527965128_farm_image.avif','1',1,NULL,NULL),(2,'1',1.00,1.00,1.00,'1781527965189_farm_image.avif','1',1,NULL,NULL),(3,'1',1.00,1.00,1.00,'1781712807153_1781527965128_farm_image.avif','1',2,NULL,NULL),(4,'1',1.00,1.00,1.00,'1781712807258_1781527965128_farm_image.avif','1',2,NULL,NULL),(5,'1',1.00,1.00,1.00,'1781805597047_farm_image.avif','1',3,NULL,NULL),(6,'1',1.00,1.00,1.00,'1781805597117_ChatGPT Image 30 มี.ค. 2569 23_23_55.png','1',3,NULL,NULL),(7,'1',1.00,1.00,1.00,'1782327946485_farm_image.avif','1',4,NULL,NULL),(8,'dd',2.00,2.00,2.00,'1782880055335_coffee2.webp','002',5,NULL,NULL),(9,'1',1.00,1.00,1.00,'1782880511024_coffee1.JPG','1',6,NULL,NULL),(10,'1',1.00,1.00,1.00,'1782880511052_coffee2.webp','1',6,NULL,NULL),(11,'01',2.00,4.00,2.00,'1782886900530_black_tea.webp','002',7,NULL,NULL),(12,'jj',5.00,4.00,2.00,'1782886900611_greem_tea.webp','001',7,NULL,NULL),(13,'1',1.00,1.00,1.00,'1783450218328_front_ChatGPT Image 30 มี.ค. 2569 23_23_55.png','1',8,'1783450218339_back_ChatGPT Image 30 มี.ค. 2569 23_23_55.png',NULL),(14,'1',1.00,1.00,1.00,'1783450218412_front_ดีไซน์ที่ยังไม่ได้ตั้งชื่อ (3).png','1',8,'1783450218422_back_asldjf.png',NULL),(15,'chaingmai',4.00,1.00,2.00,'1783493686707_front_Gemini_Generated_Image_u9yliju9yliju9yl.png','001',9,'1783493686728_back_ChatGPT Image 30 มี.ค. 2569 23_23_55.png',NULL),(16,'thialand',2.00,2.00,4.00,'1783493686818_front_ดีไซน์ที่ยังไม่ได้ตั้งชื่อ (3).png','002',9,'1783493686828_back_8bc7ec46-6edb-4381-a28d-a50fbad0ffe5.jpeg',NULL),(17,'ddd',2.00,1.00,3.00,'1784665252819_front_ChatGPT Image 15 ก.ค. 2569 02_23_17.png','ddd',9,'1784665252852_back_farm-4.jpg',NULL),(18,'dd',1.00,1.00,1.00,'1784665252909_front_ChatGPT Image 15 ก.ค. 2569 02_23_17.png','fff',9,'1784665252919_back_ChatGPT Image 30 มี.ค. 2569 23_23_55.png',NULL),(19,'11',1.00,1.00,1.00,'1784666028199_front_Gemini_Generated_Image_u9yliju9yliju9yl.png','11',9,'1784666028212_back_farm-4.jpg',NULL),(20,'1',1.00,1.00,1.00,'1784692521322_front_farm-3.jpg','1',10,'1784692521339_back_Gemini_Generated_Image_u9yliju9yliju9yl.png',NULL),(21,'gg',1.00,1.00,1.00,'1784699476811_front_farm-3.jpg','gg',11,'1784699476835_back_farm-3.jpg',NULL),(22,'กก',0.00,1.00,0.00,'1786383950532_front_ChatGPT Image 15 ก.ค. 2569 02_23_17.png','กก',9,'1786383950563_back_ChatGPT Image 29 ก.ค. 2569 22_19_17.png',NULL),(23,'ss',0.00,2.00,0.00,'1786468638551_front_ChatGPT Image 15 ก.ค. 2569 02_23_17.png','ss',9,'1786468638595_back_ChatGPT Image 29 ก.ค. 2569 22_19_17.png',NULL),(24,'ไทย',0.00,1.00,0.00,'1786511803502_front_ChatGPT Image 15 ก.ค. 2569 02_23_17.png','12',9,'1786511803518_back_farm-3.jpg',NULL),(25,'ดด',0.00,1.00,0.00,'1786511872804_front_ChatGPT Image 30 มี.ค. 2569 23_23_55.png','สส',9,'1786511872813_back_screencapture-figma-make-pvphlNUnWxDihMtjR91vU8-Login-and-Register-Mockup-2026-03-31-22_04_18.png',NULL),(26,'เชียงใหม่',0.00,2.00,0.00,'1787245105828_front_screencapture-localhost-8085-2026-08-20-20_28_34.png','นส.3 ก 123456',9,'1787245105846_back_screencapture-localhost-8085-farmer-home-2026-08-20-20_53_26.png',NULL),(27,'เช่น หมู่ 5 ต.บ้านใหม่ อ.แม่ริม จ.เชียงใหม่',0.00,4.00,0.00,'1787854060654_front_screencapture-192-168-0-2-3000-2026-08-03-16_13_08.png','น.ส.ก 12345',9,'1787854060679_back_screencapture-192-168-0-2-3000-2026-08-03-16_13_49.png',NULL),(28,'เช่น หมู่ 5 ต.บ้านใหม่ อ.แม่ริม จ.เชียงใหม่',3.00,2.00,0.00,'1787854060761_front_screencapture-192-168-0-2-3000-2026-08-03-16_13_49.png','น.ส.ก 12345',9,'1787854060775_back_screencapture-192-168-0-2-3000-cameras-2026-08-03-16_12_52.png',NULL),(29,'หมู่ 5 ต.บ้านใหม่ อ.แม่ริม จ.เชียงใหม่',0.00,4.00,0.00,'1787856957087_front_screencapture-localhost-8085-2026-08-20-20_28_34.png','น.ส.ก 123456',9,'1787856957114_back_screencapture-localhost-8085-farmer-home-2026-08-20-20_53_26.png',NULL),(30,'หมู่ 5 ต.บ้านใหม่ อ.แม่ริม จ.เชียงใหม่',0.00,2.00,0.00,'1787856957226_front_screencapture-localhost-8085-farmer-home-2026-08-20-20_53_26.png','น.ส.ก 123457',9,'1787856957240_back_screencapture-localhost-8085-2026-08-20-20_28_34.png',NULL),(31,'หมู่ 5 ต.บ้านใหม่ อ.แม่ริม จ.เชียงใหม่',0.00,5.00,0.00,'1787858195592_front_screencapture-localhost-8085-farmer-home-2026-08-20-20_53_26.png','น.ส.ก 123456',9,'1787858195605_back_screencapture-localhost-8085-2026-08-20-20_28_34.png',NULL),(32,'hhh',0.00,7.00,0.00,'1788373013329_front_screencapture-192-168-0-2-3000-2026-08-03-16_13_08.png','hhh',9,'1788373013347_back_screencapture-192-168-0-2-3000-2026-08-03-16_13_49.png',NULL),(33,'land location 1',0.00,5.00,0.00,'1788490057629_front_Gemini_Generated_Image_u9yliju9yliju9yl.png','land_deed_1',9,'1788490057652_back_screencapture-192-168-0-2-3000-irrigation-2026-08-03-16_14_49.png',NULL),(34,'land_loaction',2.00,5.00,0.00,'1788490255024_front_screencapture-192-168-0-2-3000-2026-08-03-16_13_49.png','land_deed_id',9,'1788490255038_back_screencapture-192-168-0-2-3000-2026-08-03-16_13_49.png',NULL),(35,'hh',3.00,1.00,0.00,'1789064178690_front_screencapture-192-168-0-2-3000-insights-2026-08-03-16_15_10.png','hh',9,'1789064178700_back_screencapture-192-168-0-2-3000-2026-08-03-16_13_49.png',NULL),(36,'jj',3.00,4.00,0.00,'1789066093529_front_www.figma.com_make_pvphlNUnWxDihMtjR91vU8_Login-and-Register-Mockup_p=f&t=EckF1mGl0KCDcGpX-0&fullscreen=1 (1).png','่่jj',9,'1789066093545_back_Gemini_Generated_Image_u9yliju9yliju9yl.png',NULL),(37,'255',0.00,5.00,0.00,'1790190531054_front_screencapture-localhost-8085-farmer-home-2026-09-13-06_36_10.png','255',9,'1790190531103_back_screencapture-localhost-8085-farmer-home-2026-09-24-01_45_01.png',NULL),(38,'หมู่ 5 ต.ทุ่งหัวช้าง อ.ทุ่งหัวช้าง จ.ลำพูน  ',0.00,1.00,0.00,'1792586720506_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ.png','น.ส ก123',12,'1792586720514_back_สารบัญจดทะเบียนเอกสารที่ดิน.png',NULL),(39,'หมู่ 1 ต.สะลวง อ.แม่ริม จ.เชียงใหม่',0.00,1.00,0.00,'1792607324058_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','น.ส. ก.123456',1,'1792607324081_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(40,'หมู่ 1 ต.สะลวง อ.แม่ริม จ.เชียงใหม่',0.00,2.00,0.00,'1792607497858_front_สารบัญจดทะเบียนเอกสารที่ดิน (1).png','น.ส. ก.123457',2,'1792607497859_back_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png',NULL),(41,'หมู่ 1 ต.สะลวง อ.แม่ริม จ.เชียงใหม่',0.00,1.00,0.00,'1792607497892_front_สารบัญจดทะเบียนเอกสารที่ดิน (1).png','น.ส. ก.123458',2,'1792607497893_back_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png',NULL),(42,'หมู่ 1 ต.สะลวง อ.แม่ริม จ.เชียงใหม่',0.00,1.00,0.00,'1792607578620_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','น.ส. ก.123459',3,'1792607578622_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(43,'หมู่ 1 ต.สะลวง อ.แม่ริม จ.เชียงใหม่',0.00,1.00,0.00,'1792607616376_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','น.ส. ก.123450',4,'1792607616377_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(44,'หมู่ 1 ต.สะลวง อ.แม่ริม จ.เชียงใหม่',0.00,2.00,0.00,'1792607669463_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','น.ส. ก.1234',5,'1792607669465_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(45,'กกก',0.00,2.00,0.00,'1792617749950_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','กกก',9,'1792617749953_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(46,'หมู่ 4 ต.สันโป่ง อ.แม่ริม จ.เชียงใหม่',0.00,2.00,0.00,'1792618801620_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','น.ส. ก.2456',6,'1792618801622_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(47,'หมู่ 1 ทุ่งหัวช้าง จ.ลำพูน',0.00,2.00,0.00,'1792642417761_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','นส. ก.123456',6,'1792642417779_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(48,'หมู่ 1 ทุ่งหัวช้าง จ.ลำพูน',5.00,2.00,101.00,'1792642417865_front_โฉนดที่ดินไทยพร้อมแผนที่และตราครุฑ (1) (1).png','นส. ก.12345',6,'1792642417868_back_สารบัญจดทะเบียนเอกสารที่ดิน (1).png',NULL),(49,'123',3.00,4.00,50.00,'08df61cc-7b68-4938-a3e3-d136c79c5b34.png','132',13,'fc37d480-77ff-4fc9-813d-d25f1077a391.png',NULL),(50,'หมู่ 5 ต.ริมเหนือ อ.แม่ริม จ.เชียงใหม่',0.00,2.00,0.00,'d422a3d5-cf75-4efb-b5dc-e287120333af.png','นส. ก.123',13,'bcb97c18-69dd-4884-b8e2-42531f740752.png',NULL),(51,'หมู่ 5 ต.ริมเหนือ อ.แม่ริม จ.เชียงใหม่',0.00,2.00,0.00,'1686d157-7808-49a7-8676-9a5cc57146bc.png','นส. ก.1234',13,'b09594fa-a401-4328-9ef1-961ecda561ce.png',NULL),(52,'หมู่ 5 ต.ริมเหนือ อ.แม่ริม จ.เชียงใหม่',3.00,1.00,49.99,'f51e000a-7964-4ef3-9252-ac6cf7698459.png','น.ส.3ก 123',13,'aded2ec4-6eb2-4ec9-89b3-9ccbe2a85b3f.png','2026-11-02 20:29:49.967087'),(53,'หมู่ 5 ต.ริมเหนือ อ.แม่ริม จ.เชียงใหม่',3.00,2.00,50.00,'eece9cc1-d26b-42c9-8d12-0b570496201c.png','23112547',15,'58fbb34b-dae9-417e-8474-2f68b2b84996.png','2026-11-03 10:03:54.636147'),(54,'หมู่ 5 ต.ริมเหนือ อ.แม่ริม จ.เชียงใหม่',2.00,1.00,0.00,'fdfdde8e-fb8d-4676-9ec7-2a8effe06026.png','1234567890',15,'7ee8128f-c2ef-4f12-aaf3-aa7ff6755711.png','2026-11-03 10:04:50.164257');
/*!40000 ALTER TABLE `farmland` ENABLE KEYS */;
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
