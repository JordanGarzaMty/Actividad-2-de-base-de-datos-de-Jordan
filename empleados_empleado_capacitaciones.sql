-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 132.0.0.1    Database: empleados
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
-- Table structure for table `empleado_capacitaciones`
--

DROP TABLE IF EXISTS `empleado_capacitaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleado_capacitaciones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int DEFAULT NULL,
  `id_capacitacion` int DEFAULT NULL,
  `fecha_inscripcion` date DEFAULT NULL,
  `estatus_participacion` varchar(20) DEFAULT NULL,
  `calificacion` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_empleado` (`id_empleado`),
  KEY `id_capacitacion` (`id_capacitacion`),
  CONSTRAINT `empleado_capacitaciones_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`),
  CONSTRAINT `empleado_capacitaciones_ibfk_2` FOREIGN KEY (`id_capacitacion`) REFERENCES `capacitaciones` (`id_capacitacion`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado_capacitaciones`
--

LOCK TABLES `empleado_capacitaciones` WRITE;
/*!40000 ALTER TABLE `empleado_capacitaciones` DISABLE KEYS */;
INSERT INTO `empleado_capacitaciones` VALUES (1,1,1,'2023-03-05','Completado',95.50),(2,2,2,'2023-06-10','En curso',NULL),(3,3,3,'2023-05-10','Completado',88.00),(4,4,4,'2023-07-12','Completado',92.00),(5,5,5,'2023-08-03','En curso',NULL),(6,6,6,'2023-04-20','Completado',90.00),(7,7,7,'2023-02-05','Completado',85.00),(8,8,8,'2023-09-15','En curso',NULL),(9,9,9,'2023-01-25','Completado',93.50),(10,10,10,'2023-03-22','Completado',89.00),(11,11,11,'2023-05-12','Completado',91.00),(12,12,12,'2023-06-18','En curso',NULL),(13,13,13,'2023-04-30','Completado',87.50),(14,14,14,'2023-07-01','Completado',94.00),(15,15,15,'2023-08-12','En curso',NULL);
/*!40000 ALTER TABLE `empleado_capacitaciones` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-23 19:39:02
