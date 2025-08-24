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
-- Table structure for table `vacaciones`
--

DROP TABLE IF EXISTS `vacaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vacaciones` (
  `id_vacacion` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `dias_solicitados` int DEFAULT NULL,
  `motivo` text,
  `estatus` varchar(20) DEFAULT NULL,
  `id_aprobador` int DEFAULT NULL,
  PRIMARY KEY (`id_vacacion`),
  KEY `id_empleado` (`id_empleado`),
  KEY `id_aprobador` (`id_aprobador`),
  CONSTRAINT `vacaciones_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vacaciones`
--

LOCK TABLES `vacaciones` WRITE;
/*!40000 ALTER TABLE `vacaciones` DISABLE KEYS */;
INSERT INTO `vacaciones` VALUES (1,1,'2023-12-01','2023-12-10',10,'Vacaciones anuales','Aprobado',5),(2,2,'2023-11-15','2023-11-20',5,'Viaje familiar','Pendiente',5),(3,3,'2023-07-01','2023-07-10',10,'Descanso','Aprobado',1),(4,4,'2023-08-05','2023-08-12',7,'Viaje','Aprobado',1),(5,5,'2023-09-01','2023-09-07',7,'Vacaciones','Pendiente',2),(6,6,'2023-06-10','2023-06-15',5,'Descanso','Aprobado',3),(7,7,'2023-10-05','2023-10-12',7,'Familia','Aprobado',3),(8,8,'2023-12-15','2023-12-22',7,'Vacaciones','Pendiente',4),(9,9,'2023-11-01','2023-11-08',7,'Descanso','Aprobado',4),(10,10,'2023-07-20','2023-07-25',5,'Viaje','Aprobado',5),(11,11,'2023-08-10','2023-08-17',7,'Familia','Pendiente',6),(12,12,'2023-09-15','2023-09-22',7,'Vacaciones','Aprobado',6),(13,13,'2023-06-01','2023-06-08',7,'Descanso','Aprobado',7),(14,14,'2023-05-05','2023-05-12',7,'Vacaciones','Pendiente',7),(15,15,'2023-10-10','2023-10-17',7,'Viaje','Aprobado',8);
/*!40000 ALTER TABLE `vacaciones` ENABLE KEYS */;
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
