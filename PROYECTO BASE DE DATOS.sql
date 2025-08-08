-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: based_clinicas
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `consulta`
--

DROP TABLE IF EXISTS `consulta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consulta` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero_expediente` varchar(255) DEFAULT NULL,
  `prioridad` varchar(45) DEFAULT NULL,
  `fecha_ingreso` datetime(6) DEFAULT NULL,
  `sintomas` text,
  `padecimientos` text,
  `alergias` text,
  `signos` varchar(45) DEFAULT NULL,
  `presion` varchar(45) DEFAULT NULL,
  `temperatura` varchar(45) DEFAULT NULL,
  `peso` varchar(45) DEFAULT NULL,
  `estatura` varchar(45) DEFAULT NULL,
  `personas_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_consulta_personas1_idx` (`personas_id`),
  KEY `fk_consulta_doctor1_idx` (`doctor_id`),
  CONSTRAINT `fk_consulta_doctor1` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`id`),
  CONSTRAINT `fk_consulta_personas1` FOREIGN KEY (`personas_id`) REFERENCES `personas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consulta`
--

LOCK TABLES `consulta` WRITE;
/*!40000 ALTER TABLE `consulta` DISABLE KEYS */;
INSERT INTO `consulta` VALUES (1,'25664','alta','2025-07-06 00:00:00.000000','Tos','Presion alta','no','120','baja','36','45','160',1,2),(2,'21546','baja','2025-03-02 00:00:00.000000','Sangrado','Presion baja','no','180','alta','38','55','187',2,1),(33,'21547','media','2025-01-24 00:00:00.000000','Pérdida de peso inexplicable','Migraña','No','90','Normal','36.5','60','170',3,11),(34,'21548','baja','2025-06-11 00:00:00.000000','Fiebre','Infeccion viral','Penicilina','110','Alta','38.5','70','175',13,9),(35,'21549','baja','2025-04-20 00:00:00.000000','Acné','Ansiedad','No','85','Normal','36.8','65','168',14,6),(36,'21550','alta','2023-08-23 00:00:00.000000','Mareo ','Alucinaciones','No','100','Baja','37.2','58','165',23,10),(37,'21551','alta','2023-11-30 00:00:00.000000','Diarrea','No','Lactosa','95','Normal','37.8','62','172',24,12);
/*!40000 ALTER TABLE `consulta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `consulta_tratamientos`
--

DROP TABLE IF EXISTS `consulta_tratamientos`;
/*!50001 DROP VIEW IF EXISTS `consulta_tratamientos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `consulta_tratamientos` AS SELECT 
 1 AS `Numero de expediente`,
 1 AS `Nombre de paciente`,
 1 AS `apellidos`,
 1 AS `Sintomas`,
 1 AS `Tratamiento`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `doctor`
--

DROP TABLE IF EXISTS `doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre_completo` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `direccion` text,
  `telefono` varchar(45) DEFAULT NULL,
  `correo` varchar(45) DEFAULT NULL,
  `edad` varchar(45) DEFAULT NULL,
  `sexo` varchar(45) DEFAULT NULL,
  `usuarios_id` int NOT NULL,
  `especialidad_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_doctor_especialidad` (`especialidad_id`),
  KEY `fk_doctor_usuarios` (`usuarios_id`),
  CONSTRAINT `fk_doctor_especialidad` FOREIGN KEY (`especialidad_id`) REFERENCES `especialidad` (`id`),
  CONSTRAINT `fk_doctor_usuarios` FOREIGN KEY (`usuarios_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor`
--

LOCK TABLES `doctor` WRITE;
/*!40000 ALTER TABLE `doctor` DISABLE KEYS */;
INSERT INTO `doctor` VALUES (1,'OSCAR','MUÑOZ','SAN JOSE','88445566','O@GMAIL.COM','45','M',7,5),(2,'PEDRO','CASCANTE','ALAJUELA','70654286','P@GMAIL.COM','30','M',19,6),(4,'MARIO','ZAMORA','LIMON','52336548','MARIOZ@GMAIL.COM','4345','M',9,5),(5,'MARYLIS','MADRIGAL','SAN JOSE','54886624','MARYM@GMAIL.COM','60','F',10,6),(6,'ANA MARIA','MORALES','HEREDIA','48556425','ANAM@HOTMAIL.COM','35','F',11,8),(7,'MARIELOS','NUÑEZ ','ALAJUELA','62554681','MARIN@GMAIL.COM','48','F',12,8),(8,'JUAN ','CALDERON','SAN JOSE','71156652','JUANJOC@GMAIL.COM','55','M',13,9),(9,'ALONSO','MORA','HEREDIA','65448812','alonso@gmail.com','42','M',4,9),(10,'MARIANA','LOPEZ','SAN JOSE','66258462','MARIANAL@HOTMAIL.COM','62','F',14,9),(11,'LUIS','GOMEZ','ALAJUELA','85668452','GOMEZLUIS@GMAIL.COM','57','M',15,10),(12,'MANRIQUE','RAMIREZ','LIMON','44562248','MANRIQ@GMAIL.COM','29','M',16,10),(13,'GREGOGRY','HOUSE','ALAJUELA','65223547','GREG@YAHOO.COM','37','M',17,11),(14,'ALLISON','PARKER','ALAJUELITA','72885624','ALIIP@GMAIL.COM','39','F',18,11);
/*!40000 ALTER TABLE `doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_especialidad`
--

DROP TABLE IF EXISTS `doctor_especialidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_especialidad` (
  `id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` int NOT NULL,
  `especialidad_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_doctor_especialidad_doctor_idx` (`doctor_id`),
  KEY `fk_doctor_especialidad_especialidad1_idx` (`especialidad_id`),
  CONSTRAINT `fk_doctor_especialidad_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`id`),
  CONSTRAINT `fk_doctor_especialidad_especialidad1` FOREIGN KEY (`especialidad_id`) REFERENCES `especialidad` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_especialidad`
--

LOCK TABLES `doctor_especialidad` WRITE;
/*!40000 ALTER TABLE `doctor_especialidad` DISABLE KEYS */;
/*!40000 ALTER TABLE `doctor_especialidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `especialidad`
--

DROP TABLE IF EXISTS `especialidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `especialidad` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `especialidad`
--

LOCK TABLES `especialidad` WRITE;
/*!40000 ALTER TABLE `especialidad` DISABLE KEYS */;
INSERT INTO `especialidad` VALUES (5,'CARDIOLOGIA'),(6,'ORTODONCIA'),(8,'DERMATOLOGIA'),(9,'MEDICINA GENERAL'),(10,'GASTROENTEROLOGÍA'),(11,'GINECOLOGÍA');
/*!40000 ALTER TABLE `especialidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personas`
--

DROP TABLE IF EXISTS `personas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre_completo` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `direccion` text,
  `telefono` varchar(45) DEFAULT NULL,
  `correo` varchar(45) DEFAULT NULL,
  `edad` varchar(45) DEFAULT NULL,
  `sexo` varchar(45) DEFAULT NULL,
  `fecha_nacimiento` varchar(45) DEFAULT NULL,
  `tipo_sangre` varchar(45) DEFAULT NULL,
  `contacto_emergencia` text,
  `usuarios_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_personas_usuarios1_idx` (`usuarios_id`),
  CONSTRAINT `fk_personas_usuarios1` FOREIGN KEY (`usuarios_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personas`
--

LOCK TABLES `personas` WRITE;
/*!40000 ALTER TABLE `personas` DISABLE KEYS */;
INSERT INTO `personas` VALUES (1,'juan','MADRIGAL','ALAJUELA','77559886','juan@gmail.com','25','M','2000-01-01','O+','45226544',2),(2,'pedrito','CARBONI','ALAJUELA','605422565','prueba4@gmail.com','24','M','2001-02-01','A','45128554',3),(3,'Marlenne','RAMIREZ','SAN JOSE','8126542','marle@gmail.com','23','F','2002-04-30','A','44522642',20),(13,'Carlos','FERNADEZ','ALAJUELA','71556423','carlos77@gmail.com','25','M','2000-07-08','O','45115878',21),(14,'Enrique','MIRALLES','SAN JOSE','65112423','quique@hotmail.com','25','M','2000-06-18','A','45224469',22),(23,'Carla','Esquivel','HEREDIA','88546254','carla14@yahoo.com','28','F','1997-03-03','AB','56842254',23),(24,'Evelyn','Guerrero','SAN JOSE','87445985','eve@gmail.com','33','F','1992-04-08','B','84756945',24);
/*!40000 ALTER TABLE `personas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tratamientos`
--

DROP TABLE IF EXISTS `tratamientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tratamientos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `consulta_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_tratamientos_consulta1_idx` (`consulta_id`),
  CONSTRAINT `fk_tratamientos_consulta1` FOREIGN KEY (`consulta_id`) REFERENCES `consulta` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tratamientos`
--

LOCK TABLES `tratamientos` WRITE;
/*!40000 ALTER TABLE `tratamientos` DISABLE KEYS */;
INSERT INTO `tratamientos` VALUES (1,'Jarabe antituivo,pastillas para la garganta',1),(2,'Compresión directa,medicamentos hemostáticos',2),(3,'Dieta hipercalórica, suplementos nutricionales',33),(4,'Paracetamol o ibuprofeno',34),(5,'Cremas con peróxido de benzoilo ',35),(6,'Meclizina',36),(7,'Suero oral, loperamida',37);
/*!40000 ALTER TABLE `tratamientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `password` varchar(255) NOT NULL,
  `correo` varchar(45) NOT NULL,
  `tipo_usuario` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'admin','efcc06418ae6b9db034ad644e50c37391f13bc51ece24c84596bcbb677c80adb','admin@admin.com','ADMINISTRADOR'),(2,'juan','9a3cf797cfa2a88760a3cc4338527dc3aabc7b368a78f9489955e26a7ead3ff9','juan@gmail.com','PACIENTE'),(3,'pedrito','d60c59511eef12377b715f627e902c8ee995f6579ef559a97ac69581acc5c920','prueba4@gmail.com','PACIENTE'),(4,'alonso','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','alonso@gmail.com','DOCTOR'),(5,'MARIO','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','MARIO@recepcion.com','RECEPCION'),(6,'MELANIA','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','mela@recepcion.com','RECEPCION'),(7,'Oscar','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','oscar@gmail.com','DOCTOR'),(9,'MARIO','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','MARIOZ@GMAIL.COM','DOCTOR'),(10,'MARYLIS','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','MARYM@GMAIL.COM','DOCTOR'),(11,'ANA MARIA','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','ANAM@HOTMAIL.COM','DOCTOR'),(12,'MARIELOS','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','MARIN@GMAIL.COM','DOCTOR'),(13,'JUAN','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','JUANJOC@GMAIL.COM','DOCTOR'),(14,'MARIANA','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','MARIANAL@HOTMAIL.COM','DOCTOR'),(15,'LUIS','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','GOMEZLUIS@GMAIL.COM','DOCTOR'),(16,'MANRIQUE','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','MANRIQ@GMAIL.COM','DOCTOR'),(17,'GREGOGRY','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','GREG@YAHOO.COM','DOCTOR'),(18,'ALLISON','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','ALIIP@GMAIL.COM','DOCTOR'),(19,'PEDRO','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','P@GMAIL.COM','DOCTOR'),(20,'Marlenne','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','marle@gmail.com','PACIENTE'),(21,'Carlos','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','carlos77@gmail.com','PACIENTE'),(22,'Enrique','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','quique@hotmail.com','PACIENTE'),(23,'Carla','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','carla14@yahoo.com','PACIENTE'),(24,'Evelyn','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','eve@gmail.com','PACIENTE'),(25,'MARCO','2270e73a86e507f7a99d98e739a62f96ec812c1a19b37a0db27785e620518566','marco@patito','ADMINISTRADOR'),(26,'Martha','ef994e7262a78b97c039adf58214ee7df1076824a7e47538948ba61ae02b05c7','martha@gmail.com','RECEPCION'),(27,'Laura','655e786674d9d3e77bc05ed1de37b4b6bc89f788829f9f3c679e7687b410c89b','LAURA@LAURA.COM','RECEPCION'),(28,'ana','d63b28a0d327f7965cdeb951ece1d516dc98e8ba9d570c6517e1e4555de5ee93','ana@gmail.com','PACIENTE'),(29,'MARLIN','966c12b03322d658ed99c9187efca250953b88ddf3ddca22764ce1f24b77249f','marlin@marlin.com','RECEPCION'),(30,'CHESTER','a384e2f868dbe2347844d303784dfc82b39dd32d40e322f8941e20c1775846da','chester@chester.com','DOCTOR');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vista_doctor`
--

DROP TABLE IF EXISTS `vista_doctor`;
/*!50001 DROP VIEW IF EXISTS `vista_doctor`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_doctor` AS SELECT 
 1 AS `ID`,
 1 AS `NOMBRE`,
 1 AS `APELLIDOS`,
 1 AS `DIRECCION`,
 1 AS `TELEFONO`,
 1 AS `CORREO`,
 1 AS `EDAD`,
 1 AS `ESPECIALIDAD`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_persona_y_consulta`
--

DROP TABLE IF EXISTS `vista_persona_y_consulta`;
/*!50001 DROP VIEW IF EXISTS `vista_persona_y_consulta`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_persona_y_consulta` AS SELECT 
 1 AS `ID_CONSULTA`,
 1 AS `Número de expediente`,
 1 AS `Nombre de paciente`,
 1 AS `Apellidos`,
 1 AS `Síntomas`,
 1 AS `Padecimientos`,
 1 AS `Alergias`,
 1 AS `Signos`,
 1 AS `Presión`,
 1 AS `Temperatura`,
 1 AS `Peso`,
 1 AS `Estatura`,
 1 AS `Nombre del doctor`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_usuario`
--

DROP TABLE IF EXISTS `vista_usuario`;
/*!50001 DROP VIEW IF EXISTS `vista_usuario`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_usuario` AS SELECT 
 1 AS `ID`,
 1 AS `NOMBRE`,
 1 AS `CORREO`,
 1 AS `TIPO DE USUARIO`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_usuarios_personas_detalle`
--

DROP TABLE IF EXISTS `vista_usuarios_personas_detalle`;
/*!50001 DROP VIEW IF EXISTS `vista_usuarios_personas_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_usuarios_personas_detalle` AS SELECT 
 1 AS `ID`,
 1 AS `TIPO DE USUARIO`,
 1 AS `NOMBRE`,
 1 AS `APELLIDOS`,
 1 AS `TELEFONO`,
 1 AS `FECHA DE NACIMIENTO`,
 1 AS `TIPO DE SANGRE`,
 1 AS `CONTACTO DE EMERGENCIA`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `consulta_tratamientos`
--

/*!50001 DROP VIEW IF EXISTS `consulta_tratamientos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `consulta_tratamientos` AS select `c`.`numero_expediente` AS `Numero de expediente`,`p`.`nombre_completo` AS `Nombre de paciente`,`p`.`apellidos` AS `apellidos`,`c`.`sintomas` AS `Sintomas`,`t`.`descripcion` AS `Tratamiento` from (((`consulta` `c` join `tratamientos` `t` on((`c`.`id` = `t`.`consulta_id`))) join `personas` `p` on((`c`.`personas_id` = `p`.`id`))) join `doctor` `d` on((`c`.`doctor_id` = `d`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_doctor`
--

/*!50001 DROP VIEW IF EXISTS `vista_doctor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_doctor` AS select `doctor`.`id` AS `ID`,`doctor`.`nombre_completo` AS `NOMBRE`,`doctor`.`apellidos` AS `APELLIDOS`,`doctor`.`direccion` AS `DIRECCION`,`doctor`.`telefono` AS `TELEFONO`,`doctor`.`correo` AS `CORREO`,`doctor`.`edad` AS `EDAD`,`especialidad`.`descripcion` AS `ESPECIALIDAD` from ((`doctor` join `usuarios` on((`doctor`.`usuarios_id` = `usuarios`.`id`))) join `especialidad` on((`doctor`.`especialidad_id` = `especialidad`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_persona_y_consulta`
--

/*!50001 DROP VIEW IF EXISTS `vista_persona_y_consulta`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_persona_y_consulta` AS select `consulta`.`id` AS `ID_CONSULTA`,`consulta`.`numero_expediente` AS `Número de expediente`,`personas`.`nombre_completo` AS `Nombre de paciente`,`personas`.`apellidos` AS `Apellidos`,`consulta`.`sintomas` AS `Síntomas`,`consulta`.`padecimientos` AS `Padecimientos`,`consulta`.`alergias` AS `Alergias`,`consulta`.`signos` AS `Signos`,`consulta`.`presion` AS `Presión`,`consulta`.`temperatura` AS `Temperatura`,`consulta`.`peso` AS `Peso`,`consulta`.`estatura` AS `Estatura`,`doctor`.`nombre_completo` AS `Nombre del doctor` from ((`consulta` join `personas` on((`consulta`.`personas_id` = `personas`.`id`))) join `doctor` on((`consulta`.`doctor_id` = `doctor`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_usuario`
--

/*!50001 DROP VIEW IF EXISTS `vista_usuario`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_usuario` AS select `usuarios`.`id` AS `ID`,`usuarios`.`nombre` AS `NOMBRE`,`usuarios`.`correo` AS `CORREO`,`usuarios`.`tipo_usuario` AS `TIPO DE USUARIO` from `usuarios` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_usuarios_personas_detalle`
--

/*!50001 DROP VIEW IF EXISTS `vista_usuarios_personas_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_usuarios_personas_detalle` AS select `usuarios`.`id` AS `ID`,`usuarios`.`tipo_usuario` AS `TIPO DE USUARIO`,`personas`.`nombre_completo` AS `NOMBRE`,`personas`.`apellidos` AS `APELLIDOS`,`personas`.`telefono` AS `TELEFONO`,`personas`.`fecha_nacimiento` AS `FECHA DE NACIMIENTO`,`personas`.`tipo_sangre` AS `TIPO DE SANGRE`,`personas`.`contacto_emergencia` AS `CONTACTO DE EMERGENCIA` from (`usuarios` join `personas` on((`usuarios`.`id` = `personas`.`usuarios_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-07 23:35:00
