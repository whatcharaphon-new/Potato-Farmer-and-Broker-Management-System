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
-- Table structure for table `crop_monitoring`
--

DROP TABLE IF EXISTS `crop_monitoring`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crop_monitoring` (
  `monitoring_id` int(11) NOT NULL AUTO_INCREMENT,
  `field_condition` varchar(30) COLLATE utf8_unicode_ci DEFAULT NULL,
  `monitoring_date` date DEFAULT NULL,
  `note` varchar(500) COLLATE utf8_unicode_ci DEFAULT NULL,
  `week_number` int(11) NOT NULL,
  `register_id` int(11) NOT NULL,
  `problem_type` varchar(150) COLLATE utf8_unicode_ci DEFAULT NULL,
  `other_problem` varchar(150) COLLATE utf8_unicode_ci DEFAULT NULL,
  `broker_reply` varchar(1000) COLLATE utf8_unicode_ci DEFAULT NULL,
  `broker_reply_date` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`monitoring_id`),
  UNIQUE KEY `uk_monitoring_register_week` (`register_id`,`week_number`),
  CONSTRAINT `FKignu7rpsj8oyb452b0u0td8ne` FOREIGN KEY (`register_id`) REFERENCES `cycle_register` (`registerId`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crop_monitoring`
--

LOCK TABLES `crop_monitoring` WRITE;
/*!40000 ALTER TABLE `crop_monitoring` DISABLE KEYS */;
INSERT INTO `crop_monitoring` VALUES (16,'NORMAL','2026-10-07',NULL,1,39,'NONE',NULL,NULL,NULL),(17,'NORMAL','2026-10-09',NULL,1,40,'NONE',NULL,'ดดดดดด','2026-10-14 02:42:21.023776'),(18,'WET','2026-10-14','dsfsdf',2,40,'WILTING',NULL,NULL,NULL),(19,'WEED','2026-10-14','hhhh',2,39,'BACTERIAL_WILT',NULL,'เบิกสารเคมีเพิ่มเติม','2026-10-14 13:35:25.823232'),(20,'WEED','2026-10-22',NULL,1,42,'APHID',NULL,'ทำเรื่องเบิกสารกำจัดเพลี้ยอะซีทามิพริด','2026-10-22 02:29:23.551191'),(21,'DRY','2026-10-22',NULL,1,45,'LATE_BLIGHT',NULL,'เบิกสารป้องกันโรคใบไหม้','2026-10-22 02:33:26.885002'),(22,'NORMAL','2026-10-22',NULL,1,43,'BEETLE',NULL,'ทำเรื่องเบิกสารกำจัดหนอนอีมาเมกตินเบนโซเอต','2026-10-22 02:30:39.189427'),(23,'NORMAL','2026-10-22',NULL,2,43,'YELLOW_LEAF',NULL,'สารป้องกันโรคใบไหม้แมนโคเซบ','2026-10-22 02:31:33.846077'),(24,'DRY','2026-10-22',NULL,1,44,'WEED_PROBLEM',NULL,'เบิกสารกำจัดวัชพืช','2026-10-22 02:32:40.932477'),(25,'NORMAL','2026-10-22',NULL,1,46,'WILTING',NULL,'บำรุงลำต้นด้วยปุ๋ย','2026-10-22 02:34:59.169032'),(26,'DRY','2026-10-22',NULL,1,48,'WEED_PROBLEM',NULL,NULL,NULL),(27,'NORMAL','2026-10-22',NULL,1,49,'APHID',NULL,NULL,NULL);
/*!40000 ALTER TABLE `crop_monitoring` ENABLE KEYS */;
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
