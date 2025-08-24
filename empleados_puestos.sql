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
-- Table structure for table `puestos`
--

DROP TABLE IF EXISTS `puestos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `puestos` (
  `id_puesto` int NOT NULL AUTO_INCREMENT,
  `nombre_puesto` varchar(100) NOT NULL,
  `descripcion` text,
  `salario_minimo` decimal(10,2) DEFAULT NULL,
  `salario_maximo` decimal(10,2) DEFAULT NULL,
  `nivel` varchar(50) DEFAULT NULL,
  `area_funcional` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_puesto`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `puestos`
--

LOCK TABLES `puestos` WRITE;
/*!40000 ALTER TABLE `puestos` DISABLE KEYS */;
INSERT INTO `puestos` VALUES (1,'Desarrollador Junior','Programador de software en etapa inicial',15000.00,22000.00,'Junior','TI','2025-08-22 23:45:30'),(2,'Desarrollador Senior','Programador experimentado en software',25000.00,40000.00,'Senior','TI','2025-08-22 23:45:30'),(3,'Analista de Datos','Análisis de información y reportes',12000.00,25000.00,'Semi-Senior','TI','2025-08-22 23:45:30'),(4,'Administrador de Redes','Encargado de la red empresarial',18000.00,30000.00,'Semi-Senior','TI','2025-08-22 23:45:30'),(5,'Gerente TI','Gestión del área de TI',30000.00,50000.00,'Senior','TI','2025-08-22 23:45:30'),(6,'Soporte Técnico','Resolución de problemas técnicos',10000.00,18000.00,'Junior','TI','2025-08-22 23:45:30'),(7,'Recursos Humanos','Gestión de personal y contrataciones',15000.00,25000.00,'Semi-Senior','RRHH','2025-08-22 23:45:30'),(8,'Contador','Control de finanzas de la empresa',18000.00,28000.00,'Semi-Senior','Finanzas','2025-08-22 23:45:30'),(9,'Gerente Financiero','Liderazgo del área de finanzas',28000.00,45000.00,'Senior','Finanzas','2025-08-22 23:45:30'),(10,'Marketing Junior','Diseño y apoyo en campañas publicitarias',12000.00,20000.00,'Junior','Marketing','2025-08-22 23:45:30'),(11,'Marketing Senior','Liderazgo y gestión de campañas',25000.00,40000.00,'Senior','Marketing','2025-08-22 23:45:30'),(12,'Diseñador UX/UI','Diseño de interfaces y experiencia de usuario',16000.00,28000.00,'Semi-Senior','TI','2025-08-22 23:45:30'),(13,'QA Tester','Pruebas de software y aseguramiento de calidad',15000.00,25000.00,'Junior','TI','2025-08-22 23:45:30'),(14,'Project Manager','Gestión de proyectos y equipos',30000.00,50000.00,'Senior','TI','2025-08-22 23:45:30'),(15,'Asistente Administrativo','Apoyo en labores administrativas',10000.00,16000.00,'Junior','Administración','2025-08-22 23:45:30');
/*!40000 ALTER TABLE `puestos` ENABLE KEYS */;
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
