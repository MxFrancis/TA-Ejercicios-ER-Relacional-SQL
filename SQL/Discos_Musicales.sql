-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: Discos_Musicales
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `Cancion`
--

DROP TABLE IF EXISTS `Cancion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cancion` (
  `id_cancion` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  PRIMARY KEY (`id_cancion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cancion`
--

LOCK TABLES `Cancion` WRITE;
/*!40000 ALTER TABLE `Cancion` DISABLE KEYS */;
/*!40000 ALTER TABLE `Cancion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cancion_Disco`
--

DROP TABLE IF EXISTS `Cancion_Disco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cancion_Disco` (
  `id_disco` int NOT NULL,
  `id_cancion` int NOT NULL,
  `posicion` int NOT NULL,
  PRIMARY KEY (`id_disco`,`id_cancion`),
  UNIQUE KEY `id_disco` (`id_disco`,`posicion`),
  KEY `id_cancion` (`id_cancion`),
  CONSTRAINT `Cancion_Disco_ibfk_1` FOREIGN KEY (`id_disco`) REFERENCES `Disco` (`id_disco`),
  CONSTRAINT `Cancion_Disco_ibfk_2` FOREIGN KEY (`id_cancion`) REFERENCES `Cancion` (`id_cancion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cancion_Disco`
--

LOCK TABLES `Cancion_Disco` WRITE;
/*!40000 ALTER TABLE `Cancion_Disco` DISABLE KEYS */;
/*!40000 ALTER TABLE `Cancion_Disco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cantante`
--

DROP TABLE IF EXISTS `Cantante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cantante` (
  `id_cantante` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `pais` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_cantante`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cantante`
--

LOCK TABLES `Cantante` WRITE;
/*!40000 ALTER TABLE `Cantante` DISABLE KEYS */;
/*!40000 ALTER TABLE `Cantante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Disco`
--

DROP TABLE IF EXISTS `Disco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Disco` (
  `id_disco` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `id_genero` int NOT NULL,
  `id_cantante` int NOT NULL,
  PRIMARY KEY (`id_disco`),
  KEY `id_genero` (`id_genero`),
  KEY `id_cantante` (`id_cantante`),
  CONSTRAINT `Disco_ibfk_1` FOREIGN KEY (`id_genero`) REFERENCES `Genero_Musical` (`id_genero`),
  CONSTRAINT `Disco_ibfk_2` FOREIGN KEY (`id_cantante`) REFERENCES `Cantante` (`id_cantante`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Disco`
--

LOCK TABLES `Disco` WRITE;
/*!40000 ALTER TABLE `Disco` DISABLE KEYS */;
/*!40000 ALTER TABLE `Disco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Genero_Musical`
--

DROP TABLE IF EXISTS `Genero_Musical`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Genero_Musical` (
  `id_genero` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_genero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Genero_Musical`
--

LOCK TABLES `Genero_Musical` WRITE;
/*!40000 ALTER TABLE `Genero_Musical` DISABLE KEYS */;
/*!40000 ALTER TABLE `Genero_Musical` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-25 22:35:37
