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
-- Table structure for table `evaluaciones`
--

DROP TABLE IF EXISTS `evaluaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evaluaciones` (
  `id_evaluacion` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int DEFAULT NULL,
  `id_evaluador` int DEFAULT NULL,
  `fecha_evaluacion` date DEFAULT NULL,
  `periodo_ano` int DEFAULT NULL,
  `puntuacion_total` decimal(5,2) DEFAULT NULL,
  `comentarios` text,
  `objetivos_cumplidos` text,
  `areas_mejora` text,
  `recomendaciones` text,
  PRIMARY KEY (`id_evaluacion`),
  KEY `id_empleado` (`id_empleado`),
  KEY `id_evaluador` (`id_evaluador`),
  CONSTRAINT `evaluaciones_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluaciones`
--

LOCK TABLES `evaluaciones` WRITE;
/*!40000 ALTER TABLE `evaluaciones` DISABLE KEYS */;
INSERT INTO `evaluaciones` VALUES (1,1,3,'2023-07-15',2023,88.50,'Buen desempeño general','Cumplió metas trimestrales','Mejorar puntualidad','Participar en más proyectos'),(2,2,4,'2023-07-16',2023,90.00,'Excelente desempeño','Alcanzó objetivos clave','Delegar tareas','Capacitación avanzada'),(3,3,5,'2023-07-17',2023,75.00,'Necesita mejorar','Cumplió parcialmente','Comunicación','Mentoría'),(4,4,1,'2023-07-18',2023,82.00,'Buen desempeño','Cumplió objetivos','Gestión de tiempo','Curso de organización'),(5,5,2,'2023-07-19',2023,95.00,'Excelente','Superó metas','Nada','Mantener desempeño'),(6,6,3,'2023-07-20',2023,78.00,'Promedio','Cumplió parcialmente','Proactividad','Coaching'),(7,7,4,'2023-07-21',2023,88.00,'Buen desempeño','Objetivos cumplidos','Puntualidad','Capacitación en liderazgo'),(8,8,5,'2023-07-22',2023,92.00,'Muy bien','Cumplió todas metas','Delegación','Mentoría de proyectos'),(9,9,1,'2023-07-23',2023,80.00,'Aceptable','Parcialmente cumplido','Comunicación','Curso de comunicación'),(10,10,2,'2023-07-24',2023,85.00,'Bien','Metas cumplidas','Organización','Plan de mejora'),(11,11,3,'2023-07-25',2023,90.00,'Muy buen desempeño','Superó metas','Delegación','Capacitación en liderazgo'),(12,12,4,'2023-07-26',2023,87.00,'Buen desempeño','Cumplió objetivos','Proactividad','Mentoría'),(13,13,5,'2023-07-27',2023,76.00,'Regular','Cumplió parcialmente','Comunicación','Curso de comunicación'),(14,14,1,'2023-07-28',2023,94.00,'Excelente','Metas superadas','Nada','Mantener desempeño'),(15,15,2,'2023-07-29',2023,89.00,'Muy bien','Objetivos cumplidos','Puntualidad','Capacitación adicional');
/*!40000 ALTER TABLE `evaluaciones` ENABLE KEYS */;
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
