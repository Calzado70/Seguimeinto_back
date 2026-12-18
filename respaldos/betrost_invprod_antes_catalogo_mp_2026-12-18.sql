/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: betrost
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `invprod_archivo`
--

DROP TABLE IF EXISTS `invprod_archivo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_archivo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `token` char(36) DEFAULT NULL,
  `id_origen` int(11) DEFAULT NULL,
  `id_zona` int(11) NOT NULL,
  `tipo` enum('CONTEO_1','CONTEO_2','DIFERENCIAS','RECONTEO','FINAL') NOT NULL,
  `ronda` int(11) NOT NULL DEFAULT 0,
  `sentido` enum('EXPORTADO','CARGADO') NOT NULL,
  `sha256` char(64) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `filas` longtext NOT NULL,
  `id_usuario` int(11) DEFAULT NULL COMMENT 'vacio: exportado sin credenciales',
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `idx_archivo` (`id_zona`,`tipo`,`sentido`),
  KEY `id_origen` (`id_origen`),
  CONSTRAINT `invprod_archivo_ibfk_1` FOREIGN KEY (`id_zona`) REFERENCES `invprod_zona` (`id`),
  CONSTRAINT `invprod_archivo_ibfk_2` FOREIGN KEY (`id_origen`) REFERENCES `invprod_archivo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_archivo`
--

LOCK TABLES `invprod_archivo` WRITE;
/*!40000 ALTER TABLE `invprod_archivo` DISABLE KEYS */;
INSERT INTO `invprod_archivo` VALUES
(1,'8041592b-45b2-4206-8972-7c653b8d2d03',NULL,9,'CONTEO_1',0,'EXPORTADO','3e1dcd38adc24dae1b28b2502b5a45715396d267136c21ef2fac6cc8713927b0','Conteo_1.xlsx','[{\"pareja\":\"pareja1\",\"zona\":\"TERMINADA 1\",\"conteo\":1,\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001047\",\"talla\":\"47\",\"cantidad\":1,\"fecha\":\"2026-12-04\"}]',1,'2026-12-04 19:40:22'),
(2,NULL,NULL,22,'CONTEO_1',0,'CARGADO','f0306fe1203a5e32a1c1de57d7c2a84c540230071bc79e12e000d363d323ef1c','CONTEO_1.xlsx','[{\"pareja\":\"Pareja 1\",\"conteo\":1,\"zona\":\"Terceros\",\"sku\":\"546\",\"referencia\":\"CI0113010052P\",\"codigo\":\"1010000054640\",\"talla\":\"40\",\"cantidad\":1,\"fecha\":\"5/12/2026\"},{\"pareja\":\"Pareja 1\",\"conteo\":1,\"zona\":\"Terceros\",\"sku\":\"546\",\"referencia\":\"CI0113010052P\",\"codigo\":\"1010000054638\",\"talla\":\"38\",\"cantidad\":2,\"fecha\":\"5/12/2026\"}]',1,'2026-12-05 12:36:41'),
(3,NULL,NULL,22,'CONTEO_2',0,'CARGADO','2599cb53946dac83fb75ddb4c9e56befa73cb54557abffb35936ebe0dd744c02','CONTEO_2.xlsx','[{\"pareja\":\"Pareja 2\",\"conteo\":2,\"zona\":\"Terceros\",\"sku\":\"546\",\"referencia\":\"CI0113010052P\",\"codigo\":\"1010000054634\",\"talla\":\"34\",\"cantidad\":1,\"fecha\":\"5/12/2026\"},{\"pareja\":\"Pareja 2\",\"conteo\":2,\"zona\":\"Terceros\",\"sku\":\"N/A\",\"referencia\":\"N/A\",\"codigo\":\"1010000054633\",\"talla\":\"33\",\"cantidad\":1,\"fecha\":\"5/12/2026\"}]',1,'2026-12-05 12:57:48'),
(4,'2cc4022b-2976-48a5-b9c3-116fe758970b',NULL,22,'DIFERENCIAS',0,'EXPORTADO','d5f47aaa561d615b8e159c3e8cf9f7f8adfbc7d8720c139f00070496848c3a4d','Diferencias.xlsx','[{\"codigo\":\"1010000054640\",\"sku\":\"546\",\"talla\":\"40\",\"diferencia\":-1},{\"codigo\":\"1010000054638\",\"sku\":\"546\",\"talla\":\"38\",\"diferencia\":-2},{\"codigo\":\"1010000054634\",\"sku\":\"546\",\"talla\":\"34\",\"diferencia\":1},{\"codigo\":\"1010000054633\",\"sku\":\"N/A\",\"talla\":\"33\",\"diferencia\":1}]',1,'2026-12-05 12:59:35'),
(5,NULL,4,22,'RECONTEO',0,'CARGADO','7ad88a9ca5c9b6777eda06dd825b40780c99515b5a3d4a3035b52a9b549296c6','RECONTEO.xlsx','[{\"codigo\":\"1010000054640\",\"sku\":\"546\",\"talla\":\"40\",\"diferencia\":-1,\"cantidad\":1},{\"codigo\":\"1010000054638\",\"sku\":\"546\",\"talla\":\"38\",\"diferencia\":-2,\"cantidad\":2},{\"codigo\":\"1010000054634\",\"sku\":\"546\",\"talla\":\"34\",\"diferencia\":1,\"cantidad\":1},{\"codigo\":\"1010000054633\",\"sku\":\"N/A\",\"talla\":\"33\",\"diferencia\":1,\"cantidad\":1}]',1,'2026-12-05 13:00:01'),
(6,NULL,NULL,22,'FINAL',1,'EXPORTADO','14872789b42c3e67062c7cab841d730e9164f57648d596542ecb27f01393d948','Inventario_OK.xlsx','[{\"codigo\":\"1010000054640\",\"sku\":\"546\",\"talla\":\"40\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"1010000054638\",\"sku\":\"546\",\"talla\":\"38\",\"c1\":2,\"c2\":0,\"diferencia\":-2,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[2],\"final\":2},{\"codigo\":\"1010000054634\",\"sku\":\"546\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"1010000054633\",\"sku\":\"N/A\",\"talla\":\"33\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1}]',1,'2026-12-05 13:00:08'),
(7,NULL,NULL,22,'FINAL',1,'EXPORTADO','42583aad2506d993cf457de5af906b4446e92dceb8f4db3b1da311e63678fab5','Inventario_OK.xlsx','[{\"codigo\":\"1010000054640\",\"sku\":\"546\",\"talla\":\"40\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"1010000054638\",\"sku\":\"546\",\"talla\":\"38\",\"c1\":2,\"c2\":0,\"diferencia\":-2,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[2],\"final\":2},{\"codigo\":\"1010000054634\",\"sku\":\"546\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"1010000054633\",\"sku\":\"N/A\",\"talla\":\"33\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1}]',1,'2026-12-05 13:00:16'),
(8,NULL,NULL,25,'CONTEO_1',0,'CARGADO','2a748d8c6ea90629b8661057d52b2acd4bdfc982d7e0d361e6a4c04947d00b34','CONTEO_1.xlsx','[{\"pareja\":\"Pareja 1\",\"conteo\":1,\"zona\":\"SEGUNDAS\",\"sku\":\"N/A\",\"referencia\":\"N/A\",\"codigo\":\"1010000054633\",\"talla\":\"33\",\"cantidad\":1,\"fecha\":\"5/12/2026\"},{\"pareja\":\"Pareja 1\",\"conteo\":1,\"zona\":\"SEGUNDAS\",\"sku\":\"546\",\"referencia\":\"CI0113010052P\",\"codigo\":\"1010000054634\",\"talla\":\"34\",\"cantidad\":1,\"fecha\":\"5/12/2026\"}]',1,'2026-12-05 17:37:54'),
(9,'98adcdd9-bb74-41cc-94bd-ef20a814cfb2',NULL,25,'CONTEO_1',0,'EXPORTADO','d5da2605b373019b7a7954b93752c6c5d019d2eb0c4cfad178d13734d609b5ac','Conteo_1.xlsx','[{\"pareja\":\"Pareja 1\",\"zona\":\"SEGUNDAS\",\"conteo\":1,\"sku\":\"701\",\"referencia\":\"N/A\",\"codigo\":\"CI072001034\",\"talla\":\"34\",\"cantidad\":1,\"fecha\":\"2026-12-09\"},{\"pareja\":\"Pareja 1\",\"zona\":\"SEGUNDAS\",\"conteo\":1,\"sku\":\"701\",\"referencia\":\"N/A\",\"codigo\":\"CI072001038\",\"talla\":\"38\",\"cantidad\":5,\"fecha\":\"2026-12-09\"}]',NULL,'2026-12-09 13:42:37'),
(10,'017604eb-4b2c-4b2a-bb3f-1efaa5705835',NULL,18,'CONTEO_1',0,'EXPORTADO','ba4049f1a3697c598e8b1201f79f507abe34369e08c1c6cc1affb51e870e3518','Conteo_1.xlsx','[{\"pareja\":\"Pareja 1\",\"zona\":\"TERMINADA 1\",\"conteo\":1,\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001033\",\"talla\":\"33\",\"cantidad\":1,\"fecha\":\"2026-12-15\"},{\"pareja\":\"Pareja 1\",\"zona\":\"TERMINADA 1\",\"conteo\":1,\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001038\",\"talla\":\"38\",\"cantidad\":1,\"fecha\":\"2026-12-10\"},{\"pareja\":\"Pareja 1\",\"zona\":\"TERMINADA 1\",\"conteo\":1,\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001047\",\"talla\":\"47\",\"cantidad\":1,\"fecha\":\"2026-12-15\"}]',NULL,'2026-12-15 14:17:58'),
(11,NULL,10,18,'CONTEO_1',0,'CARGADO','ba4049f1a3697c598e8b1201f79f507abe34369e08c1c6cc1affb51e870e3518','CONTEO_1.xlsx','[{\"pareja\":\"Pareja 1\",\"conteo\":1,\"zona\":\"TERMINADA 1\",\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001033\",\"talla\":\"33\",\"cantidad\":1,\"fecha\":\"2026-12-15\"},{\"pareja\":\"Pareja 1\",\"conteo\":1,\"zona\":\"TERMINADA 1\",\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001038\",\"talla\":\"38\",\"cantidad\":1,\"fecha\":\"2026-12-10\"},{\"pareja\":\"Pareja 1\",\"conteo\":1,\"zona\":\"TERMINADA 1\",\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001047\",\"talla\":\"47\",\"cantidad\":1,\"fecha\":\"2026-12-15\"}]',1,'2026-12-15 14:18:05'),
(12,'b18b9074-27e9-4d20-abfd-0528d68a9849',NULL,18,'CONTEO_2',0,'EXPORTADO','9345ad791cc1856ce96be76bc0b894752ac7dcfa12296571c1d6cec5964549c2','Conteo_2.xlsx','[{\"pareja\":\"Pareja 2\",\"zona\":\"TERMINADA 1\",\"conteo\":2,\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001034\",\"talla\":\"34\",\"cantidad\":1,\"fecha\":\"2026-12-15\"},{\"pareja\":\"Pareja 2\",\"zona\":\"TERMINADA 1\",\"conteo\":2,\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001037\",\"talla\":\"37\",\"cantidad\":1,\"fecha\":\"2026-12-15\"},{\"pareja\":\"Pareja 2\",\"zona\":\"TERMINADA 1\",\"conteo\":2,\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001047\",\"talla\":\"47\",\"cantidad\":7,\"fecha\":\"2026-12-15\"}]',NULL,'2026-12-15 14:18:58'),
(13,NULL,12,18,'CONTEO_2',0,'CARGADO','9345ad791cc1856ce96be76bc0b894752ac7dcfa12296571c1d6cec5964549c2','CONTEO_2.xlsx','[{\"pareja\":\"Pareja 2\",\"conteo\":2,\"zona\":\"TERMINADA 1\",\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001034\",\"talla\":\"34\",\"cantidad\":1,\"fecha\":\"2026-12-15\"},{\"pareja\":\"Pareja 2\",\"conteo\":2,\"zona\":\"TERMINADA 1\",\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001037\",\"talla\":\"37\",\"cantidad\":1,\"fecha\":\"2026-12-15\"},{\"pareja\":\"Pareja 2\",\"conteo\":2,\"zona\":\"TERMINADA 1\",\"sku\":\"701\",\"referencia\":\"CI0720010069P\",\"codigo\":\"CI072001047\",\"talla\":\"47\",\"cantidad\":7,\"fecha\":\"2026-12-15\"}]',1,'2026-12-15 14:19:04'),
(14,'9c18c33a-2da8-4404-ab72-ef58005ad5e2',NULL,18,'DIFERENCIAS',0,'EXPORTADO','c90a1efe14b377ce160b9ef1369ef13e6f77f87bb825ef8aea4d6482f2752361','Diferencias.xlsx','[{\"codigo\":\"CI072001033\",\"sku\":\"701\",\"talla\":\"33\",\"diferencia\":-1},{\"codigo\":\"CI072001038\",\"sku\":\"701\",\"talla\":\"38\",\"diferencia\":-1},{\"codigo\":\"CI072001047\",\"sku\":\"701\",\"talla\":\"47\",\"diferencia\":6},{\"codigo\":\"CI072001034\",\"sku\":\"701\",\"talla\":\"34\",\"diferencia\":1},{\"codigo\":\"CI072001037\",\"sku\":\"701\",\"talla\":\"37\",\"diferencia\":1}]',1,'2026-12-15 14:19:08'),
(15,NULL,14,18,'RECONTEO',0,'CARGADO','55f034b3ccd3d509b3c34dc7a875bf52eea8f0c0e996bc9f4612ce91e889ce8c','RECONTEO.xlsx','[{\"codigo\":\"CI072001033\",\"sku\":\"701\",\"talla\":\"33\",\"diferencia\":-1,\"cantidad\":1},{\"codigo\":\"CI072001038\",\"sku\":\"701\",\"talla\":\"38\",\"diferencia\":-1,\"cantidad\":1},{\"codigo\":\"CI072001047\",\"sku\":\"701\",\"talla\":\"47\",\"diferencia\":6,\"cantidad\":7},{\"codigo\":\"CI072001034\",\"sku\":\"701\",\"talla\":\"34\",\"diferencia\":1,\"cantidad\":1},{\"codigo\":\"CI072001037\",\"sku\":\"701\",\"talla\":\"37\",\"diferencia\":1,\"cantidad\":1}]',1,'2026-12-15 14:19:33'),
(16,NULL,NULL,18,'FINAL',1,'EXPORTADO','87391ec1e8408b3dea91fbe409854d1c2969c37d0fbc6bf3714f7df259be54b7','Inventario_OK.xlsx','[{\"codigo\":\"CI072001033\",\"sku\":\"701\",\"talla\":\"33\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001038\",\"sku\":\"701\",\"talla\":\"38\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001047\",\"sku\":\"701\",\"talla\":\"47\",\"c1\":1,\"c2\":7,\"diferencia\":6,\"causa\":\"CANTIDAD\",\"reconteos\":[7],\"final\":7},{\"codigo\":\"CI072001034\",\"sku\":\"701\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001037\",\"sku\":\"701\",\"talla\":\"37\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1}]',1,'2026-12-15 14:19:40');
/*!40000 ALTER TABLE `invprod_archivo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_cambio`
--

DROP TABLE IF EXISTS `invprod_cambio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_cambio` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_inventario` int(11) NOT NULL,
  `id_zona` int(11) DEFAULT NULL,
  `accion` enum('CERRAR','ABRIR','REACTIVAR_ZONA') NOT NULL,
  `estado_antes` varchar(40) NOT NULL,
  `estado_despues` varchar(40) NOT NULL,
  `nota` varchar(500) DEFAULT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_cambio` (`id_inventario`,`fecha`),
  KEY `id_zona` (`id_zona`),
  CONSTRAINT `invprod_cambio_ibfk_1` FOREIGN KEY (`id_inventario`) REFERENCES `invprod_inventario` (`id`),
  CONSTRAINT `invprod_cambio_ibfk_2` FOREIGN KEY (`id_zona`) REFERENCES `invprod_zona` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_cambio`
--

LOCK TABLES `invprod_cambio` WRITE;
/*!40000 ALTER TABLE `invprod_cambio` DISABLE KEYS */;
INSERT INTO `invprod_cambio` VALUES
(1,1,NULL,'CERRAR','ABIERTO','CERRADO','se cierra el inventario dic 2026',1,'2026-12-15 15:23:07');
/*!40000 ALTER TABLE `invprod_cambio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_inventario`
--

DROP TABLE IF EXISTS `invprod_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_inventario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `tipo` enum('PRODUCCION','MATERIA_PRIMA') NOT NULL DEFAULT 'PRODUCCION' COMMENT 'MATERIA_PRIMA: unidad en sku, talla libre, 3 decimales',
  `estado` enum('ABIERTO','CERRADO') NOT NULL DEFAULT 'ABIERTO',
  `nota` varchar(500) DEFAULT NULL COMMENT 'Motivo del ultimo cierre',
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_inventario`
--

LOCK TABLES `invprod_inventario` WRITE;
/*!40000 ALTER TABLE `invprod_inventario` DISABLE KEYS */;
INSERT INTO `invprod_inventario` VALUES
(1,'pryba','PRODUCCION','CERRADO','se cierra el inventario dic 2026',1,'2026-12-03 19:58:25'),
(2,'logistica','PRODUCCION','ABIERTO',NULL,1,'2026-12-05 12:35:24'),
(3,'opiuyhn','PRODUCCION','ABIERTO',NULL,1,'2026-12-09 15:34:55'),
(4,'materia','PRODUCCION','ABIERTO',NULL,1,'2026-12-15 15:35:15'),
(5,'Materia Prima DIC 2026','MATERIA_PRIMA','ABIERTO',NULL,1,'2026-12-15 15:41:32');
/*!40000 ALTER TABLE `invprod_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_lectura`
--

DROP TABLE IF EXISTS `invprod_lectura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_lectura` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uuid` char(36) NOT NULL,
  `id_zona` int(11) NOT NULL,
  `id_pareja` int(11) NOT NULL,
  `conteo` tinyint(4) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `referencia` varchar(150) NOT NULL,
  `talla` varchar(10) NOT NULL,
  `cantidad` decimal(12,3) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL COMMENT 'vacio: captura sin credenciales',
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  KEY `idx_lectura` (`id_zona`,`conteo`,`id_pareja`,`codigo`),
  KEY `id_pareja` (`id_pareja`),
  CONSTRAINT `invprod_lectura_ibfk_1` FOREIGN KEY (`id_zona`) REFERENCES `invprod_zona` (`id`),
  CONSTRAINT `invprod_lectura_ibfk_2` FOREIGN KEY (`id_pareja`) REFERENCES `invprod_pareja` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_lectura`
--

LOCK TABLES `invprod_lectura` WRITE;
/*!40000 ALTER TABLE `invprod_lectura` DISABLE KEYS */;
INSERT INTO `invprod_lectura` VALUES
(1,'e56aa7ee-7ca8-43a2-8e49-1715b6145039',9,13,1,'CI072001047','701','CI0720010069P','47',1.000,1,'2026-12-04 19:40:09'),
(2,'c8d80c42-1458-4428-854a-d8d94c19d4b8',9,13,1,'CI072001047','701','CI0720010069P','47',1.000,1,'2026-12-04 19:48:29'),
(3,'a2515503-4e33-42ec-bd65-25cb9adbddcf',9,13,1,'CI0307011072','','','72',1.000,1,'2026-12-04 19:48:51'),
(4,'4e2c7080-e9f1-4426-9ed5-a396ecf83e64',9,13,1,'CI0307011072','','','72',-1.000,1,'2026-12-04 19:49:28'),
(5,'b9e77d07-8369-48bf-bf5a-7d583f1290ba',9,13,1,'CI0307011072','795','CI0307011070U','72',1.000,1,'2026-12-04 19:49:28'),
(6,'bd064596-5f42-45e6-9f86-fbc259880251',16,13,1,'CI072001047','701','N/A','47',1.000,1,'2026-12-04 19:49:44'),
(7,'0e6405ca-fd6c-4d7a-9de4-7b073fda325f',18,15,1,'CI072001038','','','38',1.000,NULL,'2026-12-09 13:05:30'),
(8,'523cb9ea-ff95-47fe-8c80-a7ab98997907',18,15,1,'CI072001038','','','38',-1.000,NULL,'2026-12-09 13:05:36'),
(9,'0435d483-151f-4d59-8c90-45c5584e3482',18,15,1,'CI072001038','703','CI0720010070P','38',1.000,NULL,'2026-12-09 13:05:36'),
(10,'6a85a77e-4f5b-4f0b-b7fc-afe607a90ce1',25,15,1,'CI072001038','701','N/A','38',1.000,NULL,'2026-12-09 13:42:31'),
(11,'ec0cb1fa-e425-42d1-ad1f-e1e357d1e074',25,15,1,'CI072001038','701','N/A','38',1.000,NULL,'2026-12-09 13:42:33'),
(12,'efe3ab52-c876-4469-a30c-4526ab64290f',25,15,1,'CI072001038','701','N/A','38',1.000,NULL,'2026-12-09 13:42:33'),
(13,'36f2c914-63ff-4b19-9240-ed19d57275ad',25,15,1,'CI072001038','701','N/A','38',1.000,NULL,'2026-12-09 13:42:33'),
(14,'f5346c5d-6866-4618-a644-e27a62db86d0',25,15,1,'CI072001038','701','N/A','38',1.000,NULL,'2026-12-09 13:42:34'),
(15,'54686465-18b8-48e7-97d4-8eb37e5bfe7d',25,15,1,'CI072001034','701','N/A','34',1.000,NULL,'2026-12-09 13:42:36'),
(16,'9a013f1d-ba37-49a2-b2b4-7463c9cb8f68',9,13,1,'CI0307011072','795','CI0307011070U','72',-1.000,NULL,'2026-12-09 14:13:47'),
(17,'30eb5511-c469-4de7-9df8-92a87a7d9554',9,13,1,'CI0307011072','703','CI0720010070P','72',1.000,NULL,'2026-12-09 14:13:47'),
(18,'e0bc784f-5009-4f85-8d5e-dd6cd9a6ac33',18,15,1,'CI072001038','703','CI0720010070P','38',-1.000,1,'2026-12-10 16:52:30'),
(19,'f727ba7e-cf47-4f47-b07f-60cb9c41b181',18,15,1,'CI072001038','765','CI0720010130P','38',1.000,1,'2026-12-10 16:52:30'),
(20,'01508227-4f52-4a33-9be6-35722c445535',18,15,1,'CI072001038','765','CI0720010130P','38',-1.000,1,'2026-12-10 16:52:44'),
(21,'093a6605-ede1-4cbc-9e64-c01d396bf46d',18,15,1,'CI072001038','764','CI0720010110P','38',1.000,1,'2026-12-10 16:52:44'),
(22,'8e3cd0d3-c46a-4cb7-813c-9b1dcf600df9',18,15,1,'CI072001038','764','CI0720010110P','38',-1.000,1,'2026-12-10 16:52:50'),
(23,'2ea4b1a0-780f-455a-8c5d-9f0beb796416',18,15,1,'CI072001038','711','CI0720010074P','38',1.000,1,'2026-12-10 16:52:50'),
(24,'71bdbc82-2bb0-41c5-9c2b-30bd08016e57',18,15,1,'CI072001038','711','CI0720010074P','38',-1.000,1,'2026-12-10 16:52:55'),
(25,'1db040a5-6cc2-4be8-8346-879a300c5de2',18,15,1,'CI072001038','710','CI0720010071P','38',1.000,1,'2026-12-10 16:52:55'),
(26,'fb561dd7-3479-4e84-a029-45ee656cdea7',18,15,1,'CI072001038','710','CI0720010071P','38',-1.000,1,'2026-12-10 16:53:00'),
(27,'53d7551d-06a1-487c-adbc-e2dc099176ba',18,15,1,'CI072001038','708','CI0720010084P','38',1.000,1,'2026-12-10 16:53:00'),
(28,'bbbe917f-88f3-4afb-b17d-6fccbc885e13',18,15,1,'CI072001038','708','CI0720010084P','38',-1.000,1,'2026-12-10 16:53:08'),
(29,'4e2343ec-7127-435e-a772-7dc2ba0d5e33',18,15,1,'CI072001038','707','CI0720010081P','38',1.000,1,'2026-12-10 16:53:08'),
(30,'5c9d4f9b-fcd0-4235-9541-dd511eb27b61',18,15,1,'CI072001038','707','CI0720010081P','38',-1.000,1,'2026-12-10 16:53:15'),
(31,'aa4f1fa2-2c1f-40ef-8cd1-8b74b60516ef',18,15,1,'CI072001038','704','CI0720010073P','38',1.000,1,'2026-12-10 16:53:15'),
(32,'25370a50-d6c8-4613-8aaa-5d60c27d66e0',18,15,1,'CI072001038','704','CI0720010073P','38',-1.000,1,'2026-12-10 16:53:27'),
(33,'8cda3c1a-a1fb-428f-814a-42114339e58c',18,15,1,'CI072001038','702','CI0720010077P','38',1.000,1,'2026-12-10 16:53:27'),
(34,'376e7e59-980a-4377-b968-296e5aedaab8',18,15,1,'CI072001038','702','CI0720010077P','38',-1.000,1,'2026-12-10 16:53:40'),
(35,'c25b62e5-5db2-4d97-9c09-47c9e5d1ee86',18,15,1,'CI072001038','701','CI0720010069P','38',1.000,1,'2026-12-10 16:53:40'),
(36,'21ff332d-b457-40cf-b849-d9be13efcc11',18,15,1,'CI072001033','','','33',1.000,1,'2026-12-10 16:54:06'),
(37,'dfdd6a03-16a0-4268-a63d-1fc44dc4b018',18,15,1,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:16:36'),
(38,'fad19fa2-ddf8-4388-bffe-4e562e5aad43',9,13,1,'CI072001047','701','CI0720010069P','47',1.000,NULL,'2026-12-15 14:16:51'),
(39,'8293812a-a9b1-446c-85bd-ac4a43d8cc6d',9,13,1,'CI072001047','701','CI0720010069P','47',1.000,NULL,'2026-12-15 14:16:52'),
(40,'07b275b8-3566-44f4-bb32-71ed2029f8e0',9,13,1,'CI072001047','701','CI0720010069P','47',1.000,NULL,'2026-12-15 14:16:55'),
(41,'4d636fdb-105d-4612-a769-cd7a44a63233',18,15,1,'CI072001047','','','47',-1.000,NULL,'2026-12-15 14:17:28'),
(42,'1d2d2594-d01d-4ee9-8ab7-0267ee979499',18,15,1,'CI072001047','701','CI0720010069P','47',1.000,NULL,'2026-12-15 14:17:28'),
(43,'f69253a9-fce5-4a82-b738-608884249c30',18,15,1,'CI072001033','','','33',-1.000,NULL,'2026-12-15 14:17:35'),
(44,'c37a3bcd-6116-49ec-8d57-01e94f50192d',18,15,1,'CI072001033','701','CI0720010069P','33',1.000,NULL,'2026-12-15 14:17:35'),
(45,'45a1c71c-53df-4f22-abf2-4da0a208e5e4',18,16,2,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:18:17'),
(46,'30f140cb-c022-4b08-9596-7c5e33c8c847',18,16,2,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:18:18'),
(47,'27e35330-3274-4547-9d50-325ec386f78f',18,16,2,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:18:18'),
(48,'c2f26373-5fe7-42bb-a967-1cf6f64382e4',18,16,2,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:18:19'),
(49,'ed2ed873-dbb7-4a1a-b8b7-d137bdfcaeae',18,16,2,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:18:20'),
(50,'7c84e7ba-8d04-4340-828a-1923c7e44a21',18,16,2,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:18:21'),
(51,'2f95393f-1288-49e4-904d-54efc6400157',18,16,2,'CI072001047','','','47',1.000,NULL,'2026-12-15 14:18:21'),
(52,'99c6e82b-b66a-47c9-9a5d-7584ebf0e587',18,16,2,'CI072001047','','','47',-7.000,NULL,'2026-12-15 14:18:26'),
(53,'1c3b5c1f-11e4-4009-b61d-10b02734a166',18,16,2,'CI072001047','701','CI0720010069P','47',7.000,NULL,'2026-12-15 14:18:26'),
(54,'20ab3aee-51d7-40e3-9920-ddd2decb9178',18,16,2,'CI072001034','','','34',1.000,NULL,'2026-12-15 14:18:39'),
(55,'d1b71c14-b758-4c4e-ac91-8b104908a91a',18,16,2,'CI072001037','','','37',1.000,NULL,'2026-12-15 14:18:45'),
(56,'01b888dd-b170-49b0-95a6-cd2092c51013',18,16,2,'CI072001037','','','37',-1.000,NULL,'2026-12-15 14:18:50'),
(57,'aea28b69-2525-4ab3-b22f-ac96845d0ce8',18,16,2,'CI072001037','701','CI0720010069P','37',1.000,NULL,'2026-12-15 14:18:50'),
(58,'389b65c9-e2c2-4a68-8c9e-ec39fceef941',18,16,2,'CI072001034','','','34',-1.000,NULL,'2026-12-15 14:18:57'),
(59,'e67c88f7-3ffc-4691-8628-6bc4208e0dc6',18,16,2,'CI072001034','701','CI0720010069P','34',1.000,NULL,'2026-12-15 14:18:57');
/*!40000 ALTER TABLE `invprod_lectura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_pareja`
--

DROP TABLE IF EXISTS `invprod_pareja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_pareja` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_inventario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pareja` (`id_inventario`,`nombre`),
  CONSTRAINT `invprod_pareja_ibfk_1` FOREIGN KEY (`id_inventario`) REFERENCES `invprod_inventario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_pareja`
--

LOCK TABLES `invprod_pareja` WRITE;
/*!40000 ALTER TABLE `invprod_pareja` DISABLE KEYS */;
INSERT INTO `invprod_pareja` VALUES
(13,1,'pareja1'),
(14,1,'pareja2'),
(15,2,'Pareja 1'),
(24,2,'Pareja 10'),
(25,2,'Pareja 11'),
(26,2,'Pareja 12'),
(16,2,'Pareja 2'),
(17,2,'Pareja 3'),
(18,2,'Pareja 4'),
(19,2,'Pareja 5'),
(20,2,'Pareja 6'),
(21,2,'Pareja 7'),
(22,2,'Pareja 8'),
(23,2,'Pareja 9'),
(27,3,'Pareja 1'),
(36,3,'Pareja 10'),
(37,3,'Pareja 11'),
(38,3,'Pareja 12'),
(28,3,'Pareja 2'),
(29,3,'Pareja 3'),
(30,3,'Pareja 4'),
(31,3,'Pareja 5'),
(32,3,'Pareja 6'),
(33,3,'Pareja 7'),
(34,3,'Pareja 8'),
(35,3,'Pareja 9'),
(39,4,'Pareja 1'),
(48,4,'Pareja 10'),
(49,4,'Pareja 11'),
(50,4,'Pareja 12'),
(40,4,'Pareja 2'),
(41,4,'Pareja 3'),
(42,4,'Pareja 4'),
(43,4,'Pareja 5'),
(44,4,'Pareja 6'),
(45,4,'Pareja 7'),
(46,4,'Pareja 8'),
(47,4,'Pareja 9'),
(51,5,'Pareja 1'),
(60,5,'Pareja 10'),
(61,5,'Pareja 11'),
(62,5,'Pareja 12'),
(52,5,'Pareja 2'),
(53,5,'Pareja 3'),
(54,5,'Pareja 4'),
(55,5,'Pareja 5'),
(56,5,'Pareja 6'),
(57,5,'Pareja 7'),
(58,5,'Pareja 8'),
(59,5,'Pareja 9');
/*!40000 ALTER TABLE `invprod_pareja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_resultado`
--

DROP TABLE IF EXISTS `invprod_resultado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_resultado` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_zona` int(11) NOT NULL,
  `ronda` int(11) NOT NULL,
  `detalle` longtext NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_resultado` (`id_zona`,`ronda`),
  CONSTRAINT `invprod_resultado_ibfk_1` FOREIGN KEY (`id_zona`) REFERENCES `invprod_zona` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_resultado`
--

LOCK TABLES `invprod_resultado` WRITE;
/*!40000 ALTER TABLE `invprod_resultado` DISABLE KEYS */;
INSERT INTO `invprod_resultado` VALUES
(1,22,0,'[{\"codigo\":\"1010000054640\",\"sku\":\"546\",\"talla\":\"40\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[],\"final\":null},{\"codigo\":\"1010000054638\",\"sku\":\"546\",\"talla\":\"38\",\"c1\":2,\"c2\":0,\"diferencia\":-2,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[],\"final\":null},{\"codigo\":\"1010000054634\",\"sku\":\"546\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[],\"final\":null},{\"codigo\":\"1010000054633\",\"sku\":\"N/A\",\"talla\":\"33\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[],\"final\":null}]',1,'2026-12-05 12:59:15'),
(2,22,1,'[{\"codigo\":\"1010000054640\",\"sku\":\"546\",\"talla\":\"40\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"1010000054638\",\"sku\":\"546\",\"talla\":\"38\",\"c1\":2,\"c2\":0,\"diferencia\":-2,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[2],\"final\":2},{\"codigo\":\"1010000054634\",\"sku\":\"546\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"1010000054633\",\"sku\":\"N/A\",\"talla\":\"33\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1}]',1,'2026-12-05 13:00:02'),
(3,18,0,'[{\"codigo\":\"CI072001033\",\"sku\":\"701\",\"talla\":\"33\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[],\"final\":null},{\"codigo\":\"CI072001038\",\"sku\":\"701\",\"talla\":\"38\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[],\"final\":null},{\"codigo\":\"CI072001047\",\"sku\":\"701\",\"talla\":\"47\",\"c1\":1,\"c2\":7,\"diferencia\":6,\"causa\":\"CANTIDAD\",\"reconteos\":[],\"final\":null},{\"codigo\":\"CI072001034\",\"sku\":\"701\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[],\"final\":null},{\"codigo\":\"CI072001037\",\"sku\":\"701\",\"talla\":\"37\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[],\"final\":null}]',1,'2026-12-15 14:19:06'),
(4,18,1,'[{\"codigo\":\"CI072001033\",\"sku\":\"701\",\"talla\":\"33\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001038\",\"sku\":\"701\",\"talla\":\"38\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001047\",\"sku\":\"701\",\"talla\":\"47\",\"c1\":1,\"c2\":7,\"diferencia\":6,\"causa\":\"CANTIDAD\",\"reconteos\":[7],\"final\":7},{\"codigo\":\"CI072001034\",\"sku\":\"701\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001037\",\"sku\":\"701\",\"talla\":\"37\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1}]',1,'2026-12-15 14:19:34');
/*!40000 ALTER TABLE `invprod_resultado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_zona`
--

DROP TABLE IF EXISTS `invprod_zona`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_zona` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_inventario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo` enum('NORMAL','TERMINADA') NOT NULL DEFAULT 'NORMAL' COMMENT 'TERMINADA: fija, se digita el SKU',
  `estado` varchar(40) NOT NULL DEFAULT 'Pendiente de conteos',
  `ronda` int(11) NOT NULL DEFAULT 0,
  `ronda_base` int(11) NOT NULL DEFAULT 0 COMMENT 'Ronda donde empieza la validacion actual',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_zona` (`id_inventario`,`nombre`),
  CONSTRAINT `invprod_zona_ibfk_1` FOREIGN KEY (`id_inventario`) REFERENCES `invprod_inventario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_zona`
--

LOCK TABLES `invprod_zona` WRITE;
/*!40000 ALTER TABLE `invprod_zona` DISABLE KEYS */;
INSERT INTO `invprod_zona` VALUES
(9,1,'TERMINADA 1','TERMINADA','Pendiente de conteos',0,0),
(10,1,'TERMINADA 2','TERMINADA','Pendiente de conteos',0,0),
(11,1,'TERMINADA 3','TERMINADA','Pendiente de conteos',0,0),
(12,1,'TERMINADA 4','TERMINADA','Pendiente de conteos',0,0),
(16,1,'pruba','NORMAL','Pendiente de conteos',0,0),
(17,1,'logistica','NORMAL','Pendiente de conteos',0,0),
(18,2,'TERMINADA 1','TERMINADA','Validado correctamente',1,0),
(19,2,'TERMINADA 2','TERMINADA','Pendiente de conteos',0,0),
(20,2,'TERMINADA 3','TERMINADA','Pendiente de conteos',0,0),
(21,2,'TERMINADA 4','TERMINADA','Pendiente de conteos',0,0),
(22,2,'Terceros','NORMAL','Validado correctamente',1,0),
(23,2,'oficina','NORMAL','Pendiente de conteos',0,0),
(24,1,'SEGUNDAS','NORMAL','Pendiente de conteos',0,0),
(25,2,'SEGUNDAS','NORMAL','Pendiente de conteos',0,0),
(26,3,'TERMINADA 1','TERMINADA','Pendiente de conteos',0,0),
(27,3,'TERMINADA 2','TERMINADA','Pendiente de conteos',0,0),
(28,3,'TERMINADA 3','TERMINADA','Pendiente de conteos',0,0),
(29,3,'TERMINADA 4','TERMINADA','Pendiente de conteos',0,0),
(30,4,'TERMINADA 1','TERMINADA','Pendiente de conteos',0,0),
(31,4,'TERMINADA 2','TERMINADA','Pendiente de conteos',0,0),
(32,4,'TERMINADA 3','TERMINADA','Pendiente de conteos',0,0),
(33,4,'TERMINADA 4','TERMINADA','Pendiente de conteos',0,0);
/*!40000 ALTER TABLE `invprod_zona` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18  8:36:54
