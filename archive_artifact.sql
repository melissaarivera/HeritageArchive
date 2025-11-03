-- MySQL dump 10.13  Distrib 8.0.34, for macos13 (arm64)
--
-- Host: localhost    Database: archive
-- ------------------------------------------------------
-- Server version	8.0.34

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
-- Table structure for table `artifact`
--

DROP TABLE IF EXISTS `artifact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artifact` (
  `artifact_id` int NOT NULL AUTO_INCREMENT,
  `artifact_type` varchar(100) DEFAULT NULL,
  `created_by` varchar(100) DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `creation_date` datetime(4) DEFAULT CURRENT_TIMESTAMP(4),
  `museum_id` int DEFAULT NULL,
  `library_id` int DEFAULT NULL,
  `archives_id` int DEFAULT NULL,
  PRIMARY KEY (`artifact_id`),
  KEY `key_foreign` (`museum_id`),
  KEY `key_foreign1` (`library_id`),
  KEY `key_foreign2` (`archives_id`),
  CONSTRAINT `key_foreign` FOREIGN KEY (`museum_id`) REFERENCES `museum` (`museum_id`),
  CONSTRAINT `key_foreign1` FOREIGN KEY (`library_id`) REFERENCES `library` (`library_id`),
  CONSTRAINT `key_foreign2` FOREIGN KEY (`archives_id`) REFERENCES `archives` (`archives_id`),
  CONSTRAINT `artifact_chk_1` CHECK ((`artifact_type` in (_utf8mb4'painting',_utf8mb4'book',_utf8mb4'object')))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artifact`
--

LOCK TABLES `artifact` WRITE;
/*!40000 ALTER TABLE `artifact` DISABLE KEYS */;
INSERT INTO `artifact` VALUES (1,'painting','Artist A','Beautiful landscape painting','2023-10-15 09:30:00.0000',1,NULL,NULL),(2,'book','Author B','Historical fiction novel','2023-11-20 14:45:00.0000',NULL,2,NULL),(3,'object','Creator C','Ancient artifact','2023-09-05 11:00:00.0000',NULL,NULL,3);
/*!40000 ALTER TABLE `artifact` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-12-06 16:04:01
