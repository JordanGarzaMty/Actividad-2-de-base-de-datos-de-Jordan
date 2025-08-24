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
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `id_empleado` int NOT NULL AUTO_INCREMENT,
  `numero_empleado` varchar(10) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido_paterno` varchar(50) NOT NULL,
  `apellido_materno` varchar(50) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `genero` char(1) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `estatus` varchar(20) DEFAULT NULL,
  `id_departamento` int DEFAULT NULL,
  `id_puesto` int DEFAULT NULL,
  `id_jefe` int DEFAULT NULL,
  `salario_base` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `numero_empleado` (`numero_empleado`),
  UNIQUE KEY `email` (`email`),
  KEY `id_departamento` (`id_departamento`),
  KEY `id_puesto` (`id_puesto`),
  KEY `id_jefe` (`id_jefe`),
  CONSTRAINT `empleados_ibfk_1` FOREIGN KEY (`id_departamento`) REFERENCES `departamentos` (`id_departamento`),
  CONSTRAINT `empleados_ibfk_2` FOREIGN KEY (`id_puesto`) REFERENCES `puestos` (`id_puesto`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (1,'EMP001','Juan','Torres','Rojas','juan@email.com','5551234','1990-01-15','M','Calle 123','2020-02-01','Activo',1,1,NULL,20000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(2,'EMP002','Maria','Lopez','Diaz','maria@email.com','5552345','1988-03-20','F','Av. Reforma 10','2019-05-10','Activo',1,2,NULL,28000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(3,'EMP003','Carlos','Perez','Santos','carlos@email.com','5556789','1995-07-12','M','Calle Norte 45','2021-01-15','Activo',2,7,NULL,18000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(4,'EMP004','Lucia','Martinez','Vega','lucia@email.com','5553456','1992-10-05','F','Calle Sur 12','2022-03-20','Activo',1,12,NULL,22000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(5,'EMP005','Roberto','Hernandez','Gomez','roberto@email.com','5554567','1985-09-17','M','Av. Central 99','2018-07-11','Activo',3,8,NULL,26000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(6,'EMP006','Sofia','Ramirez','Luna','sofia@email.com','5555678','1993-04-11','F','Calle Rosa 5','2021-05-15','Activo',4,10,NULL,15000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(7,'EMP007','Pedro','Gutierrez','Flores','pedro@email.com','5556780','1991-12-01','M','Calle Azul 77','2019-06-10','Activo',5,11,NULL,31000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(8,'EMP008','Elena','Mendoza','Ruiz','elena@email.com','5557891','1987-09-25','F','Calle Verde 88','2020-09-01','Activo',6,14,NULL,42000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(9,'EMP009','Fernando','Silva','Ortiz','fernando@email.com','5558902','1989-11-14','M','Calle Amarilla 22','2017-03-03','Activo',7,4,NULL,23000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(10,'EMP010','Gabriela','Castillo','Morales','gabriela@email.com','5559012','1996-08-19','F','Calle Dorada 100','2023-01-01','Activo',8,15,NULL,14000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(11,'EMP011','Jorge','Cruz','Navarro','jorge@email.com','5550123','1990-06-30','M','Calle Blanca 54','2020-11-20','Activo',9,9,NULL,37000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(12,'EMP012','Andrea','Diaz','Cabrera','andrea@email.com','5551235','1998-05-05','F','Calle Negra 66','2022-06-15','Activo',10,13,NULL,18000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(13,'EMP013','Diego','Vargas','Campos','diego@email.com','5552346','1994-02-22','M','Calle Café 33','2021-10-10','Activo',11,6,NULL,12000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(14,'EMP014','Natalia','Fernandez','Garcia','natalia@email.com','5553457','1991-01-01','F','Calle Roja 12','2018-12-12','Activo',12,5,NULL,45000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(15,'EMP015','Hugo','Ortiz','Mendoza','hugo@email.com','5554568','1986-03-03','M','Calle Plata 77','2016-04-04','Activo',13,14,NULL,50000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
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
