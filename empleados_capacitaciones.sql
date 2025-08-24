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
-- Table structure for table `capacitaciones`
--

DROP TABLE IF EXISTS `capacitaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `capacitaciones` (
  `id_capacitacion` int NOT NULL AUTO_INCREMENT,
  `nombre_curso` varchar(100) DEFAULT NULL,
  `descripcion` text,
  `proveedor` varchar(100) DEFAULT NULL,
  `duracion_horas` int DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `modalidad` varchar(50) DEFAULT NULL,
  `estatus` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_capacitacion`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `capacitaciones`
--

LOCK TABLES `capacitaciones` WRITE;
/*!40000 ALTER TABLE `capacitaciones` DISABLE KEYS */;
INSERT INTO `capacitaciones` VALUES (1,'Python Básico','Introducción a Python','Coursera',40,'2023-03-01','Online','Activo'),(2,'Liderazgo Empresarial','Curso de liderazgo','Udemy',20,'2023-06-01','Presencial','Activo'),(3,'Excel Avanzado','Funciones avanzadas de Excel','LinkedIn Learning',25,'2023-05-01','Online','Activo'),(4,'Gestión de Proyectos','Metodologías ágiles','Platzi',30,'2023-07-10','Online','Activo'),(5,'Seguridad Informática','Buenas prácticas de ciberseguridad','Coursera',35,'2023-08-01','Online','Activo'),(6,'Bases de Datos SQL','Modelado y consultas','Udemy',40,'2023-04-15','Presencial','Activo'),(7,'Comunicación Efectiva','Técnicas de comunicación','Platzi',15,'2023-02-01','Online','Activo'),(8,'Finanzas Personales','Gestión de dinero','LinkedIn Learning',12,'2023-09-01','Online','Activo'),(9,'Inglés Empresarial','Inglés para negocios','Duolingo',60,'2023-01-20','Online','Activo'),(10,'Machine Learning','Conceptos básicos de ML','Coursera',50,'2023-03-20','Online','Activo'),(11,'Big Data','Procesamiento de grandes datos','Udemy',40,'2023-05-05','Online','Activo'),(12,'Redes Cisco','Certificación CCNA','Cisco',80,'2023-06-15','Presencial','Activo'),(13,'Diseño UX/UI','Diseño centrado en el usuario','Platzi',35,'2023-04-25','Online','Activo'),(14,'Marketing Digital','Publicidad en redes sociales','Google',20,'2023-07-01','Online','Activo'),(15,'Gestión del Tiempo','Organización personal','LinkedIn Learning',10,'2023-08-10','Online','Activo');
/*!40000 ALTER TABLE `capacitaciones` ENABLE KEYS */;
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

