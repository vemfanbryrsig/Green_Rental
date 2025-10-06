-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: green_rental
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `anställd`
--

DROP TABLE IF EXISTS `anställd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `anställd` (
  `Namn` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `anställdId` int NOT NULL,
  `stationsId` int DEFAULT NULL,
  `telefonNrid` int DEFAULT NULL,
  PRIMARY KEY (`anställdId`),
  KEY `stationsId` (`stationsId`),
  CONSTRAINT `anställd_ibfk_1` FOREIGN KEY (`stationsId`) REFERENCES `station` (`stationsId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `anställd`
--

LOCK TABLES `anställd` WRITE;
/*!40000 ALTER TABLE `anställd` DISABLE KEYS */;
INSERT INTO `anställd` VALUES ('Anna Svensson',1,1,4),('Erik Johansson',2,2,5),('Maria Nilsson',3,3,6);
/*!40000 ALTER TABLE `anställd` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bokning`
--

DROP TABLE IF EXISTS `bokning`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bokning` (
  `stationsId` int DEFAULT NULL,
  `datum` date DEFAULT NULL,
  `kundId` int DEFAULT NULL,
  `bokningsId` int NOT NULL,
  `erbjudandeId` int DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`bokningsId`),
  KEY `kundId` (`kundId`),
  KEY `stationsId` (`stationsId`),
  KEY `erbjudandeId` (`erbjudandeId`),
  CONSTRAINT `bokning_ibfk_1` FOREIGN KEY (`kundId`) REFERENCES `kund` (`kundId`),
  CONSTRAINT `bokning_ibfk_2` FOREIGN KEY (`stationsId`) REFERENCES `station` (`stationsId`),
  CONSTRAINT `bokning_ibfk_3` FOREIGN KEY (`erbjudandeId`) REFERENCES `erbjudande` (`erbjudandeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bokning`
--

LOCK TABLES `bokning` WRITE;
/*!40000 ALTER TABLE `bokning` DISABLE KEYS */;
/*!40000 ALTER TABLE `bokning` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bokningsfordon`
--

DROP TABLE IF EXISTS `bokningsfordon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bokningsfordon` (
  `bokningsId` int NOT NULL,
  `fordonsid` int NOT NULL,
  PRIMARY KEY (`bokningsId`,`fordonsid`),
  KEY `fordonsid` (`fordonsid`),
  CONSTRAINT `bokningsfordon_ibfk_1` FOREIGN KEY (`bokningsId`) REFERENCES `bokning` (`bokningsId`),
  CONSTRAINT `bokningsfordon_ibfk_2` FOREIGN KEY (`fordonsid`) REFERENCES `fordon` (`fordonsId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bokningsfordon`
--

LOCK TABLES `bokningsfordon` WRITE;
/*!40000 ALTER TABLE `bokningsfordon` DISABLE KEYS */;
/*!40000 ALTER TABLE `bokningsfordon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `erbjudande`
--

DROP TABLE IF EXISTS `erbjudande`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `erbjudande` (
  `erbjudandeId` int NOT NULL,
  `startDatum` date DEFAULT NULL,
  `slutDatum` date DEFAULT NULL,
  PRIMARY KEY (`erbjudandeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `erbjudande`
--

LOCK TABLES `erbjudande` WRITE;
/*!40000 ALTER TABLE `erbjudande` DISABLE KEYS */;
/*!40000 ALTER TABLE `erbjudande` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faktura`
--

DROP TABLE IF EXISTS `faktura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faktura` (
  `kundId` int DEFAULT NULL,
  `bokningsId` int DEFAULT NULL,
  `fakturaNr` int NOT NULL,
  `pris` int DEFAULT NULL,
  PRIMARY KEY (`fakturaNr`),
  KEY `kundId` (`kundId`),
  CONSTRAINT `faktura_ibfk_1` FOREIGN KEY (`kundId`) REFERENCES `kund` (`kundId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faktura`
--

LOCK TABLES `faktura` WRITE;
/*!40000 ALTER TABLE `faktura` DISABLE KEYS */;
INSERT INTO `faktura` VALUES (1,1,1001,1200),(2,2,1002,950),(3,3,1003,2200);
/*!40000 ALTER TABLE `faktura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fkontroll`
--

DROP TABLE IF EXISTS `fkontroll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fkontroll` (
  `anställdId` int DEFAULT NULL,
  `resultat` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `kontrollId` int NOT NULL,
  `datum` date DEFAULT NULL,
  `mätarställning` int DEFAULT NULL,
  `fordonsId` int DEFAULT NULL,
  PRIMARY KEY (`kontrollId`),
  KEY `anställdId` (`anställdId`),
  KEY `fordonsId` (`fordonsId`),
  CONSTRAINT `fkontroll_ibfk_1` FOREIGN KEY (`anställdId`) REFERENCES `anställd` (`anställdId`),
  CONSTRAINT `fkontroll_ibfk_2` FOREIGN KEY (`fordonsId`) REFERENCES `fordon` (`fordonsId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fkontroll`
--

LOCK TABLES `fkontroll` WRITE;
/*!40000 ALTER TABLE `fkontroll` DISABLE KEYS */;
INSERT INTO `fkontroll` VALUES (1,'Godkänd',1,'2025-09-29',15000,1),(2,'Underkänd - bromsar',2,'2025-09-25',23000,4),(3,'Godkänd',3,'2025-09-30',11000,3);
/*!40000 ALTER TABLE `fkontroll` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fordon`
--

DROP TABLE IF EXISTS `fordon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fordon` (
  `stationsId` int DEFAULT NULL,
  `regNr` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `chassiNr` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `typId` int DEFAULT NULL,
  `fordonsId` int NOT NULL,
  `fordonStatus` varchar(20) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`fordonsId`),
  KEY `stationsId` (`stationsId`),
  KEY `AK` (`regNr`,`chassiNr`),
  CONSTRAINT `fordon_ibfk_1` FOREIGN KEY (`stationsId`) REFERENCES `station` (`stationsId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fordon`
--

LOCK TABLES `fordon` WRITE;
/*!40000 ALTER TABLE `fordon` DISABLE KEYS */;
INSERT INTO `fordon` VALUES (1,'ABC123','CHS001',1,1,'Tillgänglig'),(1,'DEF456','CHS002',2,2,'Uthyrd'),(2,'GHI789','CHS003',3,3,'Tillgänglig'),(3,'JKL321','CHS004',2,4,'Underhåll');
/*!40000 ALTER TABLE `fordon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fordonstyp`
--

DROP TABLE IF EXISTS `fordonstyp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fordonstyp` (
  `typId` int NOT NULL,
  `typNamn` varchar(20) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`typId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fordonstyp`
--

LOCK TABLES `fordonstyp` WRITE;
/*!40000 ALTER TABLE `fordonstyp` DISABLE KEYS */;
/*!40000 ALTER TABLE `fordonstyp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kund`
--

DROP TABLE IF EXISTS `kund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kund` (
  `kundId` int NOT NULL,
  `Namn` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `företagsNamn` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `kundTyp` varchar(20) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `organisationsNr` int DEFAULT NULL,
  `telefonNrId` int DEFAULT NULL,
  PRIMARY KEY (`kundId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kund`
--

LOCK TABLES `kund` WRITE;
/*!40000 ALTER TABLE `kund` DISABLE KEYS */;
INSERT INTO `kund` VALUES (1,'Karin Berg',NULL,'Privat',NULL,1),(2,'Anders Olsson',NULL,'Privat',NULL,2),(3,'EcoCorp AB','EcoCorp AB','Företag',556789321,3);
/*!40000 ALTER TABLE `kund` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `station`
--

DROP TABLE IF EXISTS `station`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `station` (
  `stad` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `Adress` varchar(50) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  `stationsId` int NOT NULL,
  `telefonNrid` int DEFAULT NULL,
  PRIMARY KEY (`stationsId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `station`
--

LOCK TABLES `station` WRITE;
/*!40000 ALTER TABLE `station` DISABLE KEYS */;
INSERT INTO `station` VALUES ('Stockholm','Sveavägen 12',1,1),('Göteborg','Avenyn 45',2,2),('Malmö','Storgatan 7',3,3);
/*!40000 ALTER TABLE `station` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telefonnr`
--

DROP TABLE IF EXISTS `telefonnr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telefonnr` (
  `telefonNrId` int NOT NULL,
  `telefonNr` varchar(20) COLLATE utf8mb4_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`telefonNrId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telefonnr`
--

LOCK TABLES `telefonnr` WRITE;
/*!40000 ALTER TABLE `telefonnr` DISABLE KEYS */;
INSERT INTO `telefonnr` VALUES (1,'0701234567'),(2,'0707654321');
/*!40000 ALTER TABLE `telefonnr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `åtgärd`
--

DROP TABLE IF EXISTS `åtgärd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `åtgärd` (
  `ÅtgärdsId` int NOT NULL,
  `anställdId` int DEFAULT NULL,
  `kontrollId` int DEFAULT NULL,
  `datumFixad` date DEFAULT NULL,
  PRIMARY KEY (`ÅtgärdsId`),
  KEY `anställdId` (`anställdId`),
  KEY `kontrollId` (`kontrollId`),
  CONSTRAINT `åtgärd_ibfk_1` FOREIGN KEY (`anställdId`) REFERENCES `anställd` (`anställdId`),
  CONSTRAINT `åtgärd_ibfk_2` FOREIGN KEY (`kontrollId`) REFERENCES `fkontroll` (`kontrollId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `åtgärd`
--

LOCK TABLES `åtgärd` WRITE;
/*!40000 ALTER TABLE `åtgärd` DISABLE KEYS */;
/*!40000 ALTER TABLE `åtgärd` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-06 13:08:09
