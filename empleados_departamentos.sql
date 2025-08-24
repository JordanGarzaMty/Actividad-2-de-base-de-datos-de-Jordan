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
-- Table structure for table `departamentos`
--

DROP TABLE IF EXISTS `departamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departamentos` (
  `id_departamento` int NOT NULL AUTO_INCREMENT,
  `nombre_departamento` varchar(100) NOT NULL,
  `descripcion` text,
  `presupuesto` decimal(15,2) DEFAULT '0.00',
  `id_gerente` int DEFAULT NULL,
  `ubicacion` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_departamento`),
  KEY `fk_gerente` (`id_gerente`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departamentos`
--

LOCK TABLES `departamentos` WRITE;
/*!40000 ALTER TABLE `departamentos` DISABLE KEYS */;
INSERT INTO `departamentos` VALUES (1,'Tecnología','Área de desarrollo y soporte',200000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(2,'Recursos Humanos','Gestión de personal',150000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(3,'Finanzas','Gestión financiera y contable',180000.00,NULL,'Monterrey','2025-08-22 23:45:30','2025-08-22 23:45:30'),(4,'Marketing','Publicidad y ventas',220000.00,NULL,'Guadalajara','2025-08-22 23:45:30','2025-08-22 23:45:30'),(5,'Ventas','Gestión de clientes y ventas',250000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(6,'Legal','Área jurídica de la empresa',100000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(7,'Logística','Transporte y almacenamiento',170000.00,NULL,'Monterrey','2025-08-22 23:45:30','2025-08-22 23:45:30'),(8,'Compras','Adquisiciones de recursos',140000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(9,'Producción','Fabricación de productos',300000.00,NULL,'Guadalajara','2025-08-22 23:45:30','2025-08-22 23:45:30'),(10,'Calidad','Control de calidad de procesos',120000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(11,'Atención a Clientes','Soporte al cliente',130000.00,NULL,'Monterrey','2025-08-22 23:45:30','2025-08-22 23:45:30'),(12,'Innovación','Proyectos de investigación',200000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(13,'Dirección General','Administración general de la empresa',400000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30'),(14,'Mantenimiento','Reparación de equipos e instalaciones',90000.00,NULL,'Guadalajara','2025-08-22 23:45:30','2025-08-22 23:45:30'),(15,'Relaciones Públicas','Imagen corporativa y comunicación',110000.00,NULL,'CDMX','2025-08-22 23:45:30','2025-08-22 23:45:30');
/*!40000 ALTER TABLE `departamentos` ENABLE KEYS */;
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
