CREATE DATABASE  IF NOT EXISTS `empleados` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `empleados`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: empleados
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
-- Table structure for table `asistencias`
--

DROP TABLE IF EXISTS `asistencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asistencias` (
  `id_asistencia` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora_entrada` time DEFAULT NULL,
  `hora_salida` time DEFAULT NULL,
  `minutos_tarde` int DEFAULT NULL,
  `observaciones` text,
  PRIMARY KEY (`id_asistencia`),
  KEY `id_empleado` (`id_empleado`),
  CONSTRAINT `asistencias_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asistencias`
--

LOCK TABLES `asistencias` WRITE;
/*!40000 ALTER TABLE `asistencias` DISABLE KEYS */;
INSERT INTO `asistencias` VALUES (1,1,'2023-09-05','08:58:00','17:55:00',0,'Puntual'),(2,2,'2023-09-05','09:00:00','18:00:00',0,''),(3,3,'2023-09-05','08:52:00','17:48:00',0,'Llegó temprano'),(4,4,'2023-09-05','09:07:00','18:02:00',7,'Tráfico matutino'),(5,5,'2023-09-05','09:00:00','18:00:00',0,''),(6,6,'2023-09-05','09:12:00','18:00:00',12,'Problema transporte'),(7,7,'2023-09-05','09:00:00','18:00:00',0,''),(8,8,'2023-09-05','09:03:00','18:00:00',3,''),(9,9,'2023-09-05','08:48:00','17:53:00',0,''),(10,10,'2023-09-05','09:00:00','18:00:00',0,''),(11,11,'2023-09-05','09:15:00','18:00:00',15,'Retraso por lluvia'),(12,12,'2023-09-05','09:00:00','18:00:00',0,''),(13,13,'2023-09-05','09:02:00','18:03:00',2,''),(14,14,'2023-09-05','09:00:00','18:00:00',0,''),(15,15,'2023-09-05','09:08:00','18:08:00',8,'Tráfico pesado');
/*!40000 ALTER TABLE `asistencias` ENABLE KEYS */;
UNLOCK TABLES;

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
INSERT INTO `capacitaciones` VALUES (1,'Java Fundamentos','Programación básica en Java','EdX',45,'2023-04-01','Online','Activo'),(2,'Gestión Estratégica','Liderazgo organizacional','Coursera',25,'2023-07-15','Presencial','Activo'),(3,'Power BI Avanzado','Análisis visual de datos','Microsoft',30,'2023-06-10','Online','Activo'),(4,'Scrum Master','Metodologías ágiles Scrum','Pluralsight',35,'2023-08-20','Online','Activo'),(5,'Ciberseguridad','Protección de información','Cisco',40,'2023-09-05','Online','Activo'),(6,'SQL Server','Administración de bases datos','Udacity',45,'2023-05-20','Presencial','Activo'),(7,'Comunicación Asertiva','Habilidades comunicación efectiva','LinkedIn',20,'2023-03-10','Online','Activo'),(8,'Finanzas Corporativas','Gestión financiera empresarial','HarvardX',18,'2023-10-01','Online','Activo'),(9,'Inglés Técnico','Inglés para profesionales TI','British Council',70,'2023-02-15','Online','Activo'),(10,'Data Science','Ciencia de datos aplicada','DataCamp',55,'2023-04-25','Online','Activo'),(11,'Analítica Web','Análisis de datos digitales','Google',42,'2023-06-10','Online','Activo'),(12,'Redes Avanzadas','Infraestructura de redes','Juniper',85,'2023-07-20','Presencial','Activo'),(13,'Diseño UX','Experiencia de usuario','Interaction',38,'2023-05-30','Online','Activo'),(14,'Marketing Estratégico','Planificación comercial','Kellogg',25,'2023-08-05','Online','Activo'),(15,'Productividad','Gestión eficiente del tiempo','FranklinCovey',15,'2023-09-15','Online','Activo');
/*!40000 ALTER TABLE `capacitaciones` ENABLE KEYS */;
UNLOCK TABLES;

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
INSERT INTO `departamentos` VALUES (1,'Sistemas','Desarrollo e infraestructura tecnológica',220000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(2,'Capital Humano','Desarrollo organizacional y talento',160000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(3,'Contraloría','Control financiero y auditoría',190000.00,NULL,'Monterrey','2025-08-22 23:45:30','2025-08-22 23:45:30'),(4,'Mercadotecnia','Estrategia comercial y marca',240000.00,NULL,'Guadalajara','2025-08-22 23:45:30','2025-08-22 23:45:30'),(5,'Comercial','Gestión de ventas y clientes',270000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(6,'Jurídico','Asesoría legal corporativa',110000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(7,'Operaciones','Logística y cadena de suministro',180000.00,NULL,'Monterrey','2025-08-22 23:45:30','2025-08-22 23:45:30'),(8,'Adquisiciones','Gestión de compras y proveedores',150000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(9,'Manufactura','Producción y calidad industrial',320000.00,NULL,'Guadalajara','2025-08-22 23:45:30','2025-08-22 23:45:30'),(10,'Calidad','Gestión de calidad procesos',130000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(11,'Servicio Cliente','Atención y experiencia cliente',140000.00,NULL,'Monterrey','2025-08-22 23:45:30','2025-08-22 23:45:30'),(12,'Innovación','Desarrollo de nuevos productos',210000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(13,'Presidencia','Dirección general corporativa',420000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30'),(14,'Mantenimiento','Infraestructura y facilities',95000.00,NULL,'Guadalajara','2025-08-22 23:45:30','2025-08-22 23:45:30'),(15,'Comunicación','Relaciones públicas corporativas',120000.00,NULL,'Ciudad de México','2025-08-22 23:45:30','2025-08-22 23:45:30');
/*!40000 ALTER TABLE `departamentos` ENABLE KEYS */;
UNLOCK TABLES;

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
INSERT INTO `empleado_capacitaciones` VALUES (1,1,1,'2023-04-10','Completado',92.00),(2,2,2,'2023-07-20','En curso',NULL),(3,3,3,'2023-06-15','Completado',86.50),(4,4,4,'2023-08-25','Completado',91.00),(5,5,5,'2023-09-10','En curso',NULL),(6,6,6,'2023-05-25','Completado',89.00),(7,7,7,'2023-03-15','Completado',84.00),(8,8,8,'2023-10-05','En curso',NULL),(9,9,9,'2023-02-20','Completado',94.00),(10,10,10,'2023-04-30','Completado',88.00),(11,11,11,'2023-06-15','Completado',90.00),(12,12,12,'2023-07-25','En curso',NULL),(13,13,13,'2023-06-05','Completado',85.50),(14,14,14,'2023-08-10','Completado',93.00),(15,15,15,'2023-09-20','En curso',NULL);
/*!40000 ALTER TABLE `empleado_capacitaciones` ENABLE KEYS */;
UNLOCK TABLES;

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
INSERT INTO `empleados` VALUES (1,'EMP101','Luis','García','Mendoza','luis.garcia@empresa.com','5554321','1991-02-18','M','Avenida Principal 123','2021-03-15','Activo',1,1,NULL,21000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(2,'EMP102','Ana','Rodríguez','Castillo','ana.rodriguez@empresa.com','5555432','1989-04-25','F','Calle Central 456','2020-06-20','Activo',1,2,NULL,30000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(3,'EMP103','Miguel','Hernández','Vargas','miguel.hernandez@empresa.com','5556543','1994-08-15','M','Calle Secundaria 789','2022-02-10','Activo',2,7,NULL,19000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(4,'EMP104','Carmen','Morales','Jiménez','carmen.morales@empresa.com','5557654','1993-11-08','F','Avenida Norte 321','2023-04-25','Activo',1,12,NULL,23000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(5,'EMP105','Javier','Ortega','Silva','javier.ortega@empresa.com','5558765','1986-12-22','M','Calle Este 654','2019-08-15','Activo',3,8,NULL,27000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(6,'EMP106','Isabel','Flores','Reyes','isabel.flores@empresa.com','5559876','1992-05-14','F','Calle Oeste 987','2022-06-20','Activo',4,10,NULL,16000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(7,'EMP107','Ricardo','Díaz','Cortés','ricardo.diaz@empresa.com','5550987','1990-01-30','M','Avenida Sur 147','2020-07-15','Activo',5,11,NULL,33000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(8,'EMP108','Patricia','Sánchez','Moreno','patricia.sanchez@empresa.com','5551098','1988-10-18','F','Calle Principal 258','2021-10-05','Activo',6,14,NULL,44000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(9,'EMP109','Oscar','Ramírez','Guerrero','oscar.ramirez@empresa.com','5552109','1995-07-03','M','Avenida Central 369','2018-04-10','Activo',7,4,NULL,24000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(10,'EMP110','Laura','Torres','Navarro','laura.torres@empresa.com','5553210','1997-09-12','F','Calle Secundaria 741','2024-02-01','Activo',8,15,NULL,15000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(11,'EMP111','Francisco','Castro','Méndez','francisco.castro@empresa.com','5554321','1991-03-25','M','Avenida Norte 852','2021-12-15','Activo',9,9,NULL,39000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(12,'EMP112','Gabriela','Ruiz','Lara','gabriela.ruiz@empresa.com','5555432','1999-06-08','F','Calle Este 963','2023-07-20','Activo',10,13,NULL,19000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(13,'EMP113','Daniel','Medina','Ríos','daniel.medina@empresa.com','5556543','1993-01-17','M','Avenida Oeste 159','2022-11-05','Activo',11,6,NULL,13000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(14,'EMP114','Sandra','Vega','Campos','sandra.vega@empresa.com','5557654','1990-02-14','F','Calle Sur 357','2019-01-15','Activo',12,5,NULL,47000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30'),(15,'EMP115','Alejandro','Paredes','Miranda','alejandro.paredes@empresa.com','5558765','1987-04-07','M','Avenida Principal 486','2017-05-10','Activo',13,14,NULL,52000.00,'2025-08-22 23:45:30','2025-08-22 23:45:30');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;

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
INSERT INTO `evaluaciones` VALUES (1,1,3,'2023-08-15',2023,87.00,'Desempeño consistente','Metas trimestrales logradas','Comunicación equipo','Liderar proyectos pequeños'),(2,2,4,'2023-08-16',2023,91.50,'Excelente contribución','Objetivos estratégicos cumplidos','Gestión equipos','Capacitación gerencial'),(3,3,5,'2023-08-17',2023,76.50,'Áreas de oportunidad','Cumplimiento parcial objetivos','Trabajo en equipo','Programa mentoría'),(4,4,1,'2023-08-18',2023,83.00,'Buen rendimiento','Objetivos alcanzados','Organización personal','Curso gestión tiempo'),(5,5,2,'2023-08-19',2023,94.50,'Destacado desempeño','Superación de expectativas','Ninguna','Continuar excelente trabajo'),(6,6,3,'2023-08-20',2023,79.00,'Rendimiento aceptable','Cumplimiento básico','Iniciativa propia','Coaching desarrollo'),(7,7,4,'2023-08-21',2023,87.50,'Buen desempeño general','Objetivos cumplidos','Puntualidad reuniones','Capacitación liderazgo'),(8,8,5,'2023-08-22',2023,93.00,'Alto desempeño','Todas metas cumplidas','Delegación tareas','Mentoría estratégica'),(9,9,1,'2023-08-23',2023,81.00,'Desempeño regular','Cumplimiento parcial','Comunicación efectiva','Taller comunicación'),(10,10,2,'2023-08-24',2023,86.00,'Buen trabajo','Metas alcanzadas','Organización documentación','Plan desarrollo'),(11,11,3,'2023-08-25',2023,91.00,'Excelente contribución','Superación de metas','Gestión equipos','Capacitación gerencial'),(12,12,4,'2023-08-26',2023,88.50,'Buen desempeño','Objetivos cumplidos','Proactividad','Programa mentoría'),(13,13,5,'2023-08-27',2023,77.50,'Necesita mejorar','Cumplimiento básico','Comunicación clara','Curso comunicación'),(14,14,1,'2023-08-28',2023,95.50,'Desempeño excepcional','Metas superadas ampliamente','Ninguna','Mantener excelencia'),(15,15,2,'2023-08-29',2023,90.00,'Muy buen trabajo','Todos objetivos cumplidos','Puntualidad informes','Capacitación adicional');
/*!40000 ALTER TABLE `evaluaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nomina`
--

DROP TABLE IF EXISTS `nomina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nomina` (
  `id_nomina` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int DEFAULT NULL,
  `periodo_ano` int DEFAULT NULL,
  `periodo_mes` int DEFAULT NULL,
  `salario_base` decimal(10,2) DEFAULT NULL,
  `horas_extra` decimal(10,2) DEFAULT NULL,
  `bonos` decimal(10,2) DEFAULT NULL,
  `comisiones` decimal(10,2) DEFAULT NULL,
  `deducciones_fiscales` decimal(10,2) DEFAULT NULL,
  `salario_neto` decimal(10,2) DEFAULT NULL,
  `fecha_pago` date DEFAULT NULL,
  `estatus_pago` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_nomina`),
  KEY `id_empleado` (`id_empleado`),
  CONSTRAINT `nomina_ibfk_1` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nomina`
--

LOCK TABLES `nomina` WRITE;
/*!40000 ALTER TABLE `nomina` DISABLE KEYS */;
INSERT INTO `nomina` VALUES (1,1,2023,8,21000.00,1800.00,1600.00,1100.00,3600.00,21900.00,'2023-08-31','Pagado'),(2,2,2023,8,30000.00,1700.00,1300.00,900.00,4100.00,29800.00,'2023-08-31','Pagado'),(3,3,2023,8,19000.00,1100.00,600.00,700.00,2600.00,18800.00,'2023-08-31','Pagado'),(4,4,2023,8,23000.00,1300.00,800.00,1000.00,3100.00,22500.00,'2023-08-31','Pagado'),(5,5,2023,8,27000.00,1600.00,900.00,1100.00,3600.00,27000.00,'2023-08-31','Pagado'),(6,6,2023,8,16000.00,600.00,400.00,500.00,1600.00,15900.00,'2023-08-31','Pagado'),(7,7,2023,8,33000.00,2100.00,1100.00,1300.00,4200.00,33300.00,'2023-08-31','Pagado'),(8,8,2023,8,44000.00,2600.00,1300.00,1600.00,5100.00,44800.00,'2023-08-31','Pagado'),(9,9,2023,8,24000.00,900.00,500.00,700.00,3100.00,23000.00,'2023-08-31','Pagado'),(10,10,2023,8,15000.00,300.00,200.00,400.00,1300.00,14600.00,'2023-08-31','Pagado'),(11,11,2023,8,39000.00,1600.00,800.00,1000.00,4100.00,38300.00,'2023-08-31','Pagado'),(12,12,2023,8,19000.00,600.00,300.00,500.00,1600.00,18800.00,'2023-08-31','Pagado'),(13,13,2023,8,13000.00,400.00,200.00,300.00,1100.00,12800.00,'2023-08-31','Pagado'),(14,14,2023,8,47000.00,2100.00,1600.00,2100.00,5200.00,47600.00,'2023-08-31','Pagado'),(15,15,2023,8,52000.00,2600.00,2100.00,2600.00,5600.00,53100.00,'2023-08-31','Pagado');
/*!40000 ALTER TABLE `nomina` ENABLE KEYS */;
UNLOCK TABLES;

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
INSERT INTO `puestos` VALUES (1,'Analista Programador','Desarrollo y análisis de sistemas',16000.00,24000.00,'Junior','Sistemas','2025-08-22 23:45:30'),(2,'Arquitecto Software','Diseño de arquitecturas empresariales',28000.00,45000.00,'Senior','Sistemas','2025-08-22 23:45:30'),(3,'Especialista BI','Inteligencia de negocios y reportes',14000.00,27000.00,'Semi-S
