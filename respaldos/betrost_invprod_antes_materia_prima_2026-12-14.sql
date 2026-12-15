/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: betrost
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
-- Table structure for table `invprod_inventario`
--

DROP TABLE IF EXISTS `invprod_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_inventario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `estado` enum('ABIERTO','CERRADO') NOT NULL DEFAULT 'ABIERTO',
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_inventario`
--

LOCK TABLES `invprod_inventario` WRITE;
/*!40000 ALTER TABLE `invprod_inventario` DISABLE KEYS */;
INSERT INTO `invprod_inventario` VALUES
(1,'pryba','ABIERTO',1,'2026-12-03 19:58:25'),
(2,'logistica','ABIERTO',1,'2026-12-05 12:35:24'),
(3,'opiuyhn','ABIERTO',1,'2026-12-09 15:34:55');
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
  `cantidad` decimal(10,1) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL COMMENT 'vacio: captura sin credenciales',
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  KEY `idx_lectura` (`id_zona`,`conteo`,`id_pareja`,`codigo`),
  KEY `id_pareja` (`id_pareja`),
  CONSTRAINT `invprod_lectura_ibfk_1` FOREIGN KEY (`id_zona`) REFERENCES `invprod_zona` (`id`),
  CONSTRAINT `invprod_lectura_ibfk_2` FOREIGN KEY (`id_pareja`) REFERENCES `invprod_pareja` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_lectura`
--

LOCK TABLES `invprod_lectura` WRITE;
/*!40000 ALTER TABLE `invprod_lectura` DISABLE KEYS */;
INSERT INTO `invprod_lectura` VALUES
(1,'e56aa7ee-7ca8-43a2-8e49-1715b6145039',9,13,1,'CI072001047','701','CI0720010069P','47',1.0,1,'2026-12-04 19:40:09'),
(2,'c8d80c42-1458-4428-854a-d8d94c19d4b8',9,13,1,'CI072001047','701','CI0720010069P','47',1.0,1,'2026-12-04 19:48:29'),
(3,'a2515503-4e33-42ec-bd65-25cb9adbddcf',9,13,1,'CI0307011072','','','72',1.0,1,'2026-12-04 19:48:51'),
(4,'4e2c7080-e9f1-4426-9ed5-a396ecf83e64',9,13,1,'CI0307011072','','','72',-1.0,1,'2026-12-04 19:49:28'),
(5,'b9e77d07-8369-48bf-bf5a-7d583f1290ba',9,13,1,'CI0307011072','795','CI0307011070U','72',1.0,1,'2026-12-04 19:49:28'),
(6,'bd064596-5f42-45e6-9f86-fbc259880251',16,13,1,'CI072001047','701','N/A','47',1.0,1,'2026-12-04 19:49:44'),
(7,'0e6405ca-fd6c-4d7a-9de4-7b073fda325f',18,15,1,'CI072001038','','','38',1.0,NULL,'2026-12-09 13:05:30'),
(8,'523cb9ea-ff95-47fe-8c80-a7ab98997907',18,15,1,'CI072001038','','','38',-1.0,NULL,'2026-12-09 13:05:36'),
(9,'0435d483-151f-4d59-8c90-45c5584e3482',18,15,1,'CI072001038','703','CI0720010070P','38',1.0,NULL,'2026-12-09 13:05:36'),
(10,'6a85a77e-4f5b-4f0b-b7fc-afe607a90ce1',25,15,1,'CI072001038','701','N/A','38',1.0,NULL,'2026-12-09 13:42:31'),
(11,'ec0cb1fa-e425-42d1-ad1f-e1e357d1e074',25,15,1,'CI072001038','701','N/A','38',1.0,NULL,'2026-12-09 13:42:33'),
(12,'efe3ab52-c876-4469-a30c-4526ab64290f',25,15,1,'CI072001038','701','N/A','38',1.0,NULL,'2026-12-09 13:42:33'),
(13,'36f2c914-63ff-4b19-9240-ed19d57275ad',25,15,1,'CI072001038','701','N/A','38',1.0,NULL,'2026-12-09 13:42:33'),
(14,'f5346c5d-6866-4618-a644-e27a62db86d0',25,15,1,'CI072001038','701','N/A','38',1.0,NULL,'2026-12-09 13:42:34'),
(15,'54686465-18b8-48e7-97d4-8eb37e5bfe7d',25,15,1,'CI072001034','701','N/A','34',1.0,NULL,'2026-12-09 13:42:36'),
(16,'9a013f1d-ba37-49a2-b2b4-7463c9cb8f68',9,13,1,'CI0307011072','795','CI0307011070U','72',-1.0,NULL,'2026-12-09 14:13:47'),
(17,'30eb5511-c469-4de7-9df8-92a87a7d9554',9,13,1,'CI0307011072','703','CI0720010070P','72',1.0,NULL,'2026-12-09 14:13:47'),
(18,'e0bc784f-5009-4f85-8d5e-dd6cd9a6ac33',18,15,1,'CI072001038','703','CI0720010070P','38',-1.0,1,'2026-12-10 16:52:30'),
(19,'f727ba7e-cf47-4f47-b07f-60cb9c41b181',18,15,1,'CI072001038','765','CI0720010130P','38',1.0,1,'2026-12-10 16:52:30'),
(20,'01508227-4f52-4a33-9be6-35722c445535',18,15,1,'CI072001038','765','CI0720010130P','38',-1.0,1,'2026-12-10 16:52:44'),
(21,'093a6605-ede1-4cbc-9e64-c01d396bf46d',18,15,1,'CI072001038','764','CI0720010110P','38',1.0,1,'2026-12-10 16:52:44'),
(22,'8e3cd0d3-c46a-4cb7-813c-9b1dcf600df9',18,15,1,'CI072001038','764','CI0720010110P','38',-1.0,1,'2026-12-10 16:52:50'),
(23,'2ea4b1a0-780f-455a-8c5d-9f0beb796416',18,15,1,'CI072001038','711','CI0720010074P','38',1.0,1,'2026-12-10 16:52:50'),
(24,'71bdbc82-2bb0-41c5-9c2b-30bd08016e57',18,15,1,'CI072001038','711','CI0720010074P','38',-1.0,1,'2026-12-10 16:52:55'),
(25,'1db040a5-6cc2-4be8-8346-879a300c5de2',18,15,1,'CI072001038','710','CI0720010071P','38',1.0,1,'2026-12-10 16:52:55'),
(26,'fb561dd7-3479-4e84-a029-45ee656cdea7',18,15,1,'CI072001038','710','CI0720010071P','38',-1.0,1,'2026-12-10 16:53:00'),
(27,'53d7551d-06a1-487c-adbc-e2dc099176ba',18,15,1,'CI072001038','708','CI0720010084P','38',1.0,1,'2026-12-10 16:53:00'),
(28,'bbbe917f-88f3-4afb-b17d-6fccbc885e13',18,15,1,'CI072001038','708','CI0720010084P','38',-1.0,1,'2026-12-10 16:53:08'),
(29,'4e2343ec-7127-435e-a772-7dc2ba0d5e33',18,15,1,'CI072001038','707','CI0720010081P','38',1.0,1,'2026-12-10 16:53:08'),
(30,'5c9d4f9b-fcd0-4235-9541-dd511eb27b61',18,15,1,'CI072001038','707','CI0720010081P','38',-1.0,1,'2026-12-10 16:53:15'),
(31,'aa4f1fa2-2c1f-40ef-8cd1-8b74b60516ef',18,15,1,'CI072001038','704','CI0720010073P','38',1.0,1,'2026-12-10 16:53:15'),
(32,'25370a50-d6c8-4613-8aaa-5d60c27d66e0',18,15,1,'CI072001038','704','CI0720010073P','38',-1.0,1,'2026-12-10 16:53:27'),
(33,'8cda3c1a-a1fb-428f-814a-42114339e58c',18,15,1,'CI072001038','702','CI0720010077P','38',1.0,1,'2026-12-10 16:53:27'),
(34,'376e7e59-980a-4377-b968-296e5aedaab8',18,15,1,'CI072001038','702','CI0720010077P','38',-1.0,1,'2026-12-10 16:53:40'),
(35,'c25b62e5-5db2-4d97-9c09-47c9e5d1ee86',18,15,1,'CI072001038','701','CI0720010069P','38',1.0,1,'2026-12-10 16:53:40'),
(36,'21ff332d-b457-40cf-b849-d9be13efcc11',18,15,1,'CI072001033','','','33',1.0,1,'2026-12-10 16:54:06');
/*!40000 ALTER TABLE `invprod_lectura` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 12:53:55
