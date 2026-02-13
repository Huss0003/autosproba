-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: car
-- ------------------------------------------------------
-- Server version	8.0.42

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `auto`
--

DROP TABLE IF EXISTS `auto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auto` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid` int NOT NULL,
  `szid` int NOT NULL,
  `üid` int NOT NULL,
  `eid` int NOT NULL,
  `évjárat` int NOT NULL,
  `ár` int NOT NULL,
  `futottkm` int NOT NULL,
  `hengerűrtartalom` int NOT NULL,
  `rendszam` varchar(20) COLLATE utf8mb4_hungarian_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rendszám` (`rendszam`),
  KEY `FK_auto_szid` (`szid`),
  KEY `FK_auto_üid` (`üid`),
  KEY `FK_auto_eid` (`eid`),
  KEY `FK_auto_tid` (`tid`),
  CONSTRAINT `FK_auto_szid` FOREIGN KEY (`szid`) REFERENCES `szín` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_auto_tid` FOREIGN KEY (`tid`) REFERENCES `típus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_auto_üid` FOREIGN KEY (`üid`) REFERENCES `üzemanyag` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auto`
--

LOCK TABLES `auto` WRITE;
/*!40000 ALTER TABLE `auto` DISABLE KEYS */;
INSERT INTO `auto` VALUES (1,3,1,1,1,2015,3500000,120000,1600,'ABC-123'),(2,7,2,2,2,2018,5200000,80000,2000,'DEF-234'),(3,15,3,3,3,2020,7800000,45000,2200,'GHI-345'),(4,1,4,4,4,2017,4100000,95000,1800,'JKL-456'),(5,19,5,1,5,2019,6900000,60000,2500,'MNO-567'),(6,6,2,2,3,2016,3300000,140000,1400,'PQR-678'),(7,12,3,3,4,2021,8900000,30000,3000,'STU-789'),(8,8,4,4,5,2014,2700000,160000,1600,'VWX-890'),(9,2,5,1,1,2013,2100000,180000,1300,'YZA-901'),(10,21,1,2,2,2022,10500000,15000,3500,'BCD-012'),(11,14,3,3,5,2018,5600000,75000,2000,'EFG-123'),(12,5,4,4,1,2015,3900000,110000,1700,'HIJ-234'),(13,11,5,1,2,2019,7200000,50000,2400,'KLM-345'),(14,9,1,2,3,2017,4500000,90000,1900,'NOP-456'),(15,18,2,3,4,2016,3700000,130000,1600,'QRS-567'),(16,8,4,4,2,2020,8100000,40000,2800,'TUV-678'),(17,1,5,1,3,2012,1900000,210000,1200,'WXY-789'),(18,19,1,2,4,2021,9300000,25000,3200,'ZAB-890'),(19,12,2,3,5,2018,6000000,70000,2100,'CDE-901'),(20,20,3,4,1,2014,2900000,170000,1500,'FGH-012'),(21,17,5,1,4,2019,7500000,55000,2600,'IJK-123'),(22,3,1,2,5,2017,4800000,88000,1800,'LMN-234'),(23,5,2,3,1,2016,3400000,125000,1600,'OPQ-345'),(24,16,3,4,2,2022,11200000,10000,4000,'RST-456'),(25,19,4,1,3,2015,3100000,145000,1400,'UVW-567'),(26,15,1,2,5,2013,2300000,175000,1300,'XYZ-678'),(27,4,2,3,1,2020,8200000,42000,2700,'AAA-789'),(28,2,3,4,2,2018,6100000,68000,2000,'BBB-890'),(29,8,4,1,3,2016,3600000,135000,1500,'CCC-901'),(30,3,5,2,4,2021,9700000,22000,3300,'DDD-012');
/*!40000 ALTER TABLE `auto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extrák`
--

DROP TABLE IF EXISTS `extrák`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extrák` (
  `id` int NOT NULL AUTO_INCREMENT,
  `exnev` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `exnev` (`exnev`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extrák`
--

LOCK TABLES `extrák` WRITE;
/*!40000 ALTER TABLE `extrák` DISABLE KEYS */;
INSERT INTO `extrák` VALUES (4,'ABS'),(1,'elektromos ablak'),(3,'fedélzeti computer'),(5,'klíma'),(2,'ülésfűtés');
/*!40000 ALTER TABLE `extrák` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kapcsolo`
--

DROP TABLE IF EXISTS `kapcsolo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kapcsolo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `aid` int NOT NULL,
  `eid` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_kapcsolo_aid` (`aid`),
  KEY `FK_kapcsolo_eid` (`eid`),
  CONSTRAINT `FK_kapcsolo_aid` FOREIGN KEY (`aid`) REFERENCES `auto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_kapcsolo_eid` FOREIGN KEY (`eid`) REFERENCES `extrák` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kapcsolo`
--

LOCK TABLES `kapcsolo` WRITE;
/*!40000 ALTER TABLE `kapcsolo` DISABLE KEYS */;
INSERT INTO `kapcsolo` VALUES (1,17,5),(2,6,1),(3,25,5),(4,16,5),(5,15,1),(6,10,4),(7,25,1),(8,6,3),(9,27,4),(10,2,3),(11,6,5),(12,24,3),(13,5,4),(14,13,2),(15,15,3),(16,7,1),(17,7,4),(18,27,3),(19,17,3),(20,9,3),(21,3,1),(22,11,5),(23,22,3),(24,1,1),(25,17,4),(26,25,3),(27,29,1),(28,10,2),(29,16,1),(30,26,4),(31,28,3),(32,2,2),(33,12,5),(34,10,5),(35,19,2),(36,7,5),(37,20,2),(38,5,5),(39,25,2),(40,17,2),(41,28,4),(42,19,4),(43,11,2),(44,11,1),(45,18,1),(46,8,1),(47,8,4),(48,21,1),(49,23,5),(50,12,3);
/*!40000 ALTER TABLE `kapcsolo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `mind`
--

DROP TABLE IF EXISTS `mind`;
/*!50001 DROP VIEW IF EXISTS `mind`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `mind` AS SELECT 
 1 AS `rendszam`,
 1 AS `markanev`,
 1 AS `tipusnev`,
 1 AS `ár`,
 1 AS `évjárat`,
 1 AS `futottkm`,
 1 AS `hengerűrtartalom`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `márka`
--

DROP TABLE IF EXISTS `márka`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `márka` (
  `id` int NOT NULL AUTO_INCREMENT,
  `markanev` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `markanev` (`markanev`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `márka`
--

LOCK TABLES `márka` WRITE;
/*!40000 ALTER TABLE `márka` DISABLE KEYS */;
INSERT INTO `márka` VALUES (4,'Ford'),(5,'Lada'),(1,'Opel'),(3,'Renault'),(2,'Suzuki');
/*!40000 ALTER TABLE `márka` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `szín`
--

DROP TABLE IF EXISTS `szín`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `szín` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sznev` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sznev` (`sznev`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `szín`
--

LOCK TABLES `szín` WRITE;
/*!40000 ALTER TABLE `szín` DISABLE KEYS */;
INSERT INTO `szín` VALUES (1,'kék'),(5,'lila'),(2,'piros'),(4,'sárga'),(3,'zöld');
/*!40000 ALTER TABLE `szín` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `típus`
--

DROP TABLE IF EXISTS `típus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `típus` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tipusnev` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci NOT NULL,
  `mid` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tipusnev` (`tipusnev`),
  KEY `FK_típus_mid` (`mid`),
  CONSTRAINT `FK_típus_mid` FOREIGN KEY (`mid`) REFERENCES `márka` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `típus`
--

LOCK TABLES `típus` WRITE;
/*!40000 ALTER TABLE `típus` DISABLE KEYS */;
INSERT INTO `típus` VALUES (1,'Corsa',1),(2,'Astra',1),(3,'Insignia',1),(4,'Vectra',1),(5,'Zafira',1),(6,'Swift',2),(7,'Vitara',2),(8,'SX4',2),(9,'Ignis',2),(10,'Clio',3),(11,'Megane',3),(12,'Laguna',3),(13,'Twingo',3),(14,'Scenic',3),(15,'Focus',4),(16,'Fiesta',4),(17,'Mondeo',4),(18,'Mustang',4),(19,'Niva',5),(20,'2107',5),(21,'Vesta',5);
/*!40000 ALTER TABLE `típus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `üzemanyag`
--

DROP TABLE IF EXISTS `üzemanyag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `üzemanyag` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ünev` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ünev` (`ünev`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `üzemanyag`
--

LOCK TABLES `üzemanyag` WRITE;
/*!40000 ALTER TABLE `üzemanyag` DISABLE KEYS */;
INSERT INTO `üzemanyag` VALUES (1,'benzin'),(2,'dízel'),(3,'elektromos'),(4,'LPG');
/*!40000 ALTER TABLE `üzemanyag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `mind`
--

/*!50001 DROP VIEW IF EXISTS `mind`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `mind` AS select `auto`.`rendszam` AS `rendszam`,`márka`.`markanev` AS `markanev`,`típus`.`tipusnev` AS `tipusnev`,`auto`.`ár` AS `ár`,`auto`.`évjárat` AS `évjárat`,`auto`.`futottkm` AS `futottkm`,`auto`.`hengerűrtartalom` AS `hengerűrtartalom` from ((`auto` join `típus` on((`auto`.`tid` = `típus`.`id`))) join `márka` on((`típus`.`mid` = `márka`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-12 15:00:41
