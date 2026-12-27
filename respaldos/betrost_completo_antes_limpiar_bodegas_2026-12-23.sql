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
-- Table structure for table `auditoria`
--

DROP TABLE IF EXISTS `auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria` (
  `id_auditoria` int(11) NOT NULL AUTO_INCREMENT,
  `tabla` varchar(64) NOT NULL COMMENT 'tabla o dominio afectado',
  `accion` varchar(32) NOT NULL COMMENT 'CREAR|MODIFICAR|ELIMINAR|CAMBIAR_ESTADO',
  `id_registro` int(11) DEFAULT NULL COMMENT 'PK de la fila afectada',
  `id_usuario` int(11) DEFAULT NULL COMMENT 'quién lo hizo; NULL si ya no existe',
  `usuario` varchar(150) DEFAULT NULL COMMENT 'nombre del actor en el momento del hecho',
  `ip` varchar(45) DEFAULT NULL COMMENT 'IPv4 o IPv6 del cliente',
  `user_agent` varchar(512) DEFAULT NULL,
  `datos_antes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_antes`)),
  `datos_despues` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_despues`)),
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_auditoria`),
  KEY `idx_auditoria_fecha` (`fecha`),
  KEY `idx_auditoria_tabla` (`tabla`,`accion`),
  KEY `idx_auditoria_usuario` (`id_usuario`),
  CONSTRAINT `fk_auditoria_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria`
--

LOCK TABLES `auditoria` WRITE;
/*!40000 ALTER TABLE `auditoria` DISABLE KEYS */;
INSERT INTO `auditoria` VALUES
(17,'productos','INSERT',21,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36',NULL,'{\"codigo\":\"CI0001\",\"caracteristica\":\"Ejemplo\"}','2026-10-22 00:03:53'),
(18,'invprod_inventario','CREAR',1,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"pryba\"}','2026-12-03 19:58:25'),
(19,'invprod_zona','ELIMINAR',1,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:41:53'),
(20,'invprod_zona','ELIMINAR',2,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:41:54'),
(21,'invprod_zona','ELIMINAR',3,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:41:55'),
(22,'invprod_zona','ELIMINAR',4,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:41:57'),
(23,'invprod_zona','ELIMINAR',5,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:41:58'),
(24,'invprod_zona','ELIMINAR',6,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:00'),
(25,'invprod_zona','ELIMINAR',7,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:01'),
(26,'invprod_zona','ELIMINAR',8,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:07'),
(27,'invprod_pareja','ELIMINAR',1,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:13'),
(28,'invprod_pareja','ELIMINAR',2,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:14'),
(29,'invprod_pareja','ELIMINAR',3,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:16'),
(30,'invprod_pareja','ELIMINAR',4,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:17'),
(31,'invprod_pareja','ELIMINAR',5,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:19'),
(32,'invprod_pareja','ELIMINAR',6,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:20'),
(33,'invprod_pareja','ELIMINAR',7,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:22'),
(34,'invprod_pareja','ELIMINAR',8,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:24'),
(35,'invprod_pareja','ELIMINAR',9,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:26'),
(36,'invprod_pareja','ELIMINAR',10,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:27'),
(37,'invprod_pareja','ELIMINAR',11,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:29'),
(38,'invprod_pareja','ELIMINAR',12,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,NULL,'2026-12-04 14:42:32'),
(39,'invprod_pareja','CREAR',13,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"pareja1\"}','2026-12-04 19:39:23'),
(40,'invprod_lectura','MODIFICAR',9,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','{\"codigo\":\"CI0307011072\",\"conteo\":1,\"id_pareja\":13,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"795\",\"referencia\":\"CI0307011070U\"}','2026-12-04 19:49:28'),
(41,'invprod_zona','CREAR',16,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"pruba\"}','2026-12-04 19:49:34'),
(42,'invprod_zona','CREAR',17,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"nombre\":\"logistica\"}','2026-12-05 12:34:46'),
(43,'invprod_pareja','CREAR',14,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"nombre\":\"pareja2\"}','2026-12-05 12:34:50'),
(44,'invprod_inventario','CREAR',2,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"nombre\":\"logistica\"}','2026-12-05 12:35:24'),
(45,'invprod_zona','CREAR',22,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"nombre\":\"Terceros\"}','2026-12-05 12:35:48'),
(46,'invprod_zona','CREAR',23,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"nombre\":\"oficina\"}','2026-12-05 12:35:55'),
(47,'invprod_archivo','CARGAR',2,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"zona\":22,\"tipo\":\"CONTEO_1\",\"ronda\":0,\"productos\":2}','2026-12-05 12:36:41'),
(48,'invprod_archivo','CARGAR',3,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"zona\":22,\"tipo\":\"CONTEO_2\",\"ronda\":0,\"productos\":2}','2026-12-05 12:57:48'),
(49,'invprod_resultado','COMPARAR',22,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"ronda\":0,\"productos\":4,\"pendientes\":4}','2026-12-05 12:59:15'),
(50,'invprod_archivo','CARGAR',5,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"zona\":22,\"tipo\":\"RECONTEO\",\"ronda\":0,\"productos\":4}','2026-12-05 13:00:01'),
(51,'invprod_resultado','VALIDAR_RECONTEO',22,1,'Gian','::ffff:127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0',NULL,'{\"ronda\":1,\"productos\":4,\"pendientes\":0}','2026-12-05 13:00:02'),
(52,'invprod_zona','CREAR',24,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"SEGUNDAS\"}','2026-12-05 17:37:12'),
(53,'invprod_zona','CREAR',25,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"SEGUNDAS\"}','2026-12-05 17:37:32'),
(54,'invprod_archivo','CARGAR',8,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"zona\":25,\"tipo\":\"CONTEO_1\",\"ronda\":0,\"productos\":2}','2026-12-05 17:37:54'),
(55,'invprod_lectura','MODIFICAR',18,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"703\",\"referencia\":\"CI0720010070P\"}','2026-12-09 13:05:36'),
(56,'invprod_lectura','MODIFICAR',9,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','{\"codigo\":\"CI0307011072\",\"conteo\":1,\"id_pareja\":13,\"sku\":\"795\",\"cantidad\":1}','{\"sku\":\"703\",\"referencia\":\"CI0720010070P\"}','2026-12-09 14:13:47'),
(57,'invprod_inventario','CREAR',3,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"opiuyhn\"}','2026-12-09 15:34:55'),
(58,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"703\",\"cantidad\":1}','{\"sku\":\"765\",\"referencia\":\"CI0720010130P\"}','2026-12-10 16:52:30'),
(59,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"765\",\"cantidad\":1}','{\"sku\":\"764\",\"referencia\":\"CI0720010110P\"}','2026-12-10 16:52:44'),
(60,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"764\",\"cantidad\":1}','{\"sku\":\"711\",\"referencia\":\"CI0720010074P\"}','2026-12-10 16:52:50'),
(61,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"711\",\"cantidad\":1}','{\"sku\":\"710\",\"referencia\":\"CI0720010071P\"}','2026-12-10 16:52:55'),
(62,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"710\",\"cantidad\":1}','{\"sku\":\"708\",\"referencia\":\"CI0720010084P\"}','2026-12-10 16:53:00'),
(63,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"708\",\"cantidad\":1}','{\"sku\":\"707\",\"referencia\":\"CI0720010081P\"}','2026-12-10 16:53:08'),
(64,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"707\",\"cantidad\":1}','{\"sku\":\"704\",\"referencia\":\"CI0720010073P\"}','2026-12-10 16:53:15'),
(65,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"704\",\"cantidad\":1}','{\"sku\":\"702\",\"referencia\":\"CI0720010077P\"}','2026-12-10 16:53:27'),
(66,'invprod_lectura','MODIFICAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001038\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"702\",\"cantidad\":1}','{\"sku\":\"701\",\"referencia\":\"CI0720010069P\"}','2026-12-10 16:53:40'),
(67,'invprod_lectura','MODIFICAR',18,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001047\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"701\",\"referencia\":\"CI0720010069P\"}','2026-12-15 14:17:28'),
(68,'invprod_lectura','MODIFICAR',18,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001033\",\"conteo\":1,\"id_pareja\":15,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"701\",\"referencia\":\"CI0720010069P\"}','2026-12-15 14:17:35'),
(69,'invprod_archivo','CARGAR',11,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"zona\":18,\"tipo\":\"CONTEO_1\",\"ronda\":0,\"productos\":3}','2026-12-15 14:18:05'),
(70,'invprod_lectura','MODIFICAR',18,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001047\",\"conteo\":2,\"id_pareja\":16,\"sku\":\"\",\"cantidad\":7}','{\"sku\":\"701\",\"referencia\":\"CI0720010069P\"}','2026-12-15 14:18:26'),
(71,'invprod_lectura','MODIFICAR',18,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001037\",\"conteo\":2,\"id_pareja\":16,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"701\",\"referencia\":\"CI0720010069P\"}','2026-12-15 14:18:50'),
(72,'invprod_lectura','MODIFICAR',18,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072001034\",\"conteo\":2,\"id_pareja\":16,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"701\",\"referencia\":\"CI0720010069P\"}','2026-12-15 14:18:57'),
(73,'invprod_archivo','CARGAR',13,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"zona\":18,\"tipo\":\"CONTEO_2\",\"ronda\":0,\"productos\":3}','2026-12-15 14:19:04'),
(74,'invprod_resultado','COMPARAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"ronda\":0,\"productos\":5,\"pendientes\":5}','2026-12-15 14:19:06'),
(75,'invprod_archivo','CARGAR',15,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"zona\":18,\"tipo\":\"RECONTEO\",\"ronda\":0,\"productos\":5}','2026-12-15 14:19:33'),
(76,'invprod_resultado','VALIDAR_RECONTEO',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"ronda\":1,\"productos\":5,\"pendientes\":0}','2026-12-15 14:19:34'),
(77,'invprod_inventario','CERRAR',1,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','{\"estado\":\"ABIERTO\"}','{\"estado\":\"CERRADO\",\"nota\":\"se cierra el inventario dic 2026\"}','2026-12-15 15:23:07'),
(78,'invprod_inventario','CREAR',4,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"materia\",\"tipo\":\"PRODUCCION\"}','2026-12-15 15:35:15'),
(79,'invprod_inventario','CREAR',5,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"Materia Prima DIC 2026\",\"tipo\":\"MATERIA_PRIMA\"}','2026-12-15 15:41:32'),
(80,'invprod_catalogo_mp','IMPORTAR',NULL,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"productos\":852,\"nuevos\":852,\"actualizados\":0,\"sinCambios\":0,\"conservados\":0,\"numericos\":0}','2026-12-18 16:44:09'),
(81,'invprod_producto_mp','MODIFICAR',5,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"5000000000300\"}','{\"codigo\":\"5000000000300\",\"referencia\":\"PRUEBAS\",\"descripcion\":\"PRUBAS\"}','2026-12-18 16:59:31'),
(82,'invprod_archivo','CARGAR',18,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"zona\":34,\"tipo\":\"CONTEO_1\",\"ronda\":0,\"productos\":4}','2026-12-18 17:02:38'),
(83,'invprod_archivo','CARGAR',20,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"zona\":34,\"tipo\":\"CONTEO_2\",\"ronda\":0,\"productos\":4}','2026-12-18 17:04:14'),
(84,'invprod_resultado','COMPARAR',34,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"ronda\":0,\"productos\":4,\"pendientes\":2}','2026-12-18 17:04:16'),
(85,'invprod_archivo','CARGAR',22,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"zona\":34,\"tipo\":\"RECONTEO\",\"ronda\":0,\"productos\":2}','2026-12-18 17:04:47'),
(86,'invprod_resultado','VALIDAR_RECONTEO',34,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"ronda\":1,\"productos\":4,\"pendientes\":0}','2026-12-18 17:04:48'),
(87,'invprod_catalogo_mp','IMPORTAR',NULL,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"productos\":852,\"nuevos\":0,\"actualizados\":0,\"sinCambios\":852,\"conservados\":0,\"numericos\":0}','2026-12-18 19:26:55'),
(88,'invprod_producto_mp','MODIFICAR',5,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"5000000000800\"}','{\"codigo\":\"5000000000800\",\"referencia\":\"PRUYGT\",\"descripcion\":\"HJKVIK\"}','2026-12-18 19:33:43'),
(89,'invprod_producto_mp','MODIFICAR',5,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"5000000000800\",\"referencia\":\"PRUYGT\",\"descripcion\":\"HJKVIK\"}','{\"codigo\":\"5000000000800\",\"referencia\":null}','2026-12-18 19:33:52'),
(90,'invprod_inventario','CREAR',6,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"Pruebas\",\"tipo\":\"MATERIA_PRIMA\"}','2026-12-21 14:19:32'),
(91,'invprod_lectura','MODIFICAR',26,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072101036\",\"conteo\":1,\"id_pareja\":27,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"444\",\"referencia\":\"CI0701010042P\"}','2026-12-22 16:20:53'),
(92,'invprod_lectura','MODIFICAR',26,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072101036\",\"sku\":\"444\",\"conteo\":1,\"talla\":\"36\"}','{\"talla\":\"44\"}','2026-12-22 16:20:56'),
(93,'invprod_lectura','MODIFICAR',26,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CV010001640\",\"conteo\":1,\"id_pareja\":27,\"sku\":\"\",\"cantidad\":1}','{\"sku\":\"103\",\"referencia\":\"CV0100016040P\"}','2026-12-22 16:26:15'),
(94,'invprod_zona','CREAR',42,1,'Gian','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36',NULL,'{\"nombre\":\"montaje\"}','2026-12-22 16:27:06'),
(95,'invprod_lectura','MODIFICAR',26,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072101036\",\"sku\":\"444\",\"conteo\":1,\"talla\":\"44\"}','{\"talla\":\"48\"}','2026-12-22 16:43:51'),
(96,'invprod_lectura','MODIFICAR',26,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072101036\",\"sku\":\"444\",\"conteo\":1,\"talla\":\"48\"}','{\"talla\":\"41\"}','2026-12-22 16:44:23'),
(97,'invprod_lectura','MODIFICAR',26,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072101036\",\"sku\":\"444\",\"conteo\":1,\"talla\":\"41\"}','{\"talla\":\"47\"}','2026-12-22 16:44:43'),
(98,'invprod_lectura','MODIFICAR',26,NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','{\"codigo\":\"CI072101036\",\"sku\":\"444\",\"conteo\":1,\"talla\":\"47\"}','{\"talla\":\"45\"}','2026-12-22 16:44:57');
/*!40000 ALTER TABLE `auditoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bodegas`
--

DROP TABLE IF EXISTS `bodegas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bodegas` (
  `id_bodega` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `capacidad` int(11) DEFAULT NULL,
  `estado` enum('ACTIVA','INACTIVA') DEFAULT 'ACTIVA',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_bodega`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bodegas`
--

LOCK TABLES `bodegas` WRITE;
/*!40000 ALTER TABLE `bodegas` DISABLE KEYS */;
INSERT INTO `bodegas` VALUES
(1,'Corte Materiales',100,'ACTIVA','2025-06-25 20:48:34'),
(2,'Montaje Proceso',100,'ACTIVA','2025-06-25 20:48:34'),
(4,'Vulcanizado Proceso',100,'ACTIVA','2025-06-25 20:48:34'),
(5,'Guarnecida Proceso',100,'ACTIVA','2025-08-12 18:11:45'),
(6,'Terminada Proceso',100,'ACTIVA','2026-01-14 19:26:50'),
(7,'Jose Andres Villa Restrepo',100,'ACTIVA','2026-03-04 00:41:49'),
(8,'Luis Javier Quintero Quintero',100,'ACTIVA','2026-03-04 00:42:21'),
(9,'Jorge Wiliam Goez Gil',100,'ACTIVA','2026-03-04 00:42:29'),
(10,'Maquiladora Dativel',100,'ACTIVA','2026-03-04 00:42:37'),
(11,'Maria Isaura Castaño Cespedez',100,'ACTIVA','2026-03-04 00:42:45'),
(12,'Nabor Soto Cataño',100,'ACTIVA','2026-03-04 00:42:56'),
(13,'Lisett Blindon Zapata',100,'ACTIVA','2026-03-04 00:43:05'),
(14,'Santiago Torres Diaz',100,'ACTIVA','2026-03-04 00:43:13'),
(15,'Maria Gilma De Botero Hincapie',100,'ACTIVA','2026-03-04 00:43:21'),
(16,'Augusto Javier Molina Garcia',100,'ACTIVA','2026-03-04 00:43:29'),
(17,'joany del Rosario ramirez Perez',100,'ACTIVA','2026-03-04 00:43:36'),
(18,'Jesus Maria Velandia Rosales',100,'ACTIVA','2026-03-04 00:43:43'),
(19,'Santiago Murillo Gil',100,'ACTIVA','2026-03-04 00:43:53'),
(21,'Montaje Completo',100,'ACTIVA','2026-03-04 17:20:12'),
(22,'Vulcanizado Completo',100,'ACTIVA','2026-03-04 17:20:18'),
(23,'Guarnecidad Completo',100,'ACTIVA','2026-03-04 17:20:24'),
(25,'Terminada Completo',100,'ACTIVA','2026-03-04 19:29:57');
/*!40000 ALTER TABLE `bodegas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caracteristicas`
--

DROP TABLE IF EXISTS `caracteristicas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `caracteristicas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `valor` varchar(10) NOT NULL,
  `estado` enum('ACTIVA','INACTIVA') DEFAULT 'ACTIVA',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `valor` (`valor`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caracteristicas`
--

LOCK TABLES `caracteristicas` WRITE;
/*!40000 ALTER TABLE `caracteristicas` DISABLE KEYS */;
INSERT INTO `caracteristicas` VALUES
(1,'30P','ACTIVA','2026-09-10 16:06:17'),
(2,'31P','ACTIVA','2026-09-10 16:06:17'),
(3,'40P','ACTIVA','2026-09-10 16:06:17'),
(4,'41P','ACTIVA','2026-09-10 16:06:17'),
(5,'42P','ACTIVA','2026-09-10 16:06:17'),
(6,'43P','ACTIVA','2026-09-10 16:06:17'),
(7,'44P','ACTIVA','2026-09-10 16:06:17'),
(8,'45P','ACTIVA','2026-09-10 16:06:17'),
(9,'46P','ACTIVA','2026-09-10 16:06:17'),
(10,'47P','ACTIVA','2026-09-10 16:06:17'),
(11,'48P','ACTIVA','2026-09-10 16:06:17'),
(12,'49P','ACTIVA','2026-09-10 16:06:17'),
(13,'50P','ACTIVA','2026-09-10 16:06:17'),
(14,'51P','ACTIVA','2026-09-10 16:06:17'),
(15,'52P','ACTIVA','2026-09-10 16:06:17'),
(16,'53P','ACTIVA','2026-09-10 16:06:17'),
(17,'54P','ACTIVA','2026-09-10 16:06:17'),
(18,'55P','ACTIVA','2026-09-10 16:06:17'),
(19,'56P','ACTIVA','2026-09-10 16:06:17'),
(20,'57P','ACTIVA','2026-09-10 16:06:17'),
(21,'58P','ACTIVA','2026-09-10 16:06:17'),
(22,'59P','ACTIVA','2026-09-10 16:06:17'),
(23,'60P','ACTIVA','2026-09-10 16:06:17'),
(24,'61P','ACTIVA','2026-09-10 16:06:17'),
(25,'62P','ACTIVA','2026-09-10 16:06:17'),
(26,'65P','ACTIVA','2026-09-10 16:06:17'),
(27,'67P','ACTIVA','2026-09-10 16:06:17'),
(28,'68P','ACTIVA','2026-09-10 16:06:17'),
(29,'69P','ACTIVA','2026-09-10 16:06:17'),
(30,'70P','ACTIVA','2026-09-10 16:06:17'),
(31,'71P','ACTIVA','2026-09-10 16:06:17'),
(32,'72P','ACTIVA','2026-09-10 16:06:17'),
(33,'73P','ACTIVA','2026-09-10 16:06:17'),
(34,'74P','ACTIVA','2026-09-10 16:06:17'),
(35,'75P','ACTIVA','2026-09-10 16:06:17'),
(36,'76P','ACTIVA','2026-09-10 16:06:17'),
(37,'77P','ACTIVA','2026-09-10 16:06:17'),
(38,'78P','ACTIVA','2026-09-10 16:06:17'),
(39,'79P','ACTIVA','2026-09-10 16:06:17'),
(40,'80P','ACTIVA','2026-09-10 16:06:17'),
(41,'81P','ACTIVA','2026-09-10 16:06:17'),
(42,'82P','ACTIVA','2026-09-10 16:06:17'),
(43,'83P','ACTIVA','2026-09-10 16:06:17'),
(44,'84P','ACTIVA','2026-09-10 16:06:17'),
(45,'85P','ACTIVA','2026-09-10 16:06:17'),
(46,'86P','ACTIVA','2026-09-10 16:06:17'),
(47,'87P','ACTIVA','2026-09-10 16:06:17'),
(48,'88P','ACTIVA','2026-09-10 16:06:17'),
(49,'89P','ACTIVA','2026-09-10 16:06:17'),
(50,'90P','ACTIVA','2026-09-10 16:06:17'),
(51,'91P','ACTIVA','2026-09-10 16:06:17'),
(52,'92P','ACTIVA','2026-09-10 16:06:17'),
(53,'93P','ACTIVA','2026-09-10 16:06:17'),
(54,'94P','ACTIVA','2026-09-10 16:06:17'),
(55,'96P','ACTIVA','2026-09-10 16:06:17'),
(56,'110P','ACTIVA','2026-09-10 16:06:17'),
(57,'120P','ACTIVA','2026-09-10 16:06:17'),
(58,'130P','ACTIVA','2026-09-10 16:06:17'),
(59,'201P','ACTIVA','2026-09-10 16:06:17'),
(60,'215P','ACTIVA','2026-09-10 16:06:17'),
(61,'220P','ACTIVA','2026-09-10 16:06:17'),
(62,'225P','ACTIVA','2026-09-10 16:06:17'),
(63,'230P','ACTIVA','2026-09-10 16:06:17');
/*!40000 ALTER TABLE `caracteristicas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_productos`
--

DROP TABLE IF EXISTS `catalogo_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_productos` (
  `id_catalogo` int(11) NOT NULL AUTO_INCREMENT,
  `referencia` varchar(150) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `codigo_barras` varchar(50) NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` enum('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
  PRIMARY KEY (`id_catalogo`),
  UNIQUE KEY `codigo_barras` (`codigo_barras`)
) ENGINE=InnoDB AUTO_INCREMENT=4387 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_productos`
--

LOCK TABLES `catalogo_productos` WRITE;
/*!40000 ALTER TABLE `catalogo_productos` DISABLE KEYS */;
INSERT INTO `catalogo_productos` VALUES
(1,'CV0100018040P','101','1020100403234','2026-06-09 17:32:02','ACTIVO'),
(2,'CV0100018040P','101','1020100403235','2026-06-09 17:32:02','ACTIVO'),
(3,'CV0100018040P','101','1020100403236','2026-06-09 17:32:02','ACTIVO'),
(4,'CV0100018040P','101','1020100403237','2026-06-09 17:32:02','ACTIVO'),
(5,'CV0100018040P','101','1020100403238','2026-06-09 17:32:02','ACTIVO'),
(6,'CV0100018040P','101','1020100403239','2026-06-09 17:32:02','ACTIVO'),
(7,'CV0100018040P','101','1020100403240','2026-06-09 17:32:02','ACTIVO'),
(8,'CV0100018040P','101','1020100403241','2026-06-09 17:32:02','ACTIVO'),
(9,'CV0100018040P','101','1020100403242','2026-06-09 17:32:02','ACTIVO'),
(10,'CV0100018040P','101','1020100403243','2026-06-09 17:32:02','ACTIVO'),
(11,'CV0100018040P','101','1020100403244','2026-06-09 17:32:02','ACTIVO'),
(12,'CV0100018040P','101','1020100403245','2026-06-09 17:32:02','ACTIVO'),
(13,'CV0100018040P','101','1020100403246','2026-06-09 17:32:02','ACTIVO'),
(14,'CV0100018040P','101','1020100403247','2026-06-09 17:32:02','ACTIVO'),
(15,'CV0100018040P','101','1020100403248','2026-06-09 17:32:02','ACTIVO'),
(16,'CV0100017040P','102','1020100403031','2026-06-09 17:32:02','ACTIVO'),
(17,'CV0100017040P','102','1020100403032','2026-06-09 17:32:02','ACTIVO'),
(18,'CV0100017040P','102','1020100403033','2026-06-09 17:32:02','ACTIVO'),
(19,'CV0100017040P','102','1020100403034','2026-06-09 17:32:02','ACTIVO'),
(20,'CV0100017040P','102','1020100403035','2026-06-09 17:32:02','ACTIVO'),
(21,'CV0100017040P','102','1020100403036','2026-06-09 17:32:02','ACTIVO'),
(22,'CV0100017040P','102','1020100403037','2026-06-09 17:32:02','ACTIVO'),
(23,'CV0100017040P','102','1020100403038','2026-06-09 17:32:02','ACTIVO'),
(24,'CV0100017040P','102','1020100403039','2026-06-09 17:32:02','ACTIVO'),
(25,'CV0100017040P','102','1020100403040','2026-06-09 17:32:02','ACTIVO'),
(26,'CV0100017040P','102','1020100403041','2026-06-09 17:32:02','ACTIVO'),
(27,'CV0100017040P','102','1020100403042','2026-06-09 17:32:02','ACTIVO'),
(28,'CV0100017040P','102','1020100403043','2026-06-09 17:32:02','ACTIVO'),
(29,'CV0100017040P','102','1020100403044','2026-06-09 17:32:02','ACTIVO'),
(30,'CV0100017040P','102','1020100403045','2026-06-09 17:32:02','ACTIVO'),
(31,'CV0100017040P','102','1020100403046','2026-06-09 17:32:02','ACTIVO'),
(32,'CV0100017040P','102','1020100403047','2026-06-09 17:32:02','ACTIVO'),
(33,'CV0100017040P','102','1020100403048','2026-06-09 17:32:02','ACTIVO'),
(34,'CV0100016040P','103','1020100403134','2026-06-09 17:32:02','ACTIVO'),
(35,'CV0100016040P','103','1020100403135','2026-06-09 17:32:02','ACTIVO'),
(36,'CV0100016040P','103','1020100403136','2026-06-09 17:32:02','ACTIVO'),
(37,'CV0100016040P','103','1020100403137','2026-06-09 17:32:02','ACTIVO'),
(38,'CV0100016040P','103','1020100403138','2026-06-09 17:32:02','ACTIVO'),
(39,'CV0100016040P','103','1020100403139','2026-06-09 17:32:02','ACTIVO'),
(40,'CV0100016040P','103','1020100403140','2026-06-09 17:32:02','ACTIVO'),
(41,'CV0100016040P','103','1020100403141','2026-06-09 17:32:02','ACTIVO'),
(42,'CV0100016040P','103','1020100403142','2026-06-09 17:32:02','ACTIVO'),
(43,'CV0100016040P','103','1020100403143','2026-06-09 17:32:02','ACTIVO'),
(44,'CV0100016040P','103','1020100403144','2026-06-09 17:32:02','ACTIVO'),
(45,'CV0100016040P','103','1020100403145','2026-06-09 17:32:02','ACTIVO'),
(46,'CV0100016040P','103','1020100403146','2026-06-09 17:32:02','ACTIVO'),
(47,'CV0100016040P','103','1020100403147','2026-06-09 17:32:02','ACTIVO'),
(48,'CV0100016040P','103','1020100403148','2026-06-09 17:32:02','ACTIVO'),
(49,'CV0110014040P','105','1020110400234','2026-06-09 17:32:02','ACTIVO'),
(50,'CV0110014040P','105','1020110400235','2026-06-09 17:32:02','ACTIVO'),
(51,'CV0110014040P','105','1020110400236','2026-06-09 17:32:02','ACTIVO'),
(52,'CV0110014040P','105','1020110400237','2026-06-09 17:32:02','ACTIVO'),
(53,'CV0110014040P','105','1020110400238','2026-06-09 17:32:02','ACTIVO'),
(54,'CV0110014040P','105','1020110400239','2026-06-09 17:32:02','ACTIVO'),
(55,'CV0110014040P','105','1020110400240','2026-06-09 17:32:02','ACTIVO'),
(56,'CV0110014040P','105','1020110400241','2026-06-09 17:32:02','ACTIVO'),
(57,'CV0110014040P','105','1020110400242','2026-06-09 17:32:02','ACTIVO'),
(58,'CV0110014040P','105','1020110400243','2026-06-09 17:32:02','ACTIVO'),
(59,'CV0110014040P','105','1020110400244','2026-06-09 17:32:02','ACTIVO'),
(60,'CV0110014040P','105','1020110400245','2026-06-09 17:32:02','ACTIVO'),
(61,'CV0110014040P','105','1020110400246','2026-06-09 17:32:02','ACTIVO'),
(62,'CV0110014040P','105','1020110400247','2026-06-09 17:32:02','ACTIVO'),
(63,'CV0110014040P','105','1020110400248','2026-06-09 17:32:02','ACTIVO'),
(64,'CV0102014040P','106','1020102400234','2026-06-09 17:32:02','ACTIVO'),
(65,'CV0102014040P','106','1020102400235','2026-06-09 17:32:02','ACTIVO'),
(66,'CV0102014040P','106','1020102400236','2026-06-09 17:32:02','ACTIVO'),
(67,'CV0102014040P','106','1020102400237','2026-06-09 17:32:02','ACTIVO'),
(68,'CV0102014040P','106','1020102400238','2026-06-09 17:32:02','ACTIVO'),
(69,'CV0102014040P','106','1020102400239','2026-06-09 17:32:02','ACTIVO'),
(70,'CV0102014040P','106','1020102400240','2026-06-09 17:32:02','ACTIVO'),
(71,'CV0102014040P','106','1020102400241','2026-06-09 17:32:02','ACTIVO'),
(72,'CV0102014040P','106','1020102400242','2026-06-09 17:32:02','ACTIVO'),
(73,'CV0102014040P','106','1020102400243','2026-06-09 17:32:02','ACTIVO'),
(74,'CV0102014040P','106','1020102400244','2026-06-09 17:32:02','ACTIVO'),
(75,'CV0102014040P','106','1020102400245','2026-06-09 17:32:02','ACTIVO'),
(76,'CV0102014040P','106','1020102400246','2026-06-09 17:32:02','ACTIVO'),
(77,'CV0102014040P','106','1020102400247','2026-06-09 17:32:02','ACTIVO'),
(78,'CV0102014040P','106','1020102400248','2026-06-09 17:32:02','ACTIVO'),
(79,'CV0101024040P','107','1020101401034','2026-06-09 17:32:02','ACTIVO'),
(80,'CV0101024040P','107','1020101401035','2026-06-09 17:32:02','ACTIVO'),
(81,'CV0101024040P','107','1020101401036','2026-06-09 17:32:02','ACTIVO'),
(82,'CV0101024040P','107','1020101401037','2026-06-09 17:32:02','ACTIVO'),
(83,'CV0101024040P','107','1020101401038','2026-06-09 17:32:02','ACTIVO'),
(84,'CV0101024040P','107','1020101401039','2026-06-09 17:32:02','ACTIVO'),
(85,'CV0101024040P','107','1020101401040','2026-06-09 17:32:02','ACTIVO'),
(86,'CV0101024040P','107','1020101401041','2026-06-09 17:32:02','ACTIVO'),
(87,'CV0101024040P','107','1020101401042','2026-06-09 17:32:02','ACTIVO'),
(88,'CV0101024040P','107','1020101401043','2026-06-09 17:32:02','ACTIVO'),
(89,'CV0101024040P','107','1020101401044','2026-06-09 17:32:02','ACTIVO'),
(90,'CV0101024040P','107','1020101401045','2026-06-09 17:32:02','ACTIVO'),
(91,'CV0101024040P','107','1020101401046','2026-06-09 17:32:02','ACTIVO'),
(92,'CV0101024040P','107','1020101401047','2026-06-09 17:32:02','ACTIVO'),
(93,'CV0101024040P','107','1020101401048','2026-06-09 17:32:02','ACTIVO'),
(94,'CV0101014040P','108','1020101400233','2026-06-09 17:32:02','ACTIVO'),
(95,'CV0101014040P','108','1020101400234','2026-06-09 17:32:02','ACTIVO'),
(96,'CV0101014040P','108','1020101400235','2026-06-09 17:32:02','ACTIVO'),
(97,'CV0101014040P','108','1020101400236','2026-06-09 17:32:02','ACTIVO'),
(98,'CV0101014040P','108','1020101400237','2026-06-09 17:32:02','ACTIVO'),
(99,'CV0101014040P','108','1020101400238','2026-06-09 17:32:02','ACTIVO'),
(100,'CV0101014040P','108','1020101400239','2026-06-09 17:32:02','ACTIVO'),
(101,'CV0101014040P','108','1020101400240','2026-06-09 17:32:02','ACTIVO'),
(102,'CV0101014040P','108','1020101400241','2026-06-09 17:32:02','ACTIVO'),
(103,'CV0101014040P','108','1020101400242','2026-06-09 17:32:02','ACTIVO'),
(104,'CV0101014040P','108','1020101400243','2026-06-09 17:32:02','ACTIVO'),
(105,'CV0101014040P','108','1020101400244','2026-06-09 17:32:02','ACTIVO'),
(106,'CV0101014040P','108','1020101400245','2026-06-09 17:32:02','ACTIVO'),
(107,'CV0101014040P','108','1020101400246','2026-06-09 17:32:02','ACTIVO'),
(108,'CV0101014040P','108','1020101400247','2026-06-09 17:32:02','ACTIVO'),
(109,'CV0101014040P','108','1020101400248','2026-06-09 17:32:02','ACTIVO'),
(110,'CV0101023041P','110','1020101410734','2026-06-09 17:32:02','ACTIVO'),
(111,'CV0101023041P','110','1020101410735','2026-06-09 17:32:02','ACTIVO'),
(112,'CV0101023041P','110','1020101410736','2026-06-09 17:32:02','ACTIVO'),
(113,'CV0101023041P','110','1020101410737','2026-06-09 17:32:02','ACTIVO'),
(114,'CV0101023041P','110','1020101410738','2026-06-09 17:32:02','ACTIVO'),
(115,'CV0101023041P','110','1020101410739','2026-06-09 17:32:02','ACTIVO'),
(116,'CV0101023041P','110','1020101410740','2026-06-09 17:32:02','ACTIVO'),
(117,'CV0101023041P','110','1020101410741','2026-06-09 17:32:02','ACTIVO'),
(118,'CV0101023041P','110','1020101410742','2026-06-09 17:32:02','ACTIVO'),
(119,'CV0101023041P','110','1020101410743','2026-06-09 17:32:02','ACTIVO'),
(120,'CV0101023041P','110','1020101410744','2026-06-09 17:32:02','ACTIVO'),
(121,'CV0101023041P','110','1020101410745','2026-06-09 17:32:02','ACTIVO'),
(122,'CV0101023041P','110','1020101410746','2026-06-09 17:32:02','ACTIVO'),
(123,'CV0101023041P','110','1020101410747','2026-06-09 17:32:02','ACTIVO'),
(124,'CV0101023041P','110','1020101410748','2026-06-09 17:32:02','ACTIVO'),
(125,'CV0103027040P','111','1020103400234','2026-06-09 17:32:02','ACTIVO'),
(126,'CV0103027040P','111','1020103400235','2026-06-09 17:32:02','ACTIVO'),
(127,'CV0103027040P','111','1020103400236','2026-06-09 17:32:02','ACTIVO'),
(128,'CV0103027040P','111','1020103400237','2026-06-09 17:32:02','ACTIVO'),
(129,'CV0103027040P','111','1020103400238','2026-06-09 17:32:02','ACTIVO'),
(130,'CV0103027040P','111','1020103400239','2026-06-09 17:32:02','ACTIVO'),
(131,'CV0103027040P','111','1020103400240','2026-06-09 17:32:02','ACTIVO'),
(132,'CV0103027040P','111','1020103400241','2026-06-09 17:32:02','ACTIVO'),
(133,'CV0103027040P','111','1020103400242','2026-06-09 17:32:02','ACTIVO'),
(134,'CV0103027040P','111','1020103400243','2026-06-09 17:32:02','ACTIVO'),
(135,'CV0103027040P','111','1020103400244','2026-06-09 17:32:02','ACTIVO'),
(136,'CV0103027040P','111','1020103400245','2026-06-09 17:32:02','ACTIVO'),
(137,'CV0103027040P','111','1020103400246','2026-06-09 17:32:02','ACTIVO'),
(138,'CV0103027040P','111','1020103400247','2026-06-09 17:32:02','ACTIVO'),
(139,'CV0103027040P','111','1020103400248','2026-06-09 17:32:02','ACTIVO'),
(140,'CV0111014040P','112','1020111400234','2026-06-09 17:32:02','ACTIVO'),
(141,'CV0111014040P','112','1020111400235','2026-06-09 17:32:02','ACTIVO'),
(142,'CV0111014040P','112','1020111400236','2026-06-09 17:32:02','ACTIVO'),
(143,'CV0111014040P','112','1020111400237','2026-06-09 17:32:02','ACTIVO'),
(144,'CV0111014040P','112','1020111400238','2026-06-09 17:32:02','ACTIVO'),
(145,'CV0111014040P','112','1020111400239','2026-06-09 17:32:02','ACTIVO'),
(146,'CV0111014040P','112','1020111400240','2026-06-09 17:32:02','ACTIVO'),
(147,'CV0111014040P','112','1020111400241','2026-06-09 17:32:02','ACTIVO'),
(148,'CV0111014040P','112','1020111400242','2026-06-09 17:32:02','ACTIVO'),
(149,'CV0111014040P','112','1020111400243','2026-06-09 17:32:02','ACTIVO'),
(150,'CV0111014040P','112','1020111400244','2026-06-09 17:32:02','ACTIVO'),
(151,'CV0111014040P','112','1020111400245','2026-06-09 17:32:02','ACTIVO'),
(152,'CV0111014040P','112','1020111400246','2026-06-09 17:32:02','ACTIVO'),
(153,'CV0111014040P','112','1020111400247','2026-06-09 17:32:02','ACTIVO'),
(154,'CV0111014040P','112','1020111400248','2026-06-09 17:32:02','ACTIVO'),
(155,'CV0107014040P','113','1020107400234','2026-06-09 17:32:02','ACTIVO'),
(156,'CV0107014040P','113','1020107400235','2026-06-09 17:32:02','ACTIVO'),
(157,'CV0107014040P','113','1020107400236','2026-06-09 17:32:02','ACTIVO'),
(158,'CV0107014040P','113','1020107400237','2026-06-09 17:32:02','ACTIVO'),
(159,'CV0107014040P','113','1020107400238','2026-06-09 17:32:02','ACTIVO'),
(160,'CV0107014040P','113','1020107400239','2026-06-09 17:32:02','ACTIVO'),
(161,'CV0107014040P','113','1020107400240','2026-06-09 17:32:02','ACTIVO'),
(162,'CV0107014040P','113','1020107400241','2026-06-09 17:32:02','ACTIVO'),
(163,'CV0107014040P','113','1020107400242','2026-06-09 17:32:02','ACTIVO'),
(164,'CV0107014040P','113','1020107400243','2026-06-09 17:32:02','ACTIVO'),
(165,'CV0107014040P','113','1020107400244','2026-06-09 17:32:02','ACTIVO'),
(166,'CV0107014040P','113','1020107400245','2026-06-09 17:32:02','ACTIVO'),
(167,'CV0107014040P','113','1020107400246','2026-06-09 17:32:02','ACTIVO'),
(168,'CV0107014040P','113','1020107400247','2026-06-09 17:32:02','ACTIVO'),
(169,'CV0107014040P','113','1020107400248','2026-06-09 17:32:02','ACTIVO'),
(170,'CV0106023040P','115','1020106400734','2026-06-09 17:32:02','ACTIVO'),
(171,'CV0106023040P','115','1020106400735','2026-06-09 17:32:02','ACTIVO'),
(172,'CV0106023040P','115','1020106400736','2026-06-09 17:32:02','ACTIVO'),
(173,'CV0106023040P','115','1020106400737','2026-06-09 17:32:02','ACTIVO'),
(174,'CV0106023040P','115','1020106400738','2026-06-09 17:32:02','ACTIVO'),
(175,'CV0106023040P','115','1020106400739','2026-06-09 17:32:02','ACTIVO'),
(176,'CV0106023040P','115','1020106400740','2026-06-09 17:32:02','ACTIVO'),
(177,'CV0106023040P','115','1020106400741','2026-06-09 17:32:02','ACTIVO'),
(178,'CV0106023040P','115','1020106400742','2026-06-09 17:32:02','ACTIVO'),
(179,'CV0106023040P','115','1020106400743','2026-06-09 17:32:02','ACTIVO'),
(180,'CV0106023040P','115','1020106400744','2026-06-09 17:32:02','ACTIVO'),
(181,'CV0106023040P','115','1020106400745','2026-06-09 17:32:02','ACTIVO'),
(182,'CV0106023040P','115','1020106400746','2026-06-09 17:32:02','ACTIVO'),
(183,'CV0106023040P','115','1020106400747','2026-06-09 17:32:02','ACTIVO'),
(184,'CV0106023040P','115','1020106400748','2026-06-09 17:32:02','ACTIVO'),
(185,'CV0101014060P','116','1020101600234','2026-06-09 17:32:02','ACTIVO'),
(186,'CV0101014060P','116','1020101600235','2026-06-09 17:32:02','ACTIVO'),
(187,'CV0101014060P','116','1020101600236','2026-06-09 17:32:02','ACTIVO'),
(188,'CV0101014060P','116','1020101600237','2026-06-09 17:32:02','ACTIVO'),
(189,'CV0101014060P','116','1020101600238','2026-06-09 17:32:02','ACTIVO'),
(190,'CV0101014060P','116','1020101600239','2026-06-09 17:32:02','ACTIVO'),
(191,'CV0101014060P','116','1020101600240','2026-06-09 17:32:02','ACTIVO'),
(192,'CV0101014060P','116','1020101600241','2026-06-09 17:32:02','ACTIVO'),
(193,'CV0101014060P','116','1020101600242','2026-06-09 17:32:02','ACTIVO'),
(194,'CV0101014060P','116','1020101600243','2026-06-09 17:32:02','ACTIVO'),
(195,'CV0101014060P','116','1020101600244','2026-06-09 17:32:02','ACTIVO'),
(196,'CV0101014060P','116','1020101600245','2026-06-09 17:32:02','ACTIVO'),
(197,'CV0101014060P','116','1020101600246','2026-06-09 17:32:02','ACTIVO'),
(198,'CV0101014060P','116','1020101600247','2026-06-09 17:32:02','ACTIVO'),
(199,'CV0101014060P','116','1020101600248','2026-06-09 17:32:02','ACTIVO'),
(200,'CV0112024040P','118','1020112401034','2026-06-09 17:32:02','ACTIVO'),
(201,'CV0112024040P','118','1020112401035','2026-06-09 17:32:02','ACTIVO'),
(202,'CV0112024040P','118','1020112401036','2026-06-09 17:32:02','ACTIVO'),
(203,'CV0112024040P','118','1020112401037','2026-06-09 17:32:02','ACTIVO'),
(204,'CV0112024040P','118','1020112401038','2026-06-09 17:32:02','ACTIVO'),
(205,'CV0112024040P','118','1020112401039','2026-06-09 17:32:02','ACTIVO'),
(206,'CV0112024040P','118','1020112401040','2026-06-09 17:32:02','ACTIVO'),
(207,'CV0112024040P','118','1020112401041','2026-06-09 17:32:02','ACTIVO'),
(208,'CV0112024040P','118','1020112401042','2026-06-09 17:32:02','ACTIVO'),
(209,'CV0112024040P','118','1020112401043','2026-06-09 17:32:02','ACTIVO'),
(210,'CV0112024040P','118','1020112401044','2026-06-09 17:32:02','ACTIVO'),
(211,'CV0112024040P','118','1020112401045','2026-06-09 17:32:02','ACTIVO'),
(212,'CV0112024040P','118','1020112401046','2026-06-09 17:32:02','ACTIVO'),
(213,'CV0112024040P','118','1020112401047','2026-06-09 17:32:02','ACTIVO'),
(214,'CV0112024040P','118','1020112401048','2026-06-09 17:32:02','ACTIVO'),
(215,'CV0102014060P','120','1020102600234','2026-06-09 17:32:02','ACTIVO'),
(216,'CV0102014060P','120','1020102600235','2026-06-09 17:32:02','ACTIVO'),
(217,'CV0102014060P','120','1020102600236','2026-06-09 17:32:02','ACTIVO'),
(218,'CV0102014060P','120','1020102600237','2026-06-09 17:32:02','ACTIVO'),
(219,'CV0102014060P','120','1020102600238','2026-06-09 17:32:02','ACTIVO'),
(220,'CV0102014060P','120','1020102600239','2026-06-09 17:32:02','ACTIVO'),
(221,'CV0102014060P','120','1020102600240','2026-06-09 17:32:02','ACTIVO'),
(222,'CV0102014060P','120','1020102600241','2026-06-09 17:32:02','ACTIVO'),
(223,'CV0102014060P','120','1020102600242','2026-06-09 17:32:02','ACTIVO'),
(224,'CV0102014060P','120','1020102600243','2026-06-09 17:32:02','ACTIVO'),
(225,'CV0102014060P','120','1020102600244','2026-06-09 17:32:02','ACTIVO'),
(226,'CV0102014060P','120','1020102600245','2026-06-09 17:32:02','ACTIVO'),
(227,'CV0102014060P','120','1020102600246','2026-06-09 17:32:02','ACTIVO'),
(228,'CV0102014060P','120','1020102600247','2026-06-09 17:32:02','ACTIVO'),
(229,'CV0102014060P','120','1020102600248','2026-06-09 17:32:02','ACTIVO'),
(230,'CV0107024040P','156','1020107401034','2026-06-09 17:32:02','ACTIVO'),
(231,'CV0107024040P','156','1020107401035','2026-06-09 17:32:02','ACTIVO'),
(232,'CV0107024040P','156','1020107401036','2026-06-09 17:32:02','ACTIVO'),
(233,'CV0107024040P','156','1020107401037','2026-06-09 17:32:02','ACTIVO'),
(234,'CV0107024040P','156','1020107401038','2026-06-09 17:32:02','ACTIVO'),
(235,'CV0107024040P','156','1020107401039','2026-06-09 17:32:02','ACTIVO'),
(236,'CV0107024040P','156','1020107401040','2026-06-09 17:32:02','ACTIVO'),
(237,'CV0107024040P','156','1020107401041','2026-06-09 17:32:02','ACTIVO'),
(238,'CV0107024040P','156','1020107401042','2026-06-09 17:32:02','ACTIVO'),
(239,'CV0107024040P','156','1020107401043','2026-06-09 17:32:02','ACTIVO'),
(240,'CV0107024040P','156','1020107401044','2026-06-09 17:32:02','ACTIVO'),
(241,'CV0107024040P','156','1020107401045','2026-06-09 17:32:02','ACTIVO'),
(242,'CV0107024040P','156','1020107401046','2026-06-09 17:32:02','ACTIVO'),
(243,'CV0107024040P','156','1020107401047','2026-06-09 17:32:02','ACTIVO'),
(244,'CV0107024040P','156','1020107401048','2026-06-09 17:32:02','ACTIVO'),
(245,'CV0108014060P','158','1020108600234','2026-06-09 17:32:02','ACTIVO'),
(246,'CV0108014060P','158','1020108600235','2026-06-09 17:32:02','ACTIVO'),
(247,'CV0108014060P','158','1020108600236','2026-06-09 17:32:02','ACTIVO'),
(248,'CV0108014060P','158','1020108600237','2026-06-09 17:32:02','ACTIVO'),
(249,'CV0108014060P','158','1020108600238','2026-06-09 17:32:02','ACTIVO'),
(250,'CV0108014060P','158','1020108600239','2026-06-09 17:32:02','ACTIVO'),
(251,'CV0108014060P','158','1020108600240','2026-06-09 17:32:02','ACTIVO'),
(252,'CV0108014060P','158','1020108600241','2026-06-09 17:32:02','ACTIVO'),
(253,'CV0108014060P','158','1020108600242','2026-06-09 17:32:02','ACTIVO'),
(254,'CV0108014060P','158','1020108600243','2026-06-09 17:32:02','ACTIVO'),
(255,'CV0108014060P','158','1020108600244','2026-06-09 17:32:02','ACTIVO'),
(256,'CV0108014060P','158','1020108600245','2026-06-09 17:32:02','ACTIVO'),
(257,'CV0108014060P','158','1020108600246','2026-06-09 17:32:02','ACTIVO'),
(258,'CV0108014060P','158','1020108600247','2026-06-09 17:32:02','ACTIVO'),
(259,'CV0108014060P','158','1020108600248','2026-06-09 17:32:02','ACTIVO'),
(260,'CV0100025040P','159','1020100403334','2026-06-09 17:32:02','ACTIVO'),
(261,'CV0100025040P','159','1020100403335','2026-06-09 17:32:02','ACTIVO'),
(262,'CV0100025040P','159','1020100403336','2026-06-09 17:32:02','ACTIVO'),
(263,'CV0100025040P','159','1020100403337','2026-06-09 17:32:02','ACTIVO'),
(264,'CV0100025040P','159','1020100403338','2026-06-09 17:32:02','ACTIVO'),
(265,'CV0100025040P','159','1020100403339','2026-06-09 17:32:02','ACTIVO'),
(266,'CV0100025040P','159','1020100403340','2026-06-09 17:32:02','ACTIVO'),
(267,'CV0100025040P','159','1020100403341','2026-06-09 17:32:02','ACTIVO'),
(268,'CV0100025040P','159','1020100403342','2026-06-09 17:32:02','ACTIVO'),
(269,'CV0100025040P','159','1020100403343','2026-06-09 17:32:02','ACTIVO'),
(270,'CV0100025040P','159','1020100403344','2026-06-09 17:32:02','ACTIVO'),
(271,'CV0100025040P','159','1020100403345','2026-06-09 17:32:02','ACTIVO'),
(272,'CV0100025040P','159','1020100403346','2026-06-09 17:32:02','ACTIVO'),
(273,'CV0100025040P','159','1020100403347','2026-06-09 17:32:02','ACTIVO'),
(274,'CV0100025040P','159','1020100403348','2026-06-09 17:32:02','ACTIVO'),
(275,'CV0104014040P','201','1020104400234','2026-06-09 17:32:02','ACTIVO'),
(276,'CV0104014040P','201','1020104400235','2026-06-09 17:32:02','ACTIVO'),
(277,'CV0104014040P','201','1020104400236','2026-06-09 17:32:02','ACTIVO'),
(278,'CV0104014040P','201','1020104400237','2026-06-09 17:32:02','ACTIVO'),
(279,'CV0104014040P','201','1020104400238','2026-06-09 17:32:02','ACTIVO'),
(280,'CV0104014040P','201','1020104400239','2026-06-09 17:32:02','ACTIVO'),
(281,'CV0104014040P','201','1020104400240','2026-06-09 17:32:02','ACTIVO'),
(282,'CV0104014040P','201','1020104400241','2026-06-09 17:32:02','ACTIVO'),
(283,'CV0104014040P','201','1020104400242','2026-06-09 17:32:02','ACTIVO'),
(284,'CV0104014040P','201','1020104400243','2026-06-09 17:32:02','ACTIVO'),
(285,'CV0104014040P','201','1020104400244','2026-06-09 17:32:02','ACTIVO'),
(286,'CV0104014040P','201','1020104400245','2026-06-09 17:32:02','ACTIVO'),
(287,'CV0104014040P','201','1020104400246','2026-06-09 17:32:02','ACTIVO'),
(288,'CV0104014040P','201','1020104400247','2026-06-09 17:32:02','ACTIVO'),
(289,'CV0104014040P','201','1020104400248','2026-06-09 17:32:02','ACTIVO'),
(290,'CV0104014060P','202','1020104600234','2026-06-09 17:32:02','ACTIVO'),
(291,'CV0104014060P','202','1020104600235','2026-06-09 17:32:02','ACTIVO'),
(292,'CV0104014060P','202','1020104600236','2026-06-09 17:32:02','ACTIVO'),
(293,'CV0104014060P','202','1020104600237','2026-06-09 17:32:02','ACTIVO'),
(294,'CV0104014060P','202','1020104600238','2026-06-09 17:32:02','ACTIVO'),
(295,'CV0104014060P','202','1020104600239','2026-06-09 17:32:02','ACTIVO'),
(296,'CV0104014060P','202','1020104600240','2026-06-09 17:32:02','ACTIVO'),
(297,'CV0104014060P','202','1020104600241','2026-06-09 17:32:02','ACTIVO'),
(298,'CV0104014060P','202','1020104600242','2026-06-09 17:32:02','ACTIVO'),
(299,'CV0104014060P','202','1020104600243','2026-06-09 17:32:02','ACTIVO'),
(300,'CV0104014060P','202','1020104600244','2026-06-09 17:32:02','ACTIVO'),
(301,'CV0104014060P','202','1020104600245','2026-06-09 17:32:02','ACTIVO'),
(302,'CV0104014060P','202','1020104600246','2026-06-09 17:32:02','ACTIVO'),
(303,'CV0104014060P','202','1020104600247','2026-06-09 17:32:02','ACTIVO'),
(304,'CV0104014060P','202','1020104600248','2026-06-09 17:32:02','ACTIVO'),
(305,'CV0109014040P','203','1020109400234','2026-06-09 17:32:02','ACTIVO'),
(306,'CV0109014040P','203','1020109400235','2026-06-09 17:32:02','ACTIVO'),
(307,'CV0109014040P','203','1020109400236','2026-06-09 17:32:02','ACTIVO'),
(308,'CV0109014040P','203','1020109400237','2026-06-09 17:32:02','ACTIVO'),
(309,'CV0109014040P','203','1020109400238','2026-06-09 17:32:02','ACTIVO'),
(310,'CV0109014040P','203','1020109400239','2026-06-09 17:32:02','ACTIVO'),
(311,'CV0109014040P','203','1020109400240','2026-06-09 17:32:02','ACTIVO'),
(312,'CV0109014040P','203','1020109400241','2026-06-09 17:32:02','ACTIVO'),
(313,'CV0109014040P','203','1020109400242','2026-06-09 17:32:02','ACTIVO'),
(314,'CV0109014040P','203','1020109400243','2026-06-09 17:32:03','ACTIVO'),
(315,'CV0109014040P','203','1020109400244','2026-06-09 17:32:03','ACTIVO'),
(316,'CV0109014040P','203','1020109400245','2026-06-09 17:32:03','ACTIVO'),
(317,'CV0109014040P','203','1020109400246','2026-06-09 17:32:03','ACTIVO'),
(318,'CV0109014040P','203','1020109400247','2026-06-09 17:32:03','ACTIVO'),
(319,'CV0109014040P','203','1020109400248','2026-06-09 17:32:03','ACTIVO'),
(320,'CV0108014040P','205','1020108400234','2026-06-09 17:32:03','ACTIVO'),
(321,'CV0108014040P','205','1020108400235','2026-06-09 17:32:03','ACTIVO'),
(322,'CV0108014040P','205','1020108400236','2026-06-09 17:32:03','ACTIVO'),
(323,'CV0108014040P','205','1020108400237','2026-06-09 17:32:03','ACTIVO'),
(324,'CV0108014040P','205','1020108400238','2026-06-09 17:32:03','ACTIVO'),
(325,'CV0108014040P','205','1020108400239','2026-06-09 17:32:03','ACTIVO'),
(326,'CV0108014040P','205','1020108400240','2026-06-09 17:32:03','ACTIVO'),
(327,'CV0108014040P','205','1020108400241','2026-06-09 17:32:03','ACTIVO'),
(328,'CV0108014040P','205','1020108400242','2026-06-09 17:32:03','ACTIVO'),
(329,'CV0108014040P','205','1020108400243','2026-06-09 17:32:03','ACTIVO'),
(330,'CV0108014040P','205','1020108400244','2026-06-09 17:32:03','ACTIVO'),
(331,'CV0108014040P','205','1020108400245','2026-06-09 17:32:03','ACTIVO'),
(332,'CV0108014040P','205','1020108400246','2026-06-09 17:32:03','ACTIVO'),
(333,'CV0108014040P','205','1020108400247','2026-06-09 17:32:03','ACTIVO'),
(334,'CV0108014040P','205','1020108400248','2026-06-09 17:32:03','ACTIVO'),
(335,'CV0104014041P','213','1020104410234','2026-06-09 17:32:03','ACTIVO'),
(336,'CV0104014041P','213','1020104410235','2026-06-09 17:32:03','ACTIVO'),
(337,'CV0104014041P','213','1020104410236','2026-06-09 17:32:03','ACTIVO'),
(338,'CV0104014041P','213','1020104410237','2026-06-09 17:32:03','ACTIVO'),
(339,'CV0104014041P','213','1020104410238','2026-06-09 17:32:03','ACTIVO'),
(340,'CV0104014041P','213','1020104410239','2026-06-09 17:32:03','ACTIVO'),
(341,'CV0104014041P','213','1020104410240','2026-06-09 17:32:03','ACTIVO'),
(342,'CV0104014041P','213','1020104410241','2026-06-09 17:32:03','ACTIVO'),
(343,'CV0104014041P','213','1020104410242','2026-06-09 17:32:03','ACTIVO'),
(344,'CV0104014041P','213','1020104410243','2026-06-09 17:32:03','ACTIVO'),
(345,'CV0104014041P','213','1020104410244','2026-06-09 17:32:03','ACTIVO'),
(346,'CV0104014041P','213','1020104410245','2026-06-09 17:32:03','ACTIVO'),
(347,'CV0104014041P','213','1020104410246','2026-06-09 17:32:03','ACTIVO'),
(348,'CV0104014041P','213','1020104410247','2026-06-09 17:32:03','ACTIVO'),
(349,'CV0104014041P','213','1020104410248','2026-06-09 17:32:03','ACTIVO'),
(350,'CV0105024040P','242','1020105401034','2026-06-09 17:32:03','ACTIVO'),
(351,'CV0105024040P','242','1020105401035','2026-06-09 17:32:03','ACTIVO'),
(352,'CV0105024040P','242','1020105401036','2026-06-09 17:32:03','ACTIVO'),
(353,'CV0105024040P','242','1020105401037','2026-06-09 17:32:03','ACTIVO'),
(354,'CV0105024040P','242','1020105401038','2026-06-09 17:32:03','ACTIVO'),
(355,'CV0105024040P','242','1020105401039','2026-06-09 17:32:03','ACTIVO'),
(356,'CV0105024040P','242','1020105401040','2026-06-09 17:32:03','ACTIVO'),
(357,'CV0105024040P','242','1020105401041','2026-06-09 17:32:03','ACTIVO'),
(358,'CV0105024040P','242','1020105401042','2026-06-09 17:32:03','ACTIVO'),
(359,'CV0105024040P','242','1020105401043','2026-06-09 17:32:03','ACTIVO'),
(360,'CV0105024040P','242','1020105401044','2026-06-09 17:32:03','ACTIVO'),
(361,'CV0105024040P','242','1020105401045','2026-06-09 17:32:03','ACTIVO'),
(362,'CV0105024040P','242','1020105401046','2026-06-09 17:32:03','ACTIVO'),
(363,'CV0105024040P','242','1020105401047','2026-06-09 17:32:03','ACTIVO'),
(364,'CV0105024040P','242','1020105401048','2026-06-09 17:32:03','ACTIVO'),
(365,'CE0321019058U','321','1030321582034','2026-06-09 17:32:03','ACTIVO'),
(366,'CE0321019058U','321','1030321582035','2026-06-09 17:32:03','ACTIVO'),
(367,'CE0321019058U','321','1030321582036','2026-06-09 17:32:03','ACTIVO'),
(368,'CE0321019058U','321','1030321582037','2026-06-09 17:32:03','ACTIVO'),
(369,'CE0321019058U','321','1030321582038','2026-06-09 17:32:03','ACTIVO'),
(370,'CE0321019058U','321','1030321582039','2026-06-09 17:32:03','ACTIVO'),
(371,'CE0321019058U','321','1030321582040','2026-06-09 17:32:03','ACTIVO'),
(372,'CE0321019058U','321','1030321582041','2026-06-09 17:32:03','ACTIVO'),
(373,'CE0321019058U','321','1030321582042','2026-06-09 17:32:03','ACTIVO'),
(374,'CE0321019058U','321','1030321582043','2026-06-09 17:32:03','ACTIVO'),
(375,'CE0321019058U','321','1030321582044','2026-06-09 17:32:03','ACTIVO'),
(376,'CE0321019058U','321','1030321582045','2026-06-09 17:32:03','ACTIVO'),
(377,'CE0321019058U','321','1030321582046','2026-06-09 17:32:03','ACTIVO'),
(378,'CE0321019058U','321','1030321582047','2026-06-09 17:32:03','ACTIVO'),
(379,'CE0321019058U','321','1030321582048','2026-06-09 17:32:03','ACTIVO'),
(380,'CE0321018058U','323','1030321583234','2026-06-09 17:32:03','ACTIVO'),
(381,'CE0321018058U','323','1030321583235','2026-06-09 17:32:03','ACTIVO'),
(382,'CE0321018058U','323','1030321583236','2026-06-09 17:32:03','ACTIVO'),
(383,'CE0321018058U','323','1030321583237','2026-06-09 17:32:03','ACTIVO'),
(384,'CE0321018058U','323','1030321583238','2026-06-09 17:32:03','ACTIVO'),
(385,'CE0321018058U','323','1030321583239','2026-06-09 17:32:03','ACTIVO'),
(386,'CE0321018058U','323','1030321583240','2026-06-09 17:32:03','ACTIVO'),
(387,'CE0321018058U','323','1030321583241','2026-06-09 17:32:03','ACTIVO'),
(388,'CE0321018058U','323','1030321583242','2026-06-09 17:32:03','ACTIVO'),
(389,'CE0321018058U','323','1030321583243','2026-06-09 17:32:03','ACTIVO'),
(390,'CE0321018058U','323','1030321583244','2026-06-09 17:32:03','ACTIVO'),
(391,'CE0321018058U','323','1030321583245','2026-06-09 17:32:03','ACTIVO'),
(392,'CE0321018058U','323','1030321583246','2026-06-09 17:32:03','ACTIVO'),
(393,'CE0321018058U','323','1030321583247','2026-06-09 17:32:03','ACTIVO'),
(394,'CE0321018058U','323','1030321583248','2026-06-09 17:32:03','ACTIVO'),
(395,'CE0321019059U','325','1030321591034','2026-06-09 17:32:03','ACTIVO'),
(396,'CE0321019059U','325','1030321591035','2026-06-09 17:32:03','ACTIVO'),
(397,'CE0321019059U','325','1030321591036','2026-06-09 17:32:03','ACTIVO'),
(398,'CE0321019059U','325','1030321591037','2026-06-09 17:32:03','ACTIVO'),
(399,'CE0321019059U','325','1030321591038','2026-06-09 17:32:03','ACTIVO'),
(400,'CE0321019059U','325','1030321591039','2026-06-09 17:32:03','ACTIVO'),
(401,'CE0321019059U','325','1030321591040','2026-06-09 17:32:03','ACTIVO'),
(402,'CE0321019059U','325','1030321591041','2026-06-09 17:32:03','ACTIVO'),
(403,'CE0321019059U','325','1030321591042','2026-06-09 17:32:03','ACTIVO'),
(404,'CE0321019059U','325','1030321591043','2026-06-09 17:32:03','ACTIVO'),
(405,'CE0321019059U','325','1030321591044','2026-06-09 17:32:03','ACTIVO'),
(406,'CE0321019059U','325','1030321591045','2026-06-09 17:32:03','ACTIVO'),
(407,'CE0321019059U','325','1030321591046','2026-06-09 17:32:03','ACTIVO'),
(408,'CE0321019059U','325','1030321591047','2026-06-09 17:32:03','ACTIVO'),
(409,'CE0321019059U','325','1030321591048','2026-06-09 17:32:03','ACTIVO'),
(410,'CI0327010048P','410','1010327480234','2026-06-09 17:32:03','ACTIVO'),
(411,'CI0327010048P','410','1010327480235','2026-06-09 17:32:03','ACTIVO'),
(412,'CI0327010048P','410','1010327480236','2026-06-09 17:32:03','ACTIVO'),
(413,'CI0327010048P','410','1010327480237','2026-06-09 17:32:03','ACTIVO'),
(414,'CI0327010048P','410','1010327480238','2026-06-09 17:32:03','ACTIVO'),
(415,'CI0327010048P','410','1010327480239','2026-06-09 17:32:03','ACTIVO'),
(416,'CI0327010048P','410','1010327480240','2026-06-09 17:32:03','ACTIVO'),
(417,'CI0327010048P','410','1010327480241','2026-06-09 17:32:03','ACTIVO'),
(418,'CI0327010048P','410','1010327480242','2026-06-09 17:32:03','ACTIVO'),
(419,'CI0327010048P','410','1010327480243','2026-06-09 17:32:03','ACTIVO'),
(420,'CI0327010048P','410','1010327480244','2026-06-09 17:32:03','ACTIVO'),
(421,'CI0327010048P','410','1010327480245','2026-06-09 17:32:03','ACTIVO'),
(422,'CI0327010048P','410','1010327480246','2026-06-09 17:32:03','ACTIVO'),
(423,'CI0327010048P','410','1010327480247','2026-06-09 17:32:03','ACTIVO'),
(424,'CI0327010048P','410','1010327480248','2026-06-09 17:32:03','ACTIVO'),
(425,'CI0328010048P','411','1010328483534','2026-06-09 17:32:03','ACTIVO'),
(426,'CI0328010048P','411','1010328483535','2026-06-09 17:32:03','ACTIVO'),
(427,'CI0328010048P','411','1010328483536','2026-06-09 17:32:03','ACTIVO'),
(428,'CI0328010048P','411','1010328483537','2026-06-09 17:32:03','ACTIVO'),
(429,'CI0328010048P','411','1010328483538','2026-06-09 17:32:03','ACTIVO'),
(430,'CI0328010048P','411','1010328483539','2026-06-09 17:32:03','ACTIVO'),
(431,'CI0328010048P','411','1010328483540','2026-06-09 17:32:03','ACTIVO'),
(432,'CI0328010048P','411','1010328483541','2026-06-09 17:32:03','ACTIVO'),
(433,'CI0328010048P','411','1010328483542','2026-06-09 17:32:03','ACTIVO'),
(434,'CI0328010048P','411','1010328483543','2026-06-09 17:32:03','ACTIVO'),
(435,'CI0328010048P','411','1010328483544','2026-06-09 17:32:03','ACTIVO'),
(436,'CI0328010048P','411','1010328483545','2026-06-09 17:32:03','ACTIVO'),
(437,'CI0328010048P','411','1010328483546','2026-06-09 17:32:03','ACTIVO'),
(438,'CI0328010048P','411','1010328483547','2026-06-09 17:32:03','ACTIVO'),
(439,'CI0328010048P','411','1010328483548','2026-06-09 17:32:03','ACTIVO'),
(440,'CI0101010042P','412','1010101420234','2026-06-09 17:32:03','ACTIVO'),
(441,'CI0101010042P','412','1010101420235','2026-06-09 17:32:03','ACTIVO'),
(442,'CI0101010042P','412','1010101420236','2026-06-09 17:32:03','ACTIVO'),
(443,'CI0101010042P','412','1010101420237','2026-06-09 17:32:03','ACTIVO'),
(444,'CI0101010042P','412','1010101420238','2026-06-09 17:32:03','ACTIVO'),
(445,'CI0101010042P','412','1010101420239','2026-06-09 17:32:03','ACTIVO'),
(446,'CI0101010042P','412','1010101420240','2026-06-09 17:32:03','ACTIVO'),
(447,'CI0101010042P','412','1010101420241','2026-06-09 17:32:03','ACTIVO'),
(448,'CI0101010042P','412','1010101420242','2026-06-09 17:32:03','ACTIVO'),
(449,'CI0101010042P','412','1010101420243','2026-06-09 17:32:03','ACTIVO'),
(450,'CI0101010042P','412','1010101420244','2026-06-09 17:32:03','ACTIVO'),
(451,'CI0101010042P','412','1010101420245','2026-06-09 17:32:03','ACTIVO'),
(452,'CI0101010042P','412','1010101420246','2026-06-09 17:32:03','ACTIVO'),
(453,'CI0101010042P','412','1010101420247','2026-06-09 17:32:03','ACTIVO'),
(454,'CI0101010042P','412','1010101420248','2026-06-09 17:32:03','ACTIVO'),
(455,'CI0401014042P','418','1010401420234','2026-06-09 17:32:03','ACTIVO'),
(456,'CI0401014042P','418','1010401420235','2026-06-09 17:32:03','ACTIVO'),
(457,'CI0401014042P','418','1010401420236','2026-06-09 17:32:03','ACTIVO'),
(458,'CI0401014042P','418','1010401420237','2026-06-09 17:32:03','ACTIVO'),
(459,'CI0401014042P','418','1010401420238','2026-06-09 17:32:03','ACTIVO'),
(460,'CI0401014042P','418','1010401420239','2026-06-09 17:32:03','ACTIVO'),
(461,'CI0401014042P','418','1010401420240','2026-06-09 17:32:03','ACTIVO'),
(462,'CI0401014042P','418','1010401420241','2026-06-09 17:32:03','ACTIVO'),
(463,'CI0401014042P','418','1010401420242','2026-06-09 17:32:03','ACTIVO'),
(464,'CI0401014042P','418','1010401420243','2026-06-09 17:32:03','ACTIVO'),
(465,'CI0401014042P','418','1010401420244','2026-06-09 17:32:03','ACTIVO'),
(466,'CI0401014042P','418','1010401420245','2026-06-09 17:32:03','ACTIVO'),
(467,'CI0401014042P','418','1010401420246','2026-06-09 17:32:03','ACTIVO'),
(468,'CI0401014042P','418','1010401420247','2026-06-09 17:32:03','ACTIVO'),
(469,'CI0401014042P','418','1010401420248','2026-06-09 17:32:03','ACTIVO'),
(470,'CI0328012050P','436','1010328500134','2026-06-09 17:32:03','ACTIVO'),
(471,'CI0328012050P','436','1010328500135','2026-06-09 17:32:03','ACTIVO'),
(472,'CI0328012050P','436','1010328500136','2026-06-09 17:32:03','ACTIVO'),
(473,'CI0328012050P','436','1010328500137','2026-06-09 17:32:03','ACTIVO'),
(474,'CI0328012050P','436','1010328500138','2026-06-09 17:32:03','ACTIVO'),
(475,'CI0328012050P','436','1010328500139','2026-06-09 17:32:03','ACTIVO'),
(476,'CI0328012050P','436','1010328500140','2026-06-09 17:32:03','ACTIVO'),
(477,'CI0328012050P','436','1010328500141','2026-06-09 17:32:03','ACTIVO'),
(478,'CI0328012050P','436','1010328500142','2026-06-09 17:32:03','ACTIVO'),
(479,'CI0328012050P','436','1010328500143','2026-06-09 17:32:03','ACTIVO'),
(480,'CI0328012050P','436','1010328500144','2026-06-09 17:32:03','ACTIVO'),
(481,'CI0328012050P','436','1010328500145','2026-06-09 17:32:03','ACTIVO'),
(482,'CI0328012050P','436','1010328500146','2026-06-09 17:32:03','ACTIVO'),
(483,'CI0328012050P','436','1010328500147','2026-06-09 17:32:03','ACTIVO'),
(484,'CI0328012050P','436','1010328500148','2026-06-09 17:32:03','ACTIVO'),
(485,'CI0118010042P','439','1010118420234','2026-06-09 17:32:03','ACTIVO'),
(486,'CI0118010042P','439','1010118420235','2026-06-09 17:32:03','ACTIVO'),
(487,'CI0118010042P','439','1010118420236','2026-06-09 17:32:03','ACTIVO'),
(488,'CI0118010042P','439','1010118420237','2026-06-09 17:32:03','ACTIVO'),
(489,'CI0118010042P','439','1010118420238','2026-06-09 17:32:03','ACTIVO'),
(490,'CI0118010042P','439','1010118420239','2026-06-09 17:32:03','ACTIVO'),
(491,'CI0118010042P','439','1010118420240','2026-06-09 17:32:03','ACTIVO'),
(492,'CI0118010042P','439','1010118420241','2026-06-09 17:32:03','ACTIVO'),
(493,'CI0118010042P','439','1010118420242','2026-06-09 17:32:03','ACTIVO'),
(494,'CI0118010042P','439','1010118420243','2026-06-09 17:32:03','ACTIVO'),
(495,'CI0118010042P','439','1010118420244','2026-06-09 17:32:03','ACTIVO'),
(496,'CI0118010042P','439','1010118420245','2026-06-09 17:32:03','ACTIVO'),
(497,'CI0118010042P','439','1010118420246','2026-06-09 17:32:03','ACTIVO'),
(498,'CI0118010042P','439','1010118420247','2026-06-09 17:32:03','ACTIVO'),
(499,'CI0118010042P','439','1010118420248','2026-06-09 17:32:03','ACTIVO'),
(500,'CI0118010049P','440','1010118492034','2026-06-09 17:32:03','ACTIVO'),
(501,'CI0118010049P','440','1010118492035','2026-06-09 17:32:03','ACTIVO'),
(502,'CI0118010049P','440','1010118492036','2026-06-09 17:32:03','ACTIVO'),
(503,'CI0118010049P','440','1010118492037','2026-06-09 17:32:03','ACTIVO'),
(504,'CI0118010049P','440','1010118492038','2026-06-09 17:32:03','ACTIVO'),
(505,'CI0118010049P','440','1010118492039','2026-06-09 17:32:03','ACTIVO'),
(506,'CI0118010049P','440','1010118492040','2026-06-09 17:32:03','ACTIVO'),
(507,'CI0118010049P','440','1010118492041','2026-06-09 17:32:03','ACTIVO'),
(508,'CI0118010049P','440','1010118492042','2026-06-09 17:32:03','ACTIVO'),
(509,'CI0118010049P','440','1010118492043','2026-06-09 17:32:03','ACTIVO'),
(510,'CI0118010049P','440','1010118492044','2026-06-09 17:32:03','ACTIVO'),
(511,'CI0118010049P','440','1010118492045','2026-06-09 17:32:03','ACTIVO'),
(512,'CI0118010049P','440','1010118492046','2026-06-09 17:32:03','ACTIVO'),
(513,'CI0118010049P','440','1010118492047','2026-06-09 17:32:03','ACTIVO'),
(514,'CI0118010049P','440','1010118492048','2026-06-09 17:32:03','ACTIVO'),
(515,'CI0328010048C','441','1010328483434','2026-06-09 17:32:03','ACTIVO'),
(516,'CI0328010048C','441','1010328483435','2026-06-09 17:32:03','ACTIVO'),
(517,'CI0328010048C','441','1010328483436','2026-06-09 17:32:03','ACTIVO'),
(518,'CI0328010048C','441','1010328483437','2026-06-09 17:32:03','ACTIVO'),
(519,'CI0328010048C','441','1010328483438','2026-06-09 17:32:03','ACTIVO'),
(520,'CI0328010048C','441','1010328483439','2026-06-09 17:32:03','ACTIVO'),
(521,'CI0328010048C','441','1010328483440','2026-06-09 17:32:03','ACTIVO'),
(522,'CI0328010048C','441','1010328483441','2026-06-09 17:32:03','ACTIVO'),
(523,'CI0328010048C','441','1010328483442','2026-06-09 17:32:03','ACTIVO'),
(524,'CI0328010048C','441','1010328483443','2026-06-09 17:32:03','ACTIVO'),
(525,'CI0328010048C','441','1010328483444','2026-06-09 17:32:03','ACTIVO'),
(526,'CI0328010048C','441','1010328483445','2026-06-09 17:32:03','ACTIVO'),
(527,'CI0328010048C','441','1010328483446','2026-06-09 17:32:03','ACTIVO'),
(528,'CI0328010048C','441','1010328483447','2026-06-09 17:32:03','ACTIVO'),
(529,'CI0328010048C','441','1010328483448','2026-06-09 17:32:03','ACTIVO'),
(530,'CI0701010042P','444','1010701420234','2026-06-09 17:32:03','ACTIVO'),
(531,'CI0701010042P','444','1010701420235','2026-06-09 17:32:03','ACTIVO'),
(532,'CI0701010042P','444','1010701420236','2026-06-09 17:32:03','ACTIVO'),
(533,'CI0701010042P','444','1010701420237','2026-06-09 17:32:03','ACTIVO'),
(534,'CI0701010042P','444','1010701420238','2026-06-09 17:32:03','ACTIVO'),
(535,'CI0701010042P','444','1010701420239','2026-06-09 17:32:03','ACTIVO'),
(536,'CI0701010042P','444','1010701420240','2026-06-09 17:32:03','ACTIVO'),
(537,'CI0701010042P','444','1010701420241','2026-06-09 17:32:03','ACTIVO'),
(538,'CI0701010042P','444','1010701420242','2026-06-09 17:32:03','ACTIVO'),
(539,'CI0701010042P','444','1010701420243','2026-06-09 17:32:03','ACTIVO'),
(540,'CI0701010042P','444','1010701420244','2026-06-09 17:32:03','ACTIVO'),
(541,'CI0701010042P','444','1010701420245','2026-06-09 17:32:03','ACTIVO'),
(542,'CI0701010042P','444','1010701420246','2026-06-09 17:32:03','ACTIVO'),
(543,'CI0701010042P','444','1010701420247','2026-06-09 17:32:03','ACTIVO'),
(544,'CI0701010042P','444','1010701420248','2026-06-09 17:32:03','ACTIVO'),
(545,'CI0328022048P','445','1010328480334','2026-06-09 17:32:03','ACTIVO'),
(546,'CI0328022048P','445','1010328480335','2026-06-09 17:32:03','ACTIVO'),
(547,'CI0328022048P','445','1010328480336','2026-06-09 17:32:03','ACTIVO'),
(548,'CI0328022048P','445','1010328480337','2026-06-09 17:32:03','ACTIVO'),
(549,'CI0328022048P','445','1010328480338','2026-06-09 17:32:03','ACTIVO'),
(550,'CI0328022048P','445','1010328480339','2026-06-09 17:32:03','ACTIVO'),
(551,'CI0328022048P','445','1010328480340','2026-06-09 17:32:03','ACTIVO'),
(552,'CI0328022048P','445','1010328480341','2026-06-09 17:32:03','ACTIVO'),
(553,'CI0328022048P','445','1010328480342','2026-06-09 17:32:03','ACTIVO'),
(554,'CI0328022048P','445','1010328480343','2026-06-09 17:32:03','ACTIVO'),
(555,'CI0328022048P','445','1010328480344','2026-06-09 17:32:03','ACTIVO'),
(556,'CI0328022048P','445','1010328480345','2026-06-09 17:32:03','ACTIVO'),
(557,'CI0328022048P','445','1010328480346','2026-06-09 17:32:03','ACTIVO'),
(558,'CI0328022048P','445','1010328480347','2026-06-09 17:32:03','ACTIVO'),
(559,'CI0328022048P','445','1010328480348','2026-06-09 17:32:03','ACTIVO'),
(560,'CI0308011042U','446','1010308421034','2026-06-09 17:32:03','ACTIVO'),
(561,'CI0308011042U','446','1010308421035','2026-06-09 17:32:03','ACTIVO'),
(562,'CI0308011042U','446','1010308421036','2026-06-09 17:32:03','ACTIVO'),
(563,'CI0308011042U','446','1010308421037','2026-06-09 17:32:03','ACTIVO'),
(564,'CI0308011042U','446','1010308421038','2026-06-09 17:32:03','ACTIVO'),
(565,'CI0308011042U','446','1010308421039','2026-06-09 17:32:03','ACTIVO'),
(566,'CI0308011042U','446','1010308421040','2026-06-09 17:32:03','ACTIVO'),
(567,'CI0308011042U','446','1010308421041','2026-06-09 17:32:03','ACTIVO'),
(568,'CI0308011042U','446','1010308421042','2026-06-09 17:32:03','ACTIVO'),
(569,'CI0308011042U','446','1010308421043','2026-06-09 17:32:03','ACTIVO'),
(570,'CI0308011042U','446','1010308421044','2026-06-09 17:32:03','ACTIVO'),
(571,'CI0308011042U','446','1010308421045','2026-06-09 17:32:03','ACTIVO'),
(572,'CI0308011042U','446','1010308421046','2026-06-09 17:32:03','ACTIVO'),
(573,'CI0308011042U','446','1010308421047','2026-06-09 17:32:03','ACTIVO'),
(574,'CI0308011042U','446','1010308421048','2026-06-09 17:32:03','ACTIVO'),
(575,'CI0103010042P','448','1010103420234','2026-06-09 17:32:03','ACTIVO'),
(576,'CI0103010042P','448','1010103420235','2026-06-09 17:32:03','ACTIVO'),
(577,'CI0103010042P','448','1010103420236','2026-06-09 17:32:03','ACTIVO'),
(578,'CI0103010042P','448','1010103420237','2026-06-09 17:32:03','ACTIVO'),
(579,'CI0103010042P','448','1010103420238','2026-06-09 17:32:03','ACTIVO'),
(580,'CI0103010042P','448','1010103420239','2026-06-09 17:32:03','ACTIVO'),
(581,'CI0103010042P','448','1010103420240','2026-06-09 17:32:03','ACTIVO'),
(582,'CI0103010042P','448','1010103420241','2026-06-09 17:32:03','ACTIVO'),
(583,'CI0103010042P','448','1010103420242','2026-06-09 17:32:03','ACTIVO'),
(584,'CI0103010042P','448','1010103420243','2026-06-09 17:32:03','ACTIVO'),
(585,'CI0103010042P','448','1010103420244','2026-06-09 17:32:03','ACTIVO'),
(586,'CI0103010042P','448','1010103420245','2026-06-09 17:32:03','ACTIVO'),
(587,'CI0103010042P','448','1010103420246','2026-06-09 17:32:03','ACTIVO'),
(588,'CI0103010042P','448','1010103420247','2026-06-09 17:32:03','ACTIVO'),
(589,'CI0103010042P','448','1010103420248','2026-06-09 17:32:03','ACTIVO'),
(590,'CI0103012051P','449','1010103510134','2026-06-09 17:32:03','ACTIVO'),
(591,'CI0103012051P','449','1010103510135','2026-06-09 17:32:03','ACTIVO'),
(592,'CI0103012051P','449','1010103510136','2026-06-09 17:32:03','ACTIVO'),
(593,'CI0103012051P','449','1010103510137','2026-06-09 17:32:03','ACTIVO'),
(594,'CI0103012051P','449','1010103510138','2026-06-09 17:32:03','ACTIVO'),
(595,'CI0103012051P','449','1010103510139','2026-06-09 17:32:03','ACTIVO'),
(596,'CI0103012051P','449','1010103510140','2026-06-09 17:32:03','ACTIVO'),
(597,'CI0103012051P','449','1010103510141','2026-06-09 17:32:03','ACTIVO'),
(598,'CI0103012051P','449','1010103510142','2026-06-09 17:32:03','ACTIVO'),
(599,'CI0103012051P','449','1010103510143','2026-06-09 17:32:03','ACTIVO'),
(600,'CI0103012051P','449','1010103510144','2026-06-09 17:32:03','ACTIVO'),
(601,'CI0103012051P','449','1010103510145','2026-06-09 17:32:03','ACTIVO'),
(602,'CI0103012051P','449','1010103510146','2026-06-09 17:32:03','ACTIVO'),
(603,'CI0103012051P','449','1010103510147','2026-06-09 17:32:03','ACTIVO'),
(604,'CI0103012051P','449','1010103510148','2026-06-09 17:32:03','ACTIVO'),
(605,'CI0307015053P','501','1010307533234','2026-06-09 17:32:03','ACTIVO'),
(606,'CI0307015053P','501','1010307533235','2026-06-09 17:32:03','ACTIVO'),
(607,'CI0307015053P','501','1010307533236','2026-06-09 17:32:03','ACTIVO'),
(608,'CI0307015053P','501','1010307533237','2026-06-09 17:32:03','ACTIVO'),
(609,'CI0307015053P','501','1010307533238','2026-06-09 17:32:03','ACTIVO'),
(610,'CI0307015053P','501','1010307533239','2026-06-09 17:32:03','ACTIVO'),
(611,'CI0307015053P','501','1010307533240','2026-06-09 17:32:03','ACTIVO'),
(612,'CI0307015053P','501','1010307533241','2026-06-09 17:32:03','ACTIVO'),
(613,'CI0307015053P','501','1010307533242','2026-06-09 17:32:03','ACTIVO'),
(614,'CI0307015053P','501','1010307533243','2026-06-09 17:32:03','ACTIVO'),
(615,'CI0307015053P','501','1010307533244','2026-06-09 17:32:03','ACTIVO'),
(616,'CI0307015053P','501','1010307533245','2026-06-09 17:32:03','ACTIVO'),
(617,'CI0307015053P','501','1010307533246','2026-06-09 17:32:03','ACTIVO'),
(618,'CI0307015053P','501','1010307533247','2026-06-09 17:32:03','ACTIVO'),
(619,'CI0307015053P','501','1010307533248','2026-06-09 17:32:03','ACTIVO'),
(620,'CI0307041049P','502','1010307491934','2026-06-09 17:32:03','ACTIVO'),
(621,'CI0307041049P','502','1010307491935','2026-06-09 17:32:03','ACTIVO'),
(622,'CI0307041049P','502','1010307491936','2026-06-09 17:32:03','ACTIVO'),
(623,'CI0307041049P','502','1010307491937','2026-06-09 17:32:03','ACTIVO'),
(624,'CI0307041049P','502','1010307491938','2026-06-09 17:32:03','ACTIVO'),
(625,'CI0307041049P','502','1010307491939','2026-06-09 17:32:03','ACTIVO'),
(626,'CI0307041049P','502','1010307491940','2026-06-09 17:32:03','ACTIVO'),
(627,'CI0307041049P','502','1010307491941','2026-06-09 17:32:03','ACTIVO'),
(628,'CI0307041049P','502','1010307491942','2026-06-09 17:32:03','ACTIVO'),
(629,'CI0307041049P','502','1010307491943','2026-06-09 17:32:03','ACTIVO'),
(630,'CI0307041049P','502','1010307491944','2026-06-09 17:32:03','ACTIVO'),
(631,'CI0307041049P','502','1010307491945','2026-06-09 17:32:03','ACTIVO'),
(632,'CI0307041049P','502','1010307491946','2026-06-09 17:32:03','ACTIVO'),
(633,'CI0307041049P','502','1010307491947','2026-06-09 17:32:03','ACTIVO'),
(634,'CI0307041049P','502','1010307491948','2026-06-09 17:32:03','ACTIVO'),
(635,'CI0307014049P','503','1010307492034','2026-06-09 17:32:03','ACTIVO'),
(636,'CI0307014049P','503','1010307492035','2026-06-09 17:32:03','ACTIVO'),
(637,'CI0307014049P','503','1010307492036','2026-06-09 17:32:03','ACTIVO'),
(638,'CI0307014049P','503','1010307492037','2026-06-09 17:32:03','ACTIVO'),
(639,'CI0307014049P','503','1010307492038','2026-06-09 17:32:03','ACTIVO'),
(640,'CI0307014049P','503','1010307492039','2026-06-09 17:32:03','ACTIVO'),
(641,'CI0307014049P','503','1010307492040','2026-06-09 17:32:03','ACTIVO'),
(642,'CI0307014049P','503','1010307492041','2026-06-09 17:32:03','ACTIVO'),
(643,'CI0307014049P','503','1010307492042','2026-06-09 17:32:03','ACTIVO'),
(644,'CI0307014049P','503','1010307492043','2026-06-09 17:32:03','ACTIVO'),
(645,'CI0307014049P','503','1010307492044','2026-06-09 17:32:03','ACTIVO'),
(646,'CI0307014049P','503','1010307492045','2026-06-09 17:32:03','ACTIVO'),
(647,'CI0307014049P','503','1010307492046','2026-06-09 17:32:03','ACTIVO'),
(648,'CI0307014049P','503','1010307492047','2026-06-09 17:32:03','ACTIVO'),
(649,'CI0307014049P','503','1010307492048','2026-06-09 17:32:03','ACTIVO'),
(650,'CI0307015052P','504','1010307523234','2026-06-09 17:32:03','ACTIVO'),
(651,'CI0307015052P','504','1010307523235','2026-06-09 17:32:03','ACTIVO'),
(652,'CI0307015052P','504','1010307523236','2026-06-09 17:32:03','ACTIVO'),
(653,'CI0307015052P','504','1010307523237','2026-06-09 17:32:03','ACTIVO'),
(654,'CI0307015052P','504','1010307523238','2026-06-09 17:32:03','ACTIVO'),
(655,'CI0307015052P','504','1010307523239','2026-06-09 17:32:03','ACTIVO'),
(656,'CI0307015052P','504','1010307523240','2026-06-09 17:32:03','ACTIVO'),
(657,'CI0307015052P','504','1010307523241','2026-06-09 17:32:03','ACTIVO'),
(658,'CI0307015052P','504','1010307523242','2026-06-09 17:32:03','ACTIVO'),
(659,'CI0307015052P','504','1010307523243','2026-06-09 17:32:03','ACTIVO'),
(660,'CI0307015052P','504','1010307523244','2026-06-09 17:32:03','ACTIVO'),
(661,'CI0307015052P','504','1010307523245','2026-06-09 17:32:03','ACTIVO'),
(662,'CI0307015052P','504','1010307523246','2026-06-09 17:32:03','ACTIVO'),
(663,'CI0307015052P','504','1010307523247','2026-06-09 17:32:03','ACTIVO'),
(664,'CI0307015052P','504','1010307523248','2026-06-09 17:32:03','ACTIVO'),
(665,'CI0122014049P','505','1010318493434','2026-06-09 17:32:03','ACTIVO'),
(666,'CI0122014049P','505','1010318493435','2026-06-09 17:32:03','ACTIVO'),
(667,'CI0122014049P','505','1010318493436','2026-06-09 17:32:03','ACTIVO'),
(668,'CI0122014049P','505','1010318493437','2026-06-09 17:32:03','ACTIVO'),
(669,'CI0122014049P','505','1010318493438','2026-06-09 17:32:03','ACTIVO'),
(670,'CI0122014049P','505','1010318493439','2026-06-09 17:32:03','ACTIVO'),
(671,'CI0122014049P','505','1010318493440','2026-06-09 17:32:03','ACTIVO'),
(672,'CI0122014049P','505','1010318493441','2026-06-09 17:32:03','ACTIVO'),
(673,'CI0122014049P','505','1010318493442','2026-06-09 17:32:03','ACTIVO'),
(674,'CI0122014049P','505','1010318493443','2026-06-09 17:32:03','ACTIVO'),
(675,'CI0122014049P','505','1010318493444','2026-06-09 17:32:03','ACTIVO'),
(676,'CI0122014049P','505','1010318493445','2026-06-09 17:32:03','ACTIVO'),
(677,'CI0122014049P','505','1010318493446','2026-06-09 17:32:03','ACTIVO'),
(678,'CI0122014049P','505','1010318493447','2026-06-09 17:32:03','ACTIVO'),
(679,'CI0122014049P','505','1010318493448','2026-06-09 17:32:03','ACTIVO'),
(680,'CI0318015053P','508','1010318531034','2026-06-09 17:32:03','ACTIVO'),
(681,'CI0318015053P','508','1010318531035','2026-06-09 17:32:03','ACTIVO'),
(682,'CI0318015053P','508','1010318531036','2026-06-09 17:32:03','ACTIVO'),
(683,'CI0318015053P','508','1010318531037','2026-06-09 17:32:03','ACTIVO'),
(684,'CI0318015053P','508','1010318531038','2026-06-09 17:32:03','ACTIVO'),
(685,'CI0318015053P','508','1010318531039','2026-06-09 17:32:03','ACTIVO'),
(686,'CI0318015053P','508','1010318531040','2026-06-09 17:32:03','ACTIVO'),
(687,'CI0318015053P','508','1010318531041','2026-06-09 17:32:03','ACTIVO'),
(688,'CI0318015053P','508','1010318531042','2026-06-09 17:32:03','ACTIVO'),
(689,'CI0318015053P','508','1010318531043','2026-06-09 17:32:03','ACTIVO'),
(690,'CI0318015053P','508','1010318531044','2026-06-09 17:32:03','ACTIVO'),
(691,'CI0318015053P','508','1010318531045','2026-06-09 17:32:03','ACTIVO'),
(692,'CI0318015053P','508','1010318531046','2026-06-09 17:32:03','ACTIVO'),
(693,'CI0318015053P','508','1010318531047','2026-06-09 17:32:03','ACTIVO'),
(694,'CI0318015053P','508','1010318531048','2026-06-09 17:32:03','ACTIVO'),
(695,'CI0318014053P','510','1010318532234','2026-06-09 17:32:03','ACTIVO'),
(696,'CI0318014053P','510','1010318532235','2026-06-09 17:32:03','ACTIVO'),
(697,'CI0318014053P','510','1010318532236','2026-06-09 17:32:03','ACTIVO'),
(698,'CI0318014053P','510','1010318532237','2026-06-09 17:32:03','ACTIVO'),
(699,'CI0318014053P','510','1010318532238','2026-06-09 17:32:03','ACTIVO'),
(700,'CI0318014053P','510','1010318532239','2026-06-09 17:32:03','ACTIVO'),
(701,'CI0318014053P','510','1010318532240','2026-06-09 17:32:03','ACTIVO'),
(702,'CI0318014053P','510','1010318532241','2026-06-09 17:32:03','ACTIVO'),
(703,'CI0318014053P','510','1010318532242','2026-06-09 17:32:03','ACTIVO'),
(704,'CI0318014053P','510','1010318532243','2026-06-09 17:32:03','ACTIVO'),
(705,'CI0318014053P','510','1010318532244','2026-06-09 17:32:03','ACTIVO'),
(706,'CI0318014053P','510','1010318532245','2026-06-09 17:32:03','ACTIVO'),
(707,'CI0318014053P','510','1010318532246','2026-06-09 17:32:03','ACTIVO'),
(708,'CI0318014053P','510','1010318532247','2026-06-09 17:32:03','ACTIVO'),
(709,'CI0318014053P','510','1010318532248','2026-06-09 17:32:03','ACTIVO'),
(710,'CI0318014049P','511','1010318492034','2026-06-09 17:32:03','ACTIVO'),
(711,'CI0318014049P','511','1010318492035','2026-06-09 17:32:03','ACTIVO'),
(712,'CI0318014049P','511','1010318492036','2026-06-09 17:32:03','ACTIVO'),
(713,'CI0318014049P','511','1010318492037','2026-06-09 17:32:03','ACTIVO'),
(714,'CI0318014049P','511','1010318492038','2026-06-09 17:32:03','ACTIVO'),
(715,'CI0318014049P','511','1010318492039','2026-06-09 17:32:03','ACTIVO'),
(716,'CI0318014049P','511','1010318492040','2026-06-09 17:32:03','ACTIVO'),
(717,'CI0318014049P','511','1010318492041','2026-06-09 17:32:03','ACTIVO'),
(718,'CI0318014049P','511','1010318492042','2026-06-09 17:32:03','ACTIVO'),
(719,'CI0318014049P','511','1010318492043','2026-06-09 17:32:03','ACTIVO'),
(720,'CI0318014049P','511','1010318492044','2026-06-09 17:32:03','ACTIVO'),
(721,'CI0318014049P','511','1010318492045','2026-06-09 17:32:03','ACTIVO'),
(722,'CI0318014049P','511','1010318492046','2026-06-09 17:32:03','ACTIVO'),
(723,'CI0318014049P','511','1010318492047','2026-06-09 17:32:03','ACTIVO'),
(724,'CI0318014049P','511','1010318492048','2026-06-09 17:32:03','ACTIVO'),
(725,'CI0325014042P','512','1010325423534','2026-06-09 17:32:03','ACTIVO'),
(726,'CI0325014042P','512','1010325423535','2026-06-09 17:32:03','ACTIVO'),
(727,'CI0325014042P','512','1010325423536','2026-06-09 17:32:03','ACTIVO'),
(728,'CI0325014042P','512','1010325423537','2026-06-09 17:32:03','ACTIVO'),
(729,'CI0325014042P','512','1010325423538','2026-06-09 17:32:03','ACTIVO'),
(730,'CI0325014042P','512','1010325423539','2026-06-09 17:32:03','ACTIVO'),
(731,'CI0325014042P','512','1010325423540','2026-06-09 17:32:03','ACTIVO'),
(732,'CI0325014042P','512','1010325423541','2026-06-09 17:32:03','ACTIVO'),
(733,'CI0325014042P','512','1010325423542','2026-06-09 17:32:03','ACTIVO'),
(734,'CI0325014042P','512','1010325423543','2026-06-09 17:32:03','ACTIVO'),
(735,'CI0325014042P','512','1010325423544','2026-06-09 17:32:03','ACTIVO'),
(736,'CI0325014042P','512','1010325423545','2026-06-09 17:32:03','ACTIVO'),
(737,'CI0325014042P','512','1010325423546','2026-06-09 17:32:03','ACTIVO'),
(738,'CI0325014042P','512','1010325423547','2026-06-09 17:32:03','ACTIVO'),
(739,'CI0325014042P','512','1010325423548','2026-06-09 17:32:03','ACTIVO'),
(740,'CI0325015053P','514','1010325531034','2026-06-09 17:32:03','ACTIVO'),
(741,'CI0325015053P','514','1010325531035','2026-06-09 17:32:03','ACTIVO'),
(742,'CI0325015053P','514','1010325531036','2026-06-09 17:32:03','ACTIVO'),
(743,'CI0325015053P','514','1010325531037','2026-06-09 17:32:03','ACTIVO'),
(744,'CI0325015053P','514','1010325531038','2026-06-09 17:32:03','ACTIVO'),
(745,'CI0325015053P','514','1010325531039','2026-06-09 17:32:03','ACTIVO'),
(746,'CI0325015053P','514','1010325531040','2026-06-09 17:32:03','ACTIVO'),
(747,'CI0325015053P','514','1010325531041','2026-06-09 17:32:03','ACTIVO'),
(748,'CI0325015053P','514','1010325531042','2026-06-09 17:32:03','ACTIVO'),
(749,'CI0325015053P','514','1010325531043','2026-06-09 17:32:03','ACTIVO'),
(750,'CI0325015053P','514','1010325531044','2026-06-09 17:32:03','ACTIVO'),
(751,'CI0325015053P','514','1010325531045','2026-06-09 17:32:03','ACTIVO'),
(752,'CI0325015053P','514','1010325531046','2026-06-09 17:32:03','ACTIVO'),
(753,'CI0325015053P','514','1010325531047','2026-06-09 17:32:03','ACTIVO'),
(754,'CI0325015053P','514','1010325531048','2026-06-09 17:32:03','ACTIVO'),
(755,'CI0400014053P','515','1010400532034','2026-06-09 17:32:03','ACTIVO'),
(756,'CI0400014053P','515','1010400532035','2026-06-09 17:32:03','ACTIVO'),
(757,'CI0400014053P','515','1010400532036','2026-06-09 17:32:03','ACTIVO'),
(758,'CI0400014053P','515','1010400532037','2026-06-09 17:32:03','ACTIVO'),
(759,'CI0400014053P','515','1010400532038','2026-06-09 17:32:03','ACTIVO'),
(760,'CI0400014053P','515','1010400532039','2026-06-09 17:32:03','ACTIVO'),
(761,'CI0400014053P','515','1010400532040','2026-06-09 17:32:03','ACTIVO'),
(762,'CI0400014053P','515','1010400532041','2026-06-09 17:32:03','ACTIVO'),
(763,'CI0400014053P','515','1010400532042','2026-06-09 17:32:03','ACTIVO'),
(764,'CI0400014053P','515','1010400532043','2026-06-09 17:32:03','ACTIVO'),
(765,'CI0400014053P','515','1010400532044','2026-06-09 17:32:03','ACTIVO'),
(766,'CI0400014053P','515','1010400532045','2026-06-09 17:32:03','ACTIVO'),
(767,'CI0400014053P','515','1010400532046','2026-06-09 17:32:03','ACTIVO'),
(768,'CI0400014053P','515','1010400532047','2026-06-09 17:32:03','ACTIVO'),
(769,'CI0400014053P','515','1010400532048','2026-06-09 17:32:03','ACTIVO'),
(770,'CI0113014042P','516','1010113420234','2026-06-09 17:32:03','ACTIVO'),
(771,'CI0113014042P','516','1010113420235','2026-06-09 17:32:03','ACTIVO'),
(772,'CI0113014042P','516','1010113420236','2026-06-09 17:32:03','ACTIVO'),
(773,'CI0113014042P','516','1010113420237','2026-06-09 17:32:03','ACTIVO'),
(774,'CI0113014042P','516','1010113420238','2026-06-09 17:32:03','ACTIVO'),
(775,'CI0113014042P','516','1010113420239','2026-06-09 17:32:03','ACTIVO'),
(776,'CI0113014042P','516','1010113420240','2026-06-09 17:32:03','ACTIVO'),
(777,'CI0113014042P','516','1010113420241','2026-06-09 17:32:03','ACTIVO'),
(778,'CI0113014042P','516','1010113420242','2026-06-09 17:32:03','ACTIVO'),
(779,'CI0113014042P','516','1010113420243','2026-06-09 17:32:03','ACTIVO'),
(780,'CI0113014042P','516','1010113420244','2026-06-09 17:32:03','ACTIVO'),
(781,'CI0113014042P','516','1010113420245','2026-06-09 17:32:03','ACTIVO'),
(782,'CI0113014042P','516','1010113420246','2026-06-09 17:32:03','ACTIVO'),
(783,'CI0113014042P','516','1010113420247','2026-06-09 17:32:03','ACTIVO'),
(784,'CI0113014042P','516','1010113420248','2026-06-09 17:32:03','ACTIVO'),
(785,'CI0113015042P','517','1010113421034','2026-06-09 17:32:03','ACTIVO'),
(786,'CI0113015042P','517','1010113421035','2026-06-09 17:32:03','ACTIVO'),
(787,'CI0113015042P','517','1010113421036','2026-06-09 17:32:03','ACTIVO'),
(788,'CI0113015042P','517','1010113421037','2026-06-09 17:32:03','ACTIVO'),
(789,'CI0113015042P','517','1010113421038','2026-06-09 17:32:03','ACTIVO'),
(790,'CI0113015042P','517','1010113421039','2026-06-09 17:32:03','ACTIVO'),
(791,'CI0113015042P','517','1010113421040','2026-06-09 17:32:03','ACTIVO'),
(792,'CI0113015042P','517','1010113421041','2026-06-09 17:32:03','ACTIVO'),
(793,'CI0113015042P','517','1010113421042','2026-06-09 17:32:03','ACTIVO'),
(794,'CI0113015042P','517','1010113421043','2026-06-09 17:32:03','ACTIVO'),
(795,'CI0113015042P','517','1010113421044','2026-06-09 17:32:03','ACTIVO'),
(796,'CI0113015042P','517','1010113421045','2026-06-09 17:32:03','ACTIVO'),
(797,'CI0113015042P','517','1010113421046','2026-06-09 17:32:03','ACTIVO'),
(798,'CI0113015042P','517','1010113421047','2026-06-09 17:32:03','ACTIVO'),
(799,'CI0113015042P','517','1010113421048','2026-06-09 17:32:03','ACTIVO'),
(800,'CI0100010042P','518','1010100420233','2026-06-09 17:32:03','ACTIVO'),
(801,'CI0100010042P','518','1010100420234','2026-06-09 17:32:03','ACTIVO'),
(802,'CI0100010042P','518','1010100420235','2026-06-09 17:32:03','ACTIVO'),
(803,'CI0100010042P','518','1010100420236','2026-06-09 17:32:03','ACTIVO'),
(804,'CI0100010042P','518','1010100420237','2026-06-09 17:32:03','ACTIVO'),
(805,'CI0100010042P','518','1010100420238','2026-06-09 17:32:03','ACTIVO'),
(806,'CI0100010042P','518','1010100420239','2026-06-09 17:32:03','ACTIVO'),
(807,'CI0100010042P','518','1010100420240','2026-06-09 17:32:03','ACTIVO'),
(808,'CI0100010042P','518','1010100420241','2026-06-09 17:32:03','ACTIVO'),
(809,'CI0100010042P','518','1010100420242','2026-06-09 17:32:03','ACTIVO'),
(810,'CI0100010042P','518','1010100420243','2026-06-09 17:32:03','ACTIVO'),
(811,'CI0100010042P','518','1010100420244','2026-06-09 17:32:03','ACTIVO'),
(812,'CI0100010042P','518','1010100420245','2026-06-09 17:32:03','ACTIVO'),
(813,'CI0100010042P','518','1010100420246','2026-06-09 17:32:03','ACTIVO'),
(814,'CI0100010042P','518','1010100420247','2026-06-09 17:32:03','ACTIVO'),
(815,'CI0100010042P','518','1010100420248','2026-06-09 17:32:03','ACTIVO'),
(816,'CI0113012054P','519','1010113542434','2026-06-09 17:32:03','ACTIVO'),
(817,'CI0113012054P','519','1010113542435','2026-06-09 17:32:03','ACTIVO'),
(818,'CI0113012054P','519','1010113542436','2026-06-09 17:32:03','ACTIVO'),
(819,'CI0113012054P','519','1010113542437','2026-06-09 17:32:03','ACTIVO'),
(820,'CI0113012054P','519','1010113542438','2026-06-09 17:32:03','ACTIVO'),
(821,'CI0113012054P','519','1010113542439','2026-06-09 17:32:03','ACTIVO'),
(822,'CI0113012054P','519','1010113542440','2026-06-09 17:32:03','ACTIVO'),
(823,'CI0113012054P','519','1010113542441','2026-06-09 17:32:03','ACTIVO'),
(824,'CI0113012054P','519','1010113542442','2026-06-09 17:32:03','ACTIVO'),
(825,'CI0113012054P','519','1010113542443','2026-06-09 17:32:03','ACTIVO'),
(826,'CI0113012054P','519','1010113542444','2026-06-09 17:32:03','ACTIVO'),
(827,'CI0113012054P','519','1010113542445','2026-06-09 17:32:03','ACTIVO'),
(828,'CI0113012054P','519','1010113542446','2026-06-09 17:32:03','ACTIVO'),
(829,'CI0113012054P','519','1010113542447','2026-06-09 17:32:03','ACTIVO'),
(830,'CI0113012054P','519','1010113542448','2026-06-09 17:32:03','ACTIVO'),
(831,'CI0307019042P','534','1010307422134','2026-06-09 17:32:03','ACTIVO'),
(832,'CI0307019042P','534','1010307422135','2026-06-09 17:32:03','ACTIVO'),
(833,'CI0307019042P','534','1010307422136','2026-06-09 17:32:03','ACTIVO'),
(834,'CI0307019042P','534','1010307422137','2026-06-09 17:32:03','ACTIVO'),
(835,'CI0307019042P','534','1010307422138','2026-06-09 17:32:03','ACTIVO'),
(836,'CI0307019042P','534','1010307422139','2026-06-09 17:32:03','ACTIVO'),
(837,'CI0307019042P','534','1010307422140','2026-06-09 17:32:03','ACTIVO'),
(838,'CI0307019042P','534','1010307422141','2026-06-09 17:32:03','ACTIVO'),
(839,'CI0307019042P','534','1010307422142','2026-06-09 17:32:03','ACTIVO'),
(840,'CI0307019042P','534','1010307422143','2026-06-09 17:32:03','ACTIVO'),
(841,'CI0307019042P','534','1010307422144','2026-06-09 17:32:03','ACTIVO'),
(842,'CI0307019042P','534','1010307422145','2026-06-09 17:32:03','ACTIVO'),
(843,'CI0307019042P','534','1010307422146','2026-06-09 17:32:03','ACTIVO'),
(844,'CI0307019042P','534','1010307422147','2026-06-09 17:32:03','ACTIVO'),
(845,'CI0307019042P','534','1010307422148','2026-06-09 17:32:03','ACTIVO'),
(846,'CI0500019042U','536','1010500421034','2026-06-09 17:32:03','ACTIVO'),
(847,'CI0500019042U','536','1010500421035','2026-06-09 17:32:03','ACTIVO'),
(848,'CI0500019042U','536','1010500421036','2026-06-09 17:32:03','ACTIVO'),
(849,'CI0500019042U','536','1010500421037','2026-06-09 17:32:03','ACTIVO'),
(850,'CI0500019042U','536','1010500421038','2026-06-09 17:32:03','ACTIVO'),
(851,'CI0500019042U','536','1010500421039','2026-06-09 17:32:03','ACTIVO'),
(852,'CI0500019042U','536','1010500421040','2026-06-09 17:32:03','ACTIVO'),
(853,'CI0500019042U','536','1010500421041','2026-06-09 17:32:03','ACTIVO'),
(854,'CI0500019042U','536','1010500421042','2026-06-09 17:32:03','ACTIVO'),
(855,'CI0500019042U','536','1010500421043','2026-06-09 17:32:03','ACTIVO'),
(856,'CI0500019042U','536','1010500421044','2026-06-09 17:32:03','ACTIVO'),
(857,'CI0500019042U','536','1010500421045','2026-06-09 17:32:03','ACTIVO'),
(858,'CI0500019042U','536','1010500421046','2026-06-09 17:32:03','ACTIVO'),
(859,'CI0500019042U','536','1010500421047','2026-06-09 17:32:03','ACTIVO'),
(860,'CI0500019042U','536','1010500421048','2026-06-09 17:32:03','ACTIVO'),
(861,'CI0500020042U','549','1010500420234','2026-06-09 17:32:03','ACTIVO'),
(862,'CI0500020042U','549','1010500420235','2026-06-09 17:32:03','ACTIVO'),
(863,'CI0500020042U','549','1010500420236','2026-06-09 17:32:03','ACTIVO'),
(864,'CI0500020042U','549','1010500420237','2026-06-09 17:32:03','ACTIVO'),
(865,'CI0500020042U','549','1010500420238','2026-06-09 17:32:03','ACTIVO'),
(866,'CI0500020042U','549','1010500420239','2026-06-09 17:32:03','ACTIVO'),
(867,'CI0500020042U','549','1010500420240','2026-06-09 17:32:03','ACTIVO'),
(868,'CI0500020042U','549','1010500420241','2026-06-09 17:32:03','ACTIVO'),
(869,'CI0500020042U','549','1010500420242','2026-06-09 17:32:03','ACTIVO'),
(870,'CI0500020042U','549','1010500420243','2026-06-09 17:32:03','ACTIVO'),
(871,'CI0500020042U','549','1010500420244','2026-06-09 17:32:03','ACTIVO'),
(872,'CI0500020042U','549','1010500420245','2026-06-09 17:32:03','ACTIVO'),
(873,'CI0500020042U','549','1010500420246','2026-06-09 17:32:03','ACTIVO'),
(874,'CI0500020042U','549','1010500420247','2026-06-09 17:32:03','ACTIVO'),
(875,'CI0500020042U','549','1010500420248','2026-06-09 17:32:03','ACTIVO'),
(876,'CI0115019053U','555','1010115531034','2026-06-09 17:32:03','ACTIVO'),
(877,'CI0115019053U','555','1010115531035','2026-06-09 17:32:03','ACTIVO'),
(878,'CI0115019053U','555','1010115531036','2026-06-09 17:32:03','ACTIVO'),
(879,'CI0115019053U','555','1010115531037','2026-06-09 17:32:03','ACTIVO'),
(880,'CI0115019053U','555','1010115531038','2026-06-09 17:32:03','ACTIVO'),
(881,'CI0115019053U','555','1010115531039','2026-06-09 17:32:03','ACTIVO'),
(882,'CI0115019053U','555','1010115531040','2026-06-09 17:32:03','ACTIVO'),
(883,'CI0115019053U','555','1010115531041','2026-06-09 17:32:03','ACTIVO'),
(884,'CI0115019053U','555','1010115531042','2026-06-09 17:32:03','ACTIVO'),
(885,'CI0115019053U','555','1010115531043','2026-06-09 17:32:03','ACTIVO'),
(886,'CI0115019053U','555','1010115531044','2026-06-09 17:32:03','ACTIVO'),
(887,'CI0115019053U','555','1010115531045','2026-06-09 17:32:03','ACTIVO'),
(888,'CI0115019053U','555','1010115531046','2026-06-09 17:32:03','ACTIVO'),
(889,'CI0115019053U','555','1010115531047','2026-06-09 17:32:03','ACTIVO'),
(890,'CI0115019053U','555','1010115531048','2026-06-09 17:32:03','ACTIVO'),
(891,'CI0500018042U','566','1010500423234','2026-06-09 17:32:03','ACTIVO'),
(892,'CI0500018042U','566','1010500423235','2026-06-09 17:32:03','ACTIVO'),
(893,'CI0500018042U','566','1010500423236','2026-06-09 17:32:03','ACTIVO'),
(894,'CI0500018042U','566','1010500423237','2026-06-09 17:32:03','ACTIVO'),
(895,'CI0500018042U','566','1010500423238','2026-06-09 17:32:03','ACTIVO'),
(896,'CI0500018042U','566','1010500423239','2026-06-09 17:32:03','ACTIVO'),
(897,'CI0500018042U','566','1010500423240','2026-06-09 17:32:03','ACTIVO'),
(898,'CI0500018042U','566','1010500423241','2026-06-09 17:32:03','ACTIVO'),
(899,'CI0500018042U','566','1010500423242','2026-06-09 17:32:03','ACTIVO'),
(900,'CI0500018042U','566','1010500423243','2026-06-09 17:32:03','ACTIVO'),
(901,'CI0500018042U','566','1010500423244','2026-06-09 17:32:03','ACTIVO'),
(902,'CI0500018042U','566','1010500423245','2026-06-09 17:32:03','ACTIVO'),
(903,'CI0500018042U','566','1010500423246','2026-06-09 17:32:03','ACTIVO'),
(904,'CI0500018042U','566','1010500423247','2026-06-09 17:32:03','ACTIVO'),
(905,'CI0500018042U','566','1010500423248','2026-06-09 17:32:03','ACTIVO'),
(906,'CI0100047053P','570','1010100532034','2026-06-09 17:32:03','ACTIVO'),
(907,'CI0100047053P','570','1010100532035','2026-06-09 17:32:03','ACTIVO'),
(908,'CI0100047053P','570','1010100532036','2026-06-09 17:32:03','ACTIVO'),
(909,'CI0100047053P','570','1010100532037','2026-06-09 17:32:03','ACTIVO'),
(910,'CI0100047053P','570','1010100532038','2026-06-09 17:32:03','ACTIVO'),
(911,'CI0100047053P','570','1010100532039','2026-06-09 17:32:03','ACTIVO'),
(912,'CI0100047053P','570','1010100532040','2026-06-09 17:32:03','ACTIVO'),
(913,'CI0100047053P','570','1010100532041','2026-06-09 17:32:03','ACTIVO'),
(914,'CI0100047053P','570','1010100532042','2026-06-09 17:32:03','ACTIVO'),
(915,'CI0100047053P','570','1010100532043','2026-06-09 17:32:03','ACTIVO'),
(916,'CI0100047053P','570','1010100532044','2026-06-09 17:32:03','ACTIVO'),
(917,'CI0100047053P','570','1010100532045','2026-06-09 17:32:03','ACTIVO'),
(918,'CI0100047053P','570','1010100532046','2026-06-09 17:32:03','ACTIVO'),
(919,'CI0100047053P','570','1010100532047','2026-06-09 17:32:03','ACTIVO'),
(920,'CI0100047053P','570','1010100532048','2026-06-09 17:32:03','ACTIVO'),
(921,'CI0307016053P','581','1010307533134','2026-06-09 17:32:03','ACTIVO'),
(922,'CI0307016053P','581','1010307533135','2026-06-09 17:32:03','ACTIVO'),
(923,'CI0307016053P','581','1010307533136','2026-06-09 17:32:03','ACTIVO'),
(924,'CI0307016053P','581','1010307533137','2026-06-09 17:32:03','ACTIVO'),
(925,'CI0307016053P','581','1010307533138','2026-06-09 17:32:03','ACTIVO'),
(926,'CI0307016053P','581','1010307533139','2026-06-09 17:32:03','ACTIVO'),
(927,'CI0307016053P','581','1010307533140','2026-06-09 17:32:03','ACTIVO'),
(928,'CI0307016053P','581','1010307533141','2026-06-09 17:32:03','ACTIVO'),
(929,'CI0307016053P','581','1010307533142','2026-06-09 17:32:03','ACTIVO'),
(930,'CI0307016053P','581','1010307533143','2026-06-09 17:32:03','ACTIVO'),
(931,'CI0307016053P','581','1010307533144','2026-06-09 17:32:03','ACTIVO'),
(932,'CI0307016053P','581','1010307533145','2026-06-09 17:32:03','ACTIVO'),
(933,'CI0307016053P','581','1010307533146','2026-06-09 17:32:03','ACTIVO'),
(934,'CI0307016053P','581','1010307533147','2026-06-09 17:32:03','ACTIVO'),
(935,'CI0307016053P','581','1010307533148','2026-06-09 17:32:03','ACTIVO'),
(936,'CI0500019062U','582','1010500621034','2026-06-09 17:32:03','ACTIVO'),
(937,'CI0500019062U','582','1010500621035','2026-06-09 17:32:03','ACTIVO'),
(938,'CI0500019062U','582','1010500621036','2026-06-09 17:32:03','ACTIVO'),
(939,'CI0500019062U','582','1010500621037','2026-06-09 17:32:03','ACTIVO'),
(940,'CI0500019062U','582','1010500621038','2026-06-09 17:32:03','ACTIVO'),
(941,'CI0500019062U','582','1010500621039','2026-06-09 17:32:03','ACTIVO'),
(942,'CI0500019062U','582','1010500621040','2026-06-09 17:32:03','ACTIVO'),
(943,'CI0500019062U','582','1010500621041','2026-06-09 17:32:03','ACTIVO'),
(944,'CI0500019062U','582','1010500621042','2026-06-09 17:32:03','ACTIVO'),
(945,'CI0500019062U','582','1010500621043','2026-06-09 17:32:03','ACTIVO'),
(946,'CI0500019062U','582','1010500621044','2026-06-09 17:32:03','ACTIVO'),
(947,'CI0500019062U','582','1010500621045','2026-06-09 17:32:03','ACTIVO'),
(948,'CI0500019062U','582','1010500621046','2026-06-09 17:32:03','ACTIVO'),
(949,'CI0500019062U','582','1010500621047','2026-06-09 17:32:03','ACTIVO'),
(950,'CI0500019062U','582','1010500621048','2026-06-09 17:32:03','ACTIVO'),
(951,'CI0100010062P','587','1010100620234','2026-06-09 17:32:03','ACTIVO'),
(952,'CI0100010062P','587','1010100620235','2026-06-09 17:32:03','ACTIVO'),
(953,'CI0100010062P','587','1010100620236','2026-06-09 17:32:03','ACTIVO'),
(954,'CI0100010062P','587','1010100620237','2026-06-09 17:32:03','ACTIVO'),
(955,'CI0100010062P','587','1010100620238','2026-06-09 17:32:03','ACTIVO'),
(956,'CI0100010062P','587','1010100620239','2026-06-09 17:32:03','ACTIVO'),
(957,'CI0100010062P','587','1010100620240','2026-06-09 17:32:03','ACTIVO'),
(958,'CI0100010062P','587','1010100620241','2026-06-09 17:32:03','ACTIVO'),
(959,'CI0100010062P','587','1010100620242','2026-06-09 17:32:03','ACTIVO'),
(960,'CI0100010062P','587','1010100620243','2026-06-09 17:32:03','ACTIVO'),
(961,'CI0100010062P','587','1010100620244','2026-06-09 17:32:03','ACTIVO'),
(962,'CI0100010062P','587','1010100620245','2026-06-09 17:32:03','ACTIVO'),
(963,'CI0100010062P','587','1010100620246','2026-06-09 17:32:03','ACTIVO'),
(964,'CI0100010062P','587','1010100620247','2026-06-09 17:32:03','ACTIVO'),
(965,'CI0100010062P','587','1010100620248','2026-06-09 17:32:03','ACTIVO'),
(966,'CI0307010042U','588','1010307420534','2026-06-09 17:32:03','ACTIVO'),
(967,'CI0307010042U','588','1010307420535','2026-06-09 17:32:03','ACTIVO'),
(968,'CI0307010042U','588','1010307420536','2026-06-09 17:32:03','ACTIVO'),
(969,'CI0307010042U','588','1010307420537','2026-06-09 17:32:03','ACTIVO'),
(970,'CI0307010042U','588','1010307420538','2026-06-09 17:32:03','ACTIVO'),
(971,'CI0307010042U','588','1010307420539','2026-06-09 17:32:03','ACTIVO'),
(972,'CI0307010042U','588','1010307420540','2026-06-09 17:32:03','ACTIVO'),
(973,'CI0307010042U','588','1010307420541','2026-06-09 17:32:03','ACTIVO'),
(974,'CI0307010042U','588','1010307420542','2026-06-09 17:32:03','ACTIVO'),
(975,'CI0307010042U','588','1010307420543','2026-06-09 17:32:03','ACTIVO'),
(976,'CI0307010042U','588','1010307420544','2026-06-09 17:32:03','ACTIVO'),
(977,'CI0307010042U','588','1010307420545','2026-06-09 17:32:03','ACTIVO'),
(978,'CI0307010042U','588','1010307420546','2026-06-09 17:32:03','ACTIVO'),
(979,'CI0307010042U','588','1010307420547','2026-06-09 17:32:03','ACTIVO'),
(980,'CI0307010042U','588','1010307420548','2026-06-09 17:32:03','ACTIVO'),
(981,'CI0307033042P','589','1010307421934','2026-06-09 17:32:03','ACTIVO'),
(982,'CI0307033042P','589','1010307421935','2026-06-09 17:32:03','ACTIVO'),
(983,'CI0307033042P','589','1010307421936','2026-06-09 17:32:03','ACTIVO'),
(984,'CI0307033042P','589','1010307421937','2026-06-09 17:32:03','ACTIVO'),
(985,'CI0307033042P','589','1010307421938','2026-06-09 17:32:03','ACTIVO'),
(986,'CI0307033042P','589','1010307421939','2026-06-09 17:32:03','ACTIVO'),
(987,'CI0307033042P','589','1010307421940','2026-06-09 17:32:03','ACTIVO'),
(988,'CI0307033042P','589','1010307421941','2026-06-09 17:32:03','ACTIVO'),
(989,'CI0307033042P','589','1010307421942','2026-06-09 17:32:03','ACTIVO'),
(990,'CI0307033042P','589','1010307421943','2026-06-09 17:32:03','ACTIVO'),
(991,'CI0307033042P','589','1010307421944','2026-06-09 17:32:03','ACTIVO'),
(992,'CI0307033042P','589','1010307421945','2026-06-09 17:32:03','ACTIVO'),
(993,'CI0307033042P','589','1010307421946','2026-06-09 17:32:03','ACTIVO'),
(994,'CI0307033042P','589','1010307421947','2026-06-09 17:32:03','ACTIVO'),
(995,'CI0307033042P','589','1010307421948','2026-06-09 17:32:03','ACTIVO'),
(996,'CI0325010042P','594','1010325420234','2026-06-09 17:32:03','ACTIVO'),
(997,'CI0325010042P','594','1010325420235','2026-06-09 17:32:03','ACTIVO'),
(998,'CI0325010042P','594','1010325420236','2026-06-09 17:32:03','ACTIVO'),
(999,'CI0325010042P','594','1010325420237','2026-06-09 17:32:03','ACTIVO'),
(1000,'CI0325010042P','594','1010325420238','2026-06-09 17:32:03','ACTIVO'),
(1001,'CI0325010042P','594','1010325420239','2026-06-09 17:32:03','ACTIVO'),
(1002,'CI0325010042P','594','1010325420240','2026-06-09 17:32:03','ACTIVO'),
(1003,'CI0325010042P','594','1010325420241','2026-06-09 17:32:03','ACTIVO'),
(1004,'CI0325010042P','594','1010325420242','2026-06-09 17:32:03','ACTIVO'),
(1005,'CI0325010042P','594','1010325420243','2026-06-09 17:32:03','ACTIVO'),
(1006,'CI0325010042P','594','1010325420244','2026-06-09 17:32:03','ACTIVO'),
(1007,'CI0325010042P','594','1010325420245','2026-06-09 17:32:03','ACTIVO'),
(1008,'CI0325010042P','594','1010325420246','2026-06-09 17:32:03','ACTIVO'),
(1009,'CI0325010042P','594','1010325420247','2026-06-09 17:32:03','ACTIVO'),
(1010,'CI0325010042P','594','1010325420248','2026-06-09 17:32:03','ACTIVO'),
(1011,'CI0307010042P','596','1010307423434','2026-06-09 17:32:03','ACTIVO'),
(1012,'CI0307010042P','596','1010307423435','2026-06-09 17:32:03','ACTIVO'),
(1013,'CI0307010042P','596','1010307423436','2026-06-09 17:32:03','ACTIVO'),
(1014,'CI0307010042P','596','1010307423437','2026-06-09 17:32:03','ACTIVO'),
(1015,'CI0307010042P','596','1010307423438','2026-06-09 17:32:03','ACTIVO'),
(1016,'CI0307010042P','596','1010307423439','2026-06-09 17:32:03','ACTIVO'),
(1017,'CI0307010042P','596','1010307423440','2026-06-09 17:32:03','ACTIVO'),
(1018,'CI0307010042P','596','1010307423441','2026-06-09 17:32:03','ACTIVO'),
(1019,'CI0307010042P','596','1010307423442','2026-06-09 17:32:03','ACTIVO'),
(1020,'CI0307010042P','596','1010307423443','2026-06-09 17:32:03','ACTIVO'),
(1021,'CI0307010042P','596','1010307423444','2026-06-09 17:32:03','ACTIVO'),
(1022,'CI0307010042P','596','1010307423445','2026-06-09 17:32:03','ACTIVO'),
(1023,'CI0307010042P','596','1010307423446','2026-06-09 17:32:03','ACTIVO'),
(1024,'CI0307010042P','596','1010307423447','2026-06-09 17:32:03','ACTIVO'),
(1025,'CI0307010042P','596','1010307423448','2026-06-09 17:32:03','ACTIVO'),
(1026,'CI0100014042P','598','1010100423534','2026-06-09 17:32:03','ACTIVO'),
(1027,'CI0100014042P','598','1010100423535','2026-06-09 17:32:03','ACTIVO'),
(1028,'CI0100014042P','598','1010100423536','2026-06-09 17:32:03','ACTIVO'),
(1029,'CI0100014042P','598','1010100423537','2026-06-09 17:32:03','ACTIVO'),
(1030,'CI0100014042P','598','1010100423538','2026-06-09 17:32:03','ACTIVO'),
(1031,'CI0100014042P','598','1010100423539','2026-06-09 17:32:03','ACTIVO'),
(1032,'CI0100014042P','598','1010100423540','2026-06-09 17:32:03','ACTIVO'),
(1033,'CI0100014042P','598','1010100423541','2026-06-09 17:32:03','ACTIVO'),
(1034,'CI0100014042P','598','1010100423542','2026-06-09 17:32:03','ACTIVO'),
(1035,'CI0100014042P','598','1010100423543','2026-06-09 17:32:03','ACTIVO'),
(1036,'CI0100014042P','598','1010100423544','2026-06-09 17:32:03','ACTIVO'),
(1037,'CI0100014042P','598','1010100423545','2026-06-09 17:32:03','ACTIVO'),
(1038,'CI0100014042P','598','1010100423546','2026-06-09 17:32:03','ACTIVO'),
(1039,'CI0100014042P','598','1010100423547','2026-06-09 17:32:03','ACTIVO'),
(1040,'CI0100014042P','598','1010100423548','2026-06-09 17:32:03','ACTIVO'),
(1041,'CI0102012051P','599','1010102510134','2026-06-09 17:32:03','ACTIVO'),
(1042,'CI0102012051P','599','1010102510135','2026-06-09 17:32:03','ACTIVO'),
(1043,'CI0102012051P','599','1010102510136','2026-06-09 17:32:03','ACTIVO'),
(1044,'CI0102012051P','599','1010102510137','2026-06-09 17:32:03','ACTIVO'),
(1045,'CI0102012051P','599','1010102510138','2026-06-09 17:32:03','ACTIVO'),
(1046,'CI0102012051P','599','1010102510139','2026-06-09 17:32:03','ACTIVO'),
(1047,'CI0102012051P','599','1010102510140','2026-06-09 17:32:03','ACTIVO'),
(1048,'CI0102012051P','599','1010102510141','2026-06-09 17:32:03','ACTIVO'),
(1049,'CI0102012051P','599','1010102510142','2026-06-09 17:32:03','ACTIVO'),
(1050,'CI0102012051P','599','1010102510143','2026-06-09 17:32:03','ACTIVO'),
(1051,'CI0102012051P','599','1010102510144','2026-06-09 17:32:03','ACTIVO'),
(1052,'CI0102012051P','599','1010102510145','2026-06-09 17:32:03','ACTIVO'),
(1053,'CI0102012051P','599','1010102510146','2026-06-09 17:32:03','ACTIVO'),
(1054,'CI0102012051P','599','1010102510147','2026-06-09 17:32:03','ACTIVO'),
(1055,'CI0102012051P','599','1010102510148','2026-06-09 17:32:03','ACTIVO'),
(1056,'CI0102010042P','600','1010102420234','2026-06-09 17:32:03','ACTIVO'),
(1057,'CI0102010042P','600','1010102420235','2026-06-09 17:32:03','ACTIVO'),
(1058,'CI0102010042P','600','1010102420236','2026-06-09 17:32:03','ACTIVO'),
(1059,'CI0102010042P','600','1010102420237','2026-06-09 17:32:03','ACTIVO'),
(1060,'CI0102010042P','600','1010102420238','2026-06-09 17:32:03','ACTIVO'),
(1061,'CI0102010042P','600','1010102420239','2026-06-09 17:32:03','ACTIVO'),
(1062,'CI0102010042P','600','1010102420240','2026-06-09 17:32:03','ACTIVO'),
(1063,'CI0102010042P','600','1010102420241','2026-06-09 17:32:03','ACTIVO'),
(1064,'CI0102010042P','600','1010102420242','2026-06-09 17:32:03','ACTIVO'),
(1065,'CI0102010042P','600','1010102420243','2026-06-09 17:32:03','ACTIVO'),
(1066,'CI0102010042P','600','1010102420244','2026-06-09 17:32:03','ACTIVO'),
(1067,'CI0102010042P','600','1010102420245','2026-06-09 17:32:03','ACTIVO'),
(1068,'CI0102010042P','600','1010102420246','2026-06-09 17:32:03','ACTIVO'),
(1069,'CI0102010042P','600','1010102420247','2026-06-09 17:32:03','ACTIVO'),
(1070,'CI0102010042P','600','1010102420248','2026-06-09 17:32:03','ACTIVO'),
(1071,'CI0102010057P','608','1010102570234','2026-06-09 17:32:03','ACTIVO'),
(1072,'CI0102010057P','608','1010102570235','2026-06-09 17:32:03','ACTIVO'),
(1073,'CI0102010057P','608','1010102570236','2026-06-09 17:32:03','ACTIVO'),
(1074,'CI0102010057P','608','1010102570237','2026-06-09 17:32:03','ACTIVO'),
(1075,'CI0102010057P','608','1010102570238','2026-06-09 17:32:03','ACTIVO'),
(1076,'CI0102010057P','608','1010102570239','2026-06-09 17:32:03','ACTIVO'),
(1077,'CI0102010057P','608','1010102570240','2026-06-09 17:32:03','ACTIVO'),
(1078,'CI0102010057P','608','1010102570241','2026-06-09 17:32:03','ACTIVO'),
(1079,'CI0102010057P','608','1010102570242','2026-06-09 17:32:03','ACTIVO'),
(1080,'CI0102010057P','608','1010102570243','2026-06-09 17:32:03','ACTIVO'),
(1081,'CI0102010057P','608','1010102570244','2026-06-09 17:32:03','ACTIVO'),
(1082,'CI0102010057P','608','1010102570245','2026-06-09 17:32:03','ACTIVO'),
(1083,'CI0102010057P','608','1010102570246','2026-06-09 17:32:03','ACTIVO'),
(1084,'CI0102010057P','608','1010102570247','2026-06-09 17:32:03','ACTIVO'),
(1085,'CI0102010057P','608','1010102570248','2026-06-09 17:32:03','ACTIVO'),
(1086,'CI0700043053P','617','1010700532034','2026-06-09 17:32:03','ACTIVO'),
(1087,'CI0700043053P','617','1010700532035','2026-06-09 17:32:03','ACTIVO'),
(1088,'CI0700043053P','617','1010700532036','2026-06-09 17:32:03','ACTIVO'),
(1089,'CI0700043053P','617','1010700532037','2026-06-09 17:32:03','ACTIVO'),
(1090,'CI0700043053P','617','1010700532038','2026-06-09 17:32:03','ACTIVO'),
(1091,'CI0700043053P','617','1010700532039','2026-06-09 17:32:03','ACTIVO'),
(1092,'CI0700043053P','617','1010700532040','2026-06-09 17:32:03','ACTIVO'),
(1093,'CI0700043053P','617','1010700532041','2026-06-09 17:32:03','ACTIVO'),
(1094,'CI0700043053P','617','1010700532042','2026-06-09 17:32:03','ACTIVO'),
(1095,'CI0700043053P','617','1010700532043','2026-06-09 17:32:03','ACTIVO'),
(1096,'CI0700043053P','617','1010700532044','2026-06-09 17:32:03','ACTIVO'),
(1097,'CI0700043053P','617','1010700532045','2026-06-09 17:32:03','ACTIVO'),
(1098,'CI0700043053P','617','1010700532046','2026-06-09 17:32:03','ACTIVO'),
(1099,'CI0700043053P','617','1010700532047','2026-06-09 17:32:03','ACTIVO'),
(1100,'CI0700043053P','617','1010700532048','2026-06-09 17:32:03','ACTIVO'),
(1101,'CE0318014040U','628','1010318400234','2026-06-09 17:32:03','ACTIVO'),
(1102,'CE0318014040U','628','1010318400235','2026-06-09 17:32:03','ACTIVO'),
(1103,'CE0318014040U','628','1010318400236','2026-06-09 17:32:03','ACTIVO'),
(1104,'CE0318014040U','628','1010318400237','2026-06-09 17:32:03','ACTIVO'),
(1105,'CE0318014040U','628','1010318400238','2026-06-09 17:32:03','ACTIVO'),
(1106,'CE0318014040U','628','1010318400239','2026-06-09 17:32:03','ACTIVO'),
(1107,'CE0318014040U','628','1010318400240','2026-06-09 17:32:03','ACTIVO'),
(1108,'CE0318014040U','628','1010318400241','2026-06-09 17:32:03','ACTIVO'),
(1109,'CE0318014040U','628','1010318400242','2026-06-09 17:32:03','ACTIVO'),
(1110,'CE0318014040U','628','1010318400243','2026-06-09 17:32:03','ACTIVO'),
(1111,'CE0318014040U','628','1010318400244','2026-06-09 17:32:03','ACTIVO'),
(1112,'CE0318014040U','628','1010318400245','2026-06-09 17:32:03','ACTIVO'),
(1113,'CE0318014040U','628','1010318400246','2026-06-09 17:32:03','ACTIVO'),
(1114,'CE0318014040U','628','1010318400247','2026-06-09 17:32:03','ACTIVO'),
(1115,'CE0318014040U','628','1010318400248','2026-06-09 17:32:03','ACTIVO'),
(1116,'CI0117014049P','632','1010117493534','2026-06-09 17:32:03','ACTIVO'),
(1117,'CI0117014049P','632','1010117493535','2026-06-09 17:32:03','ACTIVO'),
(1118,'CI0117014049P','632','1010117493536','2026-06-09 17:32:03','ACTIVO'),
(1119,'CI0117014049P','632','1010117493537','2026-06-09 17:32:03','ACTIVO'),
(1120,'CI0117014049P','632','1010117493538','2026-06-09 17:32:03','ACTIVO'),
(1121,'CI0117014049P','632','1010117493539','2026-06-09 17:32:03','ACTIVO'),
(1122,'CI0117014049P','632','1010117493540','2026-06-09 17:32:03','ACTIVO'),
(1123,'CI0117014049P','632','1010117493541','2026-06-09 17:32:03','ACTIVO'),
(1124,'CI0117014049P','632','1010117493542','2026-06-09 17:32:03','ACTIVO'),
(1125,'CI0117014049P','632','1010117493543','2026-06-09 17:32:03','ACTIVO'),
(1126,'CI0117014049P','632','1010117493544','2026-06-09 17:32:03','ACTIVO'),
(1127,'CI0117014049P','632','1010117493545','2026-06-09 17:32:03','ACTIVO'),
(1128,'CI0117014049P','632','1010117493546','2026-06-09 17:32:03','ACTIVO'),
(1129,'CI0117014049P','632','1010117493547','2026-06-09 17:32:03','ACTIVO'),
(1130,'CI0117014049P','632','1010117493548','2026-06-09 17:32:03','ACTIVO'),
(1131,'CI0117015053P','633','1010117531034','2026-06-09 17:32:03','ACTIVO'),
(1132,'CI0117015053P','633','1010117531035','2026-06-09 17:32:03','ACTIVO'),
(1133,'CI0117015053P','633','1010117531036','2026-06-09 17:32:03','ACTIVO'),
(1134,'CI0117015053P','633','1010117531037','2026-06-09 17:32:03','ACTIVO'),
(1135,'CI0117015053P','633','1010117531038','2026-06-09 17:32:03','ACTIVO'),
(1136,'CI0117015053P','633','1010117531039','2026-06-09 17:32:03','ACTIVO'),
(1137,'CI0117015053P','633','1010117531040','2026-06-09 17:32:03','ACTIVO'),
(1138,'CI0117015053P','633','1010117531041','2026-06-09 17:32:03','ACTIVO'),
(1139,'CI0117015053P','633','1010117531042','2026-06-09 17:32:03','ACTIVO'),
(1140,'CI0117015053P','633','1010117531043','2026-06-09 17:32:03','ACTIVO'),
(1141,'CI0117015053P','633','1010117531044','2026-06-09 17:32:03','ACTIVO'),
(1142,'CI0117015053P','633','1010117531045','2026-06-09 17:32:03','ACTIVO'),
(1143,'CI0117015053P','633','1010117531046','2026-06-09 17:32:03','ACTIVO'),
(1144,'CI0117015053P','633','1010117531047','2026-06-09 17:32:03','ACTIVO'),
(1145,'CI0117015053P','633','1010117531048','2026-06-09 17:32:03','ACTIVO'),
(1146,'CI0117010049P','634','1010117492034','2026-06-09 17:32:03','ACTIVO'),
(1147,'CI0117010049P','634','1010117492035','2026-06-09 17:32:03','ACTIVO'),
(1148,'CI0117010049P','634','1010117492036','2026-06-09 17:32:03','ACTIVO'),
(1149,'CI0117010049P','634','1010117492037','2026-06-09 17:32:03','ACTIVO'),
(1150,'CI0117010049P','634','1010117492038','2026-06-09 17:32:03','ACTIVO'),
(1151,'CI0117010049P','634','1010117492039','2026-06-09 17:32:03','ACTIVO'),
(1152,'CI0117010049P','634','1010117492040','2026-06-09 17:32:03','ACTIVO'),
(1153,'CI0117010049P','634','1010117492041','2026-06-09 17:32:03','ACTIVO'),
(1154,'CI0117010049P','634','1010117492042','2026-06-09 17:32:03','ACTIVO'),
(1155,'CI0117010049P','634','1010117492043','2026-06-09 17:32:03','ACTIVO'),
(1156,'CI0117010049P','634','1010117492044','2026-06-09 17:32:03','ACTIVO'),
(1157,'CI0117010049P','634','1010117492045','2026-06-09 17:32:03','ACTIVO'),
(1158,'CI0117010049P','634','1010117492046','2026-06-09 17:32:03','ACTIVO'),
(1159,'CI0117010049P','634','1010117492047','2026-06-09 17:32:03','ACTIVO'),
(1160,'CI0117010049P','634','1010117492048','2026-06-09 17:32:03','ACTIVO'),
(1161,'CI0105070042C','639','1010105420233','2026-06-09 17:32:03','ACTIVO'),
(1162,'CI0105070042C','639','1010105420234','2026-06-09 17:32:03','ACTIVO'),
(1163,'CI0105070042C','639','1010105420235','2026-06-09 17:32:03','ACTIVO'),
(1164,'CI0105070042C','639','1010105420236','2026-06-09 17:32:03','ACTIVO'),
(1165,'CI0105070042C','639','1010105420237','2026-06-09 17:32:03','ACTIVO'),
(1166,'CI0105070042C','639','1010105420238','2026-06-09 17:32:03','ACTIVO'),
(1167,'CI0105070042C','639','1010105420239','2026-06-09 17:32:04','ACTIVO'),
(1168,'CI0105070042C','639','1010105420240','2026-06-09 17:32:04','ACTIVO'),
(1169,'CI0105070042C','639','1010105420241','2026-06-09 17:32:04','ACTIVO'),
(1170,'CI0105070042C','639','1010105420242','2026-06-09 17:32:04','ACTIVO'),
(1171,'CI0105070042C','639','1010105420243','2026-06-09 17:32:04','ACTIVO'),
(1172,'CI0105070042C','639','1010105420244','2026-06-09 17:32:04','ACTIVO'),
(1173,'CI0105070042C','639','1010105420245','2026-06-09 17:32:04','ACTIVO'),
(1174,'CI0105070042C','639','1010105420246','2026-06-09 17:32:04','ACTIVO'),
(1175,'CI0105013042C','639','1010105420247','2026-06-09 17:32:04','ACTIVO'),
(1176,'CI0105013042C','639','1010105420248','2026-06-09 17:32:04','ACTIVO'),
(1177,'CI0105039042C','640','1010105420334','2026-06-09 17:32:04','ACTIVO'),
(1178,'CI0105039042C','640','1010105420335','2026-06-09 17:32:04','ACTIVO'),
(1179,'CI0105039042C','640','1010105420336','2026-06-09 17:32:04','ACTIVO'),
(1180,'CI0105039042C','640','1010105420337','2026-06-09 17:32:04','ACTIVO'),
(1181,'CI0105039042C','640','1010105420338','2026-06-09 17:32:04','ACTIVO'),
(1182,'CI0105039042C','640','1010105420339','2026-06-09 17:32:04','ACTIVO'),
(1183,'CI0105039042C','640','1010105420340','2026-06-09 17:32:04','ACTIVO'),
(1184,'CI0105039042C','640','1010105420341','2026-06-09 17:32:04','ACTIVO'),
(1185,'CI0105039042C','640','1010105420342','2026-06-09 17:32:04','ACTIVO'),
(1186,'CI0105039042C','640','1010105420343','2026-06-09 17:32:04','ACTIVO'),
(1187,'CI0105039042C','640','1010105420344','2026-06-09 17:32:04','ACTIVO'),
(1188,'CI0105039042C','640','1010105420345','2026-06-09 17:32:04','ACTIVO'),
(1189,'CI0105039042C','640','1010105420346','2026-06-09 17:32:04','ACTIVO'),
(1190,'CI0105039042C','640','1010105420347','2026-06-09 17:32:04','ACTIVO'),
(1191,'CI0105039042C','640','1010105420348','2026-06-09 17:32:04','ACTIVO'),
(1192,'CI0117010042P','641','1010117420234','2026-06-09 17:32:04','ACTIVO'),
(1193,'CI0117010042P','641','1010117420235','2026-06-09 17:32:04','ACTIVO'),
(1194,'CI0117010042P','641','1010117420236','2026-06-09 17:32:04','ACTIVO'),
(1195,'CI0117010042P','641','1010117420237','2026-06-09 17:32:04','ACTIVO'),
(1196,'CI0117010042P','641','1010117420238','2026-06-09 17:32:04','ACTIVO'),
(1197,'CI0117010042P','641','1010117420239','2026-06-09 17:32:04','ACTIVO'),
(1198,'CI0117010042P','641','1010117420240','2026-06-09 17:32:04','ACTIVO'),
(1199,'CI0117010042P','641','1010117420241','2026-06-09 17:32:04','ACTIVO'),
(1200,'CI0117010042P','641','1010117420242','2026-06-09 17:32:04','ACTIVO'),
(1201,'CI0117010042P','641','1010117420243','2026-06-09 17:32:04','ACTIVO'),
(1202,'CI0117010042P','641','1010117420244','2026-06-09 17:32:04','ACTIVO'),
(1203,'CI0117010042P','641','1010117420245','2026-06-09 17:32:04','ACTIVO'),
(1204,'CI0117010042P','641','1010117420246','2026-06-09 17:32:04','ACTIVO'),
(1205,'CI0117010042P','641','1010117420247','2026-06-09 17:32:04','ACTIVO'),
(1206,'CI0117010042P','641','1010117420248','2026-06-09 17:32:04','ACTIVO'),
(1207,'CI0117015042P','646','1010117423234','2026-06-09 17:32:04','ACTIVO'),
(1208,'CI0117015042P','646','1010117423235','2026-06-09 17:32:04','ACTIVO'),
(1209,'CI0117015042P','646','1010117423236','2026-06-09 17:32:04','ACTIVO'),
(1210,'CI0117015042P','646','1010117423237','2026-06-09 17:32:04','ACTIVO'),
(1211,'CI0117015042P','646','1010117423238','2026-06-09 17:32:04','ACTIVO'),
(1212,'CI0117015042P','646','1010117423239','2026-06-09 17:32:04','ACTIVO'),
(1213,'CI0117015042P','646','1010117423240','2026-06-09 17:32:04','ACTIVO'),
(1214,'CI0117015042P','646','1010117423241','2026-06-09 17:32:04','ACTIVO'),
(1215,'CI0117015042P','646','1010117423242','2026-06-09 17:32:04','ACTIVO'),
(1216,'CI0117015042P','646','1010117423243','2026-06-09 17:32:04','ACTIVO'),
(1217,'CI0117015042P','646','1010117423244','2026-06-09 17:32:04','ACTIVO'),
(1218,'CI0117015042P','646','1010117423245','2026-06-09 17:32:04','ACTIVO'),
(1219,'CI0117015042P','646','1010117423246','2026-06-09 17:32:04','ACTIVO'),
(1220,'CI0117015042P','646','1010117423247','2026-06-09 17:32:04','ACTIVO'),
(1221,'CI0117015042P','646','1010117423248','2026-06-09 17:32:04','ACTIVO'),
(1222,'CI0117012051P','647','1010117510134','2026-06-09 17:32:04','ACTIVO'),
(1223,'CI0117012051P','647','1010117510135','2026-06-09 17:32:04','ACTIVO'),
(1224,'CI0117012051P','647','1010117510136','2026-06-09 17:32:04','ACTIVO'),
(1225,'CI0117012051P','647','1010117510137','2026-06-09 17:32:04','ACTIVO'),
(1226,'CI0117012051P','647','1010117510138','2026-06-09 17:32:04','ACTIVO'),
(1227,'CI0117012051P','647','1010117510139','2026-06-09 17:32:04','ACTIVO'),
(1228,'CI0117012051P','647','1010117510140','2026-06-09 17:32:04','ACTIVO'),
(1229,'CI0117012051P','647','1010117510141','2026-06-09 17:32:04','ACTIVO'),
(1230,'CI0117012051P','647','1010117510142','2026-06-09 17:32:04','ACTIVO'),
(1231,'CI0117012051P','647','1010117510143','2026-06-09 17:32:04','ACTIVO'),
(1232,'CI0117012051P','647','1010117510144','2026-06-09 17:32:04','ACTIVO'),
(1233,'CI0117012051P','647','1010117510145','2026-06-09 17:32:04','ACTIVO'),
(1234,'CI0117012051P','647','1010117510146','2026-06-09 17:32:04','ACTIVO'),
(1235,'CI0117012051P','647','1010117510147','2026-06-09 17:32:04','ACTIVO'),
(1236,'CI0117012051P','647','1010117510148','2026-06-09 17:32:04','ACTIVO'),
(1237,'CI0117034042P','650','1010117421534','2026-06-09 17:32:04','ACTIVO'),
(1238,'CI0117034042P','650','1010117421535','2026-06-09 17:32:04','ACTIVO'),
(1239,'CI0117034042P','650','1010117421536','2026-06-09 17:32:04','ACTIVO'),
(1240,'CI0117034042P','650','1010117421537','2026-06-09 17:32:04','ACTIVO'),
(1241,'CI0117034042P','650','1010117421538','2026-06-09 17:32:04','ACTIVO'),
(1242,'CI0117034042P','650','1010117421539','2026-06-09 17:32:04','ACTIVO'),
(1243,'CI0117034042P','650','1010117421540','2026-06-09 17:32:04','ACTIVO'),
(1244,'CI0117034042P','650','1010117421541','2026-06-09 17:32:04','ACTIVO'),
(1245,'CI0117034042P','650','1010117421542','2026-06-09 17:32:04','ACTIVO'),
(1246,'CI0117034042P','650','1010117421543','2026-06-09 17:32:04','ACTIVO'),
(1247,'CI0117034042P','650','1010117421544','2026-06-09 17:32:04','ACTIVO'),
(1248,'CI0117034042P','650','1010117421545','2026-06-09 17:32:04','ACTIVO'),
(1249,'CI0117034042P','650','1010117421546','2026-06-09 17:32:04','ACTIVO'),
(1250,'CI0117034042P','650','1010117421547','2026-06-09 17:32:04','ACTIVO'),
(1251,'CI0117034042P','650','1010117421548','2026-06-09 17:32:04','ACTIVO'),
(1252,'CI0104047052P','652','1010104520234','2026-06-09 17:32:04','ACTIVO'),
(1253,'CI0104047052P','652','1010104520235','2026-06-09 17:32:04','ACTIVO'),
(1254,'CI0104047052P','652','1010104520236','2026-06-09 17:32:04','ACTIVO'),
(1255,'CI0104047052P','652','1010104520237','2026-06-09 17:32:04','ACTIVO'),
(1256,'CI0104047052P','652','1010104520238','2026-06-09 17:32:04','ACTIVO'),
(1257,'CI0104047052P','652','1010104520239','2026-06-09 17:32:04','ACTIVO'),
(1258,'CI0104047052P','652','1010104520240','2026-06-09 17:32:04','ACTIVO'),
(1259,'CI0104047052P','652','1010104520241','2026-06-09 17:32:04','ACTIVO'),
(1260,'CI0104047052P','652','1010104520242','2026-06-09 17:32:04','ACTIVO'),
(1261,'CI0104047052P','652','1010104520243','2026-06-09 17:32:04','ACTIVO'),
(1262,'CI0104047052P','652','1010104520244','2026-06-09 17:32:04','ACTIVO'),
(1263,'CI0104047052P','652','1010104520245','2026-06-09 17:32:04','ACTIVO'),
(1264,'CI0104047052P','652','1010104520246','2026-06-09 17:32:04','ACTIVO'),
(1265,'CI0104047052P','652','1010104520247','2026-06-09 17:32:04','ACTIVO'),
(1266,'CI0104047052P','652','1010104520248','2026-06-09 17:32:04','ACTIVO'),
(1267,'CI0111010053U','655','1010111530234','2026-06-09 17:32:04','ACTIVO'),
(1268,'CI0111010053U','655','1010111530235','2026-06-09 17:32:04','ACTIVO'),
(1269,'CI0111010053U','655','1010111530236','2026-06-09 17:32:04','ACTIVO'),
(1270,'CI0111010053U','655','1010111530237','2026-06-09 17:32:04','ACTIVO'),
(1271,'CI0111010053U','655','1010111530238','2026-06-09 17:32:04','ACTIVO'),
(1272,'CI0111010053U','655','1010111530239','2026-06-09 17:32:04','ACTIVO'),
(1273,'CI0111010053U','655','1010111530240','2026-06-09 17:32:04','ACTIVO'),
(1274,'CI0111010053U','655','1010111530241','2026-06-09 17:32:04','ACTIVO'),
(1275,'CI0111010053U','655','1010111530242','2026-06-09 17:32:04','ACTIVO'),
(1276,'CI0111010053U','655','1010111530243','2026-06-09 17:32:04','ACTIVO'),
(1277,'CI0111010053U','655','1010111530244','2026-06-09 17:32:04','ACTIVO'),
(1278,'CI0111010053U','655','1010111530245','2026-06-09 17:32:04','ACTIVO'),
(1279,'CI0111010053U','655','1010111530246','2026-06-09 17:32:04','ACTIVO'),
(1280,'CI0111010053U','655','1010111530247','2026-06-09 17:32:04','ACTIVO'),
(1281,'CI0111010053U','655','1010111530248','2026-06-09 17:32:04','ACTIVO'),
(1282,'CI0700045053P','656','1010700531034','2026-06-09 17:32:04','ACTIVO'),
(1283,'CI0700045053P','656','1010700531035','2026-06-09 17:32:04','ACTIVO'),
(1284,'CI0700045053P','656','1010700531036','2026-06-09 17:32:04','ACTIVO'),
(1285,'CI0700045053P','656','1010700531037','2026-06-09 17:32:04','ACTIVO'),
(1286,'CI0700045053P','656','1010700531038','2026-06-09 17:32:04','ACTIVO'),
(1287,'CI0700045053P','656','1010700531039','2026-06-09 17:32:04','ACTIVO'),
(1288,'CI0700045053P','656','1010700531040','2026-06-09 17:32:04','ACTIVO'),
(1289,'CI0700045053P','656','1010700531041','2026-06-09 17:32:04','ACTIVO'),
(1290,'CI0700045053P','656','1010700531042','2026-06-09 17:32:04','ACTIVO'),
(1291,'CI0700045053P','656','1010700531043','2026-06-09 17:32:04','ACTIVO'),
(1292,'CI0700045053P','656','1010700531044','2026-06-09 17:32:04','ACTIVO'),
(1293,'CI0700045053P','656','1010700531045','2026-06-09 17:32:04','ACTIVO'),
(1294,'CI0700045053P','656','1010700531046','2026-06-09 17:32:04','ACTIVO'),
(1295,'CI0700045053P','656','1010700531047','2026-06-09 17:32:04','ACTIVO'),
(1296,'CI0700045053P','656','1010700531048','2026-06-09 17:32:04','ACTIVO'),
(1297,'CI0100015042P','657','1010100421034','2026-06-09 17:32:04','ACTIVO'),
(1298,'CI0100015042P','657','1010100421035','2026-06-09 17:32:04','ACTIVO'),
(1299,'CI0100015042P','657','1010100421036','2026-06-09 17:32:04','ACTIVO'),
(1300,'CI0100015042P','657','1010100421037','2026-06-09 17:32:04','ACTIVO'),
(1301,'CI0100015042P','657','1010100421038','2026-06-09 17:32:04','ACTIVO'),
(1302,'CI0100015042P','657','1010100421039','2026-06-09 17:32:04','ACTIVO'),
(1303,'CI0100015042P','657','1010100421040','2026-06-09 17:32:04','ACTIVO'),
(1304,'CI0100015042P','657','1010100421041','2026-06-09 17:32:04','ACTIVO'),
(1305,'CI0100015042P','657','1010100421042','2026-06-09 17:32:04','ACTIVO'),
(1306,'CI0100015042P','657','1010100421043','2026-06-09 17:32:04','ACTIVO'),
(1307,'CI0100015042P','657','1010100421044','2026-06-09 17:32:04','ACTIVO'),
(1308,'CI0100015042P','657','1010100421045','2026-06-09 17:32:04','ACTIVO'),
(1309,'CI0100015042P','657','1010100421046','2026-06-09 17:32:04','ACTIVO'),
(1310,'CI0100015042P','657','1010100421047','2026-06-09 17:32:04','ACTIVO'),
(1311,'CI0100015042P','657','1010100421048','2026-06-09 17:32:04','ACTIVO'),
(1312,'CI0107070042C','660','1010107420234','2026-06-09 17:32:04','ACTIVO'),
(1313,'CI0107070042C','660','1010107420235','2026-06-09 17:32:04','ACTIVO'),
(1314,'CI0107070042C','660','1010107420236','2026-06-09 17:32:04','ACTIVO'),
(1315,'CI0107070042C','660','1010107420237','2026-06-09 17:32:04','ACTIVO'),
(1316,'CI0107070042C','660','1010107420238','2026-06-09 17:32:04','ACTIVO'),
(1317,'CI0107070042C','660','1010107420239','2026-06-09 17:32:04','ACTIVO'),
(1318,'CI0107070042C','660','1010107420240','2026-06-09 17:32:04','ACTIVO'),
(1319,'CI0107070042C','660','1010107420241','2026-06-09 17:32:04','ACTIVO'),
(1320,'CI0107070042C','660','1010107420242','2026-06-09 17:32:04','ACTIVO'),
(1321,'CI0107070042C','660','1010107420243','2026-06-09 17:32:04','ACTIVO'),
(1322,'CI0107070042C','660','1010107420244','2026-06-09 17:32:04','ACTIVO'),
(1323,'CI0107070042C','660','1010107420245','2026-06-09 17:32:04','ACTIVO'),
(1324,'CI0107070042C','660','1010107420246','2026-06-09 17:32:04','ACTIVO'),
(1325,'CI0107070042C','660','1010107420247','2026-06-09 17:32:04','ACTIVO'),
(1326,'CI0107013042C','660','1010107420248','2026-06-09 17:32:04','ACTIVO'),
(1327,'CI0700010042P','661','1010700420233','2026-06-09 17:32:04','ACTIVO'),
(1328,'CI0700010042P','661','1010700420234','2026-06-09 17:32:04','ACTIVO'),
(1329,'CI0700010042P','661','1010700420235','2026-06-09 17:32:04','ACTIVO'),
(1330,'CI0700010042P','661','1010700420236','2026-06-09 17:32:04','ACTIVO'),
(1331,'CI0700010042P','661','1010700420237','2026-06-09 17:32:04','ACTIVO'),
(1332,'CI0700010042P','661','1010700420238','2026-06-09 17:32:04','ACTIVO'),
(1333,'CI0700010042P','661','1010700420239','2026-06-09 17:32:04','ACTIVO'),
(1334,'CI0700010042P','661','1010700420240','2026-06-09 17:32:04','ACTIVO'),
(1335,'CI0700010042P','661','1010700420241','2026-06-09 17:32:04','ACTIVO'),
(1336,'CI0700010042P','661','1010700420242','2026-06-09 17:32:04','ACTIVO'),
(1337,'CI0700010042P','661','1010700420243','2026-06-09 17:32:04','ACTIVO'),
(1338,'CI0700010042P','661','1010700420244','2026-06-09 17:32:04','ACTIVO'),
(1339,'CI0700010042P','661','1010700420245','2026-06-09 17:32:04','ACTIVO'),
(1340,'CI0700010042P','661','1010700420246','2026-06-09 17:32:04','ACTIVO'),
(1341,'CI0700010042P','661','1010700420247','2026-06-09 17:32:04','ACTIVO'),
(1342,'CI0700010042P','661','1010700420248','2026-06-09 17:32:04','ACTIVO'),
(1343,'CI0700010049P','662','1010700492033','2026-06-09 17:32:04','ACTIVO'),
(1344,'CI0700010049P','662','1010700492034','2026-06-09 17:32:04','ACTIVO'),
(1345,'CI0700010049P','662','1010700492035','2026-06-09 17:32:04','ACTIVO'),
(1346,'CI0700010049P','662','1010700492036','2026-06-09 17:32:04','ACTIVO'),
(1347,'CI0700010049P','662','1010700492037','2026-06-09 17:32:04','ACTIVO'),
(1348,'CI0700010049P','662','1010700492038','2026-06-09 17:32:04','ACTIVO'),
(1349,'CI0700010049P','662','1010700492039','2026-06-09 17:32:04','ACTIVO'),
(1350,'CI0700010049P','662','1010700492040','2026-06-09 17:32:04','ACTIVO'),
(1351,'CI0700010049P','662','1010700492041','2026-06-09 17:32:04','ACTIVO'),
(1352,'CI0700010049P','662','1010700492042','2026-06-09 17:32:04','ACTIVO'),
(1353,'CI0700010049P','662','1010700492043','2026-06-09 17:32:04','ACTIVO'),
(1354,'CI0700010049P','662','1010700492044','2026-06-09 17:32:04','ACTIVO'),
(1355,'CI0700010049P','662','1010700492045','2026-06-09 17:32:04','ACTIVO'),
(1356,'CI0700010049P','662','1010700492046','2026-06-09 17:32:04','ACTIVO'),
(1357,'CI0700010049P','662','1010700492047','2026-06-09 17:32:04','ACTIVO'),
(1358,'CI0700010049P','662','1010700492048','2026-06-09 17:32:04','ACTIVO'),
(1359,'CI0700012055P','663','1010700550134','2026-06-09 17:32:04','ACTIVO'),
(1360,'CI0700012055P','663','1010700550135','2026-06-09 17:32:04','ACTIVO'),
(1361,'CI0700012055P','663','1010700550136','2026-06-09 17:32:04','ACTIVO'),
(1362,'CI0700012055P','663','1010700550137','2026-06-09 17:32:04','ACTIVO'),
(1363,'CI0700012055P','663','1010700550138','2026-06-09 17:32:04','ACTIVO'),
(1364,'CI0700012055P','663','1010700550139','2026-06-09 17:32:04','ACTIVO'),
(1365,'CI0700012055P','663','1010700550140','2026-06-09 17:32:04','ACTIVO'),
(1366,'CI0700012055P','663','1010700550141','2026-06-09 17:32:04','ACTIVO'),
(1367,'CI0700012055P','663','1010700550142','2026-06-09 17:32:04','ACTIVO'),
(1368,'CI0700012055P','663','1010700550143','2026-06-09 17:32:04','ACTIVO'),
(1369,'CI0700012055P','663','1010700550144','2026-06-09 17:32:04','ACTIVO'),
(1370,'CI0700012055P','663','1010700550145','2026-06-09 17:32:04','ACTIVO'),
(1371,'CI0700012055P','663','1010700550146','2026-06-09 17:32:04','ACTIVO'),
(1372,'CI0700012055P','663','1010700550147','2026-06-09 17:32:04','ACTIVO'),
(1373,'CI0700012055P','663','1010700550148','2026-06-09 17:32:04','ACTIVO'),
(1374,'CI0700010056P','664','1010700562034','2026-06-09 17:32:04','ACTIVO'),
(1375,'CI0700010056P','664','1010700562035','2026-06-09 17:32:04','ACTIVO'),
(1376,'CI0700010056P','664','1010700562036','2026-06-09 17:32:04','ACTIVO'),
(1377,'CI0700010056P','664','1010700562037','2026-06-09 17:32:04','ACTIVO'),
(1378,'CI0700010056P','664','1010700562038','2026-06-09 17:32:04','ACTIVO'),
(1379,'CI0700010056P','664','1010700562039','2026-06-09 17:32:04','ACTIVO'),
(1380,'CI0700010056P','664','1010700562040','2026-06-09 17:32:04','ACTIVO'),
(1381,'CI0700010056P','664','1010700562041','2026-06-09 17:32:04','ACTIVO'),
(1382,'CI0700010056P','664','1010700562042','2026-06-09 17:32:04','ACTIVO'),
(1383,'CI0700010056P','664','1010700562043','2026-06-09 17:32:04','ACTIVO'),
(1384,'CI0700010056P','664','1010700562044','2026-06-09 17:32:04','ACTIVO'),
(1385,'CI0700010056P','664','1010700562045','2026-06-09 17:32:04','ACTIVO'),
(1386,'CI0700010056P','664','1010700562046','2026-06-09 17:32:04','ACTIVO'),
(1387,'CI0700010056P','664','1010700562047','2026-06-09 17:32:04','ACTIVO'),
(1388,'CI0700010056P','664','1010700562048','2026-06-09 17:32:04','ACTIVO'),
(1389,'CI0700010057P','665','1010700570234','2026-06-09 17:32:04','ACTIVO'),
(1390,'CI0700010057P','665','1010700570235','2026-06-09 17:32:04','ACTIVO'),
(1391,'CI0700010057P','665','1010700570236','2026-06-09 17:32:04','ACTIVO'),
(1392,'CI0700010057P','665','1010700570237','2026-06-09 17:32:04','ACTIVO'),
(1393,'CI0700010057P','665','1010700570238','2026-06-09 17:32:04','ACTIVO'),
(1394,'CI0700010057P','665','1010700570239','2026-06-09 17:32:04','ACTIVO'),
(1395,'CI0700010057P','665','1010700570240','2026-06-09 17:32:04','ACTIVO'),
(1396,'CI0700010057P','665','1010700570241','2026-06-09 17:32:04','ACTIVO'),
(1397,'CI0700010057P','665','1010700570242','2026-06-09 17:32:04','ACTIVO'),
(1398,'CI0700010057P','665','1010700570243','2026-06-09 17:32:04','ACTIVO'),
(1399,'CI0700010057P','665','1010700570244','2026-06-09 17:32:04','ACTIVO'),
(1400,'CI0700010057P','665','1010700570245','2026-06-09 17:32:04','ACTIVO'),
(1401,'CI0700010057P','665','1010700570246','2026-06-09 17:32:04','ACTIVO'),
(1402,'CI0700010057P','665','1010700570247','2026-06-09 17:32:04','ACTIVO'),
(1403,'CI0700010057P','665','1010700570248','2026-06-09 17:32:04','ACTIVO'),
(1404,'CI0700011042P','666','1010700421034','2026-06-09 17:32:04','ACTIVO'),
(1405,'CI0700011042P','666','1010700421035','2026-06-09 17:32:04','ACTIVO'),
(1406,'CI0700011042P','666','1010700421036','2026-06-09 17:32:04','ACTIVO'),
(1407,'CI0700011042P','666','1010700421037','2026-06-09 17:32:04','ACTIVO'),
(1408,'CI0700011042P','666','1010700421038','2026-06-09 17:32:04','ACTIVO'),
(1409,'CI0700011042P','666','1010700421039','2026-06-09 17:32:04','ACTIVO'),
(1410,'CI0700011042P','666','1010700421040','2026-06-09 17:32:04','ACTIVO'),
(1411,'CI0700011042P','666','1010700421041','2026-06-09 17:32:04','ACTIVO'),
(1412,'CI0700011042P','666','1010700421042','2026-06-09 17:32:04','ACTIVO'),
(1413,'CI0700011042P','666','1010700421043','2026-06-09 17:32:04','ACTIVO'),
(1414,'CI0700011042P','666','1010700421044','2026-06-09 17:32:04','ACTIVO'),
(1415,'CI0700011042P','666','1010700421045','2026-06-09 17:32:04','ACTIVO'),
(1416,'CI0700011042P','666','1010700421046','2026-06-09 17:32:04','ACTIVO'),
(1417,'CI0700011042P','666','1010700421047','2026-06-09 17:32:04','ACTIVO'),
(1418,'CI0700011042P','666','1010700421048','2026-06-09 17:32:04','ACTIVO'),
(1419,'CI0700012051P','667','1010700510134','2026-06-09 17:32:04','ACTIVO'),
(1420,'CI0700012051P','667','1010700510135','2026-06-09 17:32:04','ACTIVO'),
(1421,'CI0700012051P','667','1010700510136','2026-06-09 17:32:04','ACTIVO'),
(1422,'CI0700012051P','667','1010700510137','2026-06-09 17:32:04','ACTIVO'),
(1423,'CI0700012051P','667','1010700510138','2026-06-09 17:32:04','ACTIVO'),
(1424,'CI0700012051P','667','1010700510139','2026-06-09 17:32:04','ACTIVO'),
(1425,'CI0700012051P','667','1010700510140','2026-06-09 17:32:04','ACTIVO'),
(1426,'CI0700012051P','667','1010700510141','2026-06-09 17:32:04','ACTIVO'),
(1427,'CI0700012051P','667','1010700510142','2026-06-09 17:32:04','ACTIVO'),
(1428,'CI0700012051P','667','1010700510143','2026-06-09 17:32:04','ACTIVO'),
(1429,'CI0700012051P','667','1010700510144','2026-06-09 17:32:04','ACTIVO'),
(1430,'CI0700012051P','667','1010700510145','2026-06-09 17:32:04','ACTIVO'),
(1431,'CI0700012051P','667','1010700510146','2026-06-09 17:32:04','ACTIVO'),
(1432,'CI0700012051P','667','1010700510147','2026-06-09 17:32:04','ACTIVO'),
(1433,'CI0700012051P','667','1010700510148','2026-06-09 17:32:04','ACTIVO'),
(1434,'CI0700034042U','668','1010700421533','2026-06-09 17:32:04','ACTIVO'),
(1435,'CI0700034042U','668','1010700421534','2026-06-09 17:32:04','ACTIVO'),
(1436,'CI0700034042U','668','1010700421535','2026-06-09 17:32:04','ACTIVO'),
(1437,'CI0700034042U','668','1010700421536','2026-06-09 17:32:04','ACTIVO'),
(1438,'CI0700034042U','668','1010700421537','2026-06-09 17:32:04','ACTIVO'),
(1439,'CI0700034042U','668','1010700421538','2026-06-09 17:32:04','ACTIVO'),
(1440,'CI0700034042U','668','1010700421539','2026-06-09 17:32:04','ACTIVO'),
(1441,'CI0700034042U','668','1010700421540','2026-06-09 17:32:04','ACTIVO'),
(1442,'CI0700034042U','668','1010700421541','2026-06-09 17:32:04','ACTIVO'),
(1443,'CI0700034042U','668','1010700421542','2026-06-09 17:32:04','ACTIVO'),
(1444,'CI0700034042U','668','1010700421543','2026-06-09 17:32:04','ACTIVO'),
(1445,'CI0700034042U','668','1010700421544','2026-06-09 17:32:04','ACTIVO'),
(1446,'CI0700034042U','668','1010700421545','2026-06-09 17:32:04','ACTIVO'),
(1447,'CI0700034042U','668','1010700421546','2026-06-09 17:32:04','ACTIVO'),
(1448,'CI0700034042U','668','1010700421547','2026-06-09 17:32:04','ACTIVO'),
(1449,'CI0700034042U','668','1010700421548','2026-06-09 17:32:04','ACTIVO'),
(1450,'CI0700014049P','669','1010700490234','2026-06-09 17:32:04','ACTIVO'),
(1451,'CI0700014049P','669','1010700490235','2026-06-09 17:32:04','ACTIVO'),
(1452,'CI0700014049P','669','1010700490236','2026-06-09 17:32:04','ACTIVO'),
(1453,'CI0700014049P','669','1010700490237','2026-06-09 17:32:04','ACTIVO'),
(1454,'CI0700014049P','669','1010700490238','2026-06-09 17:32:04','ACTIVO'),
(1455,'CI0700014049P','669','1010700490239','2026-06-09 17:32:04','ACTIVO'),
(1456,'CI0700014049P','669','1010700490240','2026-06-09 17:32:04','ACTIVO'),
(1457,'CI0700014049P','669','1010700490241','2026-06-09 17:32:04','ACTIVO'),
(1458,'CI0700014049P','669','1010700490242','2026-06-09 17:32:04','ACTIVO'),
(1459,'CI0700014049P','669','1010700490243','2026-06-09 17:32:04','ACTIVO'),
(1460,'CI0700014049P','669','1010700490244','2026-06-09 17:32:04','ACTIVO'),
(1461,'CI0700014049P','669','1010700490245','2026-06-09 17:32:04','ACTIVO'),
(1462,'CI0700014049P','669','1010700490246','2026-06-09 17:32:04','ACTIVO'),
(1463,'CI0700014049P','669','1010700490247','2026-06-09 17:32:04','ACTIVO'),
(1464,'CI0700014049P','669','1010700490248','2026-06-09 17:32:04','ACTIVO'),
(1465,'CI0700026042P','670','1010700423534','2026-06-09 17:32:04','ACTIVO'),
(1466,'CI0700026042P','670','1010700423535','2026-06-09 17:32:04','ACTIVO'),
(1467,'CI0700026042P','670','1010700423536','2026-06-09 17:32:04','ACTIVO'),
(1468,'CI0700026042P','670','1010700423537','2026-06-09 17:32:04','ACTIVO'),
(1469,'CI0700026042P','670','1010700423538','2026-06-09 17:32:04','ACTIVO'),
(1470,'CI0700026042P','670','1010700423539','2026-06-09 17:32:04','ACTIVO'),
(1471,'CI0700026042P','670','1010700423540','2026-06-09 17:32:04','ACTIVO'),
(1472,'CI0700026042P','670','1010700423541','2026-06-09 17:32:04','ACTIVO'),
(1473,'CI0700026042P','670','1010700423542','2026-06-09 17:32:04','ACTIVO'),
(1474,'CI0700026042P','670','1010700423543','2026-06-09 17:32:04','ACTIVO'),
(1475,'CI0700026042P','670','1010700423544','2026-06-09 17:32:04','ACTIVO'),
(1476,'CI0700026042P','670','1010700423545','2026-06-09 17:32:04','ACTIVO'),
(1477,'CI0700026042P','670','1010700423546','2026-06-09 17:32:04','ACTIVO'),
(1478,'CI0700026042P','670','1010700423547','2026-06-09 17:32:04','ACTIVO'),
(1479,'CI0700026042P','670','1010700423548','2026-06-09 17:32:04','ACTIVO'),
(1480,'CI0700034056P','671','1010700561534','2026-06-09 17:32:04','ACTIVO'),
(1481,'CI0700034056P','671','1010700561535','2026-06-09 17:32:04','ACTIVO'),
(1482,'CI0700034056P','671','1010700561536','2026-06-09 17:32:04','ACTIVO'),
(1483,'CI0700034056P','671','1010700561537','2026-06-09 17:32:04','ACTIVO'),
(1484,'CI0700034056P','671','1010700561538','2026-06-09 17:32:04','ACTIVO'),
(1485,'CI0700034056P','671','1010700561539','2026-06-09 17:32:04','ACTIVO'),
(1486,'CI0700034056P','671','1010700561540','2026-06-09 17:32:04','ACTIVO'),
(1487,'CI0700034056P','671','1010700561541','2026-06-09 17:32:04','ACTIVO'),
(1488,'CI0700034056P','671','1010700561542','2026-06-09 17:32:04','ACTIVO'),
(1489,'CI0700034056P','671','1010700561543','2026-06-09 17:32:04','ACTIVO'),
(1490,'CI0700034056P','671','1010700561544','2026-06-09 17:32:04','ACTIVO'),
(1491,'CI0700034056P','671','1010700561545','2026-06-09 17:32:04','ACTIVO'),
(1492,'CI0700034056P','671','1010700561546','2026-06-09 17:32:04','ACTIVO'),
(1493,'CI0700034056P','671','1010700561547','2026-06-09 17:32:04','ACTIVO'),
(1494,'CI0700034056P','671','1010700561548','2026-06-09 17:32:04','ACTIVO'),
(1495,'CI0700032049P','672','1010700493434','2026-06-09 17:32:04','ACTIVO'),
(1496,'CI0700032049P','672','1010700493435','2026-06-09 17:32:04','ACTIVO'),
(1497,'CI0700032049P','672','1010700493436','2026-06-09 17:32:04','ACTIVO'),
(1498,'CI0700032049P','672','1010700493437','2026-06-09 17:32:04','ACTIVO'),
(1499,'CI0700032049P','672','1010700493438','2026-06-09 17:32:04','ACTIVO'),
(1500,'CI0700032049P','672','1010700493439','2026-06-09 17:32:04','ACTIVO'),
(1501,'CI0700032049P','672','1010700493440','2026-06-09 17:32:04','ACTIVO'),
(1502,'CI0700032049P','672','1010700493441','2026-06-09 17:32:04','ACTIVO'),
(1503,'CI0700032049P','672','1010700493442','2026-06-09 17:32:04','ACTIVO'),
(1504,'CI0700032049P','672','1010700493443','2026-06-09 17:32:04','ACTIVO'),
(1505,'CI0700032049P','672','1010700493444','2026-06-09 17:32:04','ACTIVO'),
(1506,'CI0700032049P','672','1010700493445','2026-06-09 17:32:04','ACTIVO'),
(1507,'CI0700032049P','672','1010700493446','2026-06-09 17:32:04','ACTIVO'),
(1508,'CI0700032049P','672','1010700493447','2026-06-09 17:32:04','ACTIVO'),
(1509,'CI0700032049P','672','1010700493448','2026-06-09 17:32:04','ACTIVO'),
(1510,'CI0100015053P','673','1010100531034','2026-06-09 17:32:04','ACTIVO'),
(1511,'CI0100015053P','673','1010100531035','2026-06-09 17:32:04','ACTIVO'),
(1512,'CI0100015053P','673','1010100531036','2026-06-09 17:32:04','ACTIVO'),
(1513,'CI0100015053P','673','1010100531037','2026-06-09 17:32:04','ACTIVO'),
(1514,'CI0100015053P','673','1010100531038','2026-06-09 17:32:04','ACTIVO'),
(1515,'CI0100015053P','673','1010100531039','2026-06-09 17:32:04','ACTIVO'),
(1516,'CI0100015053P','673','1010100531040','2026-06-09 17:32:04','ACTIVO'),
(1517,'CI0100015053P','673','1010100531041','2026-06-09 17:32:04','ACTIVO'),
(1518,'CI0100015053P','673','1010100531042','2026-06-09 17:32:04','ACTIVO'),
(1519,'CI0100015053P','673','1010100531043','2026-06-09 17:32:04','ACTIVO'),
(1520,'CI0100015053P','673','1010100531044','2026-06-09 17:32:04','ACTIVO'),
(1521,'CI0100015053P','673','1010100531045','2026-06-09 17:32:04','ACTIVO'),
(1522,'CI0100015053P','673','1010100531046','2026-06-09 17:32:04','ACTIVO'),
(1523,'CI0100015053P','673','1010100531047','2026-06-09 17:32:04','ACTIVO'),
(1524,'CI0100015053P','673','1010100531048','2026-06-09 17:32:04','ACTIVO'),
(1525,'CI0700033049P','689','1010700491934','2026-06-09 17:32:04','ACTIVO'),
(1526,'CI0700033049P','689','1010700491935','2026-06-09 17:32:04','ACTIVO'),
(1527,'CI0700033049P','689','1010700491936','2026-06-09 17:32:04','ACTIVO'),
(1528,'CI0700033049P','689','1010700491937','2026-06-09 17:32:04','ACTIVO'),
(1529,'CI0700033049P','689','1010700491938','2026-06-09 17:32:04','ACTIVO'),
(1530,'CI0700033049P','689','1010700491939','2026-06-09 17:32:04','ACTIVO'),
(1531,'CI0700033049P','689','1010700491940','2026-06-09 17:32:04','ACTIVO'),
(1532,'CI0700033049P','689','1010700491941','2026-06-09 17:32:04','ACTIVO'),
(1533,'CI0700033049P','689','1010700491942','2026-06-09 17:32:04','ACTIVO'),
(1534,'CI0700033049P','689','1010700491943','2026-06-09 17:32:04','ACTIVO'),
(1535,'CI0700033049P','689','1010700491944','2026-06-09 17:32:04','ACTIVO'),
(1536,'CI0700033049P','689','1010700491945','2026-06-09 17:32:04','ACTIVO'),
(1537,'CI0700033049P','689','1010700491946','2026-06-09 17:32:04','ACTIVO'),
(1538,'CI0700033049P','689','1010700491947','2026-06-09 17:32:04','ACTIVO'),
(1539,'CI0700033049P','689','1010700491948','2026-06-09 17:32:04','ACTIVO'),
(1540,'CI0700033042P','690','1010700421934','2026-06-09 17:32:04','ACTIVO'),
(1541,'CI0700033042P','690','1010700421935','2026-06-09 17:32:04','ACTIVO'),
(1542,'CI0700033042P','690','1010700421936','2026-06-09 17:32:04','ACTIVO'),
(1543,'CI0700033042P','690','1010700421937','2026-06-09 17:32:04','ACTIVO'),
(1544,'CI0700033042P','690','1010700421938','2026-06-09 17:32:04','ACTIVO'),
(1545,'CI0700033042P','690','1010700421939','2026-06-09 17:32:04','ACTIVO'),
(1546,'CI0700033042P','690','1010700421940','2026-06-09 17:32:04','ACTIVO'),
(1547,'CI0700033042P','690','1010700421941','2026-06-09 17:32:04','ACTIVO'),
(1548,'CI0700033042P','690','1010700421942','2026-06-09 17:32:04','ACTIVO'),
(1549,'CI0700033042P','690','1010700421943','2026-06-09 17:32:04','ACTIVO'),
(1550,'CI0700033042P','690','1010700421944','2026-06-09 17:32:04','ACTIVO'),
(1551,'CI0700033042P','690','1010700421945','2026-06-09 17:32:04','ACTIVO'),
(1552,'CI0700033042P','690','1010700421946','2026-06-09 17:32:04','ACTIVO'),
(1553,'CI0700033042P','690','1010700421947','2026-06-09 17:32:04','ACTIVO'),
(1554,'CI0700033042P','690','1010700421948','2026-06-09 17:32:04','ACTIVO'),
(1555,'CO0016167N','901','1040010670233','2026-06-09 17:32:04','ACTIVO'),
(1556,'CO0016167N','901','1040010670234','2026-06-09 17:32:04','ACTIVO'),
(1557,'CO0016167N','901','1040010670235','2026-06-09 17:32:04','ACTIVO'),
(1558,'CO0016167N','901','1040010670236','2026-06-09 17:32:04','ACTIVO'),
(1559,'CO0016167N','901','1040010670237','2026-06-09 17:32:04','ACTIVO'),
(1560,'CO0016167N','901','1040010670238','2026-06-09 17:32:04','ACTIVO'),
(1561,'CO0016167N','901','1040010670239','2026-06-09 17:32:04','ACTIVO'),
(1562,'CO0016167N','901','1040010670240','2026-06-09 17:32:04','ACTIVO'),
(1563,'CO0016167N','901','1040010670241','2026-06-09 17:32:04','ACTIVO'),
(1564,'CO0016167N','901','1040010670242','2026-06-09 17:32:04','ACTIVO'),
(1565,'CO0016167N','901','1040010670243','2026-06-09 17:32:04','ACTIVO'),
(1566,'CO0016167N','901','1040010670244','2026-06-09 17:32:04','ACTIVO'),
(1567,'CO0016167N','901','1040010670245','2026-06-09 17:32:04','ACTIVO'),
(1568,'CO0026267N','','1040020670133','2026-06-09 17:32:04','ACTIVO'),
(1569,'CO0026267N','','1040020670134','2026-06-09 17:32:04','ACTIVO'),
(1570,'CO0026267N','','1040020670135','2026-06-09 17:32:04','ACTIVO'),
(1571,'CO0026267N','','1040020670136','2026-06-09 17:32:04','ACTIVO'),
(1572,'CO0026267N','','1040020670137','2026-06-09 17:32:04','ACTIVO'),
(1573,'CO0026267N','','1040020670138','2026-06-09 17:32:04','ACTIVO'),
(1574,'CO0026267N','','1040020670139','2026-06-09 17:32:04','ACTIVO'),
(1575,'CO0036167N','','1040030670233','2026-06-09 17:32:04','ACTIVO'),
(1576,'CO0036167N','','1040030670234','2026-06-09 17:32:04','ACTIVO'),
(1577,'CO0036167N','','1040030670235','2026-06-09 17:32:04','ACTIVO'),
(1578,'CO0036167N','','1040030670236','2026-06-09 17:32:04','ACTIVO'),
(1579,'CO0036167N','','1040030670237','2026-06-09 17:32:04','ACTIVO'),
(1580,'CO0036167N','','1040030670238','2026-06-09 17:32:04','ACTIVO'),
(1581,'CO0036167N','','1040030670239','2026-06-09 17:32:04','ACTIVO'),
(1582,'CO0046267C','','1040040670136','2026-06-09 17:32:04','ACTIVO'),
(1583,'CO0046267C','','1040040670137','2026-06-09 17:32:04','ACTIVO'),
(1584,'CO0046267C','','1040040670138','2026-06-09 17:32:04','ACTIVO'),
(1585,'CO0046267C','','1040040670139','2026-06-09 17:32:04','ACTIVO'),
(1586,'CO0046267C','','1040040670140','2026-06-09 17:32:04','ACTIVO'),
(1587,'CO0046267C','','1040040670141','2026-06-09 17:32:04','ACTIVO'),
(1588,'CO0046267C','','1040040670142','2026-06-09 17:32:04','ACTIVO'),
(1589,'CO0046267C','','1040040670143','2026-06-09 17:32:04','ACTIVO'),
(1590,'CO0046267C','','1040040670144','2026-06-09 17:32:04','ACTIVO'),
(1591,'CO0046267C','','1040040670145','2026-06-09 17:32:04','ACTIVO'),
(1592,'CO0046267C','','1040040670146','2026-06-09 17:32:04','ACTIVO'),
(1593,'CO0056167N','','1040050670236','2026-06-09 17:32:04','ACTIVO'),
(1594,'CO0056167N','','1040050670237','2026-06-09 17:32:04','ACTIVO'),
(1595,'CO0056167N','','1040050670238','2026-06-09 17:32:04','ACTIVO'),
(1596,'CO0056167N','','1040050670239','2026-06-09 17:32:04','ACTIVO'),
(1597,'CO0056167N','','1040050670240','2026-06-09 17:32:04','ACTIVO'),
(1598,'CO0056167N','','1040050670241','2026-06-09 17:32:04','ACTIVO'),
(1599,'CO0056167N','','1040050670242','2026-06-09 17:32:04','ACTIVO'),
(1600,'CO0056167N','','1040050670243','2026-06-09 17:32:04','ACTIVO'),
(1601,'CO0056167N','','1040050670244','2026-06-09 17:32:04','ACTIVO'),
(1602,'CO0056167N','','1040050670245','2026-06-09 17:32:04','ACTIVO'),
(1603,'CO0056167N','','1040050670246','2026-06-09 17:32:04','ACTIVO'),
(1604,'CO0066267C','','1040060670135','2026-06-09 17:32:04','ACTIVO'),
(1605,'CO0066267C','','1040060670136','2026-06-09 17:32:04','ACTIVO'),
(1606,'CO0066267C','','1040060670137','2026-06-09 17:32:04','ACTIVO'),
(1607,'CO0066267C','','1040060670138','2026-06-09 17:32:04','ACTIVO'),
(1608,'CO0066267C','','1040060670139','2026-06-09 17:32:04','ACTIVO'),
(1609,'CO0066267C','','1040060670140','2026-06-09 17:32:04','ACTIVO'),
(1610,'CO0066267C','','1040060670141','2026-06-09 17:32:04','ACTIVO'),
(1611,'CO0066267C','','1040060670142','2026-06-09 17:32:04','ACTIVO'),
(1612,'CO0066267C','','1040060670143','2026-06-09 17:32:04','ACTIVO'),
(1613,'CO0066267C','','1040060670144','2026-06-09 17:32:04','ACTIVO'),
(1614,'CO0066267C','','1040060670145','2026-06-09 17:32:04','ACTIVO'),
(1615,'CO0066267C','','1040060670146','2026-06-09 17:32:04','ACTIVO'),
(1616,'CO0076167N','','1040070670233','2026-06-09 17:32:04','ACTIVO'),
(1617,'CO0076167N','','1040070670234','2026-06-09 17:32:04','ACTIVO'),
(1618,'CO0076167N','','1040070670235','2026-06-09 17:32:04','ACTIVO'),
(1619,'CO0076167N','','1040070670236','2026-06-09 17:32:04','ACTIVO'),
(1620,'CO0076167N','','1040070670237','2026-06-09 17:32:04','ACTIVO'),
(1621,'CO0076167N','','1040070670238','2026-06-09 17:32:04','ACTIVO'),
(1622,'CO0076167N','','1040070670239','2026-06-09 17:32:04','ACTIVO'),
(1623,'CO0086167N','','1040080670235','2026-06-09 17:32:04','ACTIVO'),
(1624,'CO0086167N','','1040080670236','2026-06-09 17:32:04','ACTIVO'),
(1625,'CO0086167N','','1040080670237','2026-06-09 17:32:04','ACTIVO'),
(1626,'CO0086167N','','1040080670238','2026-06-09 17:32:04','ACTIVO'),
(1627,'CO0086167N','','1040080670239','2026-06-09 17:32:04','ACTIVO'),
(1628,'CO0086167N','','1040080670240','2026-06-09 17:32:04','ACTIVO'),
(1629,'CO0086167N','','1040080670241','2026-06-09 17:32:04','ACTIVO'),
(1630,'CO0086167N','','1040080670242','2026-06-09 17:32:04','ACTIVO'),
(1631,'CO0086167N','','1040080670243','2026-06-09 17:32:04','ACTIVO'),
(1632,'CO0086167N','','1040080670244','2026-06-09 17:32:04','ACTIVO'),
(1633,'CO0086167N','','1040080670245','2026-06-09 17:32:04','ACTIVO'),
(1634,'CO0086167N','','1040080670246','2026-06-09 17:32:04','ACTIVO'),
(1635,'CO0096267N','','1040090670136','2026-06-09 17:32:04','ACTIVO'),
(1636,'CO0096267N','','1040090670137','2026-06-09 17:32:04','ACTIVO'),
(1637,'CO0096267N','','1040090670138','2026-06-09 17:32:04','ACTIVO'),
(1638,'CO0096267N','','1040090670139','2026-06-09 17:32:04','ACTIVO'),
(1639,'CO0096267N','','1040090670140','2026-06-09 17:32:04','ACTIVO'),
(1640,'CO0096267N','','1040090670141','2026-06-09 17:32:04','ACTIVO'),
(1641,'CO0096267N','','1040090670142','2026-06-09 17:32:04','ACTIVO'),
(1642,'CO0096267N','','1040090670143','2026-06-09 17:32:04','ACTIVO'),
(1643,'CO0096267N','','1040090670144','2026-06-09 17:32:04','ACTIVO'),
(1644,'CO0096267N','','1040090670145','2026-06-09 17:32:04','ACTIVO'),
(1645,'CO0096267N','','1040090670146','2026-06-09 17:32:04','ACTIVO'),
(1646,'CO0106367C','','1040100670735','2026-06-09 17:32:04','ACTIVO'),
(1647,'CO0106367C','','1040100670736','2026-06-09 17:32:04','ACTIVO'),
(1648,'CO0106367C','','1040100670737','2026-06-09 17:32:04','ACTIVO'),
(1649,'CO0106367C','','1040100670738','2026-06-09 17:32:04','ACTIVO'),
(1650,'CO0106367C','','1040100670739','2026-06-09 17:32:04','ACTIVO'),
(1651,'CO0106367C','','1040100670740','2026-06-09 17:32:04','ACTIVO'),
(1652,'CO0106367C','','1040100670741','2026-06-09 17:32:04','ACTIVO'),
(1653,'CO0106367C','','1040100670742','2026-06-09 17:32:04','ACTIVO'),
(1654,'CO0106367C','','1040100670743','2026-06-09 17:32:04','ACTIVO'),
(1655,'CO0106367C','','1040100670744','2026-06-09 17:32:04','ACTIVO'),
(1656,'CO0106367C','','1040100670745','2026-06-09 17:32:04','ACTIVO'),
(1657,'CO0106367C','','1040100670746','2026-06-09 17:32:04','ACTIVO'),
(1658,'CO0116167N','','1040110670233','2026-06-09 17:32:04','ACTIVO'),
(1659,'CO0116167N','','1040110670234','2026-06-09 17:32:04','ACTIVO'),
(1660,'CO0116167N','','1040110670235','2026-06-09 17:32:04','ACTIVO'),
(1661,'CO0116167N','','1040110670236','2026-06-09 17:32:04','ACTIVO'),
(1662,'CO0116167N','','1040110670237','2026-06-09 17:32:04','ACTIVO'),
(1663,'CO0116167N','','1040110670238','2026-06-09 17:32:04','ACTIVO'),
(1664,'CO0116167N','','1040110670239','2026-06-09 17:32:04','ACTIVO'),
(1665,'CO0126467C','','1040126467035','2026-06-09 17:32:04','ACTIVO'),
(1666,'CO0126467C','','1040126467036','2026-06-09 17:32:04','ACTIVO'),
(1667,'CO0126467C','','1040126467037','2026-06-09 17:32:04','ACTIVO'),
(1668,'CO0126467C','','1040126467038','2026-06-09 17:32:04','ACTIVO'),
(1669,'CO0126467C','','1040126467039','2026-06-09 17:32:04','ACTIVO'),
(1670,'CO0126467C','','1040126467040','2026-06-09 17:32:04','ACTIVO'),
(1671,'CO0126467C','','1040126467041','2026-06-09 17:32:04','ACTIVO'),
(1672,'CO0126467C','','1040126467042','2026-06-09 17:32:04','ACTIVO'),
(1673,'CO0126467C','','1040126467043','2026-06-09 17:32:04','ACTIVO'),
(1674,'CO0126467C','','1040126467044','2026-06-09 17:32:04','ACTIVO'),
(1675,'CO0126467C','','1040126467045','2026-06-09 17:32:04','ACTIVO'),
(1676,'CO0126467C','','1040126467046','2026-06-09 17:32:04','ACTIVO'),
(1677,'CO0136567C','','1040130670135','2026-06-09 17:32:04','ACTIVO'),
(1678,'CO0136567C','','1040130670136','2026-06-09 17:32:04','ACTIVO'),
(1679,'CO0136567C','','1040130670137','2026-06-09 17:32:04','ACTIVO'),
(1680,'CO0136567C','','1040130670138','2026-06-09 17:32:04','ACTIVO'),
(1681,'CO0136567C','','1040130670139','2026-06-09 17:32:04','ACTIVO'),
(1682,'CO0136567C','','1040130670140','2026-06-09 17:32:04','ACTIVO'),
(1683,'CO0136567C','','1040130670141','2026-06-09 17:32:04','ACTIVO'),
(1684,'CO0136567C','','1040130670142','2026-06-09 17:32:04','ACTIVO'),
(1685,'CO0136567C','','1040130670143','2026-06-09 17:32:04','ACTIVO'),
(1686,'CO0136567C','','1040130670144','2026-06-09 17:32:04','ACTIVO'),
(1687,'CO0136567C','','1040130670145','2026-06-09 17:32:04','ACTIVO'),
(1688,'CO0136567C','','1040130670146','2026-06-09 17:32:04','ACTIVO'),
(1689,'CO0146567C','','1040140670135','2026-06-09 17:32:04','ACTIVO'),
(1690,'CO0146567C','','1040140670136','2026-06-09 17:32:04','ACTIVO'),
(1691,'CO0146567C','','1040140670137','2026-06-09 17:32:04','ACTIVO'),
(1692,'CO0146567C','','1040140670138','2026-06-09 17:32:04','ACTIVO'),
(1693,'CO0146567C','','1040140670139','2026-06-09 17:32:04','ACTIVO'),
(1694,'CO0146567C','','1040140670140','2026-06-09 17:32:04','ACTIVO'),
(1695,'CO0146567C','','1040140670141','2026-06-09 17:32:04','ACTIVO'),
(1696,'CO0146567C','','1040140670142','2026-06-09 17:32:04','ACTIVO'),
(1697,'CO0146567C','','1040140670143','2026-06-09 17:32:04','ACTIVO'),
(1698,'CO0146567C','','1040140670144','2026-06-09 17:32:04','ACTIVO'),
(1699,'CO0146567C','','1040140670145','2026-06-09 17:32:04','ACTIVO'),
(1700,'CO0146567C','','1040140670146','2026-06-09 17:32:04','ACTIVO'),
(1701,'CO0156667C','','1040156667035','2026-06-09 17:32:04','ACTIVO'),
(1702,'CO0156667C','','1040156667036','2026-06-09 17:32:04','ACTIVO'),
(1703,'CO0156667C','','1040156667037','2026-06-09 17:32:04','ACTIVO'),
(1704,'CO0156667C','','1040156667038','2026-06-09 17:32:04','ACTIVO'),
(1705,'CO0156667C','','1040156667039','2026-06-09 17:32:04','ACTIVO'),
(1706,'CO0156667C','','1040156667040','2026-06-09 17:32:04','ACTIVO'),
(1707,'CO0156667C','','1040156667041','2026-06-09 17:32:04','ACTIVO'),
(1708,'CO0156667C','','1040156667042','2026-06-09 17:32:04','ACTIVO'),
(1709,'CO0156667C','','1040156667043','2026-06-09 17:32:04','ACTIVO'),
(1710,'CO0156667C','','1040156667044','2026-06-09 17:32:04','ACTIVO'),
(1711,'CO0156667C','','1040156667045','2026-06-09 17:32:04','ACTIVO'),
(1712,'CO0156667C','','1040156667046','2026-06-09 17:32:04','ACTIVO'),
(1713,'CO0166867C','','1040166867035','2026-06-09 17:32:04','ACTIVO'),
(1714,'CO0166867C','','1040166867036','2026-06-09 17:32:04','ACTIVO'),
(1715,'CO0166867C','','1040166867037','2026-06-09 17:32:04','ACTIVO'),
(1716,'CO0166867C','','1040166867038','2026-06-09 17:32:04','ACTIVO'),
(1717,'CO0166867C','','1040166867039','2026-06-09 17:32:04','ACTIVO'),
(1718,'CO0166867C','','1040166867040','2026-06-09 17:32:04','ACTIVO'),
(1719,'CO0166867C','','1040166867041','2026-06-09 17:32:04','ACTIVO'),
(1720,'CO0166867C','','1040166867042','2026-06-09 17:32:04','ACTIVO'),
(1721,'CO0166867C','','1040166867043','2026-06-09 17:32:04','ACTIVO'),
(1722,'CO0166867C','','1040166867044','2026-06-09 17:32:04','ACTIVO'),
(1723,'CO0166867C','','1040166867045','2026-06-09 17:32:04','ACTIVO'),
(1724,'CO0166867C','','1040166867046','2026-06-09 17:32:04','ACTIVO'),
(1725,'CO0177067C','','1040170670235','2026-06-09 17:32:04','ACTIVO'),
(1726,'CO0177067C','','1040170670236','2026-06-09 17:32:04','ACTIVO'),
(1727,'CO0177067C','','1040170670237','2026-06-09 17:32:04','ACTIVO'),
(1728,'CO0177067C','','1040170670238','2026-06-09 17:32:04','ACTIVO'),
(1729,'CO0177067C','','1040170670239','2026-06-09 17:32:04','ACTIVO'),
(1730,'CO0177067C','','1040170670240','2026-06-09 17:32:04','ACTIVO'),
(1731,'CO0177067C','','1040170670241','2026-06-09 17:32:04','ACTIVO'),
(1732,'CO0177067C','','1040170670242','2026-06-09 17:32:04','ACTIVO'),
(1733,'CO0177067C','','1040170670243','2026-06-09 17:32:04','ACTIVO'),
(1734,'CO0177067C','','1040170670244','2026-06-09 17:32:04','ACTIVO'),
(1735,'CO0177067C','','1040170670245','2026-06-09 17:32:04','ACTIVO'),
(1736,'CO0177067C','','1040170670246','2026-06-09 17:32:04','ACTIVO'),
(1737,'CO0186667C','','1040180670735','2026-06-09 17:32:04','ACTIVO'),
(1738,'CO0186667C','','1040180670736','2026-06-09 17:32:04','ACTIVO'),
(1739,'CO0186667C','','1040180670737','2026-06-09 17:32:04','ACTIVO'),
(1740,'CO0186667C','','1040180670738','2026-06-09 17:32:04','ACTIVO'),
(1741,'CO0186667C','','1040180670739','2026-06-09 17:32:04','ACTIVO'),
(1742,'CO0186667C','','1040180670740','2026-06-09 17:32:04','ACTIVO'),
(1743,'CO0186667C','','1040180670741','2026-06-09 17:32:04','ACTIVO'),
(1744,'CO0186667C','','1040180670742','2026-06-09 17:32:04','ACTIVO'),
(1745,'CO0186667C','','1040180670743','2026-06-09 17:32:04','ACTIVO'),
(1746,'CO0186667C','','1040180670744','2026-06-09 17:32:04','ACTIVO'),
(1747,'CO0186667C','','1040180670745','2026-06-09 17:32:04','ACTIVO'),
(1748,'CO0196667C','','1040190670735','2026-06-09 17:32:04','ACTIVO'),
(1749,'CO0196667C','','1040190670736','2026-06-09 17:32:04','ACTIVO'),
(1750,'CO0196667C','','1040190670737','2026-06-09 17:32:04','ACTIVO'),
(1751,'CO0196667C','','1040190670738','2026-06-09 17:32:04','ACTIVO'),
(1752,'CO0196667C','','1040190670739','2026-06-09 17:32:04','ACTIVO'),
(1753,'CO0196667C','','1040190670740','2026-06-09 17:32:04','ACTIVO'),
(1754,'CO0196667C','','1040190670741','2026-06-09 17:32:04','ACTIVO'),
(1755,'CO0196667C','','1040190670742','2026-06-09 17:32:04','ACTIVO'),
(1756,'CO0196667C','','1040190670743','2026-06-09 17:32:04','ACTIVO'),
(1757,'CO0196667C','','1040190670744','2026-06-09 17:32:04','ACTIVO'),
(1758,'CO0196667C','','1040190670745','2026-06-09 17:32:04','ACTIVO'),
(1759,'CO0207140C','','1040200400536','2026-06-09 17:32:04','ACTIVO'),
(1760,'CO0207140C','','1040200400537','2026-06-09 17:32:04','ACTIVO'),
(1761,'CO0207140C','','1040200400538','2026-06-09 17:32:04','ACTIVO'),
(1762,'CO0207140C','','1040200400539','2026-06-09 17:32:04','ACTIVO'),
(1763,'CO0207140C','','1040200400540','2026-06-09 17:32:04','ACTIVO'),
(1764,'CO0207140C','','1040200400541','2026-06-09 17:32:04','ACTIVO'),
(1765,'CO0207140C','','1040200400542','2026-06-09 17:32:04','ACTIVO'),
(1766,'CO0207140C','','1040200400543','2026-06-09 17:32:04','ACTIVO'),
(1767,'CO0207140C','','1040200400544','2026-06-09 17:32:04','ACTIVO'),
(1768,'CO0207140C','','1040200400545','2026-06-09 17:32:04','ACTIVO'),
(1769,'CO0217140C','','1040210400736','2026-06-09 17:32:04','ACTIVO'),
(1770,'CO0217140C','','1040210400737','2026-06-09 17:32:04','ACTIVO'),
(1771,'CO0217140C','','1040210400738','2026-06-09 17:32:04','ACTIVO'),
(1772,'CO0217140C','','1040210400739','2026-06-09 17:32:04','ACTIVO'),
(1773,'CO0217140C','','1040210400740','2026-06-09 17:32:04','ACTIVO'),
(1774,'CO0217140C','','1040210400741','2026-06-09 17:32:04','ACTIVO'),
(1775,'CO0217140C','','1040210400742','2026-06-09 17:32:04','ACTIVO'),
(1776,'CO0217140C','','1040210400743','2026-06-09 17:32:04','ACTIVO'),
(1777,'CO0217140C','','1040210400744','2026-06-09 17:32:04','ACTIVO'),
(1778,'CO0217140C','','1040210400745','2026-06-09 17:32:04','ACTIVO'),
(1779,'CO0217140C','','1040210400746','2026-06-09 17:32:04','ACTIVO'),
(1780,'CO0217140C','','1040210400747','2026-06-09 17:32:04','ACTIVO'),
(1781,'CO0217140C','','1040210400748','2026-06-09 17:32:04','ACTIVO'),
(1782,'CO0226167N','','1040226167034','2026-06-09 17:32:04','ACTIVO'),
(1783,'CO0226167N','','1040226167035','2026-06-09 17:32:04','ACTIVO'),
(1784,'CO0226167N','','1040226167036','2026-06-09 17:32:04','ACTIVO'),
(1785,'CO0226167N','','1040226167037','2026-06-09 17:32:04','ACTIVO'),
(1786,'CO0226167N','','1040226167038','2026-06-09 17:32:04','ACTIVO'),
(1787,'CO0226167N','','1040226167039','2026-06-09 17:32:04','ACTIVO'),
(1788,'CO0226167N','','1040226167040','2026-06-09 17:32:04','ACTIVO'),
(1789,'CO0226167N','','1040226167041','2026-06-09 17:32:04','ACTIVO'),
(1790,'CO0226167N','','1040226167042','2026-06-09 17:32:04','ACTIVO'),
(1791,'CO0226167N','','1040226167043','2026-06-09 17:32:04','ACTIVO'),
(1792,'CO0226167N','','1040226167044','2026-06-09 17:32:04','ACTIVO'),
(1793,'CO0236267N','','1040236267034','2026-06-09 17:32:04','ACTIVO'),
(1794,'CO0236267N','','1040236267035','2026-06-09 17:32:04','ACTIVO'),
(1795,'CO0236267N','','1040236267036','2026-06-09 17:32:04','ACTIVO'),
(1796,'CO0236267N','','1040236267037','2026-06-09 17:32:04','ACTIVO'),
(1797,'CO0236267N','','1040236267038','2026-06-09 17:32:04','ACTIVO'),
(1798,'CO0236267N','','1040236267039','2026-06-09 17:32:04','ACTIVO'),
(1799,'CO0236267N','','1040236267040','2026-06-09 17:32:04','ACTIVO'),
(1800,'CO0236267N','','1040236267041','2026-06-09 17:32:04','ACTIVO'),
(1801,'CO0246267N','','1040240670134','2026-06-09 17:32:04','ACTIVO'),
(1802,'CO0246267N','','1040240670135','2026-06-09 17:32:04','ACTIVO'),
(1803,'CO0246267N','','1040240670136','2026-06-09 17:32:04','ACTIVO'),
(1804,'CO0246267N','','1040240670137','2026-06-09 17:32:04','ACTIVO'),
(1805,'CO0246267N','','1040240670138','2026-06-09 17:32:04','ACTIVO'),
(1806,'CO0246267N','','1040240670139','2026-06-09 17:32:04','ACTIVO'),
(1807,'CO0246267N','','1040240670140','2026-06-09 17:32:04','ACTIVO'),
(1808,'CO0246267N','','1040240670141','2026-06-09 17:32:04','ACTIVO'),
(1809,'CO0256367P','','1040256367035','2026-06-09 17:32:04','ACTIVO'),
(1810,'CO0256367P','','1040250670736','2026-06-09 17:32:04','ACTIVO'),
(1811,'CO0256367P','','1040250670737','2026-06-09 17:32:04','ACTIVO'),
(1812,'CO0256367P','','1040250670738','2026-06-09 17:32:04','ACTIVO'),
(1813,'CO0256367P','','1040250670739','2026-06-09 17:32:04','ACTIVO'),
(1814,'CO0256367P','','1040250670740','2026-06-09 17:32:04','ACTIVO'),
(1815,'CO0256367P','','1040250670741','2026-06-09 17:32:04','ACTIVO'),
(1816,'CO0256367P','','1040250670742','2026-06-09 17:32:04','ACTIVO'),
(1817,'CO0256367P','','1040250670743','2026-06-09 17:32:04','ACTIVO'),
(1818,'CO0256367P','','1040250670744','2026-06-09 17:32:04','ACTIVO'),
(1819,'CO0256367P','','1040250670745','2026-06-09 17:32:04','ACTIVO'),
(1820,'CO0266267P','938','1040266267036','2026-06-09 17:32:04','ACTIVO'),
(1821,'CO0266267P','938','1040266267037','2026-06-09 17:32:04','ACTIVO'),
(1822,'CO0266267P','938','1040266267038','2026-06-09 17:32:04','ACTIVO'),
(1823,'CO0266267P','938','1040266267039','2026-06-09 17:32:04','ACTIVO'),
(1824,'CO0266267P','938','1040266267040','2026-06-09 17:32:04','ACTIVO'),
(1825,'CO0266267P','938','1040266267041','2026-06-09 17:32:04','ACTIVO'),
(1826,'CO0266267P','938','1040266267042','2026-06-09 17:32:04','ACTIVO'),
(1827,'CO0266267P','938','1040266267043','2026-06-09 17:32:04','ACTIVO'),
(1828,'CO0266267P','938','1040266267044','2026-06-09 17:32:04','ACTIVO'),
(1829,'CO0266267P','938','1040266267045','2026-06-09 17:32:04','ACTIVO'),
(1830,'CO0276667P','941','1040270670736','2026-06-09 17:32:04','ACTIVO'),
(1831,'CO0276667P','941','1040270670737','2026-06-09 17:32:04','ACTIVO'),
(1832,'CO0276667P','941','1040270670738','2026-06-09 17:32:04','ACTIVO'),
(1833,'CO0276667P','941','1040270670739','2026-06-09 17:32:04','ACTIVO'),
(1834,'CO0276667P','941','1040270670740','2026-06-09 17:32:04','ACTIVO'),
(1835,'CO0276667P','941','1040270670741','2026-06-09 17:32:04','ACTIVO'),
(1836,'CO0276667P','941','1040270670742','2026-06-09 17:32:04','ACTIVO'),
(1837,'CO0276667P','941','1040270670743','2026-06-09 17:32:04','ACTIVO'),
(1838,'CO0276667P','941','1040270670744','2026-06-09 17:32:04','ACTIVO'),
(1839,'CO0276667P','941','1040270670745','2026-06-09 17:32:04','ACTIVO'),
(1840,'CO0286467P','','1040286467036','2026-06-09 17:32:04','ACTIVO'),
(1841,'CO0286467P','','1040286467037','2026-06-09 17:32:04','ACTIVO'),
(1842,'CO0286467P','','1040286467038','2026-06-09 17:32:04','ACTIVO'),
(1843,'CO0286467P','','1040286467039','2026-06-09 17:32:04','ACTIVO'),
(1844,'CO0286467P','','1040286467040','2026-06-09 17:32:04','ACTIVO'),
(1845,'CO0286467P','','1040286467041','2026-06-09 17:32:04','ACTIVO'),
(1846,'CO0286467P','','1040286467042','2026-06-09 17:32:04','ACTIVO'),
(1847,'CO0286467P','','1040286467043','2026-06-09 17:32:04','ACTIVO'),
(1848,'CO0286467P','','1040286467044','2026-06-09 17:32:04','ACTIVO'),
(1849,'CO0286467P','','1040286467045','2026-06-09 17:32:04','ACTIVO'),
(1850,'CO0296567P','','1040296567035','2026-06-09 17:32:04','ACTIVO'),
(1851,'CO0296567P','','1040296567036','2026-06-09 17:32:04','ACTIVO'),
(1852,'CO0296567P','','1040296567037','2026-06-09 17:32:04','ACTIVO'),
(1853,'CO0296567P','','1040296567038','2026-06-09 17:32:04','ACTIVO'),
(1854,'CO0296567P','','1040296567039','2026-06-09 17:32:04','ACTIVO'),
(1855,'CO0296567P','','1040296567040','2026-06-09 17:32:04','ACTIVO'),
(1856,'CO0296567P','','1040296567041','2026-06-09 17:32:04','ACTIVO'),
(1857,'CO0296567P','','1040296567042','2026-06-09 17:32:04','ACTIVO'),
(1858,'CO0296567P','','1040296567043','2026-06-09 17:32:04','ACTIVO'),
(1859,'CO0296567P','','1040296567044','2026-06-09 17:32:04','ACTIVO'),
(1860,'CO0296567P','','1040296567045','2026-06-09 17:32:04','ACTIVO'),
(1861,'CO0306967N','','1040300670235','2026-06-09 17:32:04','ACTIVO'),
(1862,'CO0306967N','','1040300670236','2026-06-09 17:32:04','ACTIVO'),
(1863,'CO0306967N','','1040300670237','2026-06-09 17:32:04','ACTIVO'),
(1864,'CO0306967N','','1040300670238','2026-06-09 17:32:04','ACTIVO'),
(1865,'CO0306967N','','1040300670239','2026-06-09 17:32:04','ACTIVO'),
(1866,'CO0306967N','','1040300670240','2026-06-09 17:32:04','ACTIVO'),
(1867,'CO0306967N','','1040300670241','2026-06-09 17:32:04','ACTIVO'),
(1868,'CO0306967N','','1040300670242','2026-06-09 17:32:04','ACTIVO'),
(1869,'CO0306967N','','1040300670243','2026-06-09 17:32:04','ACTIVO'),
(1870,'CO0306967N','','1040300670244','2026-06-09 17:32:04','ACTIVO'),
(1871,'CO0306967N','','1040300670245','2026-06-09 17:32:04','ACTIVO'),
(1872,'CO0316167N','','1040310670234','2026-06-09 17:32:04','ACTIVO'),
(1873,'CO0316167N','','1040310670235','2026-06-09 17:32:04','ACTIVO'),
(1874,'CO0316167N','','1040310670236','2026-06-09 17:32:04','ACTIVO'),
(1875,'CO0316167N','','1040310670237','2026-06-09 17:32:04','ACTIVO'),
(1876,'CO0316167N','','1040310670238','2026-06-09 17:32:04','ACTIVO'),
(1877,'CO0316167N','','1040310670239','2026-06-09 17:32:04','ACTIVO'),
(1878,'CO0316167N','','1040310670240','2026-06-09 17:32:04','ACTIVO'),
(1879,'CO0316167N','','1040310670241','2026-06-09 17:32:04','ACTIVO'),
(1880,'CO0316167N','','1040310670242','2026-06-09 17:32:04','ACTIVO'),
(1881,'CO0316167N','','1040310670243','2026-06-09 17:32:04','ACTIVO'),
(1882,'CO0316167N','','1040310670244','2026-06-09 17:32:04','ACTIVO'),
(1883,'CO0325663N','1056','1040320630134','2026-06-09 17:32:04','ACTIVO'),
(1884,'CO0325663N','1056','1040320630135','2026-06-09 17:32:04','ACTIVO'),
(1885,'CO0325663N','1056','1040320630136','2026-06-09 17:32:04','ACTIVO'),
(1886,'CO0325663N','1056','1040320630137','2026-06-09 17:32:04','ACTIVO'),
(1887,'CO0325663N','1056','1040320630138','2026-06-09 17:32:04','ACTIVO'),
(1888,'CO0325663N','1056','1040320630139','2026-06-09 17:32:04','ACTIVO'),
(1889,'CO0325663N','1056','1040320630140','2026-06-09 17:32:04','ACTIVO'),
(1890,'CO0325663N','1056','1040320630141','2026-06-09 17:32:04','ACTIVO'),
(1891,'CO0325663N','1056','1040320630142','2026-06-09 17:32:04','ACTIVO'),
(1892,'CO0325663N','1056','1040320630143','2026-06-09 17:32:04','ACTIVO'),
(1893,'CO0345764N','','1040345764035','2026-06-09 17:32:04','ACTIVO'),
(1894,'CO0345764N','','1040345764036','2026-06-09 17:32:04','ACTIVO'),
(1895,'CO0345764N','','1040345764037','2026-06-09 17:32:04','ACTIVO'),
(1896,'CO0345764N','','1040345764038','2026-06-09 17:32:04','ACTIVO'),
(1897,'CO0345764N','','1040345764039','2026-06-09 17:32:04','ACTIVO'),
(1898,'CO0345764N','','1040345764040','2026-06-09 17:32:04','ACTIVO'),
(1899,'CO0345764N','','1040345764041','2026-06-09 17:32:04','ACTIVO'),
(1900,'CO0345764N','','1040345764042','2026-06-09 17:32:04','ACTIVO'),
(1901,'CO0345764N','','1040345764043','2026-06-09 17:32:04','ACTIVO'),
(1902,'CO0345764N','','1040345764044','2026-06-09 17:32:04','ACTIVO'),
(1903,'CO0345664N','915','1040345664034','2026-06-09 17:32:04','ACTIVO'),
(1904,'CO0345664N','915','1040345664035','2026-06-09 17:32:04','ACTIVO'),
(1905,'CO0345664N','915','1040345664036','2026-06-09 17:32:04','ACTIVO'),
(1906,'CO0345664N','915','1040345664037','2026-06-09 17:32:04','ACTIVO'),
(1907,'CO0345664N','915','1040345664038','2026-06-09 17:32:04','ACTIVO'),
(1908,'CO0345664N','915','1040345664039','2026-06-09 17:32:04','ACTIVO'),
(1909,'CO0345664N','915','1040345664040','2026-06-09 17:32:04','ACTIVO'),
(1910,'CO0345664N','915','1040345664041','2026-06-09 17:32:04','ACTIVO'),
(1911,'CO0345664N','915','1040345664042','2026-06-09 17:32:04','ACTIVO'),
(1912,'CO0345664N','915','1040345664043','2026-06-09 17:32:04','ACTIVO'),
(1913,'CO0345664N','915','1040345664044','2026-06-09 17:32:04','ACTIVO'),
(1914,'CO0345664N','915','1040345664045','2026-06-09 17:32:04','ACTIVO'),
(1915,'CO0345564N','916','1040345564034','2026-06-09 17:32:04','ACTIVO'),
(1916,'CO0345564N','916','1040345564035','2026-06-09 17:32:04','ACTIVO'),
(1917,'CO0345564N','916','1040345564036','2026-06-09 17:32:04','ACTIVO'),
(1918,'CO0345564N','916','1040345564037','2026-06-09 17:32:04','ACTIVO'),
(1919,'CO0345564N','916','1040345564038','2026-06-09 17:32:04','ACTIVO'),
(1920,'CO0345564N','916','1040345564039','2026-06-09 17:32:04','ACTIVO'),
(1921,'CO0345564N','916','1040345564040','2026-06-09 17:32:04','ACTIVO'),
(1922,'CO0345564N','916','1040345564041','2026-06-09 17:32:04','ACTIVO'),
(1923,'CO0345564N','916','1040345564042','2026-06-09 17:32:04','ACTIVO'),
(1924,'CO0345564N','916','1040345564043','2026-06-09 17:32:04','ACTIVO'),
(1925,'CO0345564N','916','1040345564044','2026-06-09 17:32:04','ACTIVO'),
(1926,'CO0345564N','916','1040345564045','2026-06-09 17:32:04','ACTIVO'),
(1927,'CO0355664N','','1040350640136','2026-06-09 17:32:04','ACTIVO'),
(1928,'CO0355664N','','1040350640137','2026-06-09 17:32:04','ACTIVO'),
(1929,'CO0355664N','','1040350640138','2026-06-09 17:32:04','ACTIVO'),
(1930,'CO0355664N','','1040350640139','2026-06-09 17:32:04','ACTIVO'),
(1931,'CO0355664N','','1040350640140','2026-06-09 17:32:04','ACTIVO'),
(1932,'CO0355664N','','1040350640141','2026-06-09 17:32:04','ACTIVO'),
(1933,'CO0355664N','','1040350640142','2026-06-09 17:32:04','ACTIVO'),
(1934,'CO0355664N','','1040350640143','2026-06-09 17:32:04','ACTIVO'),
(1935,'CO0355764N','','1040350640336','2026-06-09 17:32:04','ACTIVO'),
(1936,'CO0355764N','','1040350640337','2026-06-09 17:32:04','ACTIVO'),
(1937,'CO0355764N','','1040350640338','2026-06-09 17:32:04','ACTIVO'),
(1938,'CO0355764N','','1040350640339','2026-06-09 17:32:04','ACTIVO'),
(1939,'CO0355764N','','1040350640340','2026-06-09 17:32:04','ACTIVO'),
(1940,'CO0355764N','','1040350640341','2026-06-09 17:32:04','ACTIVO'),
(1941,'CO0355764N','','1040350640342','2026-06-09 17:32:04','ACTIVO'),
(1942,'CO0355764N','','1040350640343','2026-06-09 17:32:04','ACTIVO'),
(1943,'CO0355564N','','1040355564036','2026-06-09 17:32:04','ACTIVO'),
(1944,'CO0355564N','','1040355564037','2026-06-09 17:32:04','ACTIVO'),
(1945,'CO0355564N','','1040355564038','2026-06-09 17:32:04','ACTIVO'),
(1946,'CO0355564N','','1040355564039','2026-06-09 17:32:04','ACTIVO'),
(1947,'CO0355564N','','1040355564040','2026-06-09 17:32:04','ACTIVO'),
(1948,'CO0355564N','','1040355564041','2026-06-09 17:32:05','ACTIVO'),
(1949,'CO0355564N','','1040355564042','2026-06-09 17:32:05','ACTIVO'),
(1950,'CO0355564N','','1040355564043','2026-06-09 17:32:05','ACTIVO'),
(1951,'CO0365764P','958','1040360640334','2026-06-09 17:32:05','ACTIVO'),
(1952,'CO0365764P','958','1040360640335','2026-06-09 17:32:05','ACTIVO'),
(1953,'CO0365764P','958','1040360640336','2026-06-09 17:32:05','ACTIVO'),
(1954,'CO0365764P','958','1040360640337','2026-06-09 17:32:05','ACTIVO'),
(1955,'CO0365764P','958','1040360640338','2026-06-09 17:32:05','ACTIVO'),
(1956,'CO0365764P','958','1040360640339','2026-06-09 17:32:05','ACTIVO'),
(1957,'CO0365764P','958','1040360640340','2026-06-09 17:32:05','ACTIVO'),
(1958,'CO0365764P','958','1040360640341','2026-06-09 17:32:05','ACTIVO'),
(1959,'CO0365764P','958','1040360640342','2026-06-09 17:32:05','ACTIVO'),
(1960,'CO0365764P','958','1040360640343','2026-06-09 17:32:05','ACTIVO'),
(1961,'CO0365764P','958','1040360640344','2026-06-09 17:32:05','ACTIVO'),
(1962,'CO0365764P','958','1040360640345','2026-06-09 17:32:05','ACTIVO'),
(1963,'CO0375564N','','1040370640237','2026-06-09 17:32:05','ACTIVO'),
(1964,'CO0375564N','','1040370640238','2026-06-09 17:32:05','ACTIVO'),
(1965,'CO0375564N','','1040370640239','2026-06-09 17:32:05','ACTIVO'),
(1966,'CO0375564N','','1040370640240','2026-06-09 17:32:05','ACTIVO'),
(1967,'CO0375564N','','1040370640241','2026-06-09 17:32:05','ACTIVO'),
(1968,'CO0375564N','','1040370640242','2026-06-09 17:32:05','ACTIVO'),
(1969,'CO0375564N','','1040370640243','2026-06-09 17:32:05','ACTIVO'),
(1970,'CO0375564N','','1040370640244','2026-06-09 17:32:05','ACTIVO'),
(1971,'CO0385563N','','1040380630236','2026-06-09 17:32:05','ACTIVO'),
(1972,'CO0385563N','','1040380630237','2026-06-09 17:32:05','ACTIVO'),
(1973,'CO0385563N','','1040380630238','2026-06-09 17:32:05','ACTIVO'),
(1974,'CO0385563N','','1040380630239','2026-06-09 17:32:05','ACTIVO'),
(1975,'CO0385563N','','1040380630240','2026-06-09 17:32:05','ACTIVO'),
(1976,'CO0385563N','','1040380630241','2026-06-09 17:32:05','ACTIVO'),
(1977,'CO0385563N','','1040380630242','2026-06-09 17:32:05','ACTIVO'),
(1978,'CO0385563N','','1040380630243','2026-06-09 17:32:05','ACTIVO'),
(1979,'CO0405664N','','1040400640136','2026-06-09 17:32:05','ACTIVO'),
(1980,'CO0405664N','','1040400640137','2026-06-09 17:32:05','ACTIVO'),
(1981,'CO0405664N','','1040400640138','2026-06-09 17:32:05','ACTIVO'),
(1982,'CO0405664N','','1040400640139','2026-06-09 17:32:05','ACTIVO'),
(1983,'CO0405664N','','1040400640140','2026-06-09 17:32:05','ACTIVO'),
(1984,'CO0405664N','','1040400640141','2026-06-09 17:32:05','ACTIVO'),
(1985,'CO0405664N','','1040400640142','2026-06-09 17:32:05','ACTIVO'),
(1986,'CO0405664N','','1040400640143','2026-06-09 17:32:05','ACTIVO'),
(1987,'CO0405664N','','1040400640144','2026-06-09 17:32:05','ACTIVO'),
(1988,'CO0405664N','','1040400640145','2026-06-09 17:32:05','ACTIVO'),
(1989,'CO0415664N','','1040410640135','2026-06-09 17:32:05','ACTIVO'),
(1990,'CO0415664N','','1040410640136','2026-06-09 17:32:05','ACTIVO'),
(1991,'CO0415664N','','1040410640137','2026-06-09 17:32:05','ACTIVO'),
(1992,'CO0415664N','','1040410640138','2026-06-09 17:32:05','ACTIVO'),
(1993,'CO0415664N','','1040410640139','2026-06-09 17:32:05','ACTIVO'),
(1994,'CO0415664N','','1040410640140','2026-06-09 17:32:05','ACTIVO'),
(1995,'CO0415664N','','1040410640141','2026-06-09 17:32:05','ACTIVO'),
(1996,'CO0415664N','','1040410640142','2026-06-09 17:32:05','ACTIVO'),
(1997,'CO0415664N','','1040410640143','2026-06-09 17:32:05','ACTIVO'),
(1998,'CO0415664N','','1040410640144','2026-06-09 17:32:05','ACTIVO'),
(1999,'CO0425764N','852','1040420640335','2026-06-09 17:32:05','ACTIVO'),
(2000,'CO0425764N','852','1040420640336','2026-06-09 17:32:05','ACTIVO'),
(2001,'CO0425764N','852','1040420640337','2026-06-09 17:32:05','ACTIVO'),
(2002,'CO0425764N','852','1040420640338','2026-06-09 17:32:05','ACTIVO'),
(2003,'CO0425764N','852','1040420640339','2026-06-09 17:32:05','ACTIVO'),
(2004,'CO0425764N','852','1040420640340','2026-06-09 17:32:05','ACTIVO'),
(2005,'CO0425764N','852','1040420640341','2026-06-09 17:32:05','ACTIVO'),
(2006,'CO0425764N','852','1040420640342','2026-06-09 17:32:05','ACTIVO'),
(2007,'CO0425764N','852','1040420640343','2026-06-09 17:32:05','ACTIVO'),
(2008,'CO0425764N','852','1040420640344','2026-06-09 17:32:05','ACTIVO'),
(2009,'CO0425664N','851','1040425664035','2026-06-09 17:32:05','ACTIVO'),
(2010,'CO0425664N','851','1040425664036','2026-06-09 17:32:05','ACTIVO'),
(2011,'CO0425664N','851','1040425664037','2026-06-09 17:32:05','ACTIVO'),
(2012,'CO0425664N','851','1040425664038','2026-06-09 17:32:05','ACTIVO'),
(2013,'CO0425664N','851','1040425664039','2026-06-09 17:32:05','ACTIVO'),
(2014,'CO0425664N','851','1040425664040','2026-06-09 17:32:05','ACTIVO'),
(2015,'CO0425664N','851','1040425664041','2026-06-09 17:32:05','ACTIVO'),
(2016,'CO0425664N','851','1040425664042','2026-06-09 17:32:05','ACTIVO'),
(2017,'CO0425664N','851','1040425664043','2026-06-09 17:32:05','ACTIVO'),
(2018,'CO0425664N','851','1040425664044','2026-06-09 17:32:05','ACTIVO'),
(2019,'CO0425564N','','1040420640235','2026-06-09 17:32:05','ACTIVO'),
(2020,'CO0425564N','','1040420640236','2026-06-09 17:32:05','ACTIVO'),
(2021,'CO0425564N','','1040420640237','2026-06-09 17:32:05','ACTIVO'),
(2022,'CO0425564N','','1040420640238','2026-06-09 17:32:05','ACTIVO'),
(2023,'CO0425564N','','1040420640239','2026-06-09 17:32:05','ACTIVO'),
(2024,'CO0425564N','','1040420640240','2026-06-09 17:32:05','ACTIVO'),
(2025,'CO0425564N','','1040420640241','2026-06-09 17:32:05','ACTIVO'),
(2026,'CO0425564N','','1040420640242','2026-06-09 17:32:05','ACTIVO'),
(2027,'CO0425564N','','1040420640243','2026-06-09 17:32:05','ACTIVO'),
(2028,'CO0425564N','','1040420640244','2026-06-09 17:32:05','ACTIVO'),
(2029,'CO0435067P','','1040430670224','2026-06-09 17:32:05','ACTIVO'),
(2030,'CO0435067P','','1040430670225','2026-06-09 17:32:05','ACTIVO'),
(2031,'CO0435067P','','1040430670226','2026-06-09 17:32:05','ACTIVO'),
(2032,'CO0435067P','','1040430670227','2026-06-09 17:32:05','ACTIVO'),
(2033,'CO0435067P','','1040430670229','2026-06-09 17:32:05','ACTIVO'),
(2034,'CO0435067P','','1040430670230','2026-06-09 17:32:05','ACTIVO'),
(2035,'CO0435067P','','1040430670231','2026-06-09 17:32:05','ACTIVO'),
(2036,'CO0435067P','','1040430670232','2026-06-09 17:32:05','ACTIVO'),
(2037,'CO0435067P','','1040430670233','2026-06-09 17:32:05','ACTIVO'),
(2038,'CO0435067P','','1040430670234','2026-06-09 17:32:05','ACTIVO'),
(2039,'CO0435067P','','1040430670235','2026-06-09 17:32:05','ACTIVO'),
(2040,'CO0435067P','','1040430670236','2026-06-09 17:32:05','ACTIVO'),
(2041,'CO0435067P','','1040430670237','2026-06-09 17:32:05','ACTIVO'),
(2042,'CO0435067P','','1040430670238','2026-06-09 17:32:05','ACTIVO'),
(2043,'CO0435067P','','1040430670239','2026-06-09 17:32:05','ACTIVO'),
(2044,'CO0435067P','','1040430670240','2026-06-09 17:32:05','ACTIVO'),
(2045,'CO0435067P','','1040430670241','2026-06-09 17:32:05','ACTIVO'),
(2046,'CO0437267P','','1040430670124','2026-06-09 17:32:05','ACTIVO'),
(2047,'CO0437267P','','1040430670125','2026-06-09 17:32:05','ACTIVO'),
(2048,'CO0437267P','','1040430670126','2026-06-09 17:32:05','ACTIVO'),
(2049,'CO0437267P','','1040430670127','2026-06-09 17:32:05','ACTIVO'),
(2050,'CO0437267P','','1040430670129','2026-06-09 17:32:05','ACTIVO'),
(2051,'CO0437267P','','1040430670130','2026-06-09 17:32:05','ACTIVO'),
(2052,'CO0437267P','','1040430670131','2026-06-09 17:32:05','ACTIVO'),
(2053,'CO0437267P','','1040430670132','2026-06-09 17:32:05','ACTIVO'),
(2054,'CO0437267P','','1040430670133','2026-06-09 17:32:05','ACTIVO'),
(2055,'CO0437267P','','1040430670134','2026-06-09 17:32:05','ACTIVO'),
(2056,'CO0437267P','','1040430670135','2026-06-09 17:32:05','ACTIVO'),
(2057,'CO0437267P','','1040430670136','2026-06-09 17:32:05','ACTIVO'),
(2058,'CO0437267P','','1040430670137','2026-06-09 17:32:05','ACTIVO'),
(2059,'CO0437267P','','1040430670138','2026-06-09 17:32:05','ACTIVO'),
(2060,'CO0437267P','','1040430670139','2026-06-09 17:32:05','ACTIVO'),
(2061,'CO0437267P','','1040430670140','2026-06-09 17:32:05','ACTIVO'),
(2062,'CO0437267P','','1040430670141','2026-06-09 17:32:05','ACTIVO'),
(2063,'CO0445167P','','1040440670324','2026-06-09 17:32:05','ACTIVO'),
(2064,'CO0445167P','','1040440670325','2026-06-09 17:32:05','ACTIVO'),
(2065,'CO0445167P','','1040440670326','2026-06-09 17:32:05','ACTIVO'),
(2066,'CO0445167P','','1040440670327','2026-06-09 17:32:05','ACTIVO'),
(2067,'CO0445167P','','1040440670329','2026-06-09 17:32:05','ACTIVO'),
(2068,'CO0445167P','','1040440670330','2026-06-09 17:32:05','ACTIVO'),
(2069,'CO0445167P','','1040440670331','2026-06-09 17:32:05','ACTIVO'),
(2070,'CO0445167P','','1040440670332','2026-06-09 17:32:05','ACTIVO'),
(2071,'CO0445167P','','1040445167033','2026-06-09 17:32:05','ACTIVO'),
(2072,'CO0445167P','','1040445167034','2026-06-09 17:32:05','ACTIVO'),
(2073,'CO0445167P','','1040445167035','2026-06-09 17:32:05','ACTIVO'),
(2074,'CO0445167P','','1040445167036','2026-06-09 17:32:05','ACTIVO'),
(2075,'CO0445167P','','1040445167037','2026-06-09 17:32:05','ACTIVO'),
(2076,'CO0445167P','','1040445167038','2026-06-09 17:32:05','ACTIVO'),
(2077,'CO0445167P','','1040445167039','2026-06-09 17:32:05','ACTIVO'),
(2078,'CO0445167P','','1040445167040','2026-06-09 17:32:05','ACTIVO'),
(2079,'CO0445167P','','1040445167041','2026-06-09 17:32:05','ACTIVO'),
(2080,'CO0445167P','','1040445167042','2026-06-09 17:32:05','ACTIVO'),
(2081,'CO0445167P','','1040445167043','2026-06-09 17:32:05','ACTIVO'),
(2082,'CO0445167P','','1040445167044','2026-06-09 17:32:05','ACTIVO'),
(2083,'CO0447267P','','1040440670129','2026-06-09 17:32:05','ACTIVO'),
(2084,'CO0447267P','','1040440670130','2026-06-09 17:32:05','ACTIVO'),
(2085,'CO0447267P','','1040440670131','2026-06-09 17:32:05','ACTIVO'),
(2086,'CO0447267P','','1040440670132','2026-06-09 17:32:05','ACTIVO'),
(2087,'CO0447267P','','1040440670133','2026-06-09 17:32:05','ACTIVO'),
(2088,'CO0447267P','','1040440670134','2026-06-09 17:32:05','ACTIVO'),
(2089,'CO0447267P','','1040440670135','2026-06-09 17:32:05','ACTIVO'),
(2090,'CO0447267P','','1040440670136','2026-06-09 17:32:05','ACTIVO'),
(2091,'CO0447267P','','1040440670137','2026-06-09 17:32:05','ACTIVO'),
(2092,'CO0447267P','','1040440670138','2026-06-09 17:32:05','ACTIVO'),
(2093,'CO0447267P','','1040440670139','2026-06-09 17:32:05','ACTIVO'),
(2094,'CO0447267P','','1040440670140','2026-06-09 17:32:05','ACTIVO'),
(2095,'CO0447267P','','1040440670141','2026-06-09 17:32:05','ACTIVO'),
(2096,'CO0447267P','','1040440670142','2026-06-09 17:32:05','ACTIVO'),
(2097,'CO0447267P','','1040440670143','2026-06-09 17:32:05','ACTIVO'),
(2098,'CO0447267P','','1040440670144','2026-06-09 17:32:05','ACTIVO'),
(2099,'CO0445067P','','1040440670229','2026-06-09 17:32:05','ACTIVO'),
(2100,'CO0445067P','','1040440670230','2026-06-09 17:32:05','ACTIVO'),
(2101,'CO0445067P','','1040440670231','2026-06-09 17:32:05','ACTIVO'),
(2102,'CO0445067P','','1040440670232','2026-06-09 17:32:05','ACTIVO'),
(2103,'CO0445067P','','1040440670233','2026-06-09 17:32:05','ACTIVO'),
(2104,'CO0445067P','','1040440670234','2026-06-09 17:32:05','ACTIVO'),
(2105,'CO0445067P','','1040440670235','2026-06-09 17:32:05','ACTIVO'),
(2106,'CO0445067P','','1040440670236','2026-06-09 17:32:05','ACTIVO'),
(2107,'CO0445067P','','1040440670237','2026-06-09 17:32:05','ACTIVO'),
(2108,'CO0445067P','','1040440670238','2026-06-09 17:32:05','ACTIVO'),
(2109,'CO0445067P','','1040440670239','2026-06-09 17:32:05','ACTIVO'),
(2110,'CO0445067P','','1040440670240','2026-06-09 17:32:05','ACTIVO'),
(2111,'CO0445067P','','1040440670241','2026-06-09 17:32:05','ACTIVO'),
(2112,'CO0445067P','','1040440670242','2026-06-09 17:32:05','ACTIVO'),
(2113,'CO0445067P','','1040440670243','2026-06-09 17:32:05','ACTIVO'),
(2114,'CO0445067P','','1040440670244','2026-06-09 17:32:05','ACTIVO'),
(2115,'CO0455167P','','1040450670329','2026-06-09 17:32:05','ACTIVO'),
(2116,'CO0455167P','','1040450670330','2026-06-09 17:32:05','ACTIVO'),
(2117,'CO0455167P','','1040450670331','2026-06-09 17:32:05','ACTIVO'),
(2118,'CO0455167P','','1040450670332','2026-06-09 17:32:05','ACTIVO'),
(2119,'CO0455167P','','1040450670333','2026-06-09 17:32:05','ACTIVO'),
(2120,'CO0455167P','','1040450670334','2026-06-09 17:32:05','ACTIVO'),
(2121,'CO0455167P','','1040450670335','2026-06-09 17:32:05','ACTIVO'),
(2122,'CO0455167P','','1040450670336','2026-06-09 17:32:05','ACTIVO'),
(2123,'CO0455167P','','1040450670337','2026-06-09 17:32:05','ACTIVO'),
(2124,'CO0455167P','','1040450670338','2026-06-09 17:32:05','ACTIVO'),
(2125,'CO0455167P','','1040450670339','2026-06-09 17:32:05','ACTIVO'),
(2126,'CO0455167P','','1040450670340','2026-06-09 17:32:05','ACTIVO'),
(2127,'CO0455167P','','1040450670341','2026-06-09 17:32:05','ACTIVO'),
(2128,'CO0455167P','','1040450670342','2026-06-09 17:32:05','ACTIVO'),
(2129,'CO0455167P','','1040450670343','2026-06-09 17:32:05','ACTIVO'),
(2130,'CO0455167P','','1040450670344','2026-06-09 17:32:05','ACTIVO'),
(2131,'CO0455067P','','1040455067029','2026-06-09 17:32:05','ACTIVO'),
(2132,'CO0455067P','','1040455067030','2026-06-09 17:32:05','ACTIVO'),
(2133,'CO0455067P','','1040455067031','2026-06-09 17:32:05','ACTIVO'),
(2134,'CO0455067P','','1040455067032','2026-06-09 17:32:05','ACTIVO'),
(2135,'CO0455067P','','1040455067033','2026-06-09 17:32:05','ACTIVO'),
(2136,'CO0455067P','','1040455067034','2026-06-09 17:32:05','ACTIVO'),
(2137,'CO0455067P','','1040455067035','2026-06-09 17:32:05','ACTIVO'),
(2138,'CO0455067P','','1040455067036','2026-06-09 17:32:05','ACTIVO'),
(2139,'CO0455067P','','1040455067037','2026-06-09 17:32:05','ACTIVO'),
(2140,'CO0455067P','','1040455067038','2026-06-09 17:32:05','ACTIVO'),
(2141,'CO0455067P','','1040455067039','2026-06-09 17:32:05','ACTIVO'),
(2142,'CO0455067P','','1040455067040','2026-06-09 17:32:05','ACTIVO'),
(2143,'CO0455067P','','1040455067041','2026-06-09 17:32:05','ACTIVO'),
(2144,'CO0455067P','','1040455067042','2026-06-09 17:32:05','ACTIVO'),
(2145,'CO0455067P','','1040455067043','2026-06-09 17:32:05','ACTIVO'),
(2146,'CO0455067P','','1040455067044','2026-06-09 17:32:05','ACTIVO'),
(2147,'CO0465167P','','1040465167033','2026-06-09 17:32:05','ACTIVO'),
(2148,'CO0465167P','','1040465167034','2026-06-09 17:32:05','ACTIVO'),
(2149,'CO0465167P','','1040465167035','2026-06-09 17:32:05','ACTIVO'),
(2150,'CO0465167P','','1040465167036','2026-06-09 17:32:05','ACTIVO'),
(2151,'CO0465167P','','1040465167037','2026-06-09 17:32:05','ACTIVO'),
(2152,'CO0465167P','','1040465167038','2026-06-09 17:32:05','ACTIVO'),
(2153,'CO0465167P','','1040465167039','2026-06-09 17:32:05','ACTIVO'),
(2154,'CO0465167P','','1040465167040','2026-06-09 17:32:05','ACTIVO'),
(2155,'CO0475969P','','1040475969034','2026-06-09 17:32:05','ACTIVO'),
(2156,'CO0475969P','','1040475969035','2026-06-09 17:32:05','ACTIVO'),
(2157,'CO0475969P','','1040475969036','2026-06-09 17:32:05','ACTIVO'),
(2158,'CO0475969P','','1040475969037','2026-06-09 17:32:05','ACTIVO'),
(2159,'CO0475969P','','1040475969038','2026-06-09 17:32:05','ACTIVO'),
(2160,'CO0475969P','','1040475969039','2026-06-09 17:32:05','ACTIVO'),
(2161,'CO0475969P','','1040475969040','2026-06-09 17:32:05','ACTIVO'),
(2162,'CO0475969P','','1040475969041','2026-06-09 17:32:05','ACTIVO'),
(2163,'CO0475969P','','1040475969042','2026-06-09 17:32:05','ACTIVO'),
(2164,'CO0475969P','','1040475969043','2026-06-09 17:32:05','ACTIVO'),
(2165,'CO0475969P','','1040475969044','2026-06-09 17:32:05','ACTIVO'),
(2166,'CO0475848P','','1040470480234','2026-06-09 17:32:05','ACTIVO'),
(2167,'CO0475848P','','1040470480235','2026-06-09 17:32:05','ACTIVO'),
(2168,'CO0475848P','','1040470480236','2026-06-09 17:32:05','ACTIVO'),
(2169,'CO0475848P','','1040470480237','2026-06-09 17:32:05','ACTIVO'),
(2170,'CO0475848P','','1040470480238','2026-06-09 17:32:05','ACTIVO'),
(2171,'CO0475848P','','1040470480239','2026-06-09 17:32:05','ACTIVO'),
(2172,'CO0475848P','','1040470480240','2026-06-09 17:32:05','ACTIVO'),
(2173,'CO0475848P','','1040470480241','2026-06-09 17:32:05','ACTIVO'),
(2174,'CO0475848P','','1040470480242','2026-06-09 17:32:05','ACTIVO'),
(2175,'CO0475848P','','1040470480243','2026-06-09 17:32:05','ACTIVO'),
(2176,'CO0475848P','','1040470480244','2026-06-09 17:32:05','ACTIVO'),
(2177,'CO0482240C','918','1040480400334','2026-06-09 17:32:05','ACTIVO'),
(2178,'CO0482240C','918','1040480400335','2026-06-09 17:32:05','ACTIVO'),
(2179,'CO0482240C','918','1040480400336','2026-06-09 17:32:05','ACTIVO'),
(2180,'CO0482240C','918','1040480400337','2026-06-09 17:32:05','ACTIVO'),
(2181,'CO0482240C','918','1040480400338','2026-06-09 17:32:05','ACTIVO'),
(2182,'CO0482240C','918','1040480400339','2026-06-09 17:32:05','ACTIVO'),
(2183,'CO0482240C','918','1040480400340','2026-06-09 17:32:05','ACTIVO'),
(2184,'CO0483140C','','1040480400234','2026-06-09 17:32:05','ACTIVO'),
(2185,'CO0483140C','','1040480400235','2026-06-09 17:32:05','ACTIVO'),
(2186,'CO0483140C','','1040480400236','2026-06-09 17:32:05','ACTIVO'),
(2187,'CO0483140C','','1040480400237','2026-06-09 17:32:05','ACTIVO'),
(2188,'CO0483140C','','1040480400238','2026-06-09 17:32:05','ACTIVO'),
(2189,'CO0483140C','','1040480400239','2026-06-09 17:32:05','ACTIVO'),
(2190,'CO0483140C','','1040480400240','2026-06-09 17:32:05','ACTIVO'),
(2191,'CO0493140C','','1040490400034','2026-06-09 17:32:05','ACTIVO'),
(2192,'CO0493140C','','1040490400035','2026-06-09 17:32:05','ACTIVO'),
(2193,'CO0493140C','','1040490400036','2026-06-09 17:32:05','ACTIVO'),
(2194,'CO0493140C','','1040490400037','2026-06-09 17:32:05','ACTIVO'),
(2195,'CO0493140C','','1040490400038','2026-06-09 17:32:05','ACTIVO'),
(2196,'CO0493140C','','1040490400039','2026-06-09 17:32:05','ACTIVO'),
(2197,'CO0493140C','','1040490400040','2026-06-09 17:32:05','ACTIVO'),
(2198,'CO0495440C','919','1040495440034','2026-06-09 17:32:05','ACTIVO'),
(2199,'CO0495440C','919','1040495440035','2026-06-09 17:32:05','ACTIVO'),
(2200,'CO0495440C','919','1040495440036','2026-06-09 17:32:05','ACTIVO'),
(2201,'CO0495440C','919','1040495440037','2026-06-09 17:32:05','ACTIVO'),
(2202,'CO0495440C','919','1040495440038','2026-06-09 17:32:05','ACTIVO'),
(2203,'CO0495440C','919','1040495440039','2026-06-09 17:32:05','ACTIVO'),
(2204,'CO0495440C','919','1040495440040','2026-06-09 17:32:05','ACTIVO'),
(2205,'CO0495240C','906','1040495240034','2026-06-09 17:32:05','ACTIVO'),
(2206,'CO0495240C','906','1040495240035','2026-06-09 17:32:05','ACTIVO'),
(2207,'CO0495240C','906','1040495240036','2026-06-09 17:32:05','ACTIVO'),
(2208,'CO0495240C','906','1040495240037','2026-06-09 17:32:05','ACTIVO'),
(2209,'CO0495240C','906','1040495240038','2026-06-09 17:32:05','ACTIVO'),
(2210,'CO0495240C','906','1040495240039','2026-06-09 17:32:05','ACTIVO'),
(2211,'CO0495240C','906','1040495240040','2026-06-09 17:32:05','ACTIVO'),
(2212,'CO0495240C','906','1040495240041','2026-06-09 17:32:05','ACTIVO'),
(2213,'CO0505267P','','1040505267034','2026-06-09 17:32:05','ACTIVO'),
(2214,'CO0505267P','','1040505267035','2026-06-09 17:32:05','ACTIVO'),
(2215,'CO0505267P','','1040505267036','2026-06-09 17:32:05','ACTIVO'),
(2216,'CO0505267P','','1040505267037','2026-06-09 17:32:05','ACTIVO'),
(2217,'CO0505267P','','1040505267038','2026-06-09 17:32:05','ACTIVO'),
(2218,'CO0505267P','','1040505267039','2026-06-09 17:32:05','ACTIVO'),
(2219,'CO0505267P','','1040505267040','2026-06-09 17:32:05','ACTIVO'),
(2220,'CO0512167P','945','1040510670136','2026-06-09 17:32:05','ACTIVO'),
(2221,'CO0512167P','945','1040510670137','2026-06-09 17:32:05','ACTIVO'),
(2222,'CO0512167P','945','1040510670138','2026-06-09 17:32:05','ACTIVO'),
(2223,'CO0512167P','945','1040510670139','2026-06-09 17:32:05','ACTIVO'),
(2224,'CO0512167P','945','1040510670140','2026-06-09 17:32:05','ACTIVO'),
(2225,'CO0512167P','945','1040510670141','2026-06-09 17:32:05','ACTIVO'),
(2226,'CO0512167P','945','1040510670142','2026-06-09 17:32:05','ACTIVO'),
(2227,'CO0512167P','945','1040510670143','2026-06-09 17:32:05','ACTIVO'),
(2228,'CO0512167P','945','1040510670144','2026-06-09 17:32:05','ACTIVO'),
(2229,'CO0512167P','945','1040510670145','2026-06-09 17:32:05','ACTIVO'),
(2230,'CO0512167P','945','1040510670146','2026-06-09 17:32:05','ACTIVO'),
(2231,'CO0513167P','','1040510670236','2026-06-09 17:32:05','ACTIVO'),
(2232,'CO0513167P','','1040510670237','2026-06-09 17:32:05','ACTIVO'),
(2233,'CO0513167P','','1040510670238','2026-06-09 17:32:05','ACTIVO'),
(2234,'CO0513167P','','1040510670239','2026-06-09 17:32:05','ACTIVO'),
(2235,'CO0513167P','','1040510670240','2026-06-09 17:32:05','ACTIVO'),
(2236,'CO0513167P','','1040510670241','2026-06-09 17:32:05','ACTIVO'),
(2237,'CO0513167P','','1040510670242','2026-06-09 17:32:05','ACTIVO'),
(2238,'CO0513167P','','1040510670243','2026-06-09 17:32:05','ACTIVO'),
(2239,'CO0513167P','','1040510670244','2026-06-09 17:32:05','ACTIVO'),
(2240,'CO0513167P','','1040510670245','2026-06-09 17:32:05','ACTIVO'),
(2241,'CO0512467P','','1040510671036','2026-06-09 17:32:05','ACTIVO'),
(2242,'CO0512467P','','1040510671037','2026-06-09 17:32:05','ACTIVO'),
(2243,'CO0512467P','','1040510671038','2026-06-09 17:32:05','ACTIVO'),
(2244,'CO0512467P','','1040510671039','2026-06-09 17:32:05','ACTIVO'),
(2245,'CO0512467P','','1040510671040','2026-06-09 17:32:05','ACTIVO'),
(2246,'CO0512467P','','1040510671041','2026-06-09 17:32:05','ACTIVO'),
(2247,'CO0512467P','','1040510671042','2026-06-09 17:32:05','ACTIVO'),
(2248,'CO0512467P','','1040510671043','2026-06-09 17:32:05','ACTIVO'),
(2249,'CO0512467P','','1040510671044','2026-06-09 17:32:05','ACTIVO'),
(2250,'CO0512467P','','1040510671045','2026-06-09 17:32:05','ACTIVO'),
(2251,'CO0525267P','909','1040525267036','2026-06-09 17:32:05','ACTIVO'),
(2252,'CO0525267P','909','1040525267037','2026-06-09 17:32:05','ACTIVO'),
(2253,'CO0525267P','909','1040525267038','2026-06-09 17:32:05','ACTIVO'),
(2254,'CO0525267P','909','1040525267039','2026-06-09 17:32:05','ACTIVO'),
(2255,'CO0525267P','909','1040525267040','2026-06-09 17:32:05','ACTIVO'),
(2256,'CO0525267P','909','1040525267041','2026-06-09 17:32:05','ACTIVO'),
(2257,'CO0525267P','909','1040525267042','2026-06-09 17:32:05','ACTIVO'),
(2258,'CO0525267P','909','1040525267043','2026-06-09 17:32:05','ACTIVO'),
(2259,'CO0525267P','909','1040525267044','2026-06-09 17:32:05','ACTIVO'),
(2260,'CO0525267P','909','1040525267045','2026-06-09 17:32:05','ACTIVO'),
(2261,'CO0537367P','940','1040537367036','2026-06-09 17:32:05','ACTIVO'),
(2262,'CO0537367P','940','1040537367037','2026-06-09 17:32:05','ACTIVO'),
(2263,'CO0537367P','940','1040537367038','2026-06-09 17:32:05','ACTIVO'),
(2264,'CO0537367P','940','1040537367039','2026-06-09 17:32:05','ACTIVO'),
(2265,'CO0537367P','940','1040537367040','2026-06-09 17:32:05','ACTIVO'),
(2266,'CO0537367P','940','1040537367041','2026-06-09 17:32:05','ACTIVO'),
(2267,'CO0537367P','940','1040537367042','2026-06-09 17:32:05','ACTIVO'),
(2268,'CO0537367P','940','1040537367043','2026-06-09 17:32:05','ACTIVO'),
(2269,'CO0537367P','940','1040537367044','2026-06-09 17:32:05','ACTIVO'),
(2270,'CO0537367P','940','1040537367045','2026-06-09 17:32:05','ACTIVO'),
(2271,'CO0547465P','','1040540650333','2026-06-09 17:32:05','ACTIVO'),
(2272,'CO0547465P','','1040540650334','2026-06-09 17:32:05','ACTIVO'),
(2273,'CO0547465P','','1040540650335','2026-06-09 17:32:05','ACTIVO'),
(2274,'CO0547465P','','1040540650336','2026-06-09 17:32:05','ACTIVO'),
(2275,'CO0547465P','','1040540650337','2026-06-09 17:32:05','ACTIVO'),
(2276,'CO0547465P','','1040540650338','2026-06-09 17:32:05','ACTIVO'),
(2277,'CO0547465P','','1040540650339','2026-06-09 17:32:05','ACTIVO'),
(2278,'CO0547465P','','1040540650340','2026-06-09 17:32:05','ACTIVO'),
(2279,'CO0547465P','','1040540650341','2026-06-09 17:32:05','ACTIVO'),
(2280,'CO0547465P','','1040540650342','2026-06-09 17:32:05','ACTIVO'),
(2281,'CO0547465P','','1040540650343','2026-06-09 17:32:05','ACTIVO'),
(2282,'CO0552867P','856','1040550671034','2026-06-09 17:32:05','ACTIVO'),
(2283,'CO0552867P','856','1040550671035','2026-06-09 17:32:05','ACTIVO'),
(2284,'CO0552867P','856','1040550671036','2026-06-09 17:32:05','ACTIVO'),
(2285,'CO0552867P','856','1040550671037','2026-06-09 17:32:05','ACTIVO'),
(2286,'CO0552867P','856','1040550671038','2026-06-09 17:32:05','ACTIVO'),
(2287,'CO0552867P','856','1040550671039','2026-06-09 17:32:05','ACTIVO'),
(2288,'CO0552867P','856','1040550671040','2026-06-09 17:32:05','ACTIVO'),
(2289,'CO0561965C','','1040560651038','2026-06-09 17:32:05','ACTIVO'),
(2290,'CO0561965C','','1040560651039','2026-06-09 17:32:05','ACTIVO'),
(2291,'CO0561965C','','1040560651040','2026-06-09 17:32:05','ACTIVO'),
(2292,'CO0561965C','','1040560651041','2026-06-09 17:32:05','ACTIVO'),
(2293,'CO0561965C','','1040560651042','2026-06-09 17:32:05','ACTIVO'),
(2294,'CO0561965C','','1040560651043','2026-06-09 17:32:05','ACTIVO'),
(2295,'CO0562065C','','1040560650238','2026-06-09 17:32:05','ACTIVO'),
(2296,'CO0562065C','','1040560650239','2026-06-09 17:32:05','ACTIVO'),
(2297,'CO0562065C','','1040560650240','2026-06-09 17:32:05','ACTIVO'),
(2298,'CO0562065C','','1040560650241','2026-06-09 17:32:05','ACTIVO'),
(2299,'CO0562065C','','1040560650242','2026-06-09 17:32:05','ACTIVO'),
(2300,'CO0562065C','','1040560650243','2026-06-09 17:32:05','ACTIVO'),
(2301,'CO0567565C','','1040560650338','2026-06-09 17:32:05','ACTIVO'),
(2302,'CO0567565C','','1040560650339','2026-06-09 17:32:05','ACTIVO'),
(2303,'CO0567565C','','1040560650340','2026-06-09 17:32:05','ACTIVO'),
(2304,'CO0567565C','','1040560650341','2026-06-09 17:32:05','ACTIVO'),
(2305,'CO0567565C','','1040560650342','2026-06-09 17:32:05','ACTIVO'),
(2306,'CO0567565C','','1040560650343','2026-06-09 17:32:05','ACTIVO'),
(2307,'CO0575467R','859','1040575467033','2026-06-09 17:32:05','ACTIVO'),
(2308,'CO0575467R','859','1040575467034','2026-06-09 17:32:05','ACTIVO'),
(2309,'CO0575467R','859','1040575467035','2026-06-09 17:32:05','ACTIVO'),
(2310,'CO0575467R','859','1040575467036','2026-06-09 17:32:05','ACTIVO'),
(2311,'CO0575467R','859','1040575467037','2026-06-09 17:32:05','ACTIVO'),
(2312,'CO0575467R','859','1040575467038','2026-06-09 17:32:05','ACTIVO'),
(2313,'CO0575467R','859','1040575467039','2026-06-09 17:32:05','ACTIVO'),
(2314,'CO0575467R','859','1040575467040','2026-06-09 17:32:05','ACTIVO'),
(2315,'CO0575467R','859','1040575467041','2026-06-09 17:32:05','ACTIVO'),
(2316,'CO0575467R','859','1040575467042','2026-06-09 17:32:05','ACTIVO'),
(2317,'CO0575467R','859','1040575467043','2026-06-09 17:32:05','ACTIVO'),
(2318,'CO0587667P','','1040580670233','2026-06-09 17:32:05','ACTIVO'),
(2319,'CO0587667P','','1040580670234','2026-06-09 17:32:05','ACTIVO'),
(2320,'CO0587667P','','1040580670235','2026-06-09 17:32:05','ACTIVO'),
(2321,'CO0587667P','','1040580670236','2026-06-09 17:32:05','ACTIVO'),
(2322,'CO0587667P','','1040580670237','2026-06-09 17:32:05','ACTIVO'),
(2323,'CO0587667P','','1040580670238','2026-06-09 17:32:05','ACTIVO'),
(2324,'CO0587667P','','1040580670239','2026-06-09 17:32:05','ACTIVO'),
(2325,'CO0587667P','','1040580670240','2026-06-09 17:32:05','ACTIVO'),
(2326,'CO0587667P','','1040580670241','2026-06-09 17:32:05','ACTIVO'),
(2327,'CO0587667P','','1040580670242','2026-06-09 17:32:05','ACTIVO'),
(2328,'CO0587667P','','1040580670243','2026-06-09 17:32:05','ACTIVO'),
(2329,'CO0595267P','987','1040595267033','2026-06-09 17:32:05','ACTIVO'),
(2330,'CO0595267P','987','1040595267034','2026-06-09 17:32:05','ACTIVO'),
(2331,'CO0595267P','987','1040595267035','2026-06-09 17:32:05','ACTIVO'),
(2332,'CO0595267P','987','1040595267036','2026-06-09 17:32:05','ACTIVO'),
(2333,'CO0595267P','987','1040595267037','2026-06-09 17:32:05','ACTIVO'),
(2334,'CO0595267P','987','1040595267038','2026-06-09 17:32:05','ACTIVO'),
(2335,'CO0595267P','987','1040595267039','2026-06-09 17:32:05','ACTIVO'),
(2336,'CO0595267P','987','1040595267040','2026-06-09 17:32:05','ACTIVO'),
(2337,'CO0595267P','987','1040595267041','2026-06-09 17:32:05','ACTIVO'),
(2338,'CO0605267V','858','1040600670225','2026-06-09 17:32:05','ACTIVO'),
(2339,'CO0605267V','858','1040600670226','2026-06-09 17:32:05','ACTIVO'),
(2340,'CO0605267V','858','1040600670227','2026-06-09 17:32:05','ACTIVO'),
(2341,'CO0605267V','858','1040600670228','2026-06-09 17:32:05','ACTIVO'),
(2342,'CO0605267V','858','1040600670229','2026-06-09 17:32:05','ACTIVO'),
(2343,'CO0605267V','858','1040600670230','2026-06-09 17:32:05','ACTIVO'),
(2344,'CO0605267V','858','1040600670231','2026-06-09 17:32:05','ACTIVO'),
(2345,'CO0605267V','858','1040600670232','2026-06-09 17:32:05','ACTIVO'),
(2346,'CO0605267V','858','1040600670233','2026-06-09 17:32:05','ACTIVO'),
(2347,'CO0605267V','858','1040600670234','2026-06-09 17:32:05','ACTIVO'),
(2348,'CO0605267V','858','1040600670235','2026-06-09 17:32:05','ACTIVO'),
(2349,'CO0605267V','858','1040600670236','2026-06-09 17:32:05','ACTIVO'),
(2350,'CO0605267V','858','1040600670237','2026-06-09 17:32:05','ACTIVO'),
(2351,'CO0605267V','858','1040600670238','2026-06-09 17:32:05','ACTIVO'),
(2352,'CO0605267V','858','1040600670239','2026-06-09 17:32:05','ACTIVO'),
(2353,'CO0605267V','858','1040600670240','2026-06-09 17:32:05','ACTIVO'),
(2354,'CO0605267V','858','1040600670241','2026-06-09 17:32:05','ACTIVO'),
(2355,'CO0605267V','858','1040600670242','2026-06-09 17:32:05','ACTIVO'),
(2356,'CO0605267V','858','1040600670243','2026-06-09 17:32:05','ACTIVO'),
(2357,'CO0605467V','','1040600670125','2026-06-09 17:32:05','ACTIVO'),
(2358,'CO0605467V','','1040600670126','2026-06-09 17:32:05','ACTIVO'),
(2359,'CO0605467V','','1040600670127','2026-06-09 17:32:05','ACTIVO'),
(2360,'CO0605467V','','1040600670128','2026-06-09 17:32:05','ACTIVO'),
(2361,'CO0605467V','','1040600670129','2026-06-09 17:32:05','ACTIVO'),
(2362,'CO0605467V','','1040600670130','2026-06-09 17:32:05','ACTIVO'),
(2363,'CO0605467V','','1040600670131','2026-06-09 17:32:05','ACTIVO'),
(2364,'CO0605467V','','1040600670132','2026-06-09 17:32:05','ACTIVO'),
(2365,'CO0605467V','','1040600670133','2026-06-09 17:32:05','ACTIVO'),
(2366,'CO0605467V','','1040600670134','2026-06-09 17:32:05','ACTIVO'),
(2367,'CO0605467V','','1040600670135','2026-06-09 17:32:05','ACTIVO'),
(2368,'CO0605467V','','1040600670136','2026-06-09 17:32:05','ACTIVO'),
(2369,'CO0605467V','','1040600670137','2026-06-09 17:32:05','ACTIVO'),
(2370,'CO0605467V','','1040600670138','2026-06-09 17:32:05','ACTIVO'),
(2371,'CO0605467V','','1040600670139','2026-06-09 17:32:05','ACTIVO'),
(2372,'CO0605467V','','1040600670140','2026-06-09 17:32:05','ACTIVO'),
(2373,'CO0605467V','','1040600670141','2026-06-09 17:32:05','ACTIVO'),
(2374,'CO0605467V','','1040600670142','2026-06-09 17:32:05','ACTIVO'),
(2375,'CO0605467V','','1040600670143','2026-06-09 17:32:05','ACTIVO'),
(2376,'CO0615267P','','1040610670225','2026-06-09 17:32:05','ACTIVO'),
(2377,'CO0615267P','','1040610670226','2026-06-09 17:32:05','ACTIVO'),
(2378,'CO0615267P','','1040610670227','2026-06-09 17:32:05','ACTIVO'),
(2379,'CO0615267P','','1040610670228','2026-06-09 17:32:05','ACTIVO'),
(2380,'CO0615267P','','1040610670229','2026-06-09 17:32:05','ACTIVO'),
(2381,'CO0615267P','','1040610670230','2026-06-09 17:32:05','ACTIVO'),
(2382,'CO0615267P','','1040610670231','2026-06-09 17:32:05','ACTIVO'),
(2383,'CO0615267P','','1040610670232','2026-06-09 17:32:05','ACTIVO'),
(2384,'CO0615267P','','1040610670233','2026-06-09 17:32:05','ACTIVO'),
(2385,'CO0615267P','','1040610670234','2026-06-09 17:32:05','ACTIVO'),
(2386,'CO0615267P','','1040610670235','2026-06-09 17:32:05','ACTIVO'),
(2387,'CO0615267P','','1040610670236','2026-06-09 17:32:05','ACTIVO'),
(2388,'CO0615267P','','1040610670237','2026-06-09 17:32:05','ACTIVO'),
(2389,'CO0615267P','','1040610670238','2026-06-09 17:32:05','ACTIVO'),
(2390,'CO0615267P','','1040610670239','2026-06-09 17:32:05','ACTIVO'),
(2391,'CO0615267P','','1040610670240','2026-06-09 17:32:05','ACTIVO'),
(2392,'CO0615267P','','1040610670241','2026-06-09 17:32:05','ACTIVO'),
(2393,'CO0615267P','','1040610670242','2026-06-09 17:32:05','ACTIVO'),
(2394,'CO0615267P','','1040610670243','2026-06-09 17:32:05','ACTIVO'),
(2395,'CO0637840U','','1040630402636','2026-06-09 17:32:05','ACTIVO'),
(2396,'CO0637840U','','1040630402637','2026-06-09 17:32:05','ACTIVO'),
(2397,'CO0637840U','','1040630402638','2026-06-09 17:32:05','ACTIVO'),
(2398,'CO0637840U','','1040630402639','2026-06-09 17:32:05','ACTIVO'),
(2399,'CO0637840U','','1040630402640','2026-06-09 17:32:05','ACTIVO'),
(2400,'CO0637840U','','1040630402641','2026-06-09 17:32:05','ACTIVO'),
(2401,'CO0637840U','','1040630402642','2026-06-09 17:32:05','ACTIVO'),
(2402,'CO0637840U','','1040630402643','2026-06-09 17:32:05','ACTIVO'),
(2403,'CO0637840U','','1040630402644','2026-06-09 17:32:05','ACTIVO'),
(2404,'CO0637840U','','1040630402645','2026-06-09 17:32:05','ACTIVO'),
(2405,'CO0643167P','','1040640670236','2026-06-09 17:32:05','ACTIVO'),
(2406,'CO0643167P','','1040640670237','2026-06-09 17:32:05','ACTIVO'),
(2407,'CO0643167P','','1040640670238','2026-06-09 17:32:05','ACTIVO'),
(2408,'CO0643167P','','1040640670239','2026-06-09 17:32:05','ACTIVO'),
(2409,'CO0643167P','','1040640670240','2026-06-09 17:32:05','ACTIVO'),
(2410,'CO0643167P','','1040640670241','2026-06-09 17:32:05','ACTIVO'),
(2411,'CO0643167P','','1040640670242','2026-06-09 17:32:05','ACTIVO'),
(2412,'CO0643167P','','1040640670243','2026-06-09 17:32:05','ACTIVO'),
(2413,'CO0643167P','','1040640670244','2026-06-09 17:32:05','ACTIVO'),
(2414,'CO0643167P','','1040640670245','2026-06-09 17:32:05','ACTIVO'),
(2415,'CO0655267P','','1040650670236','2026-06-09 17:32:05','ACTIVO'),
(2416,'CO0655267P','','1040650670237','2026-06-09 17:32:05','ACTIVO'),
(2417,'CO0655267P','','1040650670238','2026-06-09 17:32:05','ACTIVO'),
(2418,'CO0655267P','','1040650670239','2026-06-09 17:32:05','ACTIVO'),
(2419,'CO0655267P','','1040650670240','2026-06-09 17:32:05','ACTIVO'),
(2420,'CO0655267P','','1040650670241','2026-06-09 17:32:05','ACTIVO'),
(2421,'CO0655267P','','1040650670242','2026-06-09 17:32:05','ACTIVO'),
(2422,'CO0655267P','','1040650670243','2026-06-09 17:32:05','ACTIVO'),
(2423,'CO0655267P','','1040650670244','2026-06-09 17:32:05','ACTIVO'),
(2424,'CO0665467P','','1040660670136','2026-06-09 17:32:05','ACTIVO'),
(2425,'CO0665467P','','1040660670137','2026-06-09 17:32:05','ACTIVO'),
(2426,'CO0665467P','','1040660670138','2026-06-09 17:32:05','ACTIVO'),
(2427,'CO0665467P','','1040660670139','2026-06-09 17:32:05','ACTIVO'),
(2428,'CO0665467P','','1040660670140','2026-06-09 17:32:05','ACTIVO'),
(2429,'CO0665467P','','1040660670141','2026-06-09 17:32:05','ACTIVO'),
(2430,'CO0665467P','','1040660670142','2026-06-09 17:32:05','ACTIVO'),
(2431,'CO0665467P','','1040660670143','2026-06-09 17:32:05','ACTIVO'),
(2432,'CO0665467P','','1040660670144','2026-06-09 17:32:05','ACTIVO'),
(2433,'CO0673165P','','1040673165038','2026-06-09 17:32:05','ACTIVO'),
(2434,'CO0673165P','','1040673165039','2026-06-09 17:32:05','ACTIVO'),
(2435,'CO0673165P','','1040673165040','2026-06-09 17:32:05','ACTIVO'),
(2436,'CO0673165P','','1040673165041','2026-06-09 17:32:05','ACTIVO'),
(2437,'CO0673165P','','1040673165042','2026-06-09 17:32:05','ACTIVO'),
(2438,'CO0673165P','','1040673165043','2026-06-09 17:32:05','ACTIVO'),
(2439,'CO0685265P','','1040685265038','2026-06-09 17:32:05','ACTIVO'),
(2440,'CO0685265P','','1040685265039','2026-06-09 17:32:05','ACTIVO'),
(2441,'CO0685265P','','1040685265040','2026-06-09 17:32:05','ACTIVO'),
(2442,'CO0685265P','','1040685265041','2026-06-09 17:32:05','ACTIVO'),
(2443,'CO0685265P','','1040685265042','2026-06-09 17:32:05','ACTIVO'),
(2444,'CO0685265P','','1040685265043','2026-06-09 17:32:05','ACTIVO'),
(2445,'CO0695267P','','1040690670234','2026-06-09 17:32:05','ACTIVO'),
(2446,'CO0695267P','','1040690670235','2026-06-09 17:32:05','ACTIVO'),
(2447,'CO0695267P','','1040690670236','2026-06-09 17:32:05','ACTIVO'),
(2448,'CO0695267P','','1040690670237','2026-06-09 17:32:05','ACTIVO'),
(2449,'CO0695267P','','1040690670238','2026-06-09 17:32:05','ACTIVO'),
(2450,'CO0695267P','','1040690670239','2026-06-09 17:32:05','ACTIVO'),
(2451,'CO0695267P','','1040690670240','2026-06-09 17:32:05','ACTIVO'),
(2452,'CO0706767P','','1040700670236','2026-06-09 17:32:05','ACTIVO'),
(2453,'CO0706767P','','1040700670237','2026-06-09 17:32:05','ACTIVO'),
(2454,'CO0706767P','','1040700670238','2026-06-09 17:32:05','ACTIVO'),
(2455,'CO0706767P','','1040700670239','2026-06-09 17:32:05','ACTIVO'),
(2456,'CO0706767P','','1040700670240','2026-06-09 17:32:05','ACTIVO'),
(2457,'CO0706767P','','1040700670241','2026-06-09 17:32:05','ACTIVO'),
(2458,'CO0706767P','','1040700670242','2026-06-09 17:32:05','ACTIVO'),
(2459,'CO0706767P','','1040700670243','2026-06-09 17:32:05','ACTIVO'),
(2460,'CO0706767P','','1040700670244','2026-06-09 17:32:05','ACTIVO'),
(2461,'CO0706767P','','1040700670245','2026-06-09 17:32:05','ACTIVO'),
(2462,'CO0706767P','','1040700670246','2026-06-09 17:32:05','ACTIVO'),
(2463,'CO0716167P','','1040710670235','2026-06-09 17:32:05','ACTIVO'),
(2464,'CO0716167P','','1040710670236','2026-06-09 17:32:05','ACTIVO'),
(2465,'CO0716167P','','1040710670237','2026-06-09 17:32:05','ACTIVO'),
(2466,'CO0716167P','','1040710670238','2026-06-09 17:32:05','ACTIVO'),
(2467,'CO0716167P','','1040710670239','2026-06-09 17:32:05','ACTIVO'),
(2468,'CO0716167P','','1040710670240','2026-06-09 17:32:05','ACTIVO'),
(2469,'CO0716167P','','1040710670241','2026-06-09 17:32:05','ACTIVO'),
(2470,'CO0716167P','','1040710670242','2026-06-09 17:32:05','ACTIVO'),
(2471,'CO0716167P','','1040710670243','2026-06-09 17:32:05','ACTIVO'),
(2472,'CO0716167P','','1040710670244','2026-06-09 17:32:05','ACTIVO'),
(2473,'CO0716167P','','1040710670245','2026-06-09 17:32:05','ACTIVO'),
(2474,'CO0725065P','','1040720650233','2026-06-09 17:32:05','ACTIVO'),
(2475,'CO0725065P','','1040720650234','2026-06-09 17:32:05','ACTIVO'),
(2476,'CO0725065P','','1040720650235','2026-06-09 17:32:05','ACTIVO'),
(2477,'CO0725065P','','1040720650236','2026-06-09 17:32:05','ACTIVO'),
(2478,'CO0725065P','','1040720650237','2026-06-09 17:32:05','ACTIVO'),
(2479,'CO0725065P','','1040720650238','2026-06-09 17:32:05','ACTIVO'),
(2480,'CO0725065P','','1040720650239','2026-06-09 17:32:05','ACTIVO'),
(2481,'CO0725065P','','1040720650240','2026-06-09 17:32:05','ACTIVO'),
(2482,'CO0725065P','','1040720650241','2026-06-09 17:32:05','ACTIVO'),
(2483,'CO0725065P','','1040720650242','2026-06-09 17:32:05','ACTIVO'),
(2484,'CO0725065P','','1040720650243','2026-06-09 17:32:05','ACTIVO'),
(2485,'CO0725065P','','1040720650244','2026-06-09 17:32:05','ACTIVO'),
(2486,'CO0725065P','','1040720650245','2026-06-09 17:32:05','ACTIVO'),
(2487,'CO0736167P','','1040730670234','2026-06-09 17:32:05','ACTIVO'),
(2488,'CO0736167P','','1040730670235','2026-06-09 17:32:05','ACTIVO'),
(2489,'CO0736167P','','1040730670236','2026-06-09 17:32:05','ACTIVO'),
(2490,'CO0736167P','','1040730670237','2026-06-09 17:32:05','ACTIVO'),
(2491,'CO0736167P','','1040730670238','2026-06-09 17:32:05','ACTIVO'),
(2492,'CO0736167P','','1040730670239','2026-06-09 17:32:05','ACTIVO'),
(2493,'CO0736167P','','1040730670240','2026-06-09 17:32:05','ACTIVO'),
(2494,'CO0736167P','','1040730670241','2026-06-09 17:32:05','ACTIVO'),
(2495,'CO0736167P','','1040730670242','2026-06-09 17:32:05','ACTIVO'),
(2496,'CO0736167P','','1040730670243','2026-06-09 17:32:05','ACTIVO'),
(2497,'CO0736167P','','1040730670244','2026-06-09 17:32:05','ACTIVO'),
(2498,'PUO161102U','','PUO161102U34','2026-06-09 17:32:05','ACTIVO'),
(2499,'PUO161102U','','PUO161102U36','2026-06-09 17:32:05','ACTIVO'),
(2500,'PUO161102U','','PUO161102U38','2026-06-09 17:32:05','ACTIVO'),
(2501,'PUO161102U','','PUO161102U40','2026-06-09 17:32:05','ACTIVO'),
(2502,'PUO161102U','','PUO161102U42','2026-06-09 17:32:05','ACTIVO'),
(2503,'PUO161102U','','PUO161102U44','2026-06-09 17:32:05','ACTIVO'),
(2504,'PUO210101U','','PUO210101U34','2026-06-09 17:32:05','ACTIVO'),
(2505,'PUO210101U','','PUO210101U36','2026-06-09 17:32:05','ACTIVO'),
(2506,'PUO210101U','','PUO210101U38','2026-06-09 17:32:05','ACTIVO'),
(2507,'PUO210101U','','PUO210101U40','2026-06-09 17:32:05','ACTIVO'),
(2508,'PUO210101U','','PUO210101U42','2026-06-09 17:32:05','ACTIVO'),
(2509,'PUO210101U','','PUO210101U44','2026-06-09 17:32:05','ACTIVO'),
(2510,'PUO210103U','','PUO210103U34','2026-06-09 17:32:05','ACTIVO'),
(2511,'PUO210103U','','PUO210103U36','2026-06-09 17:32:05','ACTIVO'),
(2512,'PUO210103U','','PUO210103U38','2026-06-09 17:32:05','ACTIVO'),
(2513,'PUO210103U','','PUO210103U40','2026-06-09 17:32:05','ACTIVO'),
(2514,'PUO210103U','','PUO210103U42','2026-06-09 17:32:05','ACTIVO'),
(2515,'PUO210103U','','PUO210103U44','2026-06-09 17:32:05','ACTIVO'),
(2516,'PUO210104U','','PUO210104U34','2026-06-09 17:32:05','ACTIVO'),
(2517,'PUO210104U','','PUO210104U36','2026-06-09 17:32:05','ACTIVO'),
(2518,'PUO210104U','','PUO210104U38','2026-06-09 17:32:05','ACTIVO'),
(2519,'PUO210104U','','PUO210104U40','2026-06-09 17:32:05','ACTIVO'),
(2520,'PUO210104U','','PUO210104U42','2026-06-09 17:32:05','ACTIVO'),
(2521,'PUO210104U','','PUO210104U44','2026-06-09 17:32:05','ACTIVO'),
(2522,'PUO160103U','','PUO160103U34','2026-06-09 17:32:05','ACTIVO'),
(2523,'PUO160103U','','PUO160103U36','2026-06-09 17:32:05','ACTIVO'),
(2524,'PUO160103U','','PUO160103U38','2026-06-09 17:32:05','ACTIVO'),
(2525,'PUO160103U','','PUO160103U40','2026-06-09 17:32:05','ACTIVO'),
(2526,'PUO160103U','','PUO160103U42','2026-06-09 17:32:05','ACTIVO'),
(2527,'PUO160103U','','PUO160103U44','2026-06-09 17:32:05','ACTIVO'),
(2528,'PUO160104U','','PUO160104U34','2026-06-09 17:32:05','ACTIVO'),
(2529,'PUO160104U','','PUO160104U36','2026-06-09 17:32:05','ACTIVO'),
(2530,'PUO160104U','','PUO160104U38','2026-06-09 17:32:05','ACTIVO'),
(2531,'PUO160104U','','PUO160104U40','2026-06-09 17:32:05','ACTIVO'),
(2532,'PUO160104U','','PUO160104U42','2026-06-09 17:32:05','ACTIVO'),
(2533,'PUO160104U','','PUO160104U44','2026-06-09 17:32:05','ACTIVO'),
(2534,'PUO160101U','','PUO160101U34','2026-06-09 17:32:05','ACTIVO'),
(2535,'PUO160101U','','PUO160101U36','2026-06-09 17:32:05','ACTIVO'),
(2536,'PUO160101U','','PUO160101U38','2026-06-09 17:32:05','ACTIVO'),
(2537,'PUO160101U','','PUO160101U40','2026-06-09 17:32:05','ACTIVO'),
(2538,'PUO160101U','','PUO160101U42','2026-06-09 17:32:05','ACTIVO'),
(2539,'PUO160101U','','PUO160101U44','2026-06-09 17:32:05','ACTIVO'),
(2540,'PUO140103U','','PUO140103U34','2026-06-09 17:32:05','ACTIVO'),
(2541,'PUO140103U','','PUO140103U36','2026-06-09 17:32:05','ACTIVO'),
(2542,'PUO140103U','','PUO140103U38','2026-06-09 17:32:05','ACTIVO'),
(2543,'PUO140103U','','PUO140103U40','2026-06-09 17:32:05','ACTIVO'),
(2544,'PUO140103U','','PUO140103U42','2026-06-09 17:32:05','ACTIVO'),
(2545,'PUO140103U','','PUO140103U44','2026-06-09 17:32:05','ACTIVO'),
(2546,'PUO140104U','','PUO140104U34','2026-06-09 17:32:05','ACTIVO'),
(2547,'PUO140104U','','PUO140104U36','2026-06-09 17:32:05','ACTIVO'),
(2548,'PUO140104U','','PUO140104U38','2026-06-09 17:32:05','ACTIVO'),
(2549,'PUO140104U','','PUO140104U40','2026-06-09 17:32:05','ACTIVO'),
(2550,'PUO140104U','','PUO140104U42','2026-06-09 17:32:05','ACTIVO'),
(2551,'PUO140104U','','PUO140104U44','2026-06-09 17:32:05','ACTIVO'),
(2552,'PUO140101U','','PUO140101U34','2026-06-09 17:32:05','ACTIVO'),
(2553,'PUO140101U','','PUO140101U36','2026-06-09 17:32:05','ACTIVO'),
(2554,'PUO140101U','','PUO140101U38','2026-06-09 17:32:05','ACTIVO'),
(2555,'PUO140101U','','PUO140101U40','2026-06-09 17:32:05','ACTIVO'),
(2556,'PUO140101U','','PUO140101U42','2026-06-09 17:32:05','ACTIVO'),
(2557,'PUO140101U','','PUO140101U44','2026-06-09 17:32:05','ACTIVO'),
(2558,'PUP220117H','','PUP220117H28','2026-06-09 17:32:05','ACTIVO'),
(2559,'PUP220117H','','PUP220117H30','2026-06-09 17:32:05','ACTIVO'),
(2560,'PUP220117H','','PUP220117H32','2026-06-09 17:32:05','ACTIVO'),
(2561,'PUP220117H','','PUP220117H34','2026-06-09 17:32:05','ACTIVO'),
(2562,'PUP220117H','','PUP220117H36','2026-06-09 17:32:05','ACTIVO'),
(2563,'PUP220117H','','PUP220117H38','2026-06-09 17:32:05','ACTIVO'),
(2564,'PUP220117H','','PUP220117H40','2026-06-09 17:32:05','ACTIVO'),
(2565,'PUP220117H','','PUP220117H42','2026-06-09 17:32:05','ACTIVO'),
(2566,'PUP220117H','','PUP220117H44','2026-06-09 17:32:05','ACTIVO'),
(2567,'PUP220103H','','PUP220103H28','2026-06-09 17:32:05','ACTIVO'),
(2568,'PUP220103H','','PUP220103H30','2026-06-09 17:32:05','ACTIVO'),
(2569,'PUP220103H','','PUP220103H32','2026-06-09 17:32:05','ACTIVO'),
(2570,'PUP220103H','','PUP220103H34','2026-06-09 17:32:05','ACTIVO'),
(2571,'PUP220103H','','PUP220103H36','2026-06-09 17:32:05','ACTIVO'),
(2572,'PUP220103H','','PUP220103H38','2026-06-09 17:32:05','ACTIVO'),
(2573,'PUP220103H','','PUP220103H40','2026-06-09 17:32:05','ACTIVO'),
(2574,'PUP220103H','','PUP220103H42','2026-06-09 17:32:05','ACTIVO'),
(2575,'PUP220103H','','PUP220103H44','2026-06-09 17:32:05','ACTIVO'),
(2576,'PUP220101H','','PUP220101H28','2026-06-09 17:32:05','ACTIVO'),
(2577,'PUP220101H','','PUP220101H30','2026-06-09 17:32:05','ACTIVO'),
(2578,'PUP220101H','','PUP220101H32','2026-06-09 17:32:05','ACTIVO'),
(2579,'PUP220101H','','PUP220101H34','2026-06-09 17:32:05','ACTIVO'),
(2580,'PUP220101H','','PUP220101H36','2026-06-09 17:32:05','ACTIVO'),
(2581,'PUP220101H','','PUP220101H38','2026-06-09 17:32:05','ACTIVO'),
(2582,'PUP220101H','','PUP220101H40','2026-06-09 17:32:05','ACTIVO'),
(2583,'PUP220101H','','PUP220101H42','2026-06-09 17:32:05','ACTIVO'),
(2584,'PUP220101H','','PUP220101H44','2026-06-09 17:32:05','ACTIVO'),
(2585,'PUP220112H','','PUP220112H28','2026-06-09 17:32:05','ACTIVO'),
(2586,'PUP220112H','','PUP220112H30','2026-06-09 17:32:05','ACTIVO'),
(2587,'PUP220112H','','PUP220112H32','2026-06-09 17:32:05','ACTIVO'),
(2588,'PUP220112H','','PUP220112H34','2026-06-09 17:32:05','ACTIVO'),
(2589,'PUP220112H','','PUP220112H36','2026-06-09 17:32:05','ACTIVO'),
(2590,'PUP220112H','','PUP220112H38','2026-06-09 17:32:05','ACTIVO'),
(2591,'PUP220112H','','PUP220112H40','2026-06-09 17:32:05','ACTIVO'),
(2592,'PUP220112H','','PUP220112H42','2026-06-09 17:32:05','ACTIVO'),
(2593,'PUP220112H','','PUP220112H44','2026-06-09 17:32:05','ACTIVO'),
(2594,'PUP220112M','','PUP220112M28','2026-06-09 17:32:05','ACTIVO'),
(2595,'PUP220112M','','PUP220112M30','2026-06-09 17:32:05','ACTIVO'),
(2596,'PUP220112M','','PUP220112M32','2026-06-09 17:32:05','ACTIVO'),
(2597,'PUP220112M','','PUP220112M34','2026-06-09 17:32:05','ACTIVO'),
(2598,'PUP220112M','','PUP220112M36','2026-06-09 17:32:05','ACTIVO'),
(2599,'PUP220112M','','PUP220112M38','2026-06-09 17:32:05','ACTIVO'),
(2600,'PUP220112M','','PUP220112M40','2026-06-09 17:32:05','ACTIVO'),
(2601,'PUP220112M','','PUP220112M42','2026-06-09 17:32:05','ACTIVO'),
(2602,'PUP220112M','','PUP220112M44','2026-06-09 17:32:05','ACTIVO'),
(2603,'PUP250103U','','PUP250103U34','2026-06-09 17:32:05','ACTIVO'),
(2604,'PUP250103U','','PUP250103U35','2026-06-09 17:32:05','ACTIVO'),
(2605,'PUP250103U','','PUP250103U36','2026-06-09 17:32:05','ACTIVO'),
(2606,'PUP250103U','','PUP250103U38','2026-06-09 17:32:05','ACTIVO'),
(2607,'PUP250103U','','PUP250103U40','2026-06-09 17:32:05','ACTIVO'),
(2608,'PUP250103U','','PUP250103U42','2026-06-09 17:32:05','ACTIVO'),
(2609,'PUP250103U','','PUP250103U44','2026-06-09 17:32:05','ACTIVO'),
(2610,'PUP250104U','','PUP250104U34','2026-06-09 17:32:05','ACTIVO'),
(2611,'PUP250104U','','PUP250104U36','2026-06-09 17:32:05','ACTIVO'),
(2612,'PUP250104U','','PUP250104U38','2026-06-09 17:32:05','ACTIVO'),
(2613,'PUP250104U','','PUP250104U40','2026-06-09 17:32:05','ACTIVO'),
(2614,'PUP250104U','','PUP250104U42','2026-06-09 17:32:05','ACTIVO'),
(2615,'PUP250104U','','PUP250104U44','2026-06-09 17:32:05','ACTIVO'),
(2616,'PUP250101U','','PUP250101U34','2026-06-09 17:32:05','ACTIVO'),
(2617,'PUP250101U','','PUP250101U36','2026-06-09 17:32:05','ACTIVO'),
(2618,'PUP250101U','','PUP250101U38','2026-06-09 17:32:05','ACTIVO'),
(2619,'PUP250101U','','PUP250101U40','2026-06-09 17:32:05','ACTIVO'),
(2620,'PUP250101U','','PUP250101U42','2026-06-09 17:32:05','ACTIVO'),
(2621,'PUP250101U','','PUP250101U44','2026-06-09 17:32:05','ACTIVO'),
(2622,'PUJ230603M','','PUJ230603M28','2026-06-09 17:32:05','ACTIVO'),
(2623,'PUJ230603M','','PUJ230603M30','2026-06-09 17:32:05','ACTIVO'),
(2624,'PUJ230603M','','PUJ230603M32','2026-06-09 17:32:05','ACTIVO'),
(2625,'PUJ230603M','','PUJ230603M34','2026-06-09 17:32:05','ACTIVO'),
(2626,'PUJ230603M','','PUJ230603M36','2026-06-09 17:32:05','ACTIVO'),
(2627,'PUJ230603M','','PUJ230603M38','2026-06-09 17:32:05','ACTIVO'),
(2628,'PUJ230603M','','PUJ230603M40','2026-06-09 17:32:05','ACTIVO'),
(2629,'PUJ230603M','','PUJ230603M42','2026-06-09 17:32:05','ACTIVO'),
(2630,'PUJ230603M','','PUJ230603M44','2026-06-09 17:32:05','ACTIVO'),
(2631,'PUJ230603H','','PUJ230603H28','2026-06-09 17:32:05','ACTIVO'),
(2632,'PUJ230603H','','PUJ230603H30','2026-06-09 17:32:05','ACTIVO'),
(2633,'PUJ230603H','','PUJ230603H32','2026-06-09 17:32:05','ACTIVO'),
(2634,'PUJ230603H','','PUJ230603H34','2026-06-09 17:32:05','ACTIVO'),
(2635,'PUJ230603H','','PUJ230603H36','2026-06-09 17:32:05','ACTIVO'),
(2636,'PUJ230603H','','PUJ230603H38','2026-06-09 17:32:05','ACTIVO'),
(2637,'PUJ230603H','','PUJ230603H40','2026-06-09 17:32:05','ACTIVO'),
(2638,'PUJ230603H','','PUJ230603H42','2026-06-09 17:32:05','ACTIVO'),
(2639,'PUJ230603H','','PUJ230603H44','2026-06-09 17:32:05','ACTIVO'),
(2640,'PUJ231303M','1277','PUJ231303M28','2026-06-09 17:32:05','ACTIVO'),
(2641,'PUJ231303M','1277','PUJ231303M30','2026-06-09 17:32:05','ACTIVO'),
(2642,'PUJ231303M','1277','PUJ231303M32','2026-06-09 17:32:05','ACTIVO'),
(2643,'PUJ231303M','1277','PUJ231303M34','2026-06-09 17:32:05','ACTIVO'),
(2644,'PUJ231303M','1277','PUJ231303M36','2026-06-09 17:32:05','ACTIVO'),
(2645,'PUJ231303M','1277','PUJ231303M38','2026-06-09 17:32:05','ACTIVO'),
(2646,'PUJ231303M','1277','PUJ231303M40','2026-06-09 17:32:05','ACTIVO'),
(2647,'PUJ231303M','1277','PUJ231303M42','2026-06-09 17:32:05','ACTIVO'),
(2648,'PUJ231303M','','PUJ231303M44','2026-06-09 17:32:05','ACTIVO'),
(2649,'PUJ231303H','','PUJ231303H28','2026-06-09 17:32:05','ACTIVO'),
(2650,'PUJ231303H','','PUJ231303H30','2026-06-09 17:32:05','ACTIVO'),
(2651,'PUJ231303H','','PUJ231303H32','2026-06-09 17:32:05','ACTIVO'),
(2652,'PUJ231303H','','PUJ231303H34','2026-06-09 17:32:05','ACTIVO'),
(2653,'PUJ231303H','','PUJ231303H36','2026-06-09 17:32:05','ACTIVO'),
(2654,'PUJ231303H','','PUJ231303H38','2026-06-09 17:32:05','ACTIVO'),
(2655,'PUJ231303H','','PUJ231303H40','2026-06-09 17:32:05','ACTIVO'),
(2656,'PUJ231303H','','PUJ231303H42','2026-06-09 17:32:05','ACTIVO'),
(2657,'PUJ231303H','','PUJ231303H44','2026-06-09 17:32:05','ACTIVO'),
(2658,'PUJ031303M','','PUJ031303M28','2026-06-09 17:32:05','ACTIVO'),
(2659,'PUJ031303M','','PUJ031303M30','2026-06-09 17:32:05','ACTIVO'),
(2660,'PUJ031303M','','PUJ031303M32','2026-06-09 17:32:05','ACTIVO'),
(2661,'PUJ031303M','','PUJ031303M34','2026-06-09 17:32:05','ACTIVO'),
(2662,'PUJ031303M','','PUJ031303M36','2026-06-09 17:32:05','ACTIVO'),
(2663,'PUJ031303M','','PUJ031303M38','2026-06-09 17:32:05','ACTIVO'),
(2664,'PUJ031303M','','PUJ031303M40','2026-06-09 17:32:05','ACTIVO'),
(2665,'PUJ031303M','','PUJ031303M42','2026-06-09 17:32:05','ACTIVO'),
(2666,'PUJ031303M','','PUJ031303M44','2026-06-09 17:32:05','ACTIVO'),
(2667,'PUL130104U','','PUL130104UXS','2026-06-09 17:32:05','ACTIVO'),
(2668,'PUL130104U','','PUL130104US','2026-06-09 17:32:05','ACTIVO'),
(2669,'PUL130104U','','PUL130104UM','2026-06-09 17:32:05','ACTIVO'),
(2670,'PUL130104U','','PUL130104UL','2026-06-09 17:32:05','ACTIVO'),
(2671,'PUL130104U','','PUL130104UXL','2026-06-09 17:32:05','ACTIVO'),
(2672,'PUL130104U','','PUL130104UXXL','2026-06-09 17:32:05','ACTIVO'),
(2673,'PUL130104U','','PUL130104UXXXL','2026-06-09 17:32:05','ACTIVO'),
(2674,'PUL130101U','','PUL130101UXS','2026-06-09 17:32:05','ACTIVO'),
(2675,'PUL130101U','','PUL130101US','2026-06-09 17:32:05','ACTIVO'),
(2676,'PUL130101U','','PUL130101UM','2026-06-09 17:32:05','ACTIVO'),
(2677,'PUL130101U','','PUL130101UL','2026-06-09 17:32:05','ACTIVO'),
(2678,'PUL130101U','','PUL130101UXL','2026-06-09 17:32:05','ACTIVO'),
(2679,'PUL130101U','','PUL130101UXXL','2026-06-09 17:32:05','ACTIVO'),
(2680,'PUL130101U','','PUL130101UXXXL','2026-06-09 17:32:05','ACTIVO'),
(2681,'PUN210403M','','PUN210403MS','2026-06-09 17:32:05','ACTIVO'),
(2682,'PUN210403M','','PUN210403MM','2026-06-09 17:32:05','ACTIVO'),
(2683,'PUN210403M','','PUN210403ML','2026-06-09 17:32:05','ACTIVO'),
(2684,'PUN210403M','','PUN210403MXL','2026-06-09 17:32:05','ACTIVO'),
(2685,'PUN210403M','','PUN210403MXXL','2026-06-09 17:32:05','ACTIVO'),
(2686,'PUN210402M','','PUN210402MS','2026-06-09 17:32:05','ACTIVO'),
(2687,'PUN210402M','','PUN210402MM','2026-06-09 17:32:05','ACTIVO'),
(2688,'PUN210402M','','PUN210402ML','2026-06-09 17:32:05','ACTIVO'),
(2689,'PUN210402M','','PUN210402MXL','2026-06-09 17:32:05','ACTIVO'),
(2690,'PUN210402M','','PUN210402MXXL','2026-06-09 17:32:05','ACTIVO'),
(2691,'PUN210403H','','PUN210403HS','2026-06-09 17:32:05','ACTIVO'),
(2692,'PUN210403H','','PUN210403HM','2026-06-09 17:32:05','ACTIVO'),
(2693,'PUN210403H','','PUN210403HL','2026-06-09 17:32:05','ACTIVO'),
(2694,'PUN210403H','','PUN210403HXL','2026-06-09 17:32:05','ACTIVO'),
(2695,'PUN210403H','','PUN210403HXXL','2026-06-09 17:32:05','ACTIVO'),
(2696,'PUN210403H','','PUN210403HXXXL','2026-06-09 17:32:05','ACTIVO'),
(2697,'PUN210402H','','PUN210402HXS','2026-06-09 17:32:05','ACTIVO'),
(2698,'PUN210402H','','PUN210402HS','2026-06-09 17:32:05','ACTIVO'),
(2699,'PUN210402H','','PUN210402HM','2026-06-09 17:32:05','ACTIVO'),
(2700,'PUN210402H','','PUN210402HL','2026-06-09 17:32:05','ACTIVO'),
(2701,'PUN210402H','','PUN210402HXL','2026-06-09 17:32:05','ACTIVO'),
(2702,'PUN210402H','','PUN210402HXXL','2026-06-09 17:32:05','ACTIVO'),
(2703,'PUN210402H','','PUN210402HXXXL','2026-06-09 17:32:05','ACTIVO'),
(2704,'PUH100701M','','PUH100701MXS','2026-06-09 17:32:05','ACTIVO'),
(2705,'PUH100701M','','PUH100701MS','2026-06-09 17:32:05','ACTIVO'),
(2706,'PUH100701M','','PUH100701MM','2026-06-09 17:32:05','ACTIVO'),
(2707,'PUH100701M','','PUH100701ML','2026-06-09 17:32:05','ACTIVO'),
(2708,'PUH100701M','','PUH100701MXL','2026-06-09 17:32:05','ACTIVO'),
(2709,'PUH100701M','','PUH100701MXXL','2026-06-09 17:32:05','ACTIVO'),
(2710,'PUH100701M','','PUH100701MXXXL','2026-06-09 17:32:05','ACTIVO'),
(2711,'PUH100801H','','PUH100801HXS','2026-06-09 17:32:05','ACTIVO'),
(2712,'PUH100801H','','PUH100801HS','2026-06-09 17:32:05','ACTIVO'),
(2713,'PUH100801H','','PUH100801HM','2026-06-09 17:32:05','ACTIVO'),
(2714,'PUH100801H','','PUH100801HL','2026-06-09 17:32:05','ACTIVO'),
(2715,'PUH100801H','','PUH100801HXL','2026-06-09 17:32:05','ACTIVO'),
(2716,'PUH100801H','','PUH100801HXXL','2026-06-09 17:32:05','ACTIVO'),
(2717,'PUH100801H','','PUH100801HXXXL','2026-06-09 17:32:05','ACTIVO'),
(2718,'PUH270603U','','PUH270603UXS','2026-06-09 17:32:05','ACTIVO'),
(2719,'PUH270603U','','PUH270603US','2026-06-09 17:32:05','ACTIVO'),
(2720,'PUH270603U','','PUH270603UM','2026-06-09 17:32:05','ACTIVO'),
(2721,'PUH270603U','','PUH270603UL','2026-06-09 17:32:05','ACTIVO'),
(2722,'PUH270603U','','PUH270603UXL','2026-06-09 17:32:05','ACTIVO'),
(2723,'PUH270603U','','PUH270603UXXL','2026-06-09 17:32:05','ACTIVO'),
(2724,'PUH270603U','','PUH270603UXXXL','2026-06-09 17:32:05','ACTIVO'),
(2725,'PUH110703U','','PUH110703UXS','2026-06-09 17:32:05','ACTIVO'),
(2726,'PUH110703U','','PUH110703US','2026-06-09 17:32:05','ACTIVO'),
(2727,'PUH110703U','','PUH110703UM','2026-06-09 17:32:05','ACTIVO'),
(2728,'PUH110703U','','PUH110703UL','2026-06-09 17:32:05','ACTIVO'),
(2729,'PUH110703U','','PUH110703UXL','2026-06-09 17:32:05','ACTIVO'),
(2730,'PUH110703U','','PUH110703UXXL','2026-06-09 17:32:05','ACTIVO'),
(2731,'PUH110703U','','PUH110703UXXXL','2026-06-09 17:32:05','ACTIVO'),
(2732,'PUH110713U','','PUH110713UXS','2026-06-09 17:32:05','ACTIVO'),
(2733,'PUH110713U','','PUH110713US','2026-06-09 17:32:05','ACTIVO'),
(2734,'PUH110713U','','PUH110713UM','2026-06-09 17:32:05','ACTIVO'),
(2735,'PUH110713U','','PUH110713UL','2026-06-09 17:32:05','ACTIVO'),
(2736,'PUH110713U','','PUH110713UXL','2026-06-09 17:32:05','ACTIVO'),
(2737,'PUH110713U','','PUH110713UXXL','2026-06-09 17:32:05','ACTIVO'),
(2738,'PUH110713U','','PUH110713UXXXL','2026-06-09 17:32:05','ACTIVO'),
(2739,'PUZ261401U','','PUZ261401UXS','2026-06-09 17:32:05','ACTIVO'),
(2740,'PUZ261401U','','PUZ261401US','2026-06-09 17:32:05','ACTIVO'),
(2741,'PUZ261401U','','PUZ261401UM','2026-06-09 17:32:05','ACTIVO'),
(2742,'PUZ261401U','','PUZ261401UL','2026-06-09 17:32:05','ACTIVO'),
(2743,'PUZ261401U','','PUZ261401UXL','2026-06-09 17:32:05','ACTIVO'),
(2744,'PUZ261401U','','PUZ261401UXXL','2026-06-09 17:32:05','ACTIVO'),
(2745,'PUZ261401U','','PUZ261401UXXXL','2026-06-09 17:32:05','ACTIVO'),
(2746,'PUC190103U','','PUC190103U34','2026-06-09 17:32:05','ACTIVO'),
(2747,'PUC190103U','','PUC190103U36','2026-06-09 17:32:05','ACTIVO'),
(2748,'PUC190103U','','PUC190103U38','2026-06-09 17:32:05','ACTIVO'),
(2749,'PUC190103U','','PUC190103U40','2026-06-09 17:32:05','ACTIVO'),
(2750,'PUC190103U','','PUC190103U42','2026-06-09 17:32:05','ACTIVO'),
(2751,'PUC190103U','','PUC190103U44','2026-06-09 17:32:05','ACTIVO'),
(2752,'PUC190104U','','PUC190104U34','2026-06-09 17:32:05','ACTIVO'),
(2753,'PUC190104U','','PUC190104U36','2026-06-09 17:32:05','ACTIVO'),
(2754,'PUC190104U','','PUC190104U38','2026-06-09 17:32:05','ACTIVO'),
(2755,'PUC190104U','','PUC190104U40','2026-06-09 17:32:05','ACTIVO'),
(2756,'PUC190104U','','PUC190104U42','2026-06-09 17:32:05','ACTIVO'),
(2757,'PUC190104U','','PUC190104U44','2026-06-09 17:32:05','ACTIVO'),
(2758,'PUC200103U','','PUC200103U34','2026-06-09 17:32:05','ACTIVO'),
(2759,'PUC200103U','','PUC200103U36','2026-06-09 17:32:05','ACTIVO'),
(2760,'PUC200103U','','PUC200103U38','2026-06-09 17:32:05','ACTIVO'),
(2761,'PUC200103U','','PUC200103U40','2026-06-09 17:32:05','ACTIVO'),
(2762,'PUC200103U','','PUC200103U42','2026-06-09 17:32:05','ACTIVO'),
(2763,'PUC200103U','','PUC200103U44','2026-06-09 17:32:05','ACTIVO'),
(2764,'PUC060203H','','PUC060203HS','2026-06-09 17:32:05','ACTIVO'),
(2765,'PUC060203H','','PUC060203HM','2026-06-09 17:32:05','ACTIVO'),
(2766,'PUC060203H','','PUC060203HL','2026-06-09 17:32:05','ACTIVO'),
(2767,'PUC060203H','','PUC060203HXL','2026-06-09 17:32:05','ACTIVO'),
(2768,'PUC060203H','','PUC060203HXXL','2026-06-09 17:32:05','ACTIVO'),
(2769,'PUC060203H','','PUC060203HXXXL','2026-06-09 17:32:05','ACTIVO'),
(2770,'PUC060204H','','PUC060204HS','2026-06-09 17:32:05','ACTIVO'),
(2771,'PUC060204H','','PUC060204HM','2026-06-09 17:32:05','ACTIVO'),
(2772,'PUC060204H','','PUC060204HL','2026-06-09 17:32:05','ACTIVO'),
(2773,'PUC060204H','','PUC060204HXL','2026-06-09 17:32:05','ACTIVO'),
(2774,'PUC060204H','','PUC060204HXXL','2026-06-09 17:32:05','ACTIVO'),
(2775,'PUC060204H','','PUC060204HXXXL','2026-06-09 17:32:05','ACTIVO'),
(2776,'PUC060202H','','PUC060202HS','2026-06-09 17:32:05','ACTIVO'),
(2777,'PUC060202H','','PUC060202HM','2026-06-09 17:32:05','ACTIVO'),
(2778,'PUC060202H','','PUC060202HL','2026-06-09 17:32:05','ACTIVO'),
(2779,'PUC060202H','','PUC060202HXL','2026-06-09 17:32:05','ACTIVO'),
(2780,'PUC060202H','','PUC060202HXXL','2026-06-09 17:32:05','ACTIVO'),
(2781,'PUC060202H','','PUC060202HXXXL','2026-06-09 17:32:05','ACTIVO'),
(2782,'PUC060203M','','PUC060203MXS','2026-06-09 17:32:05','ACTIVO'),
(2783,'PUC060203M','','PUC060203MS','2026-06-09 17:32:05','ACTIVO'),
(2784,'PUC060203M','','PUC060203MM','2026-06-09 17:32:05','ACTIVO'),
(2785,'PUC060203M','','PUC060203ML','2026-06-09 17:32:05','ACTIVO'),
(2786,'PUC060203M','','PUC060203MXL','2026-06-09 17:32:05','ACTIVO'),
(2787,'PUC060203M','','PUC060203MXXL','2026-06-09 17:32:05','ACTIVO'),
(2788,'PUC060204M','','PUC060204MXS','2026-06-09 17:32:05','ACTIVO'),
(2789,'PUC060204M','','PUC060204MS','2026-06-09 17:32:05','ACTIVO'),
(2790,'PUC060204M','','PUC060204MM','2026-06-09 17:32:05','ACTIVO'),
(2791,'PUC060204M','','PUC060204ML','2026-06-09 17:32:05','ACTIVO'),
(2792,'PUC060204M','','PUC060204MXL','2026-06-09 17:32:05','ACTIVO'),
(2793,'PUC060204M','','PUC060204MXXL','2026-06-09 17:32:05','ACTIVO'),
(2794,'PUC060202M','','PUC060202MXS','2026-06-09 17:32:05','ACTIVO'),
(2795,'PUC060202M','','PUC060202MS','2026-06-09 17:32:05','ACTIVO'),
(2796,'PUC060202M','','PUC060202MM','2026-06-09 17:32:05','ACTIVO'),
(2797,'PUC060202M','','PUC060202ML','2026-06-09 17:32:05','ACTIVO'),
(2798,'PUC060202M','','PUC060202MXL','2026-06-09 17:32:05','ACTIVO'),
(2799,'PUC060202M','','PUC060202MXXL','2026-06-09 17:32:05','ACTIVO'),
(2800,'PUC070203M','','PUC070203MXS','2026-06-09 17:32:06','ACTIVO'),
(2801,'PUC070203M','','PUC070203MS','2026-06-09 17:32:06','ACTIVO'),
(2802,'PUC070203M','','PUC070203MM','2026-06-09 17:32:06','ACTIVO'),
(2803,'PUC070203M','','PUC070203ML','2026-06-09 17:32:06','ACTIVO'),
(2804,'PUC070203M','','PUC070203MXL','2026-06-09 17:32:06','ACTIVO'),
(2805,'PUC070203M','','PUC070203MXXL','2026-06-09 17:32:06','ACTIVO'),
(2806,'PUT041503H','','PUT041503HS','2026-06-09 17:32:06','ACTIVO'),
(2807,'PUT041503H','','PUT041503HM','2026-06-09 17:32:06','ACTIVO'),
(2808,'PUT041503H','','PUT041503HL','2026-06-09 17:32:06','ACTIVO'),
(2809,'PUT041503H','','PUT041503HXL','2026-06-09 17:32:06','ACTIVO'),
(2810,'PUT041503H','','PUT041503HXXL','2026-06-09 17:32:06','ACTIVO'),
(2811,'PUT041504H','','PUT041504HS','2026-06-09 17:32:06','ACTIVO'),
(2812,'PUT041504H','','PUT041504HM','2026-06-09 17:32:06','ACTIVO'),
(2813,'PUT041504H','','PUT041504HL','2026-06-09 17:32:06','ACTIVO'),
(2814,'PUT041504H','','PUT041504HXL','2026-06-09 17:32:06','ACTIVO'),
(2815,'PUT041504H','','PUT041504HXXL','2026-06-09 17:32:06','ACTIVO'),
(2816,'PUT041504H','','PUT041504HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2817,'PUT041501H','','PUT041501HS','2026-06-09 17:32:06','ACTIVO'),
(2818,'PUT041501H','','PUT041501HM','2026-06-09 17:32:06','ACTIVO'),
(2819,'PUT041501H','','PUT041501HL','2026-06-09 17:32:06','ACTIVO'),
(2820,'PUT041501H','','PUT041501HXL','2026-06-09 17:32:06','ACTIVO'),
(2821,'PUT041501H','','PUT041501HXXL','2026-06-09 17:32:06','ACTIVO'),
(2822,'PUT041501H','','PUT041501HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2823,'PUT051503H','','PUT051503HS','2026-06-09 17:32:06','ACTIVO'),
(2824,'PUT051503H','','PUT051503HM','2026-06-09 17:32:06','ACTIVO'),
(2825,'PUT051503H','','PUT051503HL','2026-06-09 17:32:06','ACTIVO'),
(2826,'PUT051503H','','PUT051503HXL','2026-06-09 17:32:06','ACTIVO'),
(2827,'PUT051503H','','PUT051503HXXL','2026-06-09 17:32:06','ACTIVO'),
(2828,'PUT051503H','','PUT051503HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2829,'PUT051504H','','PUT051504HS','2026-06-09 17:32:06','ACTIVO'),
(2830,'PUT051504H','','PUT051504HM','2026-06-09 17:32:06','ACTIVO'),
(2831,'PUT051504H','','PUT051504HL','2026-06-09 17:32:06','ACTIVO'),
(2832,'PUT051504H','','PUT051504HXL','2026-06-09 17:32:06','ACTIVO'),
(2833,'PUT051504H','','PUT051504HXXL','2026-06-09 17:32:06','ACTIVO'),
(2834,'PUT051504H','','PUT051504HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2835,'PUT051501H','','PUT051501HS','2026-06-09 17:32:06','ACTIVO'),
(2836,'PUT051501H','','PUT051501HM','2026-06-09 17:32:06','ACTIVO'),
(2837,'PUT051501H','','PUT051501HL','2026-06-09 17:32:06','ACTIVO'),
(2838,'PUT051501H','','PUT051501HXL','2026-06-09 17:32:06','ACTIVO'),
(2839,'PUT051501H','','PUT051501HXXL','2026-06-09 17:32:06','ACTIVO'),
(2840,'PUT051501H','','PUT051501HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2841,'PUT041503M','','PUT041503MS','2026-06-09 17:32:06','ACTIVO'),
(2842,'PUT041503M','','PUT041503MM','2026-06-09 17:32:06','ACTIVO'),
(2843,'PUT041503M','','PUT041503ML','2026-06-09 17:32:06','ACTIVO'),
(2844,'PUT041503M','','PUT041503MXL','2026-06-09 17:32:06','ACTIVO'),
(2845,'PUT041503M','','PUT041503MXXL','2026-06-09 17:32:06','ACTIVO'),
(2846,'PUT041503M','','PUT041503MXXXL','2026-06-09 17:32:06','ACTIVO'),
(2847,'PUT041501M','','PUT041501MS','2026-06-09 17:32:06','ACTIVO'),
(2848,'PUT041501M','','PUT041501MM','2026-06-09 17:32:06','ACTIVO'),
(2849,'PUT041501M','','PUT041501ML','2026-06-09 17:32:06','ACTIVO'),
(2850,'PUT041501M','','PUT041501MXL','2026-06-09 17:32:06','ACTIVO'),
(2851,'PUT041501M','','PUT041501MXXL','2026-06-09 17:32:06','ACTIVO'),
(2852,'PUT041501M','','PUT041501MXXXL','2026-06-09 17:32:06','ACTIVO'),
(2853,'PUT051504M','','PUT051504MS','2026-06-09 17:32:06','ACTIVO'),
(2854,'PUT051504M','','PUT051504MM','2026-06-09 17:32:06','ACTIVO'),
(2855,'PUT051504M','','PUT051504ML','2026-06-09 17:32:06','ACTIVO'),
(2856,'PUT051504M','','PUT051504MXL','2026-06-09 17:32:06','ACTIVO'),
(2857,'PUT051504M','','PUT051504MXXL','2026-06-09 17:32:06','ACTIVO'),
(2858,'PUT051504M','','PUT051504MXXXL','2026-06-09 17:32:06','ACTIVO'),
(2859,'PUT051501M','','PUT051501MS','2026-06-09 17:32:06','ACTIVO'),
(2860,'PUT051501M','','PUT051501MM','2026-06-09 17:32:06','ACTIVO'),
(2861,'PUT051501M','','PUT051501ML','2026-06-09 17:32:06','ACTIVO'),
(2862,'PUT051501M','','PUT051501MXL','2026-06-09 17:32:06','ACTIVO'),
(2863,'PUT051501M','','PUT051501MXXL','2026-06-09 17:32:06','ACTIVO'),
(2864,'PUT051501M','','PUT051501MXXXL','2026-06-09 17:32:06','ACTIVO'),
(2865,'PUT170303H','','PUT170303HS','2026-06-09 17:32:06','ACTIVO'),
(2866,'PUT170303H','','PUT170303HM','2026-06-09 17:32:06','ACTIVO'),
(2867,'PUT170303H','','PUT170303HL','2026-06-09 17:32:06','ACTIVO'),
(2868,'PUT170303H','','PUT170303HXL','2026-06-09 17:32:06','ACTIVO'),
(2869,'PUT170303H','','PUT170303HXXL','2026-06-09 17:32:06','ACTIVO'),
(2870,'PUT170303H','','PUT170303HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2871,'PUT170304H','','PUT170304HS','2026-06-09 17:32:06','ACTIVO'),
(2872,'PUT170304H','','PUT170304HM','2026-06-09 17:32:06','ACTIVO'),
(2873,'PUT170304H','','PUT170304HL','2026-06-09 17:32:06','ACTIVO'),
(2874,'PUT170304H','','PUT170304HXL','2026-06-09 17:32:06','ACTIVO'),
(2875,'PUT170304H','','PUT170304HXXL','2026-06-09 17:32:06','ACTIVO'),
(2876,'PUT170304H','','PUT170304HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2877,'PUT170301H','','PUT170301HS','2026-06-09 17:32:06','ACTIVO'),
(2878,'PUT170301H','','PUT170301HM','2026-06-09 17:32:06','ACTIVO'),
(2879,'PUT170301H','','PUT170301HL','2026-06-09 17:32:06','ACTIVO'),
(2880,'PUT170301H','','PUT170301HXL','2026-06-09 17:32:06','ACTIVO'),
(2881,'PUT170301H','','PUT170301HXXL','2026-06-09 17:32:06','ACTIVO'),
(2882,'PUT170301H','','PUT170301HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2883,'PUT170302H','','PUT170302HS','2026-06-09 17:32:06','ACTIVO'),
(2884,'PUT170302H','','PUT170302HM','2026-06-09 17:32:06','ACTIVO'),
(2885,'PUT170302H','','PUT170302HL','2026-06-09 17:32:06','ACTIVO'),
(2886,'PUT170302H','','PUT170302HXL','2026-06-09 17:32:06','ACTIVO'),
(2887,'PUT170302H','','PUT170302HXXL','2026-06-09 17:32:06','ACTIVO'),
(2888,'PUT170302H','','PUT170302HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2889,'PUT170306H','','PUT170306HS','2026-06-09 17:32:06','ACTIVO'),
(2890,'PUT170306H','','PUT170306HM','2026-06-09 17:32:06','ACTIVO'),
(2891,'PUT170306H','','PUT170306HL','2026-06-09 17:32:06','ACTIVO'),
(2892,'PUT170306H','','PUT170306HXL','2026-06-09 17:32:06','ACTIVO'),
(2893,'PUT170306H','','PUT170306HXXL','2026-06-09 17:32:06','ACTIVO'),
(2894,'PUT170306H','','PUT170306HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2895,'PUT180303H','','PUT180303HS','2026-06-09 17:32:06','ACTIVO'),
(2896,'PUT180303H','','PUT180303HM','2026-06-09 17:32:06','ACTIVO'),
(2897,'PUT180303H','','PUT180303HL','2026-06-09 17:32:06','ACTIVO'),
(2898,'PUT180303H','','PUT180303HXL','2026-06-09 17:32:06','ACTIVO'),
(2899,'PUT180303H','','PUT180303HXXL','2026-06-09 17:32:06','ACTIVO'),
(2900,'PUT180303H','','PUT180303HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2901,'PUT180304H','','PUT180304HS','2026-06-09 17:32:06','ACTIVO'),
(2902,'PUT180304H','','PUT180304HM','2026-06-09 17:32:06','ACTIVO'),
(2903,'PUT180304H','','PUT180304HL','2026-06-09 17:32:06','ACTIVO'),
(2904,'PUT180304H','','PUT180304HXL','2026-06-09 17:32:06','ACTIVO'),
(2905,'PUT180304H','','PUT180304HXXL','2026-06-09 17:32:06','ACTIVO'),
(2906,'PUT180304H','','PUT180304HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2907,'PUT180309H','','PUT180309HS','2026-06-09 17:32:06','ACTIVO'),
(2908,'PUT180309H','','PUT180309HM','2026-06-09 17:32:06','ACTIVO'),
(2909,'PUT180309H','','PUT180309HL','2026-06-09 17:32:06','ACTIVO'),
(2910,'PUT180309H','','PUT180309HXL','2026-06-09 17:32:06','ACTIVO'),
(2911,'PUT180309H','','PUT180309HXXL','2026-06-09 17:32:06','ACTIVO'),
(2912,'PUT180309H','','PUT180309HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2913,'PUT180319H','','PUT180319HS','2026-06-09 17:32:06','ACTIVO'),
(2914,'PUT180319H','','PUT180319HM','2026-06-09 17:32:06','ACTIVO'),
(2915,'PUT180319H','','PUT180319HL','2026-06-09 17:32:06','ACTIVO'),
(2916,'PUT180319H','','PUT180319HXL','2026-06-09 17:32:06','ACTIVO'),
(2917,'PUT180319H','','PUT180319HXXL','2026-06-09 17:32:06','ACTIVO'),
(2918,'PUT180319H','','PUT180319HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2919,'PUT180315H','','PUT180315HS','2026-06-09 17:32:06','ACTIVO'),
(2920,'PUT180315H','','PUT180315HM','2026-06-09 17:32:06','ACTIVO'),
(2921,'PUT180315H','','PUT180315HL','2026-06-09 17:32:06','ACTIVO'),
(2922,'PUT180315H','','PUT180315HXL','2026-06-09 17:32:06','ACTIVO'),
(2923,'PUT180315H','','PUT180315HXXL','2026-06-09 17:32:06','ACTIVO'),
(2924,'PUT180315H','','PUT180315HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2925,'PUT180312H','','PUT180312HS','2026-06-09 17:32:06','ACTIVO'),
(2926,'PUT180312H','','PUT180312HM','2026-06-09 17:32:06','ACTIVO'),
(2927,'PUT180312H','','PUT180312HL','2026-06-09 17:32:06','ACTIVO'),
(2928,'PUT180312H','','PUT180312HXL','2026-06-09 17:32:06','ACTIVO'),
(2929,'PUT180312H','','PUT180312HXXL','2026-06-09 17:32:06','ACTIVO'),
(2930,'PUT180312H','','PUT180312HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2931,'PUT180324H','','PUT180324HS','2026-06-09 17:32:06','ACTIVO'),
(2932,'PUT180324H','','PUT180324HM','2026-06-09 17:32:06','ACTIVO'),
(2933,'PUT180324H','','PUT180324HL','2026-06-09 17:32:06','ACTIVO'),
(2934,'PUT180324H','','PUT180324HXL','2026-06-09 17:32:06','ACTIVO'),
(2935,'PUT180324H','','PUT180324HXXL','2026-06-09 17:32:06','ACTIVO'),
(2936,'PUT180324H','','PUT180324HXXXL','2026-06-09 17:32:06','ACTIVO'),
(2937,'PUT170303M','','PUT170303MS','2026-06-09 17:32:06','ACTIVO'),
(2938,'PUT170303M','','PUT170303MM','2026-06-09 17:32:06','ACTIVO'),
(2939,'PUT170303M','','PUT170303ML','2026-06-09 17:32:06','ACTIVO'),
(2940,'PUT170303M','','PUT170303MXL','2026-06-09 17:32:06','ACTIVO'),
(2941,'PUT170303M','','PUT170303MXXL','2026-06-09 17:32:06','ACTIVO'),
(2942,'PUT170303M','','PUT170303MXXXL','2026-06-09 17:32:06','ACTIVO'),
(2943,'PUT170304M','','PUT170304MS','2026-06-09 17:32:06','ACTIVO'),
(2944,'PUT170304M','','PUT170304MM','2026-06-09 17:32:06','ACTIVO'),
(2945,'PUT170304M','','PUT170304ML','2026-06-09 17:32:06','ACTIVO'),
(2946,'PUT170304M','','PUT170304MXL','2026-06-09 17:32:06','ACTIVO'),
(2947,'PUT170304M','','PUT170304MXXL','2026-06-09 17:32:06','ACTIVO'),
(2948,'PUT170301M','','PUT170301MS','2026-06-09 17:32:06','ACTIVO'),
(2949,'PUT170301M','','PUT170301MM','2026-06-09 17:32:06','ACTIVO'),
(2950,'PUT170301M','','PUT170301ML','2026-06-09 17:32:06','ACTIVO'),
(2951,'PUT170301M','','PUT170301MXL','2026-06-09 17:32:06','ACTIVO'),
(2952,'PUT170301M','','PUT170301MXXL','2026-06-09 17:32:06','ACTIVO'),
(2953,'PUT170302M','','PUT170302MS','2026-06-09 17:32:06','ACTIVO'),
(2954,'PUT170302M','','PUT170302MM','2026-06-09 17:32:06','ACTIVO'),
(2955,'PUT170302M','','PUT170302ML','2026-06-09 17:32:06','ACTIVO'),
(2956,'PUT170302M','','PUT170302MXL','2026-06-09 17:32:06','ACTIVO'),
(2957,'PUT170302M','','PUT170302MXXL','2026-06-09 17:32:06','ACTIVO'),
(2958,'PUT180322M','','PUT180322MS','2026-06-09 17:32:06','ACTIVO'),
(2959,'PUT180322M','','PUT180322MM','2026-06-09 17:32:06','ACTIVO'),
(2960,'PUT180322M','','PUT180322ML','2026-06-09 17:32:06','ACTIVO'),
(2961,'PUT180322M','','PUT180322MXL','2026-06-09 17:32:06','ACTIVO'),
(2962,'PUT180322M','','PUT180322MXXL','2026-06-09 17:32:06','ACTIVO'),
(2963,'CI0720010069P','701','1010720692033','2026-06-09 17:32:06','ACTIVO'),
(2964,'CI0720010069P','701','1010720692034','2026-06-09 17:32:06','ACTIVO'),
(2965,'CI0720010069P','701','1010720692035','2026-06-09 17:32:06','ACTIVO'),
(2966,'CI0720010069P','701','1010720692036','2026-06-09 17:32:06','ACTIVO'),
(2967,'CI0720010069P','701','1010720692037','2026-06-09 17:32:06','ACTIVO'),
(2968,'CI0720010069P','701','1010720692038','2026-06-09 17:32:06','ACTIVO'),
(2969,'CI0720010069P','701','1010720692039','2026-06-09 17:32:06','ACTIVO'),
(2970,'CI0720010069P','701','1010720692040','2026-06-09 17:32:06','ACTIVO'),
(2971,'CI0720010069P','701','1010720692042','2026-06-09 17:32:06','ACTIVO'),
(2972,'CI0720010069P','701','1010720692043','2026-06-09 17:32:06','ACTIVO'),
(2973,'CI0720010069P','701','1010720692044','2026-06-09 17:32:06','ACTIVO'),
(2974,'CI0720010069P','701','1010720692045','2026-06-09 17:32:06','ACTIVO'),
(2975,'CI0720010077P','702','1010720772034','2026-06-09 17:32:06','ACTIVO'),
(2976,'CI0720010077P','702','1010720772035','2026-06-09 17:32:06','ACTIVO'),
(2977,'CI0720010077P','702','1010720772036','2026-06-09 17:32:06','ACTIVO'),
(2978,'CI0720010077P','702','1010720772037','2026-06-09 17:32:06','ACTIVO'),
(2979,'CI0720010077P','702','1010720772038','2026-06-09 17:32:06','ACTIVO'),
(2980,'CI0720010077P','702','1010720772039','2026-06-09 17:32:06','ACTIVO'),
(2981,'CI0720010077P','702','1010720772040','2026-06-09 17:32:06','ACTIVO'),
(2982,'CI0720010077P','702','1010720772041','2026-06-09 17:32:06','ACTIVO'),
(2983,'CI0720010077P','702','1010720772042','2026-06-09 17:32:06','ACTIVO'),
(2984,'CI0720010077P','702','1010720772043','2026-06-09 17:32:06','ACTIVO'),
(2985,'CI0720010077P','702','1010720772044','2026-06-09 17:32:06','ACTIVO'),
(2986,'CI0720010077P','702','1010720772045','2026-06-09 17:32:06','ACTIVO'),
(2987,'CI0720010077P','702','1010720772046','2026-06-09 17:32:06','ACTIVO'),
(2988,'CI0720010070P','703','1010720701534','2026-06-09 17:32:06','ACTIVO'),
(2989,'CI0720010070P','703','1010720701535','2026-06-09 17:32:06','ACTIVO'),
(2990,'CI0720010070P','703','1010720701536','2026-06-09 17:32:06','ACTIVO'),
(2991,'CI0720010070P','703','1010720701537','2026-06-09 17:32:06','ACTIVO'),
(2992,'CI0720010070P','703','1010720701538','2026-06-09 17:32:06','ACTIVO'),
(2993,'CI0720010070P','703','1010720701539','2026-06-09 17:32:06','ACTIVO'),
(2994,'CI0720010070P','703','1010720701540','2026-06-09 17:32:06','ACTIVO'),
(2995,'CI0720010070P','703','1010720701541','2026-06-09 17:32:06','ACTIVO'),
(2996,'CI0720010070P','703','1010720701542','2026-06-09 17:32:06','ACTIVO'),
(2997,'CI0720010070P','703','1010720701543','2026-06-09 17:32:06','ACTIVO'),
(2998,'CI0720010070P','703','1010720701544','2026-06-09 17:32:06','ACTIVO'),
(2999,'CI0720010070P','703','1010720701545','2026-06-09 17:32:06','ACTIVO'),
(3000,'CI0720010073P','704','1010720731833','2026-06-09 17:32:06','ACTIVO'),
(3001,'CI0720010073P','704','1010720731834','2026-06-09 17:32:06','ACTIVO'),
(3002,'CI0720010073P','704','1010720731835','2026-06-09 17:32:06','ACTIVO'),
(3003,'CI0720010073P','704','1010720731836','2026-06-09 17:32:06','ACTIVO'),
(3004,'CI0720010073P','704','1010720731837','2026-06-09 17:32:06','ACTIVO'),
(3005,'CI0720010073P','704','1010720731838','2026-06-09 17:32:06','ACTIVO'),
(3006,'CI0720010073P','704','1010720731839','2026-06-09 17:32:06','ACTIVO'),
(3007,'CI0720010073P','704','1010720731840','2026-06-09 17:32:06','ACTIVO'),
(3008,'CI0720010073P','704','1010720731841','2026-06-09 17:32:06','ACTIVO'),
(3009,'CI0720010073P','704','1010720731842','2026-06-09 17:32:06','ACTIVO'),
(3010,'CI0720010073P','704','1010720731843','2026-06-09 17:32:06','ACTIVO'),
(3011,'CI0720010073P','704','1010720731844','2026-06-09 17:32:06','ACTIVO'),
(3012,'CI0720010073P','704','1010720731845','2026-06-09 17:32:06','ACTIVO'),
(3013,'CI0720010073P','704','1010720731846','2026-06-09 17:32:06','ACTIVO'),
(3014,'CI0720010078P','706','1010720781534','2026-06-09 17:32:06','ACTIVO'),
(3015,'CI0720010078P','706','1010720781535','2026-06-09 17:32:06','ACTIVO'),
(3016,'CI0720010078P','706','1010720781536','2026-06-09 17:32:06','ACTIVO'),
(3017,'CI0720010078P','706','1010720781537','2026-06-09 17:32:06','ACTIVO'),
(3018,'CI0720010078P','706','1010720781538','2026-06-09 17:32:06','ACTIVO'),
(3019,'CI0720010078P','706','1010720781539','2026-06-09 17:32:06','ACTIVO'),
(3020,'CI0720010078P','706','1010720781540','2026-06-09 17:32:06','ACTIVO'),
(3021,'CI0720010078P','706','1010720781541','2026-06-09 17:32:06','ACTIVO'),
(3022,'CI0720010078P','706','1010720781542','2026-06-09 17:32:06','ACTIVO'),
(3023,'CI0720010078P','706','1010720781543','2026-06-09 17:32:06','ACTIVO'),
(3024,'CI0720010078P','706','1010720781544','2026-06-09 17:32:06','ACTIVO'),
(3025,'CI0720010078P','706','1010720781545','2026-06-09 17:32:06','ACTIVO'),
(3026,'CI0720010081P','707','1010720811834','2026-06-09 17:32:06','ACTIVO'),
(3027,'CI0720010081P','707','1010720811835','2026-06-09 17:32:06','ACTIVO'),
(3028,'CI0720010081P','707','1010720811836','2026-06-09 17:32:06','ACTIVO'),
(3029,'CI0720010081P','707','1010720811837','2026-06-09 17:32:06','ACTIVO'),
(3030,'CI0720010081P','707','1010720811838','2026-06-09 17:32:06','ACTIVO'),
(3031,'CI0720010081P','707','1010720811839','2026-06-09 17:32:06','ACTIVO'),
(3032,'CI0720010081P','707','1010720811840','2026-06-09 17:32:06','ACTIVO'),
(3033,'CI0720010081P','707','1010720811841','2026-06-09 17:32:06','ACTIVO'),
(3034,'CI0720010081P','707','1010720811842','2026-06-09 17:32:06','ACTIVO'),
(3035,'CI0720010081P','707','1010720811843','2026-06-09 17:32:06','ACTIVO'),
(3036,'CI0720010081P','707','1010720811844','2026-06-09 17:32:06','ACTIVO'),
(3037,'CI0720010081P','707','1010720811845','2026-06-09 17:32:06','ACTIVO'),
(3038,'CI0720010084P','708','1010720841934','2026-06-09 17:32:06','ACTIVO'),
(3039,'CI0720010084P','708','1010720841935','2026-06-09 17:32:06','ACTIVO'),
(3040,'CI0720010084P','708','1010720841936','2026-06-09 17:32:06','ACTIVO'),
(3041,'CI0720010084P','708','1010720841937','2026-06-09 17:32:06','ACTIVO'),
(3042,'CI0720010084P','708','1010720841938','2026-06-09 17:32:06','ACTIVO'),
(3043,'CI0720010084P','708','1010720841939','2026-06-09 17:32:06','ACTIVO'),
(3044,'CI0720010084P','708','1010720841940','2026-06-09 17:32:06','ACTIVO'),
(3045,'CI0720010084P','708','1010720841941','2026-06-09 17:32:06','ACTIVO'),
(3046,'CI0720010084P','708','1010720841942','2026-06-09 17:32:06','ACTIVO'),
(3047,'CI0720010084P','708','1010720841943','2026-06-09 17:32:06','ACTIVO'),
(3048,'CI0720010084P','708','1010720841944','2026-06-09 17:32:06','ACTIVO'),
(3049,'CI0720010084P','708','1010720841945','2026-06-09 17:32:06','ACTIVO'),
(3050,'CI0720012068P','709','1010720692534','2026-06-09 17:32:06','ACTIVO'),
(3051,'CI0720012068P','709','1010720692535','2026-06-09 17:32:06','ACTIVO'),
(3052,'CI0720012068P','709','1010720692536','2026-06-09 17:32:06','ACTIVO'),
(3053,'CI0720012068P','709','1010720692537','2026-06-09 17:32:06','ACTIVO'),
(3054,'CI0720012068P','709','1010720692538','2026-06-09 17:32:06','ACTIVO'),
(3055,'CI0720012068P','709','1010720692539','2026-06-09 17:32:06','ACTIVO'),
(3056,'CI0720012068P','709','1010720692540','2026-06-09 17:32:06','ACTIVO'),
(3057,'CI0720012068P','709','1010720692541','2026-06-09 17:32:06','ACTIVO'),
(3058,'CI0720012068P','709','1010720692542','2026-06-09 17:32:06','ACTIVO'),
(3059,'CI0720012068P','709','1010720692543','2026-06-09 17:32:06','ACTIVO'),
(3060,'CI0720012068P','709','1010720692544','2026-06-09 17:32:06','ACTIVO'),
(3061,'CI0720012068P','709','1010720692545','2026-06-09 17:32:06','ACTIVO'),
(3062,'CI0720010071P','710','1010720711732','2026-06-09 17:32:06','ACTIVO'),
(3063,'CI0720010071P','710','1010720711733','2026-06-09 17:32:06','ACTIVO'),
(3064,'CI0720010071P','710','1010720711734','2026-06-09 17:32:06','ACTIVO'),
(3065,'CI0720010071P','710','1010720711735','2026-06-09 17:32:06','ACTIVO'),
(3066,'CI0720010071P','710','1010720711736','2026-06-09 17:32:06','ACTIVO'),
(3067,'CI0720010071P','710','1010720711737','2026-06-09 17:32:06','ACTIVO'),
(3068,'CI0720010071P','710','1010720711738','2026-06-09 17:32:06','ACTIVO'),
(3069,'CI0720010071P','710','1010720711739','2026-06-09 17:32:06','ACTIVO'),
(3070,'CI0720010071P','710','1010720711740','2026-06-09 17:32:06','ACTIVO'),
(3071,'CI0720010071P','710','1010720711741','2026-06-09 17:32:06','ACTIVO'),
(3072,'CI0720010071P','710','1010720711742','2026-06-09 17:32:06','ACTIVO'),
(3073,'CI0720010071P','710','1010720711743','2026-06-09 17:32:06','ACTIVO'),
(3074,'CI0720010071P','710','1010720711744','2026-06-09 17:32:06','ACTIVO'),
(3075,'CI0720010071P','710','1010720711745','2026-06-09 17:32:06','ACTIVO'),
(3076,'CI0720010071P','710','1010720711746','2026-06-09 17:32:06','ACTIVO'),
(3077,'CI0720010074P','711','1010720742734','2026-06-09 17:32:06','ACTIVO'),
(3078,'CI0720010074P','711','1010720742735','2026-06-09 17:32:06','ACTIVO'),
(3079,'CI0720010074P','711','1010720742736','2026-06-09 17:32:06','ACTIVO'),
(3080,'CI0720010074P','711','1010720742737','2026-06-09 17:32:06','ACTIVO'),
(3081,'CI0720010074P','711','1010720742738','2026-06-09 17:32:06','ACTIVO'),
(3082,'CI0720010074P','711','1010720742739','2026-06-09 17:32:06','ACTIVO'),
(3083,'CI0720010074P','711','1010720742740','2026-06-09 17:32:06','ACTIVO'),
(3084,'CI0720010074P','711','1010720742741','2026-06-09 17:32:06','ACTIVO'),
(3085,'CI0720010074P','711','1010720742742','2026-06-09 17:32:06','ACTIVO'),
(3086,'CI0720010074P','711','1010720742743','2026-06-09 17:32:06','ACTIVO'),
(3087,'CI0720010074P','711','1010720742744','2026-06-09 17:32:06','ACTIVO'),
(3088,'CI0720010074P','711','1010720742745','2026-06-09 17:32:06','ACTIVO'),
(3089,'CI0720011072P','713','1010720722634','2026-06-09 17:32:06','ACTIVO'),
(3090,'CI0720011072P','713','1010720722635','2026-06-09 17:32:06','ACTIVO'),
(3091,'CI0720011072P','713','1010720722636','2026-06-09 17:32:06','ACTIVO'),
(3092,'CI0720011072P','713','1010720722637','2026-06-09 17:32:06','ACTIVO'),
(3093,'CI0720011072P','713','1010720722638','2026-06-09 17:32:06','ACTIVO'),
(3094,'CI0720011072P','713','1010720722639','2026-06-09 17:32:06','ACTIVO'),
(3095,'CI0720011072P','713','1010720722640','2026-06-09 17:32:06','ACTIVO'),
(3096,'CI0720011072P','713','1010720722641','2026-06-09 17:32:06','ACTIVO'),
(3097,'CI0720011072P','713','1010720722642','2026-06-09 17:32:06','ACTIVO'),
(3098,'CI0720011072P','713','1010720722643','2026-06-09 17:32:06','ACTIVO'),
(3099,'CI0720011072P','713','1010720722644','2026-06-09 17:32:06','ACTIVO'),
(3100,'CI0720011072P','713','1010720722645','2026-06-09 17:32:06','ACTIVO'),
(3101,'CI0400014069P','715','1010400692034','2026-06-09 17:32:06','ACTIVO'),
(3102,'CI0400014069P','715','1010400692035','2026-06-09 17:32:06','ACTIVO'),
(3103,'CI0400014069P','715','1010400692036','2026-06-09 17:32:06','ACTIVO'),
(3104,'CI0400014069P','715','1010400692037','2026-06-09 17:32:06','ACTIVO'),
(3105,'CI0400014069P','715','1010400692038','2026-06-09 17:32:06','ACTIVO'),
(3106,'CI0400014069P','715','1010400692039','2026-06-09 17:32:06','ACTIVO'),
(3107,'CI0400014069P','715','1010400692040','2026-06-09 17:32:06','ACTIVO'),
(3108,'CI0400014069P','715','1010400692041','2026-06-09 17:32:06','ACTIVO'),
(3109,'CI0400014069P','715','1010400692042','2026-06-09 17:32:06','ACTIVO'),
(3110,'CI0400014069P','715','1010400692043','2026-06-09 17:32:06','ACTIVO'),
(3111,'CI0400014069P','715','1010400692044','2026-06-09 17:32:06','ACTIVO'),
(3112,'CI0400014069P','715','1010400692045','2026-06-09 17:32:06','ACTIVO'),
(3113,'CI0113014069P','716','1010113692034','2026-06-09 17:32:06','ACTIVO'),
(3114,'CI0113014069P','716','1010113692035','2026-06-09 17:32:06','ACTIVO'),
(3115,'CI0113014069P','716','1010113692036','2026-06-09 17:32:06','ACTIVO'),
(3116,'CI0113014069P','716','1010113692037','2026-06-09 17:32:06','ACTIVO'),
(3117,'CI0113014069P','716','1010113692038','2026-06-09 17:32:06','ACTIVO'),
(3118,'CI0113014069P','716','1010113692039','2026-06-09 17:32:06','ACTIVO'),
(3119,'CI0113014069P','716','1010113692040','2026-06-09 17:32:06','ACTIVO'),
(3120,'CI0113014069P','716','1010113692041','2026-06-09 17:32:06','ACTIVO'),
(3121,'CI0113014069P','716','1010113692042','2026-06-09 17:32:06','ACTIVO'),
(3122,'CI0113014069P','716','1010113692043','2026-06-09 17:32:06','ACTIVO'),
(3123,'CI0113014069P','716','1010113692044','2026-06-09 17:32:06','ACTIVO'),
(3124,'CI0113014069P','716','1010113692045','2026-06-09 17:32:06','ACTIVO'),
(3125,'CI0718010069P','718','1010100692034','2026-06-09 17:32:06','ACTIVO'),
(3126,'CI0718010069P','718','1010100692035','2026-06-09 17:32:06','ACTIVO'),
(3127,'CI0718010069P','718','1010100692036','2026-06-09 17:32:06','ACTIVO'),
(3128,'CI0718010069P','718','1010100692037','2026-06-09 17:32:06','ACTIVO'),
(3129,'CI0718010069P','718','1010100692038','2026-06-09 17:32:06','ACTIVO'),
(3130,'CI0718010069P','718','1010100692039','2026-06-09 17:32:06','ACTIVO'),
(3131,'CI0718010069P','718','1010100692040','2026-06-09 17:32:06','ACTIVO'),
(3132,'CI0718010069P','718','1010100692041','2026-06-09 17:32:06','ACTIVO'),
(3133,'CI0718010069P','718','1010100692042','2026-06-09 17:32:06','ACTIVO'),
(3134,'CI0718010069P','718','1010100692043','2026-06-09 17:32:06','ACTIVO'),
(3135,'CI0718010069P','718','1010100692044','2026-06-09 17:32:06','ACTIVO'),
(3136,'CI0718010069P','718','1010100692045','2026-06-09 17:32:06','ACTIVO'),
(3137,'CI0109019072U','729','1010109721034','2026-06-09 17:32:06','ACTIVO'),
(3138,'CI0109019072U','729','1010109721035','2026-06-09 17:32:06','ACTIVO'),
(3139,'CI0109019072U','729','1010109721036','2026-06-09 17:32:06','ACTIVO'),
(3140,'CI0109019072U','729','1010109721037','2026-06-09 17:32:06','ACTIVO'),
(3141,'CI0109019072U','729','1010109721038','2026-06-09 17:32:06','ACTIVO'),
(3142,'CI0109019072U','729','1010109721039','2026-06-09 17:32:06','ACTIVO'),
(3143,'CI0109019072U','729','1010109721040','2026-06-09 17:32:06','ACTIVO'),
(3144,'CI0109019072U','729','1010109721041','2026-06-09 17:32:06','ACTIVO'),
(3145,'CI0109019072U','729','1010109721042','2026-06-09 17:32:06','ACTIVO'),
(3146,'CI0109019072U','729','1010109721043','2026-06-09 17:32:06','ACTIVO'),
(3147,'CI0109019072U','729','1010109721044','2026-06-09 17:32:06','ACTIVO'),
(3148,'CI0109019072U','729','1010109721045','2026-06-09 17:32:06','ACTIVO'),
(3149,'CI0109017072U','730','1010109723034','2026-06-09 17:32:06','ACTIVO'),
(3150,'CI0109017072U','730','1010109723035','2026-06-09 17:32:06','ACTIVO'),
(3151,'CI0109017072U','730','1010109723036','2026-06-09 17:32:06','ACTIVO'),
(3152,'CI0109017072U','730','1010109723037','2026-06-09 17:32:06','ACTIVO'),
(3153,'CI0109017072U','730','1010109723038','2026-06-09 17:32:06','ACTIVO'),
(3154,'CI0109017072U','730','1010109723039','2026-06-09 17:32:06','ACTIVO'),
(3155,'CI0109017072U','730','1010109723040','2026-06-09 17:32:06','ACTIVO'),
(3156,'CI0109017072U','730','1010109723041','2026-06-09 17:32:06','ACTIVO'),
(3157,'CI0109017072U','730','1010109723042','2026-06-09 17:32:06','ACTIVO'),
(3158,'CI0109017072U','730','1010109723043','2026-06-09 17:32:06','ACTIVO'),
(3159,'CI0109017072U','730','1010109723044','2026-06-09 17:32:06','ACTIVO'),
(3160,'CI0109017072U','730','1010109723045','2026-06-09 17:32:06','ACTIVO'),
(3161,'CI0109025072U','731','1010109723334','2026-06-09 17:32:06','ACTIVO'),
(3162,'CI0109025072U','731','1010109723335','2026-06-09 17:32:06','ACTIVO'),
(3163,'CI0109025072U','731','1010109723336','2026-06-09 17:32:06','ACTIVO'),
(3164,'CI0109025072U','731','1010109723337','2026-06-09 17:32:06','ACTIVO'),
(3165,'CI0109025072U','731','1010109723338','2026-06-09 17:32:06','ACTIVO'),
(3166,'CI0109025072U','731','1010109723339','2026-06-09 17:32:06','ACTIVO'),
(3167,'CI0109025072U','731','1010109723340','2026-06-09 17:32:06','ACTIVO'),
(3168,'CI0109025072U','731','1010109723341','2026-06-09 17:32:06','ACTIVO'),
(3169,'CI0109025072U','731','1010109723342','2026-06-09 17:32:06','ACTIVO'),
(3170,'CI0109025072U','731','1010109723343','2026-06-09 17:32:06','ACTIVO'),
(3171,'CI0109025072U','731','1010109723344','2026-06-09 17:32:06','ACTIVO'),
(3172,'CI0109025072U','731','1010109723345','2026-06-09 17:32:06','ACTIVO'),
(3173,'CI0109016072U','732','1010109723234','2026-06-09 17:32:06','ACTIVO'),
(3174,'CI0109016072U','732','1010109723235','2026-06-09 17:32:06','ACTIVO'),
(3175,'CI0109016072U','732','1010109723236','2026-06-09 17:32:06','ACTIVO'),
(3176,'CI0109016072U','732','1010109723237','2026-06-09 17:32:06','ACTIVO'),
(3177,'CI0109016072U','732','1010109723238','2026-06-09 17:32:06','ACTIVO'),
(3178,'CI0109016072U','732','1010109723239','2026-06-09 17:32:06','ACTIVO'),
(3179,'CI0109016072U','732','1010109723240','2026-06-09 17:32:06','ACTIVO'),
(3180,'CI0109016072U','732','1010109723241','2026-06-09 17:32:06','ACTIVO'),
(3181,'CI0109016072U','732','1010109723242','2026-06-09 17:32:06','ACTIVO'),
(3182,'CI0109016072U','732','1010109723243','2026-06-09 17:32:06','ACTIVO'),
(3183,'CI0109016072U','732','1010109723244','2026-06-09 17:32:06','ACTIVO'),
(3184,'CI0109016072U','732','1010109723245','2026-06-09 17:32:06','ACTIVO'),
(3185,'CI0500019072U','736','1010500722634','2026-06-09 17:32:06','ACTIVO'),
(3186,'CI0500019072U','736','1010500722635','2026-06-09 17:32:06','ACTIVO'),
(3187,'CI0500019072U','736','1010500722636','2026-06-09 17:32:06','ACTIVO'),
(3188,'CI0500019072U','736','1010500722637','2026-06-09 17:32:06','ACTIVO'),
(3189,'CI0500019072U','736','1010500722638','2026-06-09 17:32:06','ACTIVO'),
(3190,'CI0500019072U','736','1010500722639','2026-06-09 17:32:06','ACTIVO'),
(3191,'CI0500019072U','736','1010500722640','2026-06-09 17:32:06','ACTIVO'),
(3192,'CI0500019072U','736','1010500722641','2026-06-09 17:32:06','ACTIVO'),
(3193,'CI0500019072U','736','1010500722642','2026-06-09 17:32:06','ACTIVO'),
(3194,'CI0500019072U','736','1010500722643','2026-06-09 17:32:06','ACTIVO'),
(3195,'CI0500019072U','736','1010500722644','2026-06-09 17:32:06','ACTIVO'),
(3196,'CI0500019072U','736','1010500722645','2026-06-09 17:32:06','ACTIVO'),
(3197,'CI0102011072P','739','1010103721034','2026-06-09 17:32:06','ACTIVO'),
(3198,'CI0102011072P','739','1010103721035','2026-06-09 17:32:06','ACTIVO'),
(3199,'CI0102011072P','739','1010103721036','2026-06-09 17:32:06','ACTIVO'),
(3200,'CI0102011072P','739','1010103721037','2026-06-09 17:32:06','ACTIVO'),
(3201,'CI0102011072P','739','1010103721038','2026-06-09 17:32:06','ACTIVO'),
(3202,'CI0102011072P','739','1010103721039','2026-06-09 17:32:06','ACTIVO'),
(3203,'CI0102011072P','739','1010103721040','2026-06-09 17:32:06','ACTIVO'),
(3204,'CI0102011072P','739','1010103721041','2026-06-09 17:32:06','ACTIVO'),
(3205,'CI0102011072P','739','1010103721042','2026-06-09 17:32:06','ACTIVO'),
(3206,'CI0102011072P','739','1010103721043','2026-06-09 17:32:06','ACTIVO'),
(3207,'CI0102011072P','739','1010103721044','2026-06-09 17:32:06','ACTIVO'),
(3208,'CI0102011072P','739','1010103721045','2026-06-09 17:32:06','ACTIVO'),
(3209,'CI0102012068P','741','1010103682534','2026-06-09 17:32:06','ACTIVO'),
(3210,'CI0102012068P','741','1010103682535','2026-06-09 17:32:06','ACTIVO'),
(3211,'CI0102012068P','741','1010103682536','2026-06-09 17:32:06','ACTIVO'),
(3212,'CI0102012068P','741','1010103682537','2026-06-09 17:32:06','ACTIVO'),
(3213,'CI0102012068P','741','1010103682538','2026-06-09 17:32:06','ACTIVO'),
(3214,'CI0102012068P','741','1010103682539','2026-06-09 17:32:06','ACTIVO'),
(3215,'CI0102012068P','741','1010103682540','2026-06-09 17:32:06','ACTIVO'),
(3216,'CI0102012068P','741','1010103682541','2026-06-09 17:32:06','ACTIVO'),
(3217,'CI0102012068P','741','1010103682542','2026-06-09 17:32:06','ACTIVO'),
(3218,'CI0102012068P','741','1010103682543','2026-06-09 17:32:06','ACTIVO'),
(3219,'CI0102012068P','741','1010103682544','2026-06-09 17:32:06','ACTIVO'),
(3220,'CI0102012068P','741','1010103682545','2026-06-09 17:32:06','ACTIVO'),
(3221,'CI0102061069P','742','1010103692034','2026-06-09 17:32:06','ACTIVO'),
(3222,'CI0102061069P','742','1010103692035','2026-06-09 17:32:06','ACTIVO'),
(3223,'CI0102061069P','742','1010103692036','2026-06-09 17:32:06','ACTIVO'),
(3224,'CI0102061069P','742','1010103692037','2026-06-09 17:32:06','ACTIVO'),
(3225,'CI0102061069P','742','1010103692038','2026-06-09 17:32:06','ACTIVO'),
(3226,'CI0102061069P','742','1010103692039','2026-06-09 17:32:06','ACTIVO'),
(3227,'CI0102061069P','742','1010103692040','2026-06-09 17:32:06','ACTIVO'),
(3228,'CI0102061069P','742','1010103692041','2026-06-09 17:32:06','ACTIVO'),
(3229,'CI0102061069P','742','1010103692042','2026-06-09 17:32:06','ACTIVO'),
(3230,'CI0102061069P','742','1010103692043','2026-06-09 17:32:06','ACTIVO'),
(3231,'CI0102061069P','742','1010103692044','2026-06-09 17:32:06','ACTIVO'),
(3232,'CI0102061069P','742','1010103692045','2026-06-09 17:32:06','ACTIVO'),
(3233,'CI0102018072P','743','1010103723234','2026-06-09 17:32:06','ACTIVO'),
(3234,'CI0102018072P','743','1010103723235','2026-06-09 17:32:06','ACTIVO'),
(3235,'CI0102018072P','743','1010103723236','2026-06-09 17:32:06','ACTIVO'),
(3236,'CI0102018072P','743','1010103723237','2026-06-09 17:32:06','ACTIVO'),
(3237,'CI0102018072P','743','1010103723238','2026-06-09 17:32:06','ACTIVO'),
(3238,'CI0102018072P','743','1010103723239','2026-06-09 17:32:06','ACTIVO'),
(3239,'CI0102018072P','743','1010103723240','2026-06-09 17:32:06','ACTIVO'),
(3240,'CI0102018072P','743','1010103723241','2026-06-09 17:32:06','ACTIVO'),
(3241,'CI0102018072P','743','1010103723242','2026-06-09 17:32:06','ACTIVO'),
(3242,'CI0102018072P','743','1010103723243','2026-06-09 17:32:06','ACTIVO'),
(3243,'CI0102018072P','743','1010103723244','2026-06-09 17:32:06','ACTIVO'),
(3244,'CI0102018072P','743','1010103723245','2026-06-09 17:32:06','ACTIVO'),
(3245,'CI0104011072P','745','1010104722634','2026-06-09 17:32:06','ACTIVO'),
(3246,'CI0104011072P','745','1010104722635','2026-06-09 17:32:06','ACTIVO'),
(3247,'CI0104011072P','745','1010104722636','2026-06-09 17:32:06','ACTIVO'),
(3248,'CI0104011072P','745','1010104722637','2026-06-09 17:32:06','ACTIVO'),
(3249,'CI0104011072P','745','1010104722638','2026-06-09 17:32:06','ACTIVO'),
(3250,'CI0104011072P','745','1010104722639','2026-06-09 17:32:06','ACTIVO'),
(3251,'CI0104011072P','745','1010104722640','2026-06-09 17:32:06','ACTIVO'),
(3252,'CI0104011072P','745','1010104722641','2026-06-09 17:32:06','ACTIVO'),
(3253,'CI0104011072P','745','1010104722642','2026-06-09 17:32:06','ACTIVO'),
(3254,'CI0104011072P','745','1010104722643','2026-06-09 17:32:06','ACTIVO'),
(3255,'CI0104011072P','745','1010104722644','2026-06-09 17:32:06','ACTIVO'),
(3256,'CI0104011072P','745','1010104722645','2026-06-09 17:32:06','ACTIVO'),
(3257,'CI0111010069U','755','1010111692034','2026-06-09 17:32:06','ACTIVO'),
(3258,'CI0111010069U','755','1010111692035','2026-06-09 17:32:06','ACTIVO'),
(3259,'CI0111010069U','755','1010111692036','2026-06-09 17:32:06','ACTIVO'),
(3260,'CI0111010069U','755','1010111692037','2026-06-09 17:32:06','ACTIVO'),
(3261,'CI0111010069U','755','1010111692038','2026-06-09 17:32:06','ACTIVO'),
(3262,'CI0111010069U','755','1010111692039','2026-06-09 17:32:06','ACTIVO'),
(3263,'CI0111010069U','755','1010111692040','2026-06-09 17:32:06','ACTIVO'),
(3264,'CI0111010069U','755','1010111692041','2026-06-09 17:32:06','ACTIVO'),
(3265,'CI0111010069U','755','1010111692042','2026-06-09 17:32:06','ACTIVO'),
(3266,'CI0111010069U','755','1010111692043','2026-06-09 17:32:06','ACTIVO'),
(3267,'CI0111010069U','755','1010111692044','2026-06-09 17:32:06','ACTIVO'),
(3268,'CI0111010069U','755','1010111692045','2026-06-09 17:32:06','ACTIVO'),
(3269,'CI0150064071U','760','1010150711734','2026-06-09 17:32:06','ACTIVO'),
(3270,'CI0150064071U','760','1010150711735','2026-06-09 17:32:06','ACTIVO'),
(3271,'CI0150064071U','760','1010150711736','2026-06-09 17:32:06','ACTIVO'),
(3272,'CI0150064071U','760','1010150711737','2026-06-09 17:32:06','ACTIVO'),
(3273,'CI0150064071U','760','1010150711738','2026-06-09 17:32:06','ACTIVO'),
(3274,'CI0150064071U','760','1010150711739','2026-06-09 17:32:06','ACTIVO'),
(3275,'CI0150064071U','760','1010150711740','2026-06-09 17:32:06','ACTIVO'),
(3276,'CI0150064071U','760','1010150711741','2026-06-09 17:32:06','ACTIVO'),
(3277,'CI0150064071U','760','1010150711742','2026-06-09 17:32:06','ACTIVO'),
(3278,'CI0150064071U','760','1010150711743','2026-06-09 17:32:06','ACTIVO'),
(3279,'CI0150064071U','760','1010150711744','2026-06-09 17:32:06','ACTIVO'),
(3280,'CI0150064071U','760','1010150711745','2026-06-09 17:32:06','ACTIVO'),
(3281,'CI0150062073U','761','1010150731834','2026-06-09 17:32:06','ACTIVO'),
(3282,'CI0150062073U','761','1010150731835','2026-06-09 17:32:06','ACTIVO'),
(3283,'CI0150062073U','761','1010150731836','2026-06-09 17:32:06','ACTIVO'),
(3284,'CI0150062073U','761','1010150731837','2026-06-09 17:32:06','ACTIVO'),
(3285,'CI0150062073U','761','1010150731838','2026-06-09 17:32:06','ACTIVO'),
(3286,'CI0150062073U','761','1010150731839','2026-06-09 17:32:06','ACTIVO'),
(3287,'CI0150062073U','761','1010150731840','2026-06-09 17:32:06','ACTIVO'),
(3288,'CI0150062073U','761','1010150731841','2026-06-09 17:32:06','ACTIVO'),
(3289,'CI0150062073U','761','1010150731842','2026-06-09 17:32:06','ACTIVO'),
(3290,'CI0150062073U','761','1010150731843','2026-06-09 17:32:06','ACTIVO'),
(3291,'CI0150062073U','761','1010150731844','2026-06-09 17:32:06','ACTIVO'),
(3292,'CI0150062073U','761','1010150731845','2026-06-09 17:32:06','ACTIVO'),
(3293,'CI0151065071U','762','1010151711734','2026-06-09 17:32:06','ACTIVO'),
(3294,'CI0151065071U','762','1010151711735','2026-06-09 17:32:06','ACTIVO'),
(3295,'CI0151065071U','762','1010151711736','2026-06-09 17:32:06','ACTIVO'),
(3296,'CI0151065071U','762','1010151711737','2026-06-09 17:32:06','ACTIVO'),
(3297,'CI0151065071U','762','1010151711738','2026-06-09 17:32:06','ACTIVO'),
(3298,'CI0151065071U','762','1010151711739','2026-06-09 17:32:06','ACTIVO'),
(3299,'CI0151065071U','762','1010151711740','2026-06-09 17:32:06','ACTIVO'),
(3300,'CI0151065071U','762','1010151711741','2026-06-09 17:32:06','ACTIVO'),
(3301,'CI0151065071U','762','1010151711742','2026-06-09 17:32:06','ACTIVO'),
(3302,'CI0151065071U','762','1010151711743','2026-06-09 17:32:06','ACTIVO'),
(3303,'CI0151065071U','762','1010151711744','2026-06-09 17:32:06','ACTIVO'),
(3304,'CI0151065071U','762','1010151711745','2026-06-09 17:32:06','ACTIVO'),
(3305,'CI0151063073U','763','1010151731834','2026-06-09 17:32:06','ACTIVO'),
(3306,'CI0151063073U','763','1010151731835','2026-06-09 17:32:06','ACTIVO'),
(3307,'CI0151063073U','763','1010151731836','2026-06-09 17:32:06','ACTIVO'),
(3308,'CI0151063073U','763','1010151731837','2026-06-09 17:32:06','ACTIVO'),
(3309,'CI0151063073U','763','1010151731838','2026-06-09 17:32:06','ACTIVO'),
(3310,'CI0151063073U','763','1010151731839','2026-06-09 17:32:06','ACTIVO'),
(3311,'CI0151063073U','763','1010151731840','2026-06-09 17:32:06','ACTIVO'),
(3312,'CI0151063073U','763','1010151731841','2026-06-09 17:32:06','ACTIVO'),
(3313,'CI0151063073U','763','1010151731842','2026-06-09 17:32:06','ACTIVO'),
(3314,'CI0151063073U','763','1010151731843','2026-06-09 17:32:06','ACTIVO'),
(3315,'CI0151063073U','763','1010151731844','2026-06-09 17:32:06','ACTIVO'),
(3316,'CI0151063073U','763','1010151731845','2026-06-09 17:32:06','ACTIVO'),
(3317,'CI0307033076P','787','1010321761934','2026-06-09 17:32:06','ACTIVO'),
(3318,'CI0307033076P','787','1010321761935','2026-06-09 17:32:06','ACTIVO'),
(3319,'CI0307033076P','787','1010321761936','2026-06-09 17:32:06','ACTIVO'),
(3320,'CI0307033076P','787','1010321761937','2026-06-09 17:32:06','ACTIVO'),
(3321,'CI0307033076P','787','1010321761938','2026-06-09 17:32:06','ACTIVO'),
(3322,'CI0307033076P','787','1010321761939','2026-06-09 17:32:06','ACTIVO'),
(3323,'CI0307033076P','787','1010321761940','2026-06-09 17:32:06','ACTIVO'),
(3324,'CI0307033076P','787','1010321761941','2026-06-09 17:32:06','ACTIVO'),
(3325,'CI0307033076P','787','1010321761942','2026-06-09 17:32:06','ACTIVO'),
(3326,'CI0307033076P','787','1010321761943','2026-06-09 17:32:06','ACTIVO'),
(3327,'CI0307033076P','787','1010321761944','2026-06-09 17:32:06','ACTIVO'),
(3328,'CI0307033076P','787','1010321761945','2026-06-09 17:32:06','ACTIVO'),
(3329,'CI0307010070U','788','1010307701534','2026-06-09 17:32:06','ACTIVO'),
(3330,'CI0307010070U','788','1010307701535','2026-06-09 17:32:06','ACTIVO'),
(3331,'CI0307010070U','788','1010307701536','2026-06-09 17:32:06','ACTIVO'),
(3332,'CI0307010070U','788','1010307701537','2026-06-09 17:32:06','ACTIVO'),
(3333,'CI0307010070U','788','1010307701538','2026-06-09 17:32:06','ACTIVO'),
(3334,'CI0307010070U','788','1010307701539','2026-06-09 17:32:06','ACTIVO'),
(3335,'CI0307010070U','788','1010307701540','2026-06-09 17:32:06','ACTIVO'),
(3336,'CI0307010070U','788','1010307701541','2026-06-09 17:32:06','ACTIVO'),
(3337,'CI0307010070U','788','1010307701542','2026-06-09 17:32:06','ACTIVO'),
(3338,'CI0307010070U','788','1010307701543','2026-06-09 17:32:06','ACTIVO'),
(3339,'CI0307010070U','788','1010307701544','2026-06-09 17:32:06','ACTIVO'),
(3340,'CI0307010070U','788','1010307701545','2026-06-09 17:32:06','ACTIVO'),
(3341,'CI0700033076P','790','1010700761934','2026-06-09 17:32:06','ACTIVO'),
(3342,'CI0700033076P','790','1010700761935','2026-06-09 17:32:06','ACTIVO'),
(3343,'CI0700033076P','790','1010700761936','2026-06-09 17:32:06','ACTIVO'),
(3344,'CI0700033076P','790','1010700761937','2026-06-09 17:32:06','ACTIVO'),
(3345,'CI0700033076P','790','1010700761938','2026-06-09 17:32:06','ACTIVO'),
(3346,'CI0700033076P','790','1010700761939','2026-06-09 17:32:06','ACTIVO'),
(3347,'CI0700033076P','790','1010700761940','2026-06-09 17:32:06','ACTIVO'),
(3348,'CI0700033076P','790','1010700761941','2026-06-09 17:32:06','ACTIVO'),
(3349,'CI0700033076P','790','1010700761942','2026-06-09 17:32:06','ACTIVO'),
(3350,'CI0700033076P','790','1010700761943','2026-06-09 17:32:06','ACTIVO'),
(3351,'CI0700033076P','790','1010700761944','2026-06-09 17:32:06','ACTIVO'),
(3352,'CI0700033076P','790','1010700761945','2026-06-09 17:32:06','ACTIVO'),
(3353,'CI0107037074C','676','1010107742734','2026-06-09 17:32:06','ACTIVO'),
(3354,'CI0107037074C','676','1010107742735','2026-06-09 17:32:06','ACTIVO'),
(3355,'CI0107037074C','676','1010107742736','2026-06-09 17:32:06','ACTIVO'),
(3356,'CI0107037074C','676','1010107742737','2026-06-09 17:32:06','ACTIVO'),
(3357,'CI0107037074C','676','1010107742738','2026-06-09 17:32:06','ACTIVO'),
(3358,'CI0107037074C','676','1010107742739','2026-06-09 17:32:06','ACTIVO'),
(3359,'CI0107037074C','676','1010107742740','2026-06-09 17:32:06','ACTIVO'),
(3360,'CI0107037074C','676','1010107742741','2026-06-09 17:32:06','ACTIVO'),
(3361,'CI0107037074C','676','1010107742742','2026-06-09 17:32:06','ACTIVO'),
(3362,'CI0107037074C','676','1010107742743','2026-06-09 17:32:06','ACTIVO'),
(3363,'CI0107037074C','676','1010107742744','2026-06-09 17:32:06','ACTIVO'),
(3364,'CI0107037074C','676','1010107742745','2026-06-09 17:32:06','ACTIVO'),
(3365,'CI0107036076C','677','1010107761934','2026-06-09 17:32:06','ACTIVO'),
(3366,'CI0107036076C','677','1010107761935','2026-06-09 17:32:06','ACTIVO'),
(3367,'CI0107036076C','677','1010107761936','2026-06-09 17:32:06','ACTIVO'),
(3368,'CI0107036076C','677','1010107761937','2026-06-09 17:32:06','ACTIVO'),
(3369,'CI0107036076C','677','1010107761938','2026-06-09 17:32:06','ACTIVO'),
(3370,'CI0107036076C','677','1010107761939','2026-06-09 17:32:06','ACTIVO'),
(3371,'CI0107036076C','677','1010107761940','2026-06-09 17:32:06','ACTIVO'),
(3372,'CI0107036076C','677','1010107761941','2026-06-09 17:32:06','ACTIVO'),
(3373,'CI0107036076C','677','1010107761942','2026-06-09 17:32:06','ACTIVO'),
(3374,'CI0107036076C','677','1010107761943','2026-06-09 17:32:06','ACTIVO'),
(3375,'CI0107036076C','677','1010107761944','2026-06-09 17:32:06','ACTIVO'),
(3376,'CI0107036076C','677','1010107761945','2026-06-09 17:32:06','ACTIVO'),
(3377,'CI0107039071C','678','1010107711734','2026-06-09 17:32:06','ACTIVO'),
(3378,'CI0107039071C','678','1010107711735','2026-06-09 17:32:06','ACTIVO'),
(3379,'CI0107039071C','678','1010107711736','2026-06-09 17:32:06','ACTIVO'),
(3380,'CI0107039071C','678','1010107711737','2026-06-09 17:32:06','ACTIVO'),
(3381,'CI0107039071C','678','1010107711738','2026-06-09 17:32:06','ACTIVO'),
(3382,'CI0107039071C','678','1010107711739','2026-06-09 17:32:06','ACTIVO'),
(3383,'CI0107039071C','678','1010107711740','2026-06-09 17:32:06','ACTIVO'),
(3384,'CI0107039071C','678','1010107711741','2026-06-09 17:32:06','ACTIVO'),
(3385,'CI0107039071C','678','1010107711742','2026-06-09 17:32:06','ACTIVO'),
(3386,'CI0107039071C','678','1010107711743','2026-06-09 17:32:06','ACTIVO'),
(3387,'CI0107039071C','678','1010107711744','2026-06-09 17:32:06','ACTIVO'),
(3388,'CI0107039071C','678','1010107711745','2026-06-09 17:32:06','ACTIVO'),
(3389,'CI0107035073C','679','1010107731834','2026-06-09 17:32:06','ACTIVO'),
(3390,'CI0107035073C','679','1010107731835','2026-06-09 17:32:06','ACTIVO'),
(3391,'CI0107035073C','679','1010107731836','2026-06-09 17:32:06','ACTIVO'),
(3392,'CI0107035073C','679','1010107731837','2026-06-09 17:32:06','ACTIVO'),
(3393,'CI0107035073C','679','1010107731838','2026-06-09 17:32:06','ACTIVO'),
(3394,'CI0107035073C','679','1010107731839','2026-06-09 17:32:06','ACTIVO'),
(3395,'CI0107035073C','679','1010107731840','2026-06-09 17:32:06','ACTIVO'),
(3396,'CI0107035073C','679','1010107731841','2026-06-09 17:32:06','ACTIVO'),
(3397,'CI0107035073C','679','1010107731842','2026-06-09 17:32:06','ACTIVO'),
(3398,'CI0107035073C','679','1010107731843','2026-06-09 17:32:06','ACTIVO'),
(3399,'CI0107035073C','679','1010107731844','2026-06-09 17:32:06','ACTIVO'),
(3400,'CI0107035073C','679','1010107731845','2026-06-09 17:32:06','ACTIVO'),
(3401,'CI0105037074C','680','1010105742734','2026-06-09 17:32:06','ACTIVO'),
(3402,'CI0105037074C','680','1010105742735','2026-06-09 17:32:06','ACTIVO'),
(3403,'CI0105037074C','680','1010105742736','2026-06-09 17:32:06','ACTIVO'),
(3404,'CI0105037074C','680','1010105742737','2026-06-09 17:32:06','ACTIVO'),
(3405,'CI0105037074C','680','1010105742738','2026-06-09 17:32:06','ACTIVO'),
(3406,'CI0105037074C','680','1010105742739','2026-06-09 17:32:06','ACTIVO'),
(3407,'CI0105037074C','680','1010105742740','2026-06-09 17:32:06','ACTIVO'),
(3408,'CI0105037074C','680','1010105742741','2026-06-09 17:32:06','ACTIVO'),
(3409,'CI0105037074C','680','1010105742742','2026-06-09 17:32:06','ACTIVO'),
(3410,'CI0105037074C','680','1010105742743','2026-06-09 17:32:06','ACTIVO'),
(3411,'CI0105037074C','680','1010105742744','2026-06-09 17:32:06','ACTIVO'),
(3412,'CI0105037074C','680','1010105742745','2026-06-09 17:32:06','ACTIVO'),
(3413,'CI0105036076C','681','1010105761934','2026-06-09 17:32:06','ACTIVO'),
(3414,'CI0105036076C','681','1010105761935','2026-06-09 17:32:06','ACTIVO'),
(3415,'CI0105036076C','681','1010105761936','2026-06-09 17:32:06','ACTIVO'),
(3416,'CI0105036076C','681','1010105761937','2026-06-09 17:32:06','ACTIVO'),
(3417,'CI0105036076C','681','1010105761938','2026-06-09 17:32:06','ACTIVO'),
(3418,'CI0105036076C','681','1010105761939','2026-06-09 17:32:06','ACTIVO'),
(3419,'CI0105036076C','681','1010105761940','2026-06-09 17:32:06','ACTIVO'),
(3420,'CI0105036076C','681','1010105761941','2026-06-09 17:32:06','ACTIVO'),
(3421,'CI0105036076C','681','1010105761942','2026-06-09 17:32:06','ACTIVO'),
(3422,'CI0105036076C','681','1010105761943','2026-06-09 17:32:06','ACTIVO'),
(3423,'CI0105036076C','681','1010105761944','2026-06-09 17:32:06','ACTIVO'),
(3424,'CI0105036076C','681','1010105761945','2026-06-09 17:32:06','ACTIVO'),
(3425,'CI0105039071C','682','1010105711734','2026-06-09 17:32:06','ACTIVO'),
(3426,'CI0105039071C','682','1010105711735','2026-06-09 17:32:06','ACTIVO'),
(3427,'CI0105039071C','682','1010105711736','2026-06-09 17:32:06','ACTIVO'),
(3428,'CI0105039071C','682','1010105711737','2026-06-09 17:32:06','ACTIVO'),
(3429,'CI0105039071C','682','1010105711738','2026-06-09 17:32:06','ACTIVO'),
(3430,'CI0105039071C','682','1010105711739','2026-06-09 17:32:06','ACTIVO'),
(3431,'CI0105039071C','682','1010105711740','2026-06-09 17:32:06','ACTIVO'),
(3432,'CI0105039071C','682','1010105711741','2026-06-09 17:32:06','ACTIVO'),
(3433,'CI0105039071C','682','1010105711742','2026-06-09 17:32:06','ACTIVO'),
(3434,'CI0105039071C','682','1010105711743','2026-06-09 17:32:06','ACTIVO'),
(3435,'CI0105039071C','682','1010105711744','2026-06-09 17:32:06','ACTIVO'),
(3436,'CI0105039071C','682','1010105711745','2026-06-09 17:32:06','ACTIVO'),
(3437,'CI0105035073C','683','1010105731834','2026-06-09 17:32:06','ACTIVO'),
(3438,'CI0105035073C','683','1010105731835','2026-06-09 17:32:06','ACTIVO'),
(3439,'CI0105035073C','683','1010105731836','2026-06-09 17:32:06','ACTIVO'),
(3440,'CI0105035073C','683','1010105731837','2026-06-09 17:32:06','ACTIVO'),
(3441,'CI0105035073C','683','1010105731838','2026-06-09 17:32:06','ACTIVO'),
(3442,'CI0105035073C','683','1010105731839','2026-06-09 17:32:06','ACTIVO'),
(3443,'CI0105035073C','683','1010105731840','2026-06-09 17:32:06','ACTIVO'),
(3444,'CI0105035073C','683','1010105731841','2026-06-09 17:32:06','ACTIVO'),
(3445,'CI0105035073C','683','1010105731842','2026-06-09 17:32:06','ACTIVO'),
(3446,'CI0105035073C','683','1010105731843','2026-06-09 17:32:06','ACTIVO'),
(3447,'CI0105035073C','683','1010105731844','2026-06-09 17:32:06','ACTIVO'),
(3448,'CI0105035073C','683','1010105731845','2026-06-09 17:32:06','ACTIVO'),
(3449,'CI0105013069C','687','1010105692034','2026-06-09 17:32:06','ACTIVO'),
(3450,'CI0105013069C','687','1010105692035','2026-06-09 17:32:06','ACTIVO'),
(3451,'CI0105013069C','687','1010105692036','2026-06-09 17:32:06','ACTIVO'),
(3452,'CI0105013069C','687','1010105692037','2026-06-09 17:32:06','ACTIVO'),
(3453,'CI0105013069C','687','1010105692038','2026-06-09 17:32:06','ACTIVO'),
(3454,'CI0105013069C','687','1010105692039','2026-06-09 17:32:06','ACTIVO'),
(3455,'CI0105013069C','687','1010105692040','2026-06-09 17:32:06','ACTIVO'),
(3456,'CI0105013069C','687','1010105692041','2026-06-09 17:32:06','ACTIVO'),
(3457,'CI0105013069C','687','1010105692042','2026-06-09 17:32:06','ACTIVO'),
(3458,'CI0105013069C','687','1010105692043','2026-06-09 17:32:06','ACTIVO'),
(3459,'CI0105013069C','687','1010105692044','2026-06-09 17:32:06','ACTIVO'),
(3460,'CI0105013069C','687','1010105692045','2026-06-09 17:32:06','ACTIVO'),
(3461,'CI0107013069C','688','1010107692033','2026-06-09 17:32:06','ACTIVO'),
(3462,'CI0107013069C','688','1010107692034','2026-06-09 17:32:06','ACTIVO'),
(3463,'CI0107013069C','688','1010107692035','2026-06-09 17:32:06','ACTIVO'),
(3464,'CI0107013069C','688','1010107692036','2026-06-09 17:32:06','ACTIVO'),
(3465,'CI0107013069C','688','1010107692037','2026-06-09 17:32:06','ACTIVO'),
(3466,'CI0107013069C','688','1010107692038','2026-06-09 17:32:06','ACTIVO'),
(3467,'CI0107013069C','688','1010107692039','2026-06-09 17:32:06','ACTIVO'),
(3468,'CI0107013069C','688','1010107692040','2026-06-09 17:32:06','ACTIVO'),
(3469,'CI0107013069C','688','1010107692041','2026-06-09 17:32:06','ACTIVO'),
(3470,'CI0107013069C','688','1010107692042','2026-06-09 17:32:06','ACTIVO'),
(3471,'CI0107013069C','688','1010107692043','2026-06-09 17:32:06','ACTIVO'),
(3472,'CI0107013069C','688','1010107692044','2026-06-09 17:32:06','ACTIVO'),
(3473,'CI0107013069C','688','1010107692045','2026-06-09 17:32:06','ACTIVO'),
(3474,'CI0107013069C','688','1010107692046','2026-06-09 17:32:06','ACTIVO'),
(3475,'CI0307010062P','625','1010307621535','2026-06-09 17:32:06','ACTIVO'),
(3476,'CI0307010062P','625','1010307621536','2026-06-09 17:32:06','ACTIVO'),
(3477,'CI0307010062P','625','1010307621537','2026-06-09 17:32:06','ACTIVO'),
(3478,'CI0307010062P','625','1010307621538','2026-06-09 17:32:06','ACTIVO'),
(3479,'CI0307010062P','625','1010307621539','2026-06-09 17:32:06','ACTIVO'),
(3480,'CI0307010062P','625','1010307621540','2026-06-09 17:32:06','ACTIVO'),
(3481,'CI0307010062P','625','1010307621541','2026-06-09 17:32:06','ACTIVO'),
(3482,'CI0307010062P','625','1010307621542','2026-06-09 17:32:06','ACTIVO'),
(3483,'CI0307010062P','625','1010307621543','2026-06-09 17:32:06','ACTIVO'),
(3484,'CI0307010062P','625','1010307621544','2026-06-09 17:32:06','ACTIVO'),
(3485,'CI0307010062P','625','1010307621545','2026-06-09 17:32:06','ACTIVO'),
(3486,'CI0307010062P','625','1010307621546','2026-06-09 17:32:06','ACTIVO'),
(3487,'CI0307010062P','625','1010307621547','2026-06-09 17:32:06','ACTIVO'),
(3488,'CI0307010062P','625','1010307621548','2026-06-09 17:32:06','ACTIVO'),
(3489,'CI0103012068P','451','10101031202433','2026-06-09 17:32:06','ACTIVO'),
(3490,'CI0103012068P','451','10101031202434','2026-06-09 17:32:06','ACTIVO'),
(3491,'CI0103012068P','451','10101031202435','2026-06-09 17:32:06','ACTIVO'),
(3492,'CI0103012068P','451','10101031202436','2026-06-09 17:32:06','ACTIVO'),
(3493,'CI0103012068P','451','10101031202437','2026-06-09 17:32:06','ACTIVO'),
(3494,'CI0103012068P','451','10101031202438','2026-06-09 17:32:06','ACTIVO'),
(3495,'CI0103012068P','451','10101031202439','2026-06-09 17:32:06','ACTIVO'),
(3496,'CI0103012068P','451','10101031202440','2026-06-09 17:32:06','ACTIVO'),
(3497,'CI0103012068P','451','10101031202441','2026-06-09 17:32:06','ACTIVO'),
(3498,'CI0103012068P','451','10101031202442','2026-06-09 17:32:06','ACTIVO'),
(3499,'CI0103012068P','451','10101031202443','2026-06-09 17:32:06','ACTIVO'),
(3500,'CI0103012068P','451','10101031202444','2026-06-09 17:32:06','ACTIVO'),
(3501,'CI0103012068P','451','10101031202445','2026-06-09 17:32:06','ACTIVO'),
(3502,'CI0103012068P','451','10101031202446','2026-06-09 17:32:06','ACTIVO'),
(3503,'CI0103012068P','451','10101031202447','2026-06-09 17:32:06','ACTIVO'),
(3504,'CI0103012068P','451','10101031202448','2026-06-09 17:32:06','ACTIVO'),
(3505,'CI0103012068P','451','10101031202449','2026-06-09 17:32:06','ACTIVO'),
(3506,'CI0103022069P','452','10101032200333','2026-06-09 17:32:06','ACTIVO'),
(3507,'CI0103022069P','452','10101032200334','2026-06-09 17:32:06','ACTIVO'),
(3508,'CI0103022069P','452','10101032200335','2026-06-09 17:32:06','ACTIVO'),
(3509,'CI0103022069P','452','10101032200336','2026-06-09 17:32:06','ACTIVO'),
(3510,'CI0103022069P','452','10101032200337','2026-06-09 17:32:06','ACTIVO'),
(3511,'CI0103022069P','452','10101032200338','2026-06-09 17:32:06','ACTIVO'),
(3512,'CI0103022069P','452','10101032200339','2026-06-09 17:32:06','ACTIVO'),
(3513,'CI0103022069P','452','10101032200340','2026-06-09 17:32:06','ACTIVO'),
(3514,'CI0103022069P','452','10101032200341','2026-06-09 17:32:06','ACTIVO'),
(3515,'CI0103022069P','452','10101032200342','2026-06-09 17:32:06','ACTIVO'),
(3516,'CI0103022069P','452','10101032200343','2026-06-09 17:32:06','ACTIVO'),
(3517,'CI0103022069P','452','10101032200344','2026-06-09 17:32:06','ACTIVO'),
(3518,'CI0103022069P','452','10101032200345','2026-06-09 17:32:06','ACTIVO'),
(3519,'CI0103022069P','452','10101032200346','2026-06-09 17:32:06','ACTIVO'),
(3520,'CI0103022069P','452','10101032200347','2026-06-09 17:32:06','ACTIVO'),
(3521,'CI0103022069P','452','10101032200348','2026-06-09 17:32:06','ACTIVO'),
(3522,'CI0103022069P','452','10101032200349','2026-06-09 17:32:06','ACTIVO'),
(3523,'CI0102010069P','738','10101021002033','2026-06-09 17:32:06','ACTIVO'),
(3524,'CI0102010069P','738','10101021002034','2026-06-09 17:32:06','ACTIVO'),
(3525,'CI0102010069P','738','10101021002035','2026-06-09 17:32:06','ACTIVO'),
(3526,'CI0102010069P','738','10101021002036','2026-06-09 17:32:06','ACTIVO'),
(3527,'CI0102010069P','738','10101021002037','2026-06-09 17:32:06','ACTIVO'),
(3528,'CI0102010069P','738','10101021002038','2026-06-09 17:32:06','ACTIVO'),
(3529,'CI0102010069P','738','10101021002039','2026-06-09 17:32:06','ACTIVO'),
(3530,'CI0102010069P','738','10101021002040','2026-06-09 17:32:06','ACTIVO'),
(3531,'CI0102010069P','738','10101021002041','2026-06-09 17:32:06','ACTIVO'),
(3532,'CI0102010069P','738','10101021002042','2026-06-09 17:32:06','ACTIVO'),
(3533,'CI0102010069P','738','10101021002043','2026-06-09 17:32:06','ACTIVO'),
(3534,'CI0102010069P','738','10101021002044','2026-06-09 17:32:06','ACTIVO'),
(3535,'CI0102010069P','738','10101021002045','2026-06-09 17:32:06','ACTIVO'),
(3536,'CI0102010069P','738','10101021002046','2026-06-09 17:32:06','ACTIVO'),
(3537,'CI0102010069P','738','10101021002047','2026-06-09 17:32:06','ACTIVO'),
(3538,'CI0102010069P','738','10101021002048','2026-06-09 17:32:06','ACTIVO'),
(3539,'CI0102010069P','738','10101021002049','2026-06-09 17:32:06','ACTIVO'),
(3540,'CI0104010069P','746','1010104692634','2026-06-09 17:32:06','ACTIVO'),
(3541,'CI0104010069P','746','1010104692635','2026-06-09 17:32:06','ACTIVO'),
(3542,'CI0104010069P','746','1010104692636','2026-06-09 17:32:06','ACTIVO'),
(3543,'CI0104010069P','746','1010104692637','2026-06-09 17:32:06','ACTIVO'),
(3544,'CI0104010069P','746','1010104692638','2026-06-09 17:32:06','ACTIVO'),
(3545,'CI0104010069P','746','1010104692639','2026-06-09 17:32:06','ACTIVO'),
(3546,'CI0104010069P','746','1010104692640','2026-06-09 17:32:06','ACTIVO'),
(3547,'CI0104010069P','746','1010104692641','2026-06-09 17:32:06','ACTIVO'),
(3548,'CI0104010069P','746','1010104692642','2026-06-09 17:32:06','ACTIVO'),
(3549,'CI0104010069P','746','1010104692643','2026-06-09 17:32:06','ACTIVO'),
(3550,'CI0104010069P','746','1010104692644','2026-06-09 17:32:06','ACTIVO'),
(3551,'CI0104010069P','746','1010104692645','2026-06-09 17:32:06','ACTIVO'),
(3552,'CI0104010069P','746','1010104692646','2026-06-09 17:32:06','ACTIVO'),
(3553,'CI0104010069P','746','1010104692647','2026-06-09 17:32:06','ACTIVO'),
(3554,'CI0104010069P','746','1010104692648','2026-06-09 17:32:06','ACTIVO'),
(3555,'CI0720010110P','764','1010720110234','2026-06-09 17:32:06','ACTIVO'),
(3556,'CI0720010110P','764','1010720110235','2026-06-09 17:32:06','ACTIVO'),
(3557,'CI0720010110P','764','1010720110236','2026-06-09 17:32:06','ACTIVO'),
(3558,'CI0720010110P','764','1010720110237','2026-06-09 17:32:06','ACTIVO'),
(3559,'CI0720010110P','764','1010720110238','2026-06-09 17:32:06','ACTIVO'),
(3560,'CI0720010110P','764','1010720110239','2026-06-09 17:32:06','ACTIVO'),
(3561,'CI0720010110P','764','1010720110240','2026-06-09 17:32:06','ACTIVO'),
(3562,'CI0720010110P','764','1010720110241','2026-06-09 17:32:06','ACTIVO'),
(3563,'CI0720010110P','764','1010720110242','2026-06-09 17:32:06','ACTIVO'),
(3564,'CI0720010110P','764','1010720110243','2026-06-09 17:32:06','ACTIVO'),
(3565,'CI0720010110P','764','1010720110244','2026-06-09 17:32:06','ACTIVO'),
(3566,'CI0720010110P','764','1010720110245','2026-06-09 17:32:06','ACTIVO'),
(3567,'CI0720010110P','764','1010720110246','2026-06-09 17:32:06','ACTIVO'),
(3568,'CI0720010110P','764','1010720110247','2026-06-09 17:32:06','ACTIVO'),
(3569,'CI0720010110P','764','1010720110248','2026-06-09 17:32:06','ACTIVO'),
(3570,'CE0324020061U','324','1010324610234','2026-06-09 17:32:06','ACTIVO'),
(3571,'CE0324020061U','324','1010324610235','2026-06-09 17:32:06','ACTIVO'),
(3572,'CE0324020061U','324','1010324610236','2026-06-09 17:32:06','ACTIVO'),
(3573,'CE0324020061U','324','1010324610237','2026-06-09 17:32:06','ACTIVO'),
(3574,'CE0324020061U','324','1010324610238','2026-06-09 17:32:06','ACTIVO'),
(3575,'CE0324020061U','324','1010324610239','2026-06-09 17:32:06','ACTIVO'),
(3576,'CE0324020061U','324','1010324610240','2026-06-09 17:32:06','ACTIVO'),
(3577,'CE0324020061U','324','1010324610241','2026-06-09 17:32:06','ACTIVO'),
(3578,'CE0324020061U','324','1010324610242','2026-06-09 17:32:06','ACTIVO'),
(3579,'CE0324020061U','324','1010324610243','2026-06-09 17:32:06','ACTIVO'),
(3580,'CE0324020061U','324','1010324610244','2026-06-09 17:32:06','ACTIVO'),
(3581,'CE0324020061U','324','1010324610245','2026-06-09 17:32:06','ACTIVO'),
(3582,'CE0324020061U','324','1010324610246','2026-06-09 17:32:06','ACTIVO'),
(3583,'CE0324020061U','324','1010324610247','2026-06-09 17:32:06','ACTIVO'),
(3584,'CE0324020061U','324','1010324610248','2026-06-09 17:32:06','ACTIVO'),
(3585,'CI0700015042P','658','1010700423234','2026-06-09 17:32:06','ACTIVO'),
(3586,'CI0700015042P','658','1010700423235','2026-06-09 17:32:06','ACTIVO'),
(3587,'CI0700015042P','658','1010700423236','2026-06-09 17:32:06','ACTIVO'),
(3588,'CI0700015042P','658','1010700423237','2026-06-09 17:32:06','ACTIVO'),
(3589,'CI0700015042P','658','1010700423238','2026-06-09 17:32:06','ACTIVO'),
(3590,'CI0700015042P','658','1010700423239','2026-06-09 17:32:06','ACTIVO'),
(3591,'CI0700015042P','658','1010700423240','2026-06-09 17:32:06','ACTIVO'),
(3592,'CI0700015042P','658','1010700423241','2026-06-09 17:32:06','ACTIVO'),
(3593,'CI0700015042P','658','1010700423242','2026-06-09 17:32:06','ACTIVO'),
(3594,'CI0700015042P','658','1010700423243','2026-06-09 17:32:06','ACTIVO'),
(3595,'CI0700015042P','658','1010700423244','2026-06-09 17:32:06','ACTIVO'),
(3596,'CI0700015042P','658','1010700423245','2026-06-09 17:32:06','ACTIVO'),
(3597,'CI0700015042P','658','1010700423246','2026-06-09 17:32:06','ACTIVO'),
(3598,'CI0700015042P','658','1010700423247','2026-06-09 17:32:06','ACTIVO'),
(3599,'CI0700015042P','658','1010700423248','2026-06-09 17:32:06','ACTIVO'),
(3600,'CI0106013042P','476','1010106422234','2026-06-09 17:32:06','ACTIVO'),
(3601,'CI0106013042P','476','1010106422235','2026-06-09 17:32:06','ACTIVO'),
(3602,'CI0106013042P','476','1010106422236','2026-06-09 17:32:06','ACTIVO'),
(3603,'CI0106013042P','476','1010106422237','2026-06-09 17:32:06','ACTIVO'),
(3604,'CI0106013042P','476','1010106422238','2026-06-09 17:32:06','ACTIVO'),
(3605,'CI0106013042P','476','1010106422239','2026-06-09 17:32:06','ACTIVO'),
(3606,'CI0106013042P','476','1010106422240','2026-06-09 17:32:06','ACTIVO'),
(3607,'CI0106013042P','476','1010106422241','2026-06-09 17:32:06','ACTIVO'),
(3608,'CI0106013042P','476','1010106422242','2026-06-09 17:32:06','ACTIVO'),
(3609,'CI0106013042P','476','1010106422243','2026-06-09 17:32:06','ACTIVO'),
(3610,'CI0106013042P','476','1010106422244','2026-06-09 17:32:06','ACTIVO'),
(3611,'CI0106013042P','476','1010106422245','2026-06-09 17:32:06','ACTIVO'),
(3612,'CI0106013042P','476','1010106422246','2026-06-09 17:32:06','ACTIVO'),
(3613,'CI0106013042P','476','1010106422247','2026-06-09 17:32:06','ACTIVO'),
(3614,'CI0106013042P','476','1010106422248','2026-06-09 17:32:06','ACTIVO'),
(3615,'CI0700010042U','686','1010700422233','2026-06-09 17:32:06','ACTIVO'),
(3616,'CI0700010042U','686','1010700422234','2026-06-09 17:32:06','ACTIVO'),
(3617,'CI0700010042U','686','1010700422235','2026-06-09 17:32:06','ACTIVO'),
(3618,'CI0700010042U','686','1010700422236','2026-06-09 17:32:06','ACTIVO'),
(3619,'CI0700010042U','686','1010700422237','2026-06-09 17:32:06','ACTIVO'),
(3620,'CI0700010042U','686','1010700422238','2026-06-09 17:32:06','ACTIVO'),
(3621,'CI0700010042U','686','1010700422239','2026-06-09 17:32:06','ACTIVO'),
(3622,'CI0700010042U','686','1010700422240','2026-06-09 17:32:06','ACTIVO'),
(3623,'CI0700010042U','686','1010700422241','2026-06-09 17:32:06','ACTIVO'),
(3624,'CI0700010042U','686','1010700422242','2026-06-09 17:32:06','ACTIVO'),
(3625,'CI0700010042U','686','1010700422243','2026-06-09 17:32:06','ACTIVO'),
(3626,'CI0700010042U','686','1010700422244','2026-06-09 17:32:06','ACTIVO'),
(3627,'CI0700010042U','686','1010700422245','2026-06-09 17:32:06','ACTIVO'),
(3628,'CI0700010042U','686','1010700422246','2026-06-09 17:32:06','ACTIVO'),
(3629,'CI0108013042C','460','1010108422233','2026-06-09 17:32:06','ACTIVO'),
(3630,'CI0108013042C','460','1010108422234','2026-06-09 17:32:06','ACTIVO'),
(3631,'CI0108013042C','460','1010108422235','2026-06-09 17:32:06','ACTIVO'),
(3632,'CI0108013042C','460','1010108422236','2026-06-09 17:32:07','ACTIVO'),
(3633,'CI0108013042C','460','1010108422237','2026-06-09 17:32:07','ACTIVO'),
(3634,'CI0108013042C','460','1010108422238','2026-06-09 17:32:07','ACTIVO'),
(3635,'CI0108013042C','460','1010108422239','2026-06-09 17:32:07','ACTIVO'),
(3636,'CI0108013042C','460','1010108422240','2026-06-09 17:32:07','ACTIVO'),
(3637,'CI0108013042C','460','1010108422241','2026-06-09 17:32:07','ACTIVO'),
(3638,'CI0108013042C','460','1010108422242','2026-06-09 17:32:07','ACTIVO'),
(3639,'CI0108013042C','460','1010108422243','2026-06-09 17:32:07','ACTIVO'),
(3640,'CI0108013042C','460','1010108422244','2026-06-09 17:32:07','ACTIVO'),
(3641,'CI0108013042C','460','1010108422245','2026-06-09 17:32:07','ACTIVO'),
(3642,'CI0103010069P','450','1010103690433','2026-06-09 17:32:07','ACTIVO'),
(3643,'CI0103010069P','450','1010103690434','2026-06-09 17:32:07','ACTIVO'),
(3644,'CI0103010069P','450','1010103690435','2026-06-09 17:32:07','ACTIVO'),
(3645,'CI0103010069P','450','1010103690436','2026-06-09 17:32:07','ACTIVO'),
(3646,'CI0103010069P','450','1010103690437','2026-06-09 17:32:07','ACTIVO'),
(3647,'CI0103010069P','450','1010103690438','2026-06-09 17:32:07','ACTIVO'),
(3648,'CI0103010069P','450','1010103690439','2026-06-09 17:32:07','ACTIVO'),
(3649,'CI0103010069P','450','1010103690440','2026-06-09 17:32:07','ACTIVO'),
(3650,'CI0103010069P','450','1010103690441','2026-06-09 17:32:07','ACTIVO'),
(3651,'CI0103010069P','450','1010103690442','2026-06-09 17:32:07','ACTIVO'),
(3652,'CI0103010069P','450','1010103690443','2026-06-09 17:32:07','ACTIVO'),
(3653,'CI0103010069P','450','1010103690444','2026-06-09 17:32:07','ACTIVO'),
(3654,'CI0103010069P','450','1010103690445','2026-06-09 17:32:07','ACTIVO'),
(3655,'CI0103010069P','450','1010103690446','2026-06-09 17:32:07','ACTIVO'),
(3656,'CI0370022042P','630','1010370421733','2026-06-09 17:32:07','ACTIVO'),
(3657,'CI0370022042P','630','1010370421734','2026-06-09 17:32:07','ACTIVO'),
(3658,'CI0370022042P','630','1010370421735','2026-06-09 17:32:07','ACTIVO'),
(3659,'CI0370022042P','630','1010370421736','2026-06-09 17:32:07','ACTIVO'),
(3660,'CI0370022042P','630','1010370421737','2026-06-09 17:32:07','ACTIVO'),
(3661,'CI0370022042P','630','1010370421738','2026-06-09 17:32:07','ACTIVO'),
(3662,'CI0370022042P','630','1010370421739','2026-06-09 17:32:07','ACTIVO'),
(3663,'CI0370022042P','630','1010370421740','2026-06-09 17:32:07','ACTIVO'),
(3664,'CI0370022042P','630','1010370421741','2026-06-09 17:32:07','ACTIVO'),
(3665,'CI0370022042P','630','1010370421742','2026-06-09 17:32:07','ACTIVO'),
(3666,'CI0370022042P','630','1010370421743','2026-06-09 17:32:07','ACTIVO'),
(3667,'CI0370022042P','630','1010370421744','2026-06-09 17:32:07','ACTIVO'),
(3668,'CI0370022042P','630','1010370421745','2026-06-09 17:32:07','ACTIVO'),
(3669,'CI0720010076P','705','1010720761934','2026-06-09 17:32:07','ACTIVO'),
(3670,'CI0720010076P','705','1010720761935','2026-06-09 17:32:07','ACTIVO'),
(3671,'CI0720010076P','705','1010720761936','2026-06-09 17:32:07','ACTIVO'),
(3672,'CI0720010076P','705','1010720761937','2026-06-09 17:32:07','ACTIVO'),
(3673,'CI0720010076P','705','1010720761938','2026-06-09 17:32:07','ACTIVO'),
(3674,'CI0720010076P','705','1010720761939','2026-06-09 17:32:07','ACTIVO'),
(3675,'CI0720010076P','705','1010720761940','2026-06-09 17:32:07','ACTIVO'),
(3676,'CI0720010076P','705','1010720761941','2026-06-09 17:32:07','ACTIVO'),
(3677,'CI0720010076P','705','1010720761942','2026-06-09 17:32:07','ACTIVO'),
(3678,'CI0720010076P','705','1010720761943','2026-06-09 17:32:07','ACTIVO'),
(3679,'CI0720010076P','705','1010720761944','2026-06-09 17:32:07','ACTIVO'),
(3680,'CI0720010076P','705','1010720761945','2026-06-09 17:32:07','ACTIVO'),
(3681,'CI0721010069P','471','1010720690233','2026-06-09 17:32:07','ACTIVO'),
(3682,'CI0721010069P','471','1010720690234','2026-06-09 17:32:07','ACTIVO'),
(3683,'CI0721010069P','471','1010720690235','2026-06-09 17:32:07','ACTIVO'),
(3684,'CI0721010069P','471','1010720690236','2026-06-09 17:32:07','ACTIVO'),
(3685,'CI0721010069P','471','1010720690237','2026-06-09 17:32:07','ACTIVO'),
(3686,'CI0721010069P','471','1010720690238','2026-06-09 17:32:07','ACTIVO'),
(3687,'CI0721010069P','471','1010720690239','2026-06-09 17:32:07','ACTIVO'),
(3688,'CI0721010069P','471','1010720690240','2026-06-09 17:32:07','ACTIVO'),
(3689,'CI0721010069P','471','1010720690241','2026-06-09 17:32:07','ACTIVO'),
(3690,'CI0721010069P','471','1010720690242','2026-06-09 17:32:07','ACTIVO'),
(3691,'CI0721010069P','471','1010720690243','2026-06-09 17:32:07','ACTIVO'),
(3692,'CI0721010069P','471','1010720690244','2026-06-09 17:32:07','ACTIVO'),
(3693,'CI0721010069P','471','1010720690245','2026-06-09 17:32:07','ACTIVO'),
(3694,'CI0721010069P','471','1010720690246','2026-06-09 17:32:07','ACTIVO'),
(3695,'CI0720010079P','712','1010720791733','2026-06-09 17:32:07','ACTIVO'),
(3696,'CI0720010079P','712','1010720791734','2026-06-09 17:32:07','ACTIVO'),
(3697,'CI0720010079P','712','1010720791735','2026-06-09 17:32:07','ACTIVO'),
(3698,'CI0720010079P','712','1010720791736','2026-06-09 17:32:07','ACTIVO'),
(3699,'CI0720010079P','712','1010720791737','2026-06-09 17:32:07','ACTIVO'),
(3700,'CI0720010079P','712','1010720791738','2026-06-09 17:32:07','ACTIVO'),
(3701,'CI0720010079P','712','1010720791739','2026-06-09 17:32:07','ACTIVO'),
(3702,'CI0720010079P','712','1010720791740','2026-06-09 17:32:07','ACTIVO'),
(3703,'CI0720010079P','712','1010720791741','2026-06-09 17:32:07','ACTIVO'),
(3704,'CI0720010079P','712','1010720791742','2026-06-09 17:32:07','ACTIVO'),
(3705,'CI0720010079P','712','1010720791743','2026-06-09 17:32:07','ACTIVO'),
(3706,'CI0720010079P','712','1010720791744','2026-06-09 17:32:07','ACTIVO'),
(3707,'CI0720010079P','712','1010720791745','2026-06-09 17:32:07','ACTIVO'),
(3708,'CI0720010079P','712','1010720791746','2026-06-09 17:32:07','ACTIVO'),
(3709,'CI0105013070C','684','1010105701533','2026-06-09 17:32:07','ACTIVO'),
(3710,'CI0105013070C','684','1010105701534','2026-06-09 17:32:07','ACTIVO'),
(3711,'CI0105013070C','684','1010105701535','2026-06-09 17:32:07','ACTIVO'),
(3712,'CI0105013070C','684','1010105701536','2026-06-09 17:32:07','ACTIVO'),
(3713,'CI0105013070C','684','1010105701537','2026-06-09 17:32:07','ACTIVO'),
(3714,'CI0105013070C','684','1010105701538','2026-06-09 17:32:07','ACTIVO'),
(3715,'CI0105013070C','684','1010105701539','2026-06-09 17:32:07','ACTIVO'),
(3716,'CI0105013070C','684','1010105701540','2026-06-09 17:32:07','ACTIVO'),
(3717,'CI0105013070C','684','1010105701541','2026-06-09 17:32:07','ACTIVO'),
(3718,'CI0105013070C','684','1010105701542','2026-06-09 17:32:07','ACTIVO'),
(3719,'CI0105013070C','684','1010105701543','2026-06-09 17:32:07','ACTIVO'),
(3720,'CI0105013070C','684','1010105701544','2026-06-09 17:32:07','ACTIVO'),
(3721,'CI0105013070C','684','1010105701545','2026-06-09 17:32:07','ACTIVO'),
(3722,'CI0105013070C','684','1010105701546','2026-06-09 17:32:07','ACTIVO'),
(3723,'CV0115014060P','204','1020115600233','2026-06-09 17:32:07','ACTIVO'),
(3724,'CV0115014060P','204','1020115600234','2026-06-09 17:32:07','ACTIVO'),
(3725,'CV0115014060P','204','1020115600235','2026-06-09 17:32:07','ACTIVO'),
(3726,'CV0115014060P','204','1020115600236','2026-06-09 17:32:07','ACTIVO'),
(3727,'CV0115014060P','204','1020115600237','2026-06-09 17:32:07','ACTIVO'),
(3728,'CV0115014060P','204','1020115600238','2026-06-09 17:32:07','ACTIVO'),
(3729,'CV0115014060P','204','1020115600239','2026-06-09 17:32:07','ACTIVO'),
(3730,'CV0115014060P','204','1020115600240','2026-06-09 17:32:07','ACTIVO'),
(3731,'CV0115014060P','204','1020115600241','2026-06-09 17:32:07','ACTIVO'),
(3732,'CV0115014060P','204','1020115600242','2026-06-09 17:32:07','ACTIVO'),
(3733,'CV0115014060P','204','1020115600243','2026-06-09 17:32:07','ACTIVO'),
(3734,'CV0115014060P','204','1020115600244','2026-06-09 17:32:07','ACTIVO'),
(3735,'CV0115014060P','204','1020115600245','2026-06-09 17:32:07','ACTIVO'),
(3736,'CV0115014060P','204','1020115600246','2026-06-09 17:32:07','ACTIVO'),
(3737,'CI0113012067U','724','1010113673833','2026-06-09 17:32:07','ACTIVO'),
(3738,'CI0113012067U','724','1010113673834','2026-06-09 17:32:07','ACTIVO'),
(3739,'CI0113012067U','724','1010113673835','2026-06-09 17:32:07','ACTIVO'),
(3740,'CI0113012067U','724','1010113673836','2026-06-09 17:32:07','ACTIVO'),
(3741,'CI0113012067U','724','1010113673837','2026-06-09 17:32:07','ACTIVO'),
(3742,'CI0113012067U','724','1010113673838','2026-06-09 17:32:07','ACTIVO'),
(3743,'CI0113012067U','724','1010113673839','2026-06-09 17:32:07','ACTIVO'),
(3744,'CI0113012067U','724','1010113673840','2026-06-09 17:32:07','ACTIVO'),
(3745,'CI0113012067U','724','1010113673841','2026-06-09 17:32:07','ACTIVO'),
(3746,'CI0113012067U','724','1010113673842','2026-06-09 17:32:07','ACTIVO'),
(3747,'CI0113012067U','724','1010113673843','2026-06-09 17:32:07','ACTIVO'),
(3748,'CI0113012067U','724','1010113673844','2026-06-09 17:32:07','ACTIVO'),
(3749,'CI0113012067U','724','1010113673845','2026-06-09 17:32:07','ACTIVO'),
(3750,'CI0113012067U','724','1010113673846','2026-06-09 17:32:07','ACTIVO'),
(3751,'POT171630H','1700','3052731730262','2026-06-09 17:32:07','ACTIVO'),
(3752,'POT171630H','1700','3052731730263','2026-06-09 17:32:07','ACTIVO'),
(3753,'POT171630H','1700','3052731730264','2026-06-09 17:32:07','ACTIVO'),
(3754,'POT171630H','1700','3052731730265','2026-06-09 17:32:07','ACTIVO'),
(3755,'POP291601M','1701','3052812901381','2026-06-09 17:32:07','ACTIVO'),
(3756,'POP291601M','1701','3052812901382','2026-06-09 17:32:07','ACTIVO'),
(3757,'POP291601M','1701','3052812901383','2026-06-09 17:32:07','ACTIVO'),
(3758,'POP291601M','1701','3052812901384','2026-06-09 17:32:07','ACTIVO'),
(3759,'POP291601M','1701','3052812901385','2026-06-09 17:32:07','ACTIVO'),
(3760,'POP291601M','1701','3052812901386','2026-06-09 17:32:07','ACTIVO'),
(3761,'POP291631M','1702','3052812931382','2026-06-09 17:32:07','ACTIVO'),
(3762,'POP291631M','1702','3052812931383','2026-06-09 17:32:07','ACTIVO'),
(3763,'POP291631M','1702','3052812931384','2026-06-09 17:32:07','ACTIVO'),
(3764,'POP291631M','1702','3052812931385','2026-06-09 17:32:07','ACTIVO'),
(3765,'POP291631M','1702','3052812931386','2026-06-09 17:32:07','ACTIVO'),
(3766,'POP291601H','1703','3052812901282','2026-06-09 17:32:07','ACTIVO'),
(3767,'POP291601H','1703','3052812901283','2026-06-09 17:32:07','ACTIVO'),
(3768,'POP291601H','1703','3052812901284','2026-06-09 17:32:07','ACTIVO'),
(3769,'POP291601H','1703','3052812901285','2026-06-09 17:32:07','ACTIVO'),
(3770,'POP291601H','1703','3052812901286','2026-06-09 17:32:07','ACTIVO'),
(3771,'POP291631H','1704','3052812931282','2026-06-09 17:32:07','ACTIVO'),
(3772,'POP291631H','1704','3052812931283','2026-06-09 17:32:07','ACTIVO'),
(3773,'POP291631H','1704','3052812931284','2026-06-09 17:32:07','ACTIVO'),
(3774,'POP291631H','1704','3052812931285','2026-06-09 17:32:07','ACTIVO'),
(3775,'POP291631H','1704','3052812931286','2026-06-09 17:32:07','ACTIVO'),
(3776,'POP281630M','1705','3052812830382','2026-06-09 17:32:07','ACTIVO'),
(3777,'POP281630M','1705','3052812830383','2026-06-09 17:32:07','ACTIVO'),
(3778,'POP281630M','1705','3052812830384','2026-06-09 17:32:07','ACTIVO'),
(3779,'POP281630M','1705','3052812830385','2026-06-09 17:32:07','ACTIVO'),
(3780,'POP281630M','1705','3052812830386','2026-06-09 17:32:07','ACTIVO'),
(3781,'POP301601M','1706','3052813001381','2026-06-09 17:32:07','ACTIVO'),
(3782,'POP301601M','1706','3052813001382','2026-06-09 17:32:07','ACTIVO'),
(3783,'POP301601M','1706','3052813001383','2026-06-09 17:32:07','ACTIVO'),
(3784,'POP301601M','1706','3052813001384','2026-06-09 17:32:07','ACTIVO'),
(3785,'POP301601M','1706','3052813001385','2026-06-09 17:32:07','ACTIVO'),
(3786,'POP301601M','1706','3052813001386','2026-06-09 17:32:07','ACTIVO'),
(3787,'POP301633M','1707','3052813033381','2026-06-09 17:32:07','ACTIVO'),
(3788,'POP301633M','1707','3052813033382','2026-06-09 17:32:07','ACTIVO'),
(3789,'POP301633M','1707','3052813033383','2026-06-09 17:32:07','ACTIVO'),
(3790,'POP301633M','1707','3052813033384','2026-06-09 17:32:07','ACTIVO'),
(3791,'POP301633M','1707','3052813033385','2026-06-09 17:32:07','ACTIVO'),
(3792,'POP301633M','1707','3052813033386','2026-06-09 17:32:07','ACTIVO'),
(3793,'POP301630M','1708','3052813030381','2026-06-09 17:32:07','ACTIVO'),
(3794,'POP301630M','1708','3052813030382','2026-06-09 17:32:07','ACTIVO'),
(3795,'POP301630M','1708','3052813030383','2026-06-09 17:32:07','ACTIVO'),
(3796,'POP301630M','1708','3052813030384','2026-06-09 17:32:07','ACTIVO'),
(3797,'POP301630M','1708','3052813030385','2026-06-09 17:32:07','ACTIVO'),
(3798,'POP301630M','1708','3052813030386','2026-06-09 17:32:07','ACTIVO'),
(3799,'POP341631H','1709','3052813431282','2026-06-09 17:32:07','ACTIVO'),
(3800,'POP341631H','1709','3052813431283','2026-06-09 17:32:07','ACTIVO'),
(3801,'POP341631H','1709','3052813431284','2026-06-09 17:32:07','ACTIVO'),
(3802,'POP341631H','1709','3052813431285','2026-06-09 17:32:07','ACTIVO'),
(3803,'POL321801M','1720','3052763201362','2026-06-09 17:32:07','ACTIVO'),
(3804,'POL321801M','1720','3052763201363','2026-06-09 17:32:07','ACTIVO'),
(3805,'POL321801M','1720','3052763201364','2026-06-09 17:32:07','ACTIVO'),
(3806,'POL321801M','1720','3052763201365','2026-06-09 17:32:07','ACTIVO'),
(3807,'POL321801M','1720','3052763201366','2026-06-09 17:32:07','ACTIVO'),
(3808,'POL321832M','1721','3052763232361','2026-06-09 17:32:07','ACTIVO'),
(3809,'POL321832M','1721','3052763232362','2026-06-09 17:32:07','ACTIVO'),
(3810,'POL321832M','1721','3052763232363','2026-06-09 17:32:07','ACTIVO'),
(3811,'POL321832M','1721','3052763232364','2026-06-09 17:32:07','ACTIVO'),
(3812,'POL321832M','1721','3052763232365','2026-06-09 17:32:07','ACTIVO'),
(3813,'POL321832M','1721','3052763232366','2026-06-09 17:32:07','ACTIVO'),
(3814,'POL321803H','1722','3052763203262','2026-06-09 17:32:07','ACTIVO'),
(3815,'POL321803H','1722','3052763203263','2026-06-09 17:32:07','ACTIVO'),
(3816,'POL321803H','1722','3052763203264','2026-06-09 17:32:07','ACTIVO'),
(3817,'POL321803H','1722','3052763203265','2026-06-09 17:32:07','ACTIVO'),
(3818,'POL321803H','1722','3052763203266','2026-06-09 17:32:07','ACTIVO'),
(3819,'POL321801H','1723','3052763201261','2026-06-09 17:32:07','ACTIVO'),
(3820,'POL321801H','1723','3052763201262','2026-06-09 17:32:07','ACTIVO'),
(3821,'POL321801H','1723','3052763201263','2026-06-09 17:32:07','ACTIVO'),
(3822,'POL321801H','1723','3052763201264','2026-06-09 17:32:07','ACTIVO'),
(3823,'POL321801H','1723','3052763201265','2026-06-09 17:32:07','ACTIVO'),
(3824,'POL321801H','1723','3052763201266','2026-06-09 17:32:07','ACTIVO'),
(3825,'POL321831H','1724','3052763231262','2026-06-09 17:32:07','ACTIVO'),
(3826,'POL321831H','1724','3052763231263','2026-06-09 17:32:07','ACTIVO'),
(3827,'POL321831H','1724','3052763231264','2026-06-09 17:32:07','ACTIVO'),
(3828,'POL321831H','1724','3052763231265','2026-06-09 17:32:07','ACTIVO'),
(3829,'POL321831H','1724','3052763231266','2026-06-09 17:32:07','ACTIVO'),
(3830,'POH311734M','1740','3052753134361','2026-06-09 17:32:07','ACTIVO'),
(3831,'POH311734M','1740','3052753134362','2026-06-09 17:32:07','ACTIVO'),
(3832,'POH311734M','1740','3052753134363','2026-06-09 17:32:07','ACTIVO'),
(3833,'POH311734M','1740','3052753134364','2026-06-09 17:32:07','ACTIVO'),
(3834,'POH311734M','1740','3052753134365','2026-06-09 17:32:07','ACTIVO'),
(3835,'POH311734M','1740','3052753134366','2026-06-09 17:32:07','ACTIVO'),
(3836,'POH311701M','1741','3052753101362','2026-06-09 17:32:07','ACTIVO'),
(3837,'POH311701M','1741','3052753101363','2026-06-09 17:32:07','ACTIVO'),
(3838,'POH311701M','1741','3052753101364','2026-06-09 17:32:07','ACTIVO'),
(3839,'POH311701M','1741','3052753101365','2026-06-09 17:32:07','ACTIVO'),
(3840,'POH311701M','1741','3052753101366','2026-06-09 17:32:07','ACTIVO'),
(3841,'POH321801M','1742','3052753201361','2026-06-09 17:32:07','ACTIVO'),
(3842,'POH321801M','1742','3052753201362','2026-06-09 17:32:07','ACTIVO'),
(3843,'POH321801M','1742','3052753201363','2026-06-09 17:32:07','ACTIVO'),
(3844,'POH321801M','1742','3052753201364','2026-06-09 17:32:07','ACTIVO'),
(3845,'POH321801M','1742','3052753201365','2026-06-09 17:32:07','ACTIVO'),
(3846,'POH321801M','1742','3052753201366','2026-06-09 17:32:07','ACTIVO'),
(3847,'POH321830M','1743','3052753230361','2026-06-09 17:32:07','ACTIVO'),
(3848,'POH321830M','1743','3052753230362','2026-06-09 17:32:07','ACTIVO'),
(3849,'POH321830M','1743','3052753230363','2026-06-09 17:32:07','ACTIVO'),
(3850,'POH321830M','1743','3052753230364','2026-06-09 17:32:07','ACTIVO'),
(3851,'POH321830M','1743','3052753230365','2026-06-09 17:32:07','ACTIVO'),
(3852,'POH321830M','1743','3052753230366','2026-06-09 17:32:07','ACTIVO'),
(3853,'POH321832M','1744','3052753232361','2026-06-09 17:32:07','ACTIVO'),
(3854,'POH321832M','1744','3052753232362','2026-06-09 17:32:07','ACTIVO'),
(3855,'POH321832M','1744','3052753232363','2026-06-09 17:32:07','ACTIVO'),
(3856,'POH321832M','1744','3052753232364','2026-06-09 17:32:07','ACTIVO'),
(3857,'POH321832M','1744','3052753232365','2026-06-09 17:32:07','ACTIVO'),
(3858,'POH321832M','1744','3052753232366','2026-06-09 17:32:07','ACTIVO'),
(3859,'POH321801H','1745','3052753201262','2026-06-09 17:32:07','ACTIVO'),
(3860,'POH321801H','1745','3052753201263','2026-06-09 17:32:07','ACTIVO'),
(3861,'POH321801H','1745','3052753201264','2026-06-09 17:32:07','ACTIVO'),
(3862,'POH321801H','1745','3052753201265','2026-06-09 17:32:07','ACTIVO'),
(3863,'POH321801H','1745','3052753201266','2026-06-09 17:32:07','ACTIVO'),
(3864,'POH321831H','1746','3052753231262','2026-06-09 17:32:07','ACTIVO'),
(3865,'POH321831H','1746','3052753231263','2026-06-09 17:32:07','ACTIVO'),
(3866,'POH321831H','1746','3052753231264','2026-06-09 17:32:07','ACTIVO'),
(3867,'POH321831H','1746','3052753231265','2026-06-09 17:32:07','ACTIVO'),
(3868,'POH321831H','1746','3052753231266','2026-06-09 17:32:07','ACTIVO'),
(3869,'POH321835H','1747','3052753235262','2026-06-09 17:32:07','ACTIVO'),
(3870,'POH321835H','1747','3052753235263','2026-06-09 17:32:07','ACTIVO'),
(3871,'POH321835H','1747','3052753235264','2026-06-09 17:32:07','ACTIVO'),
(3872,'POH321835H','1747','3052753235265','2026-06-09 17:32:07','ACTIVO'),
(3873,'POH321835H','1747','3052753235266','2026-06-09 17:32:07','ACTIVO'),
(3874,'POH391936M','1748','3052753936362','2026-06-09 17:32:07','ACTIVO'),
(3875,'POH391936M','1748','3052753936363','2026-06-09 17:32:07','ACTIVO'),
(3876,'POH391936M','1748','3052753936364','2026-06-09 17:32:07','ACTIVO'),
(3877,'POH391936M','1748','3052753936365','2026-06-09 17:32:07','ACTIVO'),
(3878,'POH391936M','1748','3052753936366','2026-06-09 17:32:07','ACTIVO'),
(3879,'POH391936H','1749','3052753936262','2026-06-09 17:32:07','ACTIVO'),
(3880,'POH391936H','1749','3052753936263','2026-06-09 17:32:07','ACTIVO'),
(3881,'POH391936H','1749','3052753936264','2026-06-09 17:32:07','ACTIVO'),
(3882,'POH391936H','1749','3052753936265','2026-06-09 17:32:07','ACTIVO'),
(3883,'POH391936H','1749','3052753936266','2026-06-09 17:32:07','ACTIVO'),
(3884,'POH381837M','1750','3052753837361','2026-06-09 17:32:07','ACTIVO'),
(3885,'POH381837M','1750','3052753837362','2026-06-09 17:32:07','ACTIVO'),
(3886,'POH381837M','1750','3052753837363','2026-06-09 17:32:07','ACTIVO'),
(3887,'POH381837M','1750','3052753837364','2026-06-09 17:32:07','ACTIVO'),
(3888,'POH381837M','1750','3052753837365','2026-06-09 17:32:07','ACTIVO'),
(3889,'POH381837M','1750','3052753837366','2026-06-09 17:32:07','ACTIVO'),
(3890,'POH351938M','1751','3052753538362','2026-06-09 17:32:07','ACTIVO'),
(3891,'POH351938M','1751','3052753538363','2026-06-09 17:32:07','ACTIVO'),
(3892,'POH351938M','1751','3052753538364','2026-06-09 17:32:07','ACTIVO'),
(3893,'POH351938M','1751','3052753538365','2026-06-09 17:32:07','ACTIVO'),
(3894,'POH361838H','1752','3052753638262','2026-06-09 17:32:07','ACTIVO'),
(3895,'POH361838H','1752','3052753638263','2026-06-09 17:32:07','ACTIVO'),
(3896,'POH361838H','1752','3052753638264','2026-06-09 17:32:07','ACTIVO'),
(3897,'POH361838H','1752','3052753638265','2026-06-09 17:32:07','ACTIVO'),
(3898,'POH361838H','1752','3052753638266','2026-06-09 17:32:07','ACTIVO'),
(3899,'POH371839M','1753','3052753739361','2026-06-09 17:32:07','ACTIVO'),
(3900,'POH371839M','1753','3052753739362','2026-06-09 17:32:07','ACTIVO'),
(3901,'POH371839M','1753','3052753739363','2026-06-09 17:32:07','ACTIVO'),
(3902,'POH371839M','1753','3052753739364','2026-06-09 17:32:07','ACTIVO'),
(3903,'POH371839M','1753','3052753739365','2026-06-09 17:32:07','ACTIVO'),
(3904,'POH371839M','1753','3052753739366','2026-06-09 17:32:07','ACTIVO'),
(3905,'POT402002H','1770','3052734002262','2026-06-09 17:32:07','ACTIVO'),
(3906,'POT402002H','1770','3052734002263','2026-06-09 17:32:07','ACTIVO'),
(3907,'POT402002H','1770','3052734002264','2026-06-09 17:32:07','ACTIVO'),
(3908,'POT402002H','1770','3052734002265','2026-06-09 17:32:07','ACTIVO'),
(3909,'POT402001H','1771','3052734001262','2026-06-09 17:32:07','ACTIVO'),
(3910,'POT402001H','1771','3052734001263','2026-06-09 17:32:07','ACTIVO'),
(3911,'POT402001H','1771','3052734001264','2026-06-09 17:32:07','ACTIVO'),
(3912,'POT402001H','1771','3052734001265','2026-06-09 17:32:07','ACTIVO'),
(3913,'POT402040H','1772','3052734040262','2026-06-09 17:32:07','ACTIVO'),
(3914,'POT402040H','1772','3052734040263','2026-06-09 17:32:07','ACTIVO'),
(3915,'POT402040H','1772','3052734040264','2026-06-09 17:32:07','ACTIVO'),
(3916,'POT402040H','1772','3052734040265','2026-06-09 17:32:07','ACTIVO'),
(3917,'POT412134H','1773','3052734134262','2026-06-09 17:32:07','ACTIVO'),
(3918,'POT412134H','1773','3052734134263','2026-06-09 17:32:07','ACTIVO'),
(3919,'POT412134H','1773','3052734134264','2026-06-09 17:32:07','ACTIVO'),
(3920,'POT412134H','1773','3052734134265','2026-06-09 17:32:07','ACTIVO'),
(3921,'POT412137H','1774','3052734137262','2026-06-09 17:32:07','ACTIVO'),
(3922,'POT412137H','1774','3052734137263','2026-06-09 17:32:07','ACTIVO'),
(3923,'POT412137H','1774','3052734137264','2026-06-09 17:32:07','ACTIVO'),
(3924,'POT412137H','1774','3052734137265','2026-06-09 17:32:07','ACTIVO'),
(3925,'POT412103H','1775','3052734103262','2026-06-09 17:32:07','ACTIVO'),
(3926,'POT412103H','1775','3052734103263','2026-06-09 17:32:07','ACTIVO'),
(3927,'POT412103H','1775','3052734103264','2026-06-09 17:32:07','ACTIVO'),
(3928,'POT412103H','1775','3052734103265','2026-06-09 17:32:07','ACTIVO'),
(3929,'POT422237H','1776','3052734237262','2026-06-09 17:32:07','ACTIVO'),
(3930,'POT422237H','1776','3052734237263','2026-06-09 17:32:07','ACTIVO'),
(3931,'POT422237H','1776','3052734237264','2026-06-09 17:32:07','ACTIVO'),
(3932,'POT422237H','1776','3052734237265','2026-06-09 17:32:07','ACTIVO'),
(3933,'POT422203H','1777','3052734203262','2026-06-09 17:32:07','ACTIVO'),
(3934,'POT422203H','1777','3052734203263','2026-06-09 17:32:07','ACTIVO'),
(3935,'POT422203H','1777','3052734203264','2026-06-09 17:32:07','ACTIVO'),
(3936,'POT422203H','1777','3052734203265','2026-06-09 17:32:07','ACTIVO'),
(3937,'POT422201H','1778','3052734201262','2026-06-09 17:32:07','ACTIVO'),
(3938,'POT422201H','1778','3052734201263','2026-06-09 17:32:07','ACTIVO'),
(3939,'POT422201H','1778','3052734201264','2026-06-09 17:32:07','ACTIVO'),
(3940,'POT422201H','1778','3052734201265','2026-06-09 17:32:07','ACTIVO'),
(3941,'POT432302H','1779','3052734302262','2026-06-09 17:32:07','ACTIVO'),
(3942,'POT432302H','1779','3052734302263','2026-06-09 17:32:07','ACTIVO'),
(3943,'POT432302H','1779','3052734302264','2026-06-09 17:32:07','ACTIVO'),
(3944,'POT432302H','1779','3052734302265','2026-06-09 17:32:07','ACTIVO'),
(3945,'POT432340H','1780','3052734340262','2026-06-09 17:32:07','ACTIVO'),
(3946,'POT432340H','1780','3052734340263','2026-06-09 17:32:07','ACTIVO'),
(3947,'POT432340H','1780','3052734340264','2026-06-09 17:32:07','ACTIVO'),
(3948,'POT432340H','1780','3052734340265','2026-06-09 17:32:07','ACTIVO'),
(3949,'POT432330H','1781','3052734330262','2026-06-09 17:32:07','ACTIVO'),
(3950,'POT432330H','1781','3052734330263','2026-06-09 17:32:07','ACTIVO'),
(3951,'POT432330H','1781','3052734330264','2026-06-09 17:32:07','ACTIVO'),
(3952,'POT432330H','1781','3052734330265','2026-06-09 17:32:07','ACTIVO'),
(3953,'POT442230H','1782','3052734430262','2026-06-09 17:32:07','ACTIVO'),
(3954,'POT442230H','1782','3052734430263','2026-06-09 17:32:07','ACTIVO'),
(3955,'POT442230H','1782','3052734430264','2026-06-09 17:32:07','ACTIVO'),
(3956,'POT442230H','1782','3052734430265','2026-06-09 17:32:07','ACTIVO'),
(3957,'POT442237H','1783','3052734437262','2026-06-09 17:32:07','ACTIVO'),
(3958,'POT442237H','1783','3052734437263','2026-06-09 17:32:07','ACTIVO'),
(3959,'POT442237H','1783','3052734437264','2026-06-09 17:32:07','ACTIVO'),
(3960,'POT442237H','1783','3052734437265','2026-06-09 17:32:07','ACTIVO'),
(3961,'POT442241H','1784','3052734441262','2026-06-09 17:32:07','ACTIVO'),
(3962,'POT442241H','1784','3052734441263','2026-06-09 17:32:07','ACTIVO'),
(3963,'POT442241H','1784','3052734441264','2026-06-09 17:32:07','ACTIVO'),
(3964,'POT442241H','1784','3052734441265','2026-06-09 17:32:07','ACTIVO'),
(3965,'POT452102H','1785','3052734502262','2026-06-09 17:32:07','ACTIVO'),
(3966,'POT452102H','1785','3052734502263','2026-06-09 17:32:07','ACTIVO'),
(3967,'POT452102H','1785','3052734502264','2026-06-09 17:32:07','ACTIVO'),
(3968,'POT452102H','1785','3052734502265','2026-06-09 17:32:07','ACTIVO'),
(3969,'POT452101H','1786','3052734501262','2026-06-09 17:32:07','ACTIVO'),
(3970,'POT452101H','1786','3052734501263','2026-06-09 17:32:07','ACTIVO'),
(3971,'POT452101H','1786','3052734501264','2026-06-09 17:32:07','ACTIVO'),
(3972,'POT452101H','1786','3052734501265','2026-06-09 17:32:07','ACTIVO'),
(3973,'POT452142H','1787','3052734542262','2026-06-09 17:32:07','ACTIVO'),
(3974,'POT452142H','1787','3052734542263','2026-06-09 17:32:07','ACTIVO'),
(3975,'POT452142H','1787','3052734542264','2026-06-09 17:32:07','ACTIVO'),
(3976,'POT452142H','1787','3052734542265','2026-06-09 17:32:07','ACTIVO'),
(3977,'POL321830M','1725','3052763230361','2026-06-09 17:32:07','ACTIVO'),
(3978,'POL321830M','1725','3052763230362','2026-06-09 17:32:07','ACTIVO'),
(3979,'POL321830M','1725','3052763230363','2026-06-09 17:32:07','ACTIVO'),
(3980,'POL321830M','1725','3052763230364','2026-06-09 17:32:07','ACTIVO'),
(3981,'POL321830M','1725','3052763230365','2026-06-09 17:32:07','ACTIVO'),
(3982,'POL321830M','1725','3052763230366','2026-06-09 17:32:07','ACTIVO'),
(3983,'POH391901H','1754','3052753901262','2026-06-09 17:32:07','ACTIVO'),
(3984,'POH391901H','1754','3052753901263','2026-06-09 17:32:07','ACTIVO'),
(3985,'POH391901H','1754','3052753901264','2026-06-09 17:32:07','ACTIVO'),
(3986,'POH391901H','1754','3052753901265','2026-06-09 17:32:07','ACTIVO'),
(3987,'POH391901H','1754','3052753901266','2026-06-09 17:32:07','ACTIVO'),
(3988,'POP291615M','1710','3052812932381','2026-06-09 17:32:07','ACTIVO'),
(3989,'POP291615M','1710','3052812932382','2026-06-09 17:32:07','ACTIVO'),
(3990,'POP291615M','1710','3052812932383','2026-06-09 17:32:07','ACTIVO'),
(3991,'POP291615M','1710','3052812932384','2026-06-09 17:32:07','ACTIVO'),
(3992,'POP291615M','1710','3052812932385','2026-06-09 17:32:07','ACTIVO'),
(3993,'POP291615M','1710','3052812932386','2026-06-09 17:32:07','ACTIVO'),
(3994,'POP281601M','1711','3052812801381','2026-06-09 17:32:07','ACTIVO'),
(3995,'POP281601M','1711','3052812801382','2026-06-09 17:32:07','ACTIVO'),
(3996,'POP281601M','1711','3052812801383','2026-06-09 17:32:07','ACTIVO'),
(3997,'POP281601M','1711','3052812801384','2026-06-09 17:32:07','ACTIVO'),
(3998,'POP281601M','1711','3052812801385','2026-06-09 17:32:07','ACTIVO'),
(3999,'POP281601M','1711','3052812801386','2026-06-09 17:32:07','ACTIVO'),
(4000,'POH311705M','1756','3052753105361','2026-06-09 17:32:07','ACTIVO'),
(4001,'POH311705M','1756','3052753105362','2026-06-09 17:32:07','ACTIVO'),
(4002,'POH311705M','1756','3052753105363','2026-06-09 17:32:07','ACTIVO'),
(4003,'POH311705M','1756','3052753105364','2026-06-09 17:32:07','ACTIVO'),
(4004,'POH311705M','1756','3052753105365','2026-06-09 17:32:07','ACTIVO'),
(4005,'POH311705M','1756','3052753105366','2026-06-09 17:32:07','ACTIVO'),
(4006,'CI0370012051P','607','','2026-06-09 17:32:07','ACTIVO'),
(4007,'CI0109019042U','629','1010109421033','2026-06-09 17:32:07','ACTIVO'),
(4008,'CI0109019042U','629','1010109421034','2026-06-09 17:32:07','ACTIVO'),
(4009,'CI0109019042U','629','1010109421035','2026-06-09 17:32:07','ACTIVO'),
(4010,'CI0109019042U','629','1010109421036','2026-06-09 17:32:07','ACTIVO'),
(4011,'CI0109019042U','629','1010109421037','2026-06-09 17:32:07','ACTIVO'),
(4012,'CI0109019042U','629','1010109421038','2026-06-09 17:32:07','ACTIVO'),
(4013,'CI0109019042U','629','1010109421039','2026-06-09 17:32:07','ACTIVO'),
(4014,'CI0109019042U','629','1010109421040','2026-06-09 17:32:07','ACTIVO'),
(4015,'CI0109019042U','629','1010109421041','2026-06-09 17:32:07','ACTIVO'),
(4016,'CI0109019042U','629','1010109421042','2026-06-09 17:32:07','ACTIVO'),
(4017,'CI0109019042U','629','1010109421043','2026-06-09 17:32:07','ACTIVO'),
(4018,'CI0109019042U','629','1010109421044','2026-06-09 17:32:07','ACTIVO'),
(4019,'CI0109019042U','629','1010109421045','2026-06-09 17:32:07','ACTIVO'),
(4020,'CI0100015072P','773','1010100721034','2026-06-09 17:32:07','ACTIVO'),
(4021,'CI0100015072P','773','1010100721035','2026-06-09 17:32:07','ACTIVO'),
(4022,'CI0100015072P','773','1010100721036','2026-06-09 17:32:07','ACTIVO'),
(4023,'CI0100015072P','773','1010100721037','2026-06-09 17:32:07','ACTIVO'),
(4024,'CI0100015072P','773','1010100721038','2026-06-09 17:32:07','ACTIVO'),
(4025,'CI0100015072P','773','1010100721039','2026-06-09 17:32:07','ACTIVO'),
(4026,'CI0100015072P','773','1010100721040','2026-06-09 17:32:07','ACTIVO'),
(4027,'CI0100015072P','773','1010100721041','2026-06-09 17:32:07','ACTIVO'),
(4028,'CI0100015072P','773','1010100721042','2026-06-09 17:32:07','ACTIVO'),
(4029,'CI0100015072P','773','1010100721043','2026-06-09 17:32:07','ACTIVO'),
(4030,'CI0100015072P','773','1010100721044','2026-06-09 17:32:07','ACTIVO'),
(4031,'CI0100015072P','773','1010100721045','2026-06-09 17:32:07','ACTIVO'),
(4032,'CI0100015072P','773','1010100721046','2026-06-09 17:32:07','ACTIVO'),
(4033,'CI0100015072P','773','1010100721047','2026-06-09 17:32:07','ACTIVO'),
(4034,'CI0100015072P','773','1010100721048','2026-06-09 17:32:07','ACTIVO'),
(4035,'CI0307016072P','781','1010701723135','2026-06-09 17:32:07','ACTIVO'),
(4036,'CI0307016072P','781','1010701723136','2026-06-09 17:32:07','ACTIVO'),
(4037,'CI0307016072P','781','1010701723137','2026-06-09 17:32:07','ACTIVO'),
(4038,'CI0307016072P','781','1010701723138','2026-06-09 17:32:07','ACTIVO'),
(4039,'CI0307016072P','781','1010701723139','2026-06-09 17:32:07','ACTIVO'),
(4040,'CI0307016072P','781','1010701723140','2026-06-09 17:32:07','ACTIVO'),
(4041,'CI0307016072P','781','1010701723141','2026-06-09 17:32:07','ACTIVO'),
(4042,'CI0307016072P','781','1010701723142','2026-06-09 17:32:07','ACTIVO'),
(4043,'CI0307016072P','781','1010701723143','2026-06-09 17:32:07','ACTIVO'),
(4044,'CI0307016072P','781','1010701723144','2026-06-09 17:32:07','ACTIVO'),
(4045,'POT462502H','1788','3052734602261','2026-06-09 17:32:07','ACTIVO'),
(4046,'POT462502H','1788','3052734602262','2026-06-09 17:32:07','ACTIVO'),
(4047,'POT462502H','1788','3052734602263','2026-06-09 17:32:07','ACTIVO'),
(4048,'POT462502H','1788','3052734602264','2026-06-09 17:32:07','ACTIVO'),
(4049,'POT462502H','1788','3052734602265','2026-06-09 17:32:07','ACTIVO'),
(4050,'POT462502H','1788','3052734602266','2026-06-09 17:32:07','ACTIVO'),
(4051,'POT462502H','1788','3052734602267','2026-06-09 17:32:07','ACTIVO'),
(4052,'POT462501H','1789','3052734601261','2026-06-09 17:32:07','ACTIVO'),
(4053,'POT462501H','1789','3052734601262','2026-06-09 17:32:07','ACTIVO'),
(4054,'POT462501H','1789','3052734601263','2026-06-09 17:32:07','ACTIVO'),
(4055,'POT462501H','1789','3052734601264','2026-06-09 17:32:07','ACTIVO'),
(4056,'POT462501H','1789','3052734601265','2026-06-09 17:32:07','ACTIVO'),
(4057,'POT462501H','1789','3052734601266','2026-06-09 17:32:07','ACTIVO'),
(4058,'POT462501H','1789','3052734601267','2026-06-09 17:32:07','ACTIVO'),
(4059,'POT462543H','1790','3052734643261','2026-06-09 17:32:07','ACTIVO'),
(4060,'POT462543H','1790','3052734643262','2026-06-09 17:32:07','ACTIVO'),
(4061,'POT462543H','1790','3052734643263','2026-06-09 17:32:07','ACTIVO'),
(4062,'POT462543H','1790','3052734643264','2026-06-09 17:32:07','ACTIVO'),
(4063,'POT462543H','1790','3052734643265','2026-06-09 17:32:07','ACTIVO'),
(4064,'POT462543H','1790','3052734643266','2026-06-09 17:32:07','ACTIVO'),
(4065,'POT462543H','1790','3052734643267','2026-06-09 17:32:07','ACTIVO'),
(4066,'POT462533H','1791','3052734633261','2026-06-09 17:32:07','ACTIVO'),
(4067,'POT462533H','1791','3052734633262','2026-06-09 17:32:07','ACTIVO'),
(4068,'POT462533H','1791','3052734633263','2026-06-09 17:32:07','ACTIVO'),
(4069,'POT462533H','1791','3052734633264','2026-06-09 17:32:07','ACTIVO'),
(4070,'POT462533H','1791','3052734633265','2026-06-09 17:32:07','ACTIVO'),
(4071,'POT462533H','1791','3052734633266','2026-06-09 17:32:07','ACTIVO'),
(4072,'POT462533H','1791','3052734633267','2026-06-09 17:32:07','ACTIVO'),
(4073,'POT462544H','1792','3052734644261','2026-06-09 17:32:07','ACTIVO'),
(4074,'POT462544H','1792','3052734644262','2026-06-09 17:32:07','ACTIVO'),
(4075,'POT462544H','1792','3052734644263','2026-06-09 17:32:07','ACTIVO'),
(4076,'POT462544H','1792','3052734644264','2026-06-09 17:32:07','ACTIVO'),
(4077,'POT462544H','1792','3052734644265','2026-06-09 17:32:07','ACTIVO'),
(4078,'POT462544H','1792','3052734644266','2026-06-09 17:32:07','ACTIVO'),
(4079,'POT462544H','1792','3052734644267','2026-06-09 17:32:07','ACTIVO'),
(4080,'POT402632M','1793','3052734032361','2026-06-09 17:32:07','ACTIVO'),
(4081,'POT402632M','1793','3052734032362','2026-06-09 17:32:07','ACTIVO'),
(4082,'POT402632M','1793','3052734032363','2026-06-09 17:32:07','ACTIVO'),
(4083,'POT402632M','1793','3052734032364','2026-06-09 17:32:07','ACTIVO'),
(4084,'POT402632M','1793','3052734032365','2026-06-09 17:32:07','ACTIVO'),
(4085,'POT402632M','1793','3052734032366','2026-06-09 17:32:07','ACTIVO'),
(4086,'POT402632M','1793','3052734032367','2026-06-09 17:32:07','ACTIVO'),
(4087,'POT472402M','1794','3052734702361','2026-06-09 17:32:07','ACTIVO'),
(4088,'POT472402M','1794','3052734702362','2026-06-09 17:32:07','ACTIVO'),
(4089,'POT472402M','1794','3052734702363','2026-06-09 17:32:07','ACTIVO'),
(4090,'POT472402M','1794','3052734702364','2026-06-09 17:32:07','ACTIVO'),
(4091,'POT472402M','1794','3052734702365','2026-06-09 17:32:07','ACTIVO'),
(4092,'POT472402M','1794','3052734702366','2026-06-09 17:32:07','ACTIVO'),
(4093,'POT472402M','1794','3052734702367','2026-06-09 17:32:07','ACTIVO'),
(4094,'CI0106013069C','461','1010108692034','2026-06-09 17:32:07','ACTIVO'),
(4095,'CI0106013069C','461','1010108692035','2026-06-09 17:32:07','ACTIVO'),
(4096,'CI0106013069C','461','1010108692036','2026-06-09 17:32:07','ACTIVO'),
(4097,'CI0106013069C','461','1010108692037','2026-06-09 17:32:07','ACTIVO'),
(4098,'CI0106013069C','461','1010108692038','2026-06-09 17:32:07','ACTIVO'),
(4099,'CI0106013069C','461','1010108692039','2026-06-09 17:32:07','ACTIVO'),
(4100,'CI0106013069C','461','1010108692040','2026-06-09 17:32:07','ACTIVO'),
(4101,'CI0106013069C','461','1010108692041','2026-06-09 17:32:07','ACTIVO'),
(4102,'CI0106013069C','461','1010108692042','2026-06-09 17:32:07','ACTIVO'),
(4103,'CI0106013069C','461','1010108692043','2026-06-09 17:32:07','ACTIVO'),
(4104,'CI0106013069C','461','1010108692044','2026-06-09 17:32:07','ACTIVO'),
(4105,'CI0106013069C','461','1010108692045','2026-06-09 17:32:07','ACTIVO'),
(4106,'CI0720010130P','765','1010720130234','2026-06-09 17:32:07','ACTIVO'),
(4107,'CI0720010130P','765','1010720130235','2026-06-09 17:32:07','ACTIVO'),
(4108,'CI0720010130P','765','1010720130236','2026-06-09 17:32:07','ACTIVO'),
(4109,'CI0720010130P','765','1010720130237','2026-06-09 17:32:07','ACTIVO'),
(4110,'CI0720010130P','765','1010720130238','2026-06-09 17:32:07','ACTIVO'),
(4111,'CI0720010130P','765','1010720130239','2026-06-09 17:32:07','ACTIVO'),
(4112,'CI0720010130P','765','1010720130240','2026-06-09 17:32:07','ACTIVO'),
(4113,'CI0720010130P','765','1010720130241','2026-06-09 17:32:07','ACTIVO'),
(4114,'CI0720010130P','765','1010720130242','2026-06-09 17:32:07','ACTIVO'),
(4115,'CI0720010130P','765','1010720130243','2026-06-09 17:32:07','ACTIVO'),
(4116,'CI0720010130P','765','1010720130244','2026-06-09 17:32:07','ACTIVO'),
(4117,'CI0720010130P','765','1010720130245','2026-06-09 17:32:07','ACTIVO'),
(4118,'CI0720010130P','765','1010720130246','2026-06-09 17:32:07','ACTIVO'),
(4119,'CI0720010130P','765','1010720130247','2026-06-09 17:32:07','ACTIVO'),
(4120,'CI0720010130P','765','1010720130248','2026-06-09 17:32:07','ACTIVO'),
(4121,'CI0480068030C','480','1010480301828','2026-06-09 17:32:07','ACTIVO'),
(4122,'CI0480068030C','480','1010480301829','2026-06-09 17:32:07','ACTIVO'),
(4123,'CI0480068030C','480','1010480301830','2026-06-09 17:32:07','ACTIVO'),
(4124,'CI0480068030C','480','1010480301831','2026-06-09 17:32:07','ACTIVO'),
(4125,'CI0480068030C','480','1010480301832','2026-06-09 17:32:07','ACTIVO'),
(4126,'CI0480068030C','480','1010480301833','2026-06-09 17:32:07','ACTIVO'),
(4127,'CI0480068030C','480','1010480301834','2026-06-09 17:32:07','ACTIVO'),
(4128,'CI0480068030C','480','1010480301835','2026-06-09 17:32:07','ACTIVO'),
(4129,'CI0480068030C','480','1010480301836','2026-06-09 17:32:07','ACTIVO'),
(4130,'CI0480068030C','480','1010480301837','2026-06-09 17:32:07','ACTIVO'),
(4131,'CI0480068030C','480','1010480301838','2026-06-09 17:32:07','ACTIVO'),
(4132,'CI0480068030C','480','1010480301839','2026-06-09 17:32:07','ACTIVO'),
(4133,'CI0480068030C','480','1010480301840','2026-06-09 17:32:07','ACTIVO'),
(4134,'CI0480068030C','480','1010480301841','2026-06-09 17:32:07','ACTIVO'),
(4135,'CI0480068030C','480','1010480301842','2026-06-09 17:32:07','ACTIVO'),
(4136,'CI0480068030C','480','1010480301843','2026-06-09 17:32:07','ACTIVO'),
(4137,'CI0480068030C','480','1010480301844','2026-06-09 17:32:07','ACTIVO'),
(4138,'CI0480068030C','480','1010480301845','2026-06-09 17:32:07','ACTIVO'),
(4139,'CI0113015072P','717','1010113722634','2026-06-09 17:32:07','ACTIVO'),
(4140,'CI0113015072P','717','1010113722635','2026-06-09 17:32:07','ACTIVO'),
(4141,'CI0113015072P','717','1010113722636','2026-06-09 17:32:07','ACTIVO'),
(4142,'CI0113015072P','717','1010113722637','2026-06-09 17:32:07','ACTIVO'),
(4143,'CI0113015072P','717','1010113722638','2026-06-09 17:32:07','ACTIVO'),
(4144,'CI0113015072P','717','1010113722639','2026-06-09 17:32:07','ACTIVO'),
(4145,'CI0113015072P','717','1010113722640','2026-06-09 17:32:07','ACTIVO'),
(4146,'CI0113015072P','717','1010113722641','2026-06-09 17:32:07','ACTIVO'),
(4147,'CI0113015072P','717','1010113722642','2026-06-09 17:32:07','ACTIVO'),
(4148,'CI0113015072P','717','1010113722643','2026-06-09 17:32:07','ACTIVO'),
(4149,'CI0113015072P','717','1010113722644','2026-06-09 17:32:07','ACTIVO'),
(4150,'CI0113015072P','717','1010113722645','2026-06-09 17:32:07','ACTIVO'),
(4151,'CI0480068031C','481','1010480311828','2026-06-09 17:32:07','ACTIVO'),
(4152,'CI0480068031C','481','1010480311829','2026-06-09 17:32:07','ACTIVO'),
(4153,'CI0480068031C','481','1010480311830','2026-06-09 17:32:07','ACTIVO'),
(4154,'CI0480068031C','481','1010480311831','2026-06-09 17:32:07','ACTIVO'),
(4155,'CI0480068031C','481','1010480311832','2026-06-09 17:32:07','ACTIVO'),
(4156,'CI0480068031C','481','1010480311833','2026-06-09 17:32:07','ACTIVO'),
(4157,'CI0480068031C','481','1010480311834','2026-06-09 17:32:07','ACTIVO'),
(4158,'CI0480068031C','481','1010480311835','2026-06-09 17:32:07','ACTIVO'),
(4159,'CI0480068031C','481','1010480311836','2026-06-09 17:32:07','ACTIVO'),
(4160,'CI0480068031C','481','1010480311837','2026-06-09 17:32:07','ACTIVO'),
(4161,'CI0480068031C','481','1010480311838','2026-06-09 17:32:07','ACTIVO'),
(4162,'CI0480068031C','481','1010480311839','2026-06-09 17:32:07','ACTIVO'),
(4163,'CI0480068031C','481','1010480311840','2026-06-09 17:32:07','ACTIVO'),
(4164,'CI0307015072P','785','1010701722634','2026-06-09 17:32:07','ACTIVO'),
(4165,'CI0307015072P','785','1010701722635','2026-06-09 17:32:07','ACTIVO'),
(4166,'CI0307015072P','785','1010701722636','2026-06-09 17:32:07','ACTIVO'),
(4167,'CI0307015072P','785','1010701722637','2026-06-09 17:32:07','ACTIVO'),
(4168,'CI0307015072P','785','1010701722638','2026-06-09 17:32:07','ACTIVO'),
(4169,'CI0307015072P','785','1010701722639','2026-06-09 17:32:07','ACTIVO'),
(4170,'CI0307015072P','785','1010701722640','2026-06-09 17:32:07','ACTIVO'),
(4171,'CI0307015072P','785','1010701722641','2026-06-09 17:32:07','ACTIVO'),
(4172,'CI0307015072P','785','1010701722642','2026-06-09 17:32:07','ACTIVO'),
(4173,'CI0307015072P','785','1010701722643','2026-06-09 17:32:07','ACTIVO'),
(4174,'CI0307015072P','785','1010701722644','2026-06-09 17:32:07','ACTIVO'),
(4175,'CI0307015072P','785','1010701722645','2026-06-09 17:32:07','ACTIVO'),
(4176,'CI0307015072P','785','1010701722646','2026-06-09 17:32:07','ACTIVO'),
(4177,'CI0700026069P','728','1010854962033','2026-06-09 17:32:07','ACTIVO'),
(4178,'CI0700026069P','728','1010854962034','2026-06-09 17:32:07','ACTIVO'),
(4179,'CI0700026069P','728','1010854962035','2026-06-09 17:32:07','ACTIVO'),
(4180,'CI0700026069P','728','1010854962036','2026-06-09 17:32:07','ACTIVO'),
(4181,'CI0700026069P','728','1010854962037','2026-06-09 17:32:07','ACTIVO'),
(4182,'CI0700026069P','728','1010854962038','2026-06-09 17:32:07','ACTIVO'),
(4183,'CI0700026069P','728','1010854962039','2026-06-09 17:32:07','ACTIVO'),
(4184,'CI0700026069P','728','1010854962040','2026-06-09 17:32:07','ACTIVO'),
(4185,'CI0700026069P','728','1010854962041','2026-06-09 17:32:07','ACTIVO'),
(4186,'CI0700026069P','728','1010854962042','2026-06-09 17:32:07','ACTIVO'),
(4187,'CI0700026069P','728','1010854962043','2026-06-09 17:32:07','ACTIVO'),
(4188,'CI0700026069P','728','1010854962044','2026-06-09 17:32:07','ACTIVO'),
(4189,'CI0700026069P','728','1010854962045','2026-06-09 17:32:07','ACTIVO'),
(4190,'CI0700026069P','728','1010854962046','2026-06-09 17:32:07','ACTIVO'),
(4191,'CO0841067C','1120','1040915670234','2026-06-09 17:32:07','ACTIVO'),
(4192,'CO0841067C','1120','1040915670235','2026-06-09 17:32:07','ACTIVO'),
(4193,'CO0841067C','1120','1040915670236','2026-06-09 17:32:07','ACTIVO'),
(4194,'CO0841067C','1120','1040915670237','2026-06-09 17:32:07','ACTIVO'),
(4195,'CO0841067C','1120','1040915670238','2026-06-09 17:32:07','ACTIVO'),
(4196,'CO0841067C','1120','1040915670239','2026-06-09 17:32:07','ACTIVO'),
(4197,'CO0841067C','1120','1040915670240','2026-06-09 17:32:07','ACTIVO'),
(4198,'CO0841067C','1120','1040915670241','2026-06-09 17:32:07','ACTIVO'),
(4199,'CO0841067C','1120','1040915670242','2026-06-09 17:32:07','ACTIVO'),
(4200,'CO0841067C','1120','1040915670243','2026-06-09 17:32:07','ACTIVO'),
(4201,'CO0841067C','1120','1040915670244','2026-06-09 17:32:07','ACTIVO'),
(4202,'CO0841067C','1120','1040915670245','2026-06-09 17:32:07','ACTIVO'),
(4203,'CI0370012051P','607','1010502420133','2026-06-09 17:32:08','ACTIVO'),
(4204,'CI0370012051P','607','1010502420134','2026-06-09 17:32:08','ACTIVO'),
(4205,'CI0370012051P','607','1010502420135','2026-06-09 17:32:08','ACTIVO'),
(4206,'CI0370012051P','607','1010502420136','2026-06-09 17:32:08','ACTIVO'),
(4207,'CI0370012051P','607','1010502420137','2026-06-09 17:32:08','ACTIVO'),
(4208,'CI0370012051P','607','1010502420138','2026-06-09 17:32:08','ACTIVO'),
(4209,'CI0370012051P','607','1010502420139','2026-06-09 17:32:08','ACTIVO'),
(4210,'CI0370012051P','607','1010502420140','2026-06-09 17:32:08','ACTIVO'),
(4211,'CI0370012051P','607','1010502420141','2026-06-09 17:32:08','ACTIVO'),
(4212,'CI0370012051P','607','1010502420142','2026-06-09 17:32:08','ACTIVO'),
(4213,'CI0370012051P','607','1010502420143','2026-06-09 17:32:08','ACTIVO'),
(4214,'CI0370012051P','607','1010502420144','2026-06-09 17:32:08','ACTIVO'),
(4215,'CI0370012051P','607','1010502420145','2026-06-09 17:32:08','ACTIVO'),
(4216,'CI0370012051P','607','1010502420146','2026-06-09 17:32:08','ACTIVO'),
(4217,'CI0370012051P','607','1010502420147','2026-06-09 17:32:08','ACTIVO'),
(4218,'CI0370012051P','607','1010502420148','2026-06-09 17:32:08','ACTIVO'),
(4219,'CI0152062096U','767','1010152430636','2026-06-09 17:32:08','ACTIVO'),
(4220,'CI0152062096U','767','1010152430637','2026-06-09 17:32:08','ACTIVO'),
(4221,'CI0152062096U','767','1010152430638','2026-06-09 17:32:08','ACTIVO'),
(4222,'CI0152062096U','767','1010152430639','2026-06-09 17:32:08','ACTIVO'),
(4223,'CI0152062096U','767','1010152430640','2026-06-09 17:32:08','ACTIVO'),
(4224,'CI0152062096U','767','1010152430641','2026-06-09 17:32:08','ACTIVO'),
(4225,'CI0152062096U','767','1010152430642','2026-06-09 17:32:08','ACTIVO'),
(4226,'CI0152062096U','767','1010152430643','2026-06-09 17:32:08','ACTIVO'),
(4227,'CI0152064096U','768','1010153431236','2026-06-09 17:32:08','ACTIVO'),
(4228,'CI0152064096U','768','1010153431237','2026-06-09 17:32:08','ACTIVO'),
(4229,'CI0152064096U','768','1010153431238','2026-06-09 17:32:08','ACTIVO'),
(4230,'CI0152064096U','768','1010153431239','2026-06-09 17:32:08','ACTIVO'),
(4231,'CI0152064096U','768','1010153431240','2026-06-09 17:32:08','ACTIVO'),
(4232,'CI0152064096U','768','1010153431241','2026-06-09 17:32:08','ACTIVO'),
(4233,'CI0152064096U','768','1010153431242','2026-06-09 17:32:08','ACTIVO'),
(4234,'CI0152064096U','768','1010153431243','2026-06-09 17:32:08','ACTIVO'),
(4235,'PUC060112H','1414','3051563312012','2026-06-09 17:32:08','ACTIVO'),
(4236,'PUC060112H','1414','3051563312013','2026-06-09 17:32:08','ACTIVO'),
(4237,'PUC060112H','1414','3051563312014','2026-06-09 17:32:08','ACTIVO'),
(4238,'PUC060112H','1414','3051563312015','2026-06-09 17:32:08','ACTIVO'),
(4239,'PUC202714U','1417','3051563303011','2026-06-09 17:32:08','ACTIVO'),
(4240,'PUC202714U','1417','3051563303012','2026-06-09 17:32:08','ACTIVO'),
(4241,'PUC202714U','1417','3051563303013','2026-06-09 17:32:08','ACTIVO'),
(4242,'PUC202714U','1417','3051563303014','2026-06-09 17:32:08','ACTIVO'),
(4243,'PUC202714U','1417','3051563303015','2026-06-09 17:32:08','ACTIVO'),
(4244,'PUC200110U','1415','3051563310011','2026-06-09 17:32:08','ACTIVO'),
(4245,'PUC200110U','1415','3051563310012','2026-06-09 17:32:08','ACTIVO'),
(4246,'PUC200110U','1415','3051563310013','2026-06-09 17:32:08','ACTIVO'),
(4247,'PUC200110U','1415','3051563310014','2026-06-09 17:32:08','ACTIVO'),
(4248,'PUC200110U','1415','3051563310015','2026-06-09 17:32:08','ACTIVO'),
(4249,'PUC200106U','1416','3051563306011','2026-06-09 17:32:08','ACTIVO'),
(4250,'PUC200106U','1416','3051563306012','2026-06-09 17:32:08','ACTIVO'),
(4251,'PUC200106U','1416','3051563306013','2026-06-09 17:32:08','ACTIVO'),
(4252,'PUC200106U','1416','3051563306014','2026-06-09 17:32:08','ACTIVO'),
(4253,'PUL480110U','1410','3051603310012','2026-06-09 17:32:08','ACTIVO'),
(4254,'PUL480110U','1410','3051603310013','2026-06-09 17:32:08','ACTIVO'),
(4255,'PUL480110U','1410','3051603310014','2026-06-09 17:32:08','ACTIVO'),
(4256,'PUL480110U','1410','3051603310015','2026-06-09 17:32:08','ACTIVO'),
(4257,'PUL480110U','1410','3051603310016','2026-06-09 17:32:08','ACTIVO'),
(4258,'PUO162714U','1209','3051611603011','2026-06-09 17:32:08','ACTIVO'),
(4259,'PUO162714U','1209','3051611603012','2026-06-09 17:32:08','ACTIVO'),
(4260,'PUO162714U','1209','3051611603013','2026-06-09 17:32:08','ACTIVO'),
(4261,'PUO162714U','1209','3051611603014','2026-06-09 17:32:08','ACTIVO'),
(4262,'PUO162714U','1209','3051611603015','2026-06-09 17:32:08','ACTIVO'),
(4263,'PUT180318H','1521','3051611603016','2026-06-09 17:32:08','ACTIVO'),
(4264,'PUT180318H','1521','3051611603017','2026-06-09 17:32:08','ACTIVO'),
(4265,'PUT180318H','1521','3051611603018','2026-06-09 17:32:08','ACTIVO'),
(4266,'PUT180318H','1521','3051611603019','2026-06-09 17:32:08','ACTIVO'),
(4267,'PUT180318H','1521','3051611603020','2026-06-09 17:32:08','ACTIVO'),
(4268,'PUT180318H','1521','3051611603021','2026-06-09 17:32:08','ACTIVO'),
(4269,'CE0048072201C','903CE','1010153439934','2026-06-09 17:32:08','ACTIVO'),
(4270,'CE0048072201C','903CE','1010153439935','2026-06-09 17:32:08','ACTIVO'),
(4271,'CE0048072201C','903CE','1010153439936','2026-06-09 17:32:08','ACTIVO'),
(4272,'CE0048072201C','903CE','1010153439937','2026-06-09 17:32:08','ACTIVO'),
(4273,'CE0048072201C','903CE','1010153439938','2026-06-09 17:32:08','ACTIVO'),
(4274,'CE0048072201C','903CE','1010153439939','2026-06-09 17:32:08','ACTIVO'),
(4275,'CE0048072201C','903CE','1010153439940','2026-06-09 17:32:08','ACTIVO'),
(4276,'CE0048072201C','903CE','1010153439941','2026-06-09 17:32:08','ACTIVO'),
(4277,'CE0049009201C','906CE','1010153439834','2026-06-09 17:32:08','ACTIVO'),
(4278,'CE0049009201C','906CE','1010153439835','2026-06-09 17:32:08','ACTIVO'),
(4279,'CE0049009201C','906CE','1010153439836','2026-06-09 17:32:08','ACTIVO'),
(4280,'CE0049009201C','906CE','1010153439837','2026-06-09 17:32:08','ACTIVO'),
(4281,'CE0049009201C','906CE','1010153439838','2026-06-09 17:32:08','ACTIVO'),
(4282,'CE0049009201C','906CE','1010153439839','2026-06-09 17:32:08','ACTIVO'),
(4283,'CE0049009201C','906CE','1010153439840','2026-06-09 17:32:08','ACTIVO'),
(4284,'CE0049009201C','906CE','1010153439841','2026-06-09 17:32:08','ACTIVO'),
(4285,'CE0051072220C','907CE','1010153439735','2026-06-09 17:32:08','ACTIVO'),
(4286,'CE0051072220C','907CE','1010153439736','2026-06-09 17:32:08','ACTIVO'),
(4287,'CE0051072220C','907CE','1010153439737','2026-06-09 17:32:08','ACTIVO'),
(4288,'CE0051072220C','907CE','1010153439738','2026-06-09 17:32:08','ACTIVO'),
(4289,'CE0051072220C','907CE','1010153439739','2026-06-09 17:32:08','ACTIVO'),
(4290,'CE0051072220C','907CE','1010153439740','2026-06-09 17:32:08','ACTIVO'),
(4291,'CE0051072220C','907CE','1010153439741','2026-06-09 17:32:08','ACTIVO'),
(4292,'CE0051072220C','907CE','1010153439742','2026-06-09 17:32:08','ACTIVO'),
(4293,'CE0051072220C','907CE','1010153439743','2026-06-09 17:32:08','ACTIVO'),
(4294,'CE0051072220C','907CE','1010153439744','2026-06-09 17:32:08','ACTIVO'),
(4295,'CE0051072220C','907CE','1010153439745','2026-06-09 17:32:08','ACTIVO'),
(4296,'CE0052009220C','909CE','1010153439635','2026-06-09 17:32:08','ACTIVO'),
(4297,'CE0052009220C','909CE','1010153439636','2026-06-09 17:32:08','ACTIVO'),
(4298,'CE0052009220C','909CE','1010153439637','2026-06-09 17:32:08','ACTIVO'),
(4299,'CE0052009220C','909CE','1010153439638','2026-06-09 17:32:08','ACTIVO'),
(4300,'CE0052009220C','909CE','1010153439639','2026-06-09 17:32:08','ACTIVO'),
(4301,'CE0052009220C','909CE','1010153439640','2026-06-09 17:32:08','ACTIVO'),
(4302,'CE0052009220C','909CE','1010153439641','2026-06-09 17:32:08','ACTIVO'),
(4303,'CE0052009220C','909CE','1010153439642','2026-06-09 17:32:08','ACTIVO'),
(4304,'CE0052009220C','909CE','1010153439643','2026-06-09 17:32:08','ACTIVO'),
(4305,'CE0052009220C','909CE','1010153439644','2026-06-09 17:32:08','ACTIVO'),
(4306,'CE0052009220C','909CE','1010153439645','2026-06-09 17:32:08','ACTIVO'),
(4307,'CE0059009225C','987CE','1010153439534','2026-06-09 17:32:08','ACTIVO'),
(4308,'CE0059009225C','987CE','1010153439535','2026-06-09 17:32:08','ACTIVO'),
(4309,'CE0059009225C','987CE','1010153439536','2026-06-09 17:32:08','ACTIVO'),
(4310,'CE0059009225C','987CE','1010153439537','2026-06-09 17:32:08','ACTIVO'),
(4311,'CE0059009225C','987CE','1010153439538','2026-06-09 17:32:08','ACTIVO'),
(4312,'CE0059009225C','987CE','1010153439539','2026-06-09 17:32:08','ACTIVO'),
(4313,'CE0059009225C','987CE','1010153439540','2026-06-09 17:32:08','ACTIVO'),
(4314,'CE0059009225C','987CE','1010153439541','2026-06-09 17:32:08','ACTIVO'),
(4315,'CE0059009225C','987CE','1010153439542','2026-06-09 17:32:08','ACTIVO'),
(4316,'CE0050009215C','926CE','1010153439434','2026-06-09 17:32:08','ACTIVO'),
(4317,'CE0050009215C','926CE','1010153439435','2026-06-09 17:32:08','ACTIVO'),
(4318,'CE0050009215C','926CE','1010153439436','2026-06-09 17:32:08','ACTIVO'),
(4319,'CE0050009215C','926CE','1010153439437','2026-06-09 17:32:08','ACTIVO'),
(4320,'CE0050009215C','926CE','1010153439438','2026-06-09 17:32:08','ACTIVO'),
(4321,'CE0050009215C','926CE','1010153439439','2026-06-09 17:32:08','ACTIVO'),
(4322,'CE0050009215C','926CE','1010153439440','2026-06-09 17:32:08','ACTIVO'),
(4323,'CO0495240C ','906','104095240041','2026-06-09 17:32:08','ACTIVO'),
(4324,'CI0718010069P','718','1010100692046','2026-06-25 16:54:06','ACTIVO'),
(4325,'CI720010069P','701','1010720692041','2026-06-26 20:20:16','ACTIVO'),
(4326,'CI0325012051P','571','1010153439234','2026-07-09 14:27:58','ACTIVO'),
(4327,'CI0325012051P','571','1010153439236','2026-07-09 14:27:58','ACTIVO'),
(4328,'CI0325012051P','571','1010153439237','2026-07-09 14:27:58','ACTIVO'),
(4329,'CI0325012051P','571','1010153439238','2026-07-09 14:27:58','ACTIVO'),
(4330,'CI0325012051P','571','1010153439239','2026-07-09 14:27:58','ACTIVO'),
(4331,'CI0325012051P','571','1010153439240','2026-07-09 14:27:58','ACTIVO'),
(4332,'CI0325012051P','571','1010153439241','2026-07-09 14:27:58','ACTIVO'),
(4333,'CI0325012051P','571','1010153439242','2026-07-09 14:27:58','ACTIVO'),
(4334,'CI0325012051P','571','1010153439243','2026-07-09 14:27:58','ACTIVO'),
(4335,'CI0325012051P','571','1010153439244','2026-07-09 14:27:58','ACTIVO'),
(4336,'CI0325012051P','571','1010153439245','2026-07-09 14:27:58','ACTIVO'),
(4337,'CI0325012051P','571','1010153439246','2026-07-09 14:27:58','ACTIVO'),
(4338,'CI0325012051P','571','1010153439247','2026-07-09 14:27:58','ACTIVO'),
(4339,'CI0325012051P','571','1010153439248','2026-07-09 14:27:58','ACTIVO'),
(4340,'CI0325012051P','571','1010153439235','2026-07-09 17:03:05','ACTIVO'),
(4341,'CI0720010070P','703','1010720701533','2026-08-20 17:59:40','ACTIVO'),
(4342,'CI0720010070P','703','1010720701546','2026-08-24 21:19:01','ACTIVO'),
(4343,'CI0307011070U','795','1010000079540','2026-09-24 11:47:41','ACTIVO'),
(4344,'CI0307011070U','795','1010000079532','2026-09-24 11:49:00','INACTIVO'),
(4345,'CI0307011070U','795','1010000079533','2026-09-24 11:50:14','INACTIVO'),
(4346,'CI0307011070U','795','1010000079534','2026-09-24 11:50:42','ACTIVO'),
(4347,'CI0307011070U','795','1010000079535','2026-09-24 11:51:21','ACTIVO'),
(4348,'CI0307011070U','795','1010000079536','2026-09-24 11:51:42','ACTIVO'),
(4349,'CI0307011070U','795','1010000079537','2026-09-24 11:52:48','ACTIVO'),
(4350,'CI0307011070U','795','1010000079538','2026-09-24 11:53:20','ACTIVO'),
(4351,'CI0307011070U','795','1010000079539','2026-09-24 11:53:41','ACTIVO'),
(4352,'CI0307011070U','795','1010000079541','2026-09-24 11:53:54','ACTIVO'),
(4353,'CI0307011070U','795','1010000079542','2026-09-24 11:54:19','ACTIVO'),
(4354,'CI0307011070U','795','1010000079543','2026-09-24 11:54:33','ACTIVO'),
(4355,'CI0307011070U','795','1010000079544','2026-09-24 11:54:45','ACTIVO'),
(4356,'CI0307011070U','795','1010000079545','2026-09-24 11:54:57','ACTIVO'),
(4357,'CI0307011070U','795','1010000079546','2026-09-24 11:55:08','ACTIVO'),
(4358,'CI0307011070U','795','1010000079547','2026-09-24 11:55:18','ACTIVO'),
(4359,'CI0307011070U','795','1010000079548','2026-09-24 11:55:28','ACTIVO'),
(4360,'CI0720010096P','721','1010000072134','2026-09-24 12:08:05','ACTIVO'),
(4361,'CI0720010096P','721','1010000072135','2026-09-24 12:08:14','ACTIVO'),
(4362,'CI0720010096P','721','1010000072136','2026-09-24 12:08:25','ACTIVO'),
(4363,'CI0720010096P','721','1010000072137','2026-09-24 12:08:36','ACTIVO'),
(4364,'CI0720010096P','721','1010000072138','2026-09-24 12:08:46','ACTIVO'),
(4365,'CI0720010096P','721','1010000072139','2026-09-24 12:08:55','ACTIVO'),
(4366,'CI0720010096P','721','1010000072140','2026-09-24 12:09:07','ACTIVO'),
(4367,'CI0720010096P','721','1010000072141','2026-09-24 12:09:20','ACTIVO'),
(4368,'CI0720010096P','721','1010000072142','2026-09-24 12:09:31','ACTIVO'),
(4369,'CI0720010096P','721','1010000072143','2026-09-24 12:09:45','ACTIVO'),
(4370,'CI0720010096P','721','1010000072144','2026-09-24 12:09:55','ACTIVO'),
(4371,'CI0720010096P','721','1010000072145','2026-09-24 12:10:04','ACTIVO'),
(4372,'CI0720010096P','721','1010000072146','2026-09-24 12:10:16','ACTIVO'),
(4373,'CI0720010096P','721','1010000072147','2026-09-24 12:10:25','ACTIVO'),
(4374,'CI0720010096P','721','1010000072148','2026-09-24 12:10:35','ACTIVO'),
(4375,'CI0113010052P','546','1010000054634','2026-10-01 19:35:33','ACTIVO'),
(4376,'CI0113010052P','546','1010000054635','2026-10-01 19:35:52','ACTIVO'),
(4377,'CI0113010052P','546','1010000054636','2026-10-01 19:36:17','ACTIVO'),
(4378,'CI0113010052P','546','1010000054637','2026-10-01 19:36:28','ACTIVO'),
(4379,'CI0113010052P','546','1010000054638','2026-10-01 19:36:39','ACTIVO'),
(4380,'CI0113010052P','546','1010000054639','2026-10-01 19:36:47','ACTIVO'),
(4381,'CI0113010052P','546','1010000054640','2026-10-01 19:37:05','ACTIVO'),
(4382,'CI0113010052P','546','1010000054641','2026-10-01 19:37:22','ACTIVO'),
(4383,'CI0113010052P','546','1010000054642','2026-10-01 19:37:31','ACTIVO'),
(4384,'CI0113010052P','546','1010000054643','2026-10-01 19:37:42','ACTIVO'),
(4385,'CI0113010052P','546','1010000054644','2026-10-01 19:37:52','ACTIVO'),
(4386,'CI0113010052P','546','1010000054645','2026-10-01 19:38:02','ACTIVO');
/*!40000 ALTER TABLE `catalogo_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalles_escaneo`
--

DROP TABLE IF EXISTS `detalles_escaneo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalles_escaneo` (
  `id_detalle` int(11) NOT NULL AUTO_INCREMENT,
  `id_sesion` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad_escaneada` decimal(10,1) NOT NULL,
  `fecha_escaneo` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_detalle`),
  UNIQUE KEY `unique_sesion_producto` (`id_sesion`,`id_producto`),
  KEY `id_sesion` (`id_sesion`),
  KEY `id_producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=238 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalles_escaneo`
--

LOCK TABLES `detalles_escaneo` WRITE;
/*!40000 ALTER TABLE `detalles_escaneo` DISABLE KEYS */;
INSERT INTO `detalles_escaneo` VALUES
(237,10,20,800000.0,'2026-10-20 19:12:18');
/*!40000 ALTER TABLE `detalles_escaneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial`
--

DROP TABLE IF EXISTS `historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial` (
  `id_historial` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) NOT NULL,
  `id_bodega` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `accion` varchar(100) NOT NULL,
  `cantidad_anterior` decimal(10,1) DEFAULT NULL,
  `cantidad_nueva` decimal(10,1) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `detalles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`detalles`)),
  PRIMARY KEY (`id_historial`),
  KEY `id_producto` (`id_producto`),
  KEY `id_bodega` (`id_bodega`),
  KEY `id_usuario` (`id_usuario`),
  KEY `idx_historial_fecha` (`fecha`),
  CONSTRAINT `historial_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `historial_ibfk_2` FOREIGN KEY (`id_bodega`) REFERENCES `bodegas` (`id_bodega`),
  CONSTRAINT `historial_ibfk_3` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=175 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial`
--

LOCK TABLES `historial` WRITE;
/*!40000 ALTER TABLE `historial` DISABLE KEYS */;
INSERT INTO `historial` VALUES
(113,20,1,2,'CREACION_INVENTARIO',0.0,800000.0,'2026-10-20 19:12:22','{\"motivo\": \"Registro inicial de inventario\"}'),
(114,20,1,2,'ACTUALIZACION_INVENTARIO',800000.0,796000.0,'2026-10-22 15:13:16','{\"motivo\": \"Actualización automática de inventario\"}'),
(115,20,7,2,'CREACION_INVENTARIO',0.0,4000.0,'2026-10-22 15:13:16','{\"motivo\": \"Registro inicial de inventario\"}'),
(116,20,1,2,'ACTUALIZACION_INVENTARIO',796000.0,792000.0,'2026-10-22 15:13:16','{\"motivo\": \"Actualización automática de inventario\"}'),
(117,20,5,2,'CREACION_INVENTARIO',0.0,4000.0,'2026-10-22 15:13:16','{\"motivo\": \"Registro inicial de inventario\"}'),
(118,20,7,2,'ACTUALIZACION_INVENTARIO',4000.0,1.0,'2026-10-26 15:02:30','{\"motivo\": \"Actualización automática de inventario\"}'),
(119,20,23,2,'CREACION_INVENTARIO',0.0,3999.0,'2026-10-26 15:02:30','{\"motivo\": \"Registro inicial de inventario\"}'),
(120,20,5,2,'ACTUALIZACION_INVENTARIO',4000.0,1.0,'2026-10-26 15:02:30','{\"motivo\": \"Actualización automática de inventario\"}'),
(121,20,23,3,'ACTUALIZACION_INVENTARIO',3999.0,7998.0,'2026-10-26 15:02:30','{\"motivo\": \"Actualización automática de inventario\"}'),
(122,20,23,3,'ACTUALIZACION_INVENTARIO',7998.0,4999.0,'2026-10-26 18:50:36','{\"motivo\": \"Actualización automática de inventario\"}'),
(123,20,2,3,'CREACION_INVENTARIO',0.0,2999.0,'2026-10-26 18:50:36','{\"motivo\": \"Registro inicial de inventario\"}'),
(124,20,23,5,'ACTUALIZACION_INVENTARIO',4999.0,1001.0,'2026-10-26 19:03:11','{\"motivo\": \"Actualización automática de inventario\"}'),
(125,20,2,5,'ACTUALIZACION_INVENTARIO',2999.0,6997.0,'2026-10-26 19:03:11','{\"motivo\": \"Actualización automática de inventario\"}'),
(126,20,23,5,'ACTUALIZACION_INVENTARIO',1001.0,1.0,'2026-10-26 19:03:33','{\"motivo\": \"Actualización automática de inventario\"}'),
(127,20,2,5,'ACTUALIZACION_INVENTARIO',6997.0,7997.0,'2026-10-26 19:03:33','{\"motivo\": \"Actualización automática de inventario\"}'),
(128,20,2,5,'ACTUALIZACION_INVENTARIO',7997.0,1.0,'2026-10-26 19:09:49','{\"motivo\": \"Actualización automática de inventario\"}'),
(129,20,21,5,'CREACION_INVENTARIO',0.0,7996.0,'2026-10-26 19:09:49','{\"motivo\": \"Registro inicial de inventario\"}'),
(130,20,21,4,'ACTUALIZACION_INVENTARIO',7996.0,1.0,'2026-10-26 19:22:26','{\"motivo\": \"Actualización automática de inventario\"}'),
(131,22,6,8,'CREACION_INVENTARIO',0.0,7995.0,'2026-10-26 19:22:26','{\"motivo\": \"Registro inicial de inventario\"}'),
(132,22,6,9,'ACTUALIZACION_INVENTARIO',7995.0,7994.0,'2026-10-26 19:38:11','{\"motivo\": \"Actualización automática de inventario\"}'),
(133,22,25,9,'CREACION_INVENTARIO',0.0,1.0,'2026-10-26 19:38:11','{\"motivo\": \"Registro inicial de inventario\"}'),
(134,22,6,9,'ACTUALIZACION_INVENTARIO',7994.0,1.0,'2026-10-26 20:32:53','{\"motivo\": \"Actualización automática de inventario\"}'),
(135,22,25,9,'ACTUALIZACION_INVENTARIO',1.0,7994.0,'2026-10-26 20:32:53','{\"motivo\": \"Actualización automática de inventario\"}'),
(136,20,1,2,'ACTUALIZACION_INVENTARIO',792000.0,791997.0,'2026-10-28 20:51:37','{\"motivo\": \"Actualización automática de inventario\"}'),
(137,20,7,3,'ACTUALIZACION_INVENTARIO',1.0,4.0,'2026-10-28 20:51:37','{\"motivo\": \"Actualización automática de inventario\"}'),
(138,20,1,2,'ACTUALIZACION_INVENTARIO',791997.0,791994.5,'2026-10-28 20:51:37','{\"motivo\": \"Actualización automática de inventario\"}'),
(139,20,5,3,'ACTUALIZACION_INVENTARIO',1.0,3.5,'2026-10-28 20:51:37','{\"motivo\": \"Actualización automática de inventario\"}'),
(140,22,6,9,'ACTUALIZACION_INVENTARIO',1.0,1000.0,'2026-10-30 15:51:36','{\"motivo\": \"Actualización automática de inventario\"}'),
(141,20,6,2,'CREACION_INVENTARIO',0.0,1000.0,'2026-10-30 15:51:45','{\"motivo\": \"Registro inicial de inventario\"}'),
(142,20,6,8,'ACTUALIZACION_INVENTARIO',1000.0,900.0,'2026-10-30 15:51:45','{\"motivo\": \"Actualización automática de inventario\"}'),
(143,20,25,2,'CREACION_INVENTARIO',0.0,100.0,'2026-10-30 15:51:45','{\"motivo\": \"Registro inicial de inventario\"}'),
(144,20,1,2,'ACTUALIZACION_INVENTARIO',791994.5,800000.0,'2026-10-30 15:52:33','{\"motivo\": \"Actualización automática de inventario\"}'),
(145,20,6,1,'ACTUALIZACION_INVENTARIO',900.0,1000.0,'2026-10-30 15:52:33','{\"motivo\": \"Actualización automática de inventario\"}'),
(146,20,6,1,'ACTUALIZACION_INVENTARIO',1000.0,0.0,'2026-10-30 15:52:55','{\"motivo\": \"Actualización automática de inventario\"}'),
(147,20,6,1,'CREACION_INVENTARIO',0.0,1000.0,'2026-10-30 15:52:59','{\"motivo\": \"Registro inicial de inventario\"}'),
(148,20,6,1,'ACTUALIZACION_INVENTARIO',1000.0,900.0,'2026-10-30 15:53:04','{\"motivo\": \"Actualización automática de inventario\"}'),
(149,20,25,1,'CREACION_INVENTARIO',0.0,100.0,'2026-10-30 15:53:04','{\"motivo\": \"Registro inicial de inventario\"}'),
(150,20,6,1,'ACTUALIZACION_INVENTARIO',900.0,1000.0,'2026-10-30 15:55:47','{\"motivo\": \"Actualización automática de inventario\"}'),
(151,20,6,1,'ACTUALIZACION_INVENTARIO',1000.0,900.0,'2026-10-30 15:55:47','{\"motivo\": \"Actualización automática de inventario\"}'),
(152,20,25,1,'ACTUALIZACION_INVENTARIO',100.0,200.0,'2026-10-30 15:55:47','{\"motivo\": \"Actualización automática de inventario\"}'),
(153,20,1,2,'ACTUALIZACION_INVENTARIO',800000.0,710001.0,'2026-10-30 16:25:38','{\"motivo\": \"Actualización automática de inventario\"}'),
(154,20,5,1,'CREACION_INVENTARIO',0.0,89999.0,'2026-10-30 16:25:38','{\"motivo\": \"Registro inicial de inventario\"}'),
(155,20,5,2,'ACTUALIZACION_INVENTARIO',89999.0,30000.0,'2026-10-30 16:37:52','{\"motivo\": \"Actualización automática de inventario\"}'),
(156,20,23,2,'CREACION_INVENTARIO',0.0,59999.0,'2026-10-30 16:37:52','{\"motivo\": \"Registro inicial de inventario\"}'),
(157,20,5,3,'ACTUALIZACION_INVENTARIO',30000.0,10000.0,'2026-10-30 16:38:25','{\"motivo\": \"Actualización automática de inventario\"}'),
(158,20,23,3,'ACTUALIZACION_INVENTARIO',59999.0,79999.0,'2026-10-30 16:38:25','{\"motivo\": \"Actualización automática de inventario\"}'),
(159,20,23,3,'ACTUALIZACION_INVENTARIO',79999.0,10000.0,'2026-10-30 16:43:20','{\"motivo\": \"Actualización automática de inventario\"}'),
(160,20,2,3,'CREACION_INVENTARIO',0.0,69999.0,'2026-10-30 16:43:20','{\"motivo\": \"Registro inicial de inventario\"}'),
(161,20,2,5,'ACTUALIZACION_INVENTARIO',69999.0,10000.0,'2026-10-30 16:47:32','{\"motivo\": \"Actualización automática de inventario\"}'),
(162,20,21,5,'CREACION_INVENTARIO',0.0,59999.0,'2026-10-30 16:47:32','{\"motivo\": \"Registro inicial de inventario\"}'),
(163,20,21,4,'ACTUALIZACION_INVENTARIO',59999.0,10000.0,'2026-10-30 16:55:29','{\"motivo\": \"Actualización automática de inventario\"}'),
(164,23,6,8,'CREACION_INVENTARIO',0.0,49999.0,'2026-10-30 16:55:29','{\"motivo\": \"Registro inicial de inventario\"}'),
(165,23,6,9,'ACTUALIZACION_INVENTARIO',49999.0,49995.0,'2026-10-30 18:30:01','{\"motivo\": \"Actualización automática de inventario\"}'),
(166,23,25,9,'CREACION_INVENTARIO',0.0,4.0,'2026-10-30 18:30:01','{\"motivo\": \"Registro inicial de inventario\"}'),
(167,20,1,2,'ACTUALIZACION_INVENTARIO',710001.0,709001.0,'2026-11-03 14:43:53','{\"motivo\": \"Actualización automática de inventario\"}'),
(168,20,5,3,'ACTUALIZACION_INVENTARIO',10000.0,11000.0,'2026-11-03 14:43:53','{\"motivo\": \"Actualización automática de inventario\"}'),
(169,20,1,2,'ACTUALIZACION_INVENTARIO',709001.0,708501.0,'2026-11-03 15:43:29','{\"motivo\": \"Actualización automática de inventario\"}'),
(170,20,5,2,'ACTUALIZACION_INVENTARIO',11000.0,11500.0,'2026-11-03 15:43:29','{\"motivo\": \"Actualización automática de inventario\"}'),
(171,20,1,2,'ACTUALIZACION_INVENTARIO',708501.0,700000.0,'2026-11-04 20:34:33','{\"motivo\": \"Actualización automática de inventario\"}'),
(172,20,5,2,'ACTUALIZACION_INVENTARIO',11500.0,20001.0,'2026-11-04 20:34:33','{\"motivo\": \"Actualización automática de inventario\"}'),
(173,20,1,2,'ACTUALIZACION_INVENTARIO',700000.0,699999.0,'2026-11-13 17:30:56','{\"motivo\": \"Actualización automática de inventario\"}'),
(174,20,5,2,'ACTUALIZACION_INVENTARIO',20001.0,20002.0,'2026-11-13 17:30:56','{\"motivo\": \"Actualización automática de inventario\"}');
/*!40000 ALTER TABLE `historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario`
--

DROP TABLE IF EXISTS `inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario` (
  `id_inventario` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) NOT NULL,
  `id_bodega` int(11) NOT NULL,
  `cantidad_disponible` decimal(10,1) DEFAULT 0.0,
  `cantidad_reservada` decimal(10,1) DEFAULT 0.0,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_inventario`),
  UNIQUE KEY `unique_producto_bodega` (`id_producto`,`id_bodega`),
  KEY `idx_inventario_bodega` (`id_bodega`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario`
--

LOCK TABLES `inventario` WRITE;
/*!40000 ALTER TABLE `inventario` DISABLE KEYS */;
INSERT INTO `inventario` VALUES
(71,20,1,699999.0,0.0,'2026-11-13 17:30:56'),
(80,22,6,1000.0,0.0,'2026-10-30 15:51:36'),
(81,22,25,7994.0,0.0,'2026-10-26 20:32:53'),
(93,20,6,900.0,0.0,'2026-10-30 15:55:47'),
(94,20,25,200.0,0.0,'2026-10-30 15:55:47'),
(98,20,5,20002.0,0.0,'2026-11-13 17:30:56'),
(99,20,23,10000.0,0.0,'2026-10-30 16:43:20'),
(101,20,2,10000.0,0.0,'2026-10-30 16:47:32'),
(102,20,21,10000.0,0.0,'2026-10-30 16:55:29'),
(103,23,6,49995.0,0.0,'2026-10-30 18:30:01'),
(104,23,25,4.0,0.0,'2026-10-30 18:30:01');
/*!40000 ALTER TABLE `inventario` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_inventario_historial_insert` AFTER INSERT ON `inventario` FOR EACH ROW BEGIN
    DECLARE v_id_usuario INT;

    SELECT id_usuario_responsable
    INTO v_id_usuario
    FROM movimientos
    WHERE id_producto = NEW.id_producto
    ORDER BY fecha_movimiento DESC
    LIMIT 1;

    IF v_id_usuario IS NULL THEN
        SET v_id_usuario = NULLIF(@app_user, 0);
    END IF;

    IF v_id_usuario IS NOT NULL
       AND EXISTS (SELECT 1 FROM usuarios WHERE id_usuario = v_id_usuario) THEN
        INSERT INTO historial (
            id_producto, id_bodega, id_usuario, accion,
            cantidad_anterior, cantidad_nueva, detalles
        ) VALUES (
            NEW.id_producto, NEW.id_bodega, v_id_usuario,
            'CREACION_INVENTARIO',
            0, NEW.cantidad_disponible,
            JSON_OBJECT('motivo', 'Registro inicial de inventario')
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_inventario_historial` AFTER UPDATE ON `inventario` FOR EACH ROW BEGIN
    DECLARE v_id_usuario INT;

    SELECT id_usuario_responsable
    INTO v_id_usuario
    FROM movimientos
    WHERE id_producto = NEW.id_producto
      AND (id_bodega_origen = NEW.id_bodega OR id_bodega_destino = NEW.id_bodega)
    ORDER BY fecha_movimiento DESC
    LIMIT 1;

    IF v_id_usuario IS NULL THEN
        SET v_id_usuario = NULLIF(@app_user, 0);
    END IF;

    IF v_id_usuario IS NOT NULL
       AND EXISTS (SELECT 1 FROM usuarios WHERE id_usuario = v_id_usuario) THEN
        INSERT INTO historial (
            id_producto, id_bodega, id_usuario, accion,
            cantidad_anterior, cantidad_nueva, detalles
        ) VALUES (
            NEW.id_producto, NEW.id_bodega, v_id_usuario,
            'ACTUALIZACION_INVENTARIO',
            OLD.cantidad_disponible, NEW.cantidad_disponible,
            JSON_OBJECT('motivo', 'Actualización automática de inventario')
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary table structure for view `inventario_con_observacion`
--

DROP TABLE IF EXISTS `inventario_con_observacion`;
/*!50001 DROP VIEW IF EXISTS `inventario_con_observacion`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `inventario_con_observacion` AS SELECT
 1 AS `id_inventario`,
  1 AS `id_producto`,
  1 AS `id_bodega`,
  1 AS `cantidad_disponible`,
  1 AS `cantidad_reservada`,
  1 AS `fecha_actualizacion`,
  1 AS `ultima_observacion` */;
SET character_set_client = @saved_cs_client;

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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(16,NULL,NULL,18,'FINAL',1,'EXPORTADO','87391ec1e8408b3dea91fbe409854d1c2969c37d0fbc6bf3714f7df259be54b7','Inventario_OK.xlsx','[{\"codigo\":\"CI072001033\",\"sku\":\"701\",\"talla\":\"33\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001038\",\"sku\":\"701\",\"talla\":\"38\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001047\",\"sku\":\"701\",\"talla\":\"47\",\"c1\":1,\"c2\":7,\"diferencia\":6,\"causa\":\"CANTIDAD\",\"reconteos\":[7],\"final\":7},{\"codigo\":\"CI072001034\",\"sku\":\"701\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001037\",\"sku\":\"701\",\"talla\":\"37\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1}]',1,'2026-12-15 14:19:40'),
(17,'a8a383a4-958e-49c6-ab06-f03abf419dbc',NULL,34,'CONTEO_1',0,'EXPORTADO','9a1eb3ef03520183c4e0037d14779f6695c0f3de7e6b813913f9c10ffca4aaf8','Conteo_1.xlsx','[{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000100\",\"cantidad\":600,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJIN241016\",\"descripcion\":\"CAJA ESCOLAR PEQUEÑA\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000200\",\"cantidad\":34,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJMA271016\",\"descripcion\":\"CAJA ESCOLAR GRANDE\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000300\",\"cantidad\":264,\"fecha\":\"2026-12-18\",\"sku\":\"N/A\",\"referencia\":\"PRUEBAS\",\"descripcion\":\"PRUBAS\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000337\",\"cantidad\":23,\"fecha\":\"2026-12-18\",\"sku\":\"PAR\",\"referencia\":\"ACPLCONDAM006\",\"descripcion\":\"PLANTILLA CONFORT DAMA NEGRA\",\"talla\":\"37\"}]',NULL,'2026-12-18 17:02:25'),
(18,NULL,17,34,'CONTEO_1',0,'CARGADO','9a1eb3ef03520183c4e0037d14779f6695c0f3de7e6b813913f9c10ffca4aaf8','CONTEO_1.xlsx','[{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000100\",\"cantidad\":600,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJIN241016\",\"descripcion\":\"CAJA ESCOLAR PEQUEÑA\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000200\",\"cantidad\":34,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJMA271016\",\"descripcion\":\"CAJA ESCOLAR GRANDE\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000300\",\"cantidad\":264,\"fecha\":\"2026-12-18\",\"sku\":\"N/A\",\"referencia\":\"PRUEBAS\",\"descripcion\":\"PRUBAS\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 1\",\"zona\":\"A1\",\"conteo\":1,\"codigo\":\"5000000000337\",\"cantidad\":23,\"fecha\":\"2026-12-18\",\"sku\":\"PAR\",\"referencia\":\"ACPLCONDAM006\",\"descripcion\":\"PLANTILLA CONFORT DAMA NEGRA\",\"talla\":\"37\"}]',1,'2026-12-18 17:02:38'),
(19,'8dd0a848-9883-45e0-aef4-8fda09c94700',NULL,34,'CONTEO_2',0,'EXPORTADO','c3454f7fccc421b020ffd8c31b6c15e54b541b9b4e3257792622120a62aa4882','Conteo_2.xlsx','[{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000100\",\"cantidad\":500,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJIN241016\",\"descripcion\":\"CAJA ESCOLAR PEQUEÑA\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000200\",\"cantidad\":34,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJMA271016\",\"descripcion\":\"CAJA ESCOLAR GRANDE\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000300\",\"cantidad\":234,\"fecha\":\"2026-12-18\",\"sku\":\"N/A\",\"referencia\":\"PRUEBAS\",\"descripcion\":\"PRUBAS\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000337\",\"cantidad\":23,\"fecha\":\"2026-12-18\",\"sku\":\"PAR\",\"referencia\":\"ACPLCONDAM006\",\"descripcion\":\"PLANTILLA CONFORT DAMA NEGRA\",\"talla\":\"37\"}]',NULL,'2026-12-18 17:04:04'),
(20,NULL,19,34,'CONTEO_2',0,'CARGADO','c3454f7fccc421b020ffd8c31b6c15e54b541b9b4e3257792622120a62aa4882','CONTEO_2.xlsx','[{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000100\",\"cantidad\":500,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJIN241016\",\"descripcion\":\"CAJA ESCOLAR PEQUEÑA\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000200\",\"cantidad\":34,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJMA271016\",\"descripcion\":\"CAJA ESCOLAR GRANDE\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000300\",\"cantidad\":234,\"fecha\":\"2026-12-18\",\"sku\":\"N/A\",\"referencia\":\"PRUEBAS\",\"descripcion\":\"PRUBAS\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 2\",\"zona\":\"A1\",\"conteo\":2,\"codigo\":\"5000000000337\",\"cantidad\":23,\"fecha\":\"2026-12-18\",\"sku\":\"PAR\",\"referencia\":\"ACPLCONDAM006\",\"descripcion\":\"PLANTILLA CONFORT DAMA NEGRA\",\"talla\":\"37\"}]',1,'2026-12-18 17:04:14'),
(21,'d2db3da6-a85a-4628-8af5-a2e60ea3b710',NULL,34,'DIFERENCIAS',0,'EXPORTADO','5905c4b814b68c276198def6beafaf01df1309967f1988e8ef7719f76a939808','Diferencias.xlsx','[{\"codigo\":\"5000000000100\",\"sku\":\"UND\",\"talla\":\"N/A\",\"diferencia\":-100},{\"codigo\":\"5000000000300\",\"sku\":\"N/A\",\"talla\":\"N/A\",\"diferencia\":-30}]',1,'2026-12-18 17:04:19'),
(22,NULL,21,34,'RECONTEO',0,'CARGADO','5d4da6ca65d7f2a07207cb95916b57aa75016bdb679f656a7c317b09ec08f447','RECONTEO.xlsx','[{\"codigo\":\"5000000000100\",\"sku\":\"UND\",\"talla\":\"N/A\",\"diferencia\":-100,\"cantidad\":500},{\"codigo\":\"5000000000300\",\"sku\":\"N/A\",\"talla\":\"N/A\",\"diferencia\":-30,\"cantidad\":264}]',1,'2026-12-18 17:04:47'),
(23,NULL,NULL,34,'FINAL',1,'EXPORTADO','7cc9cb7a6fc374fa8b83c169c9f74d0628d75d13c5067c922acabfc8bfa276c7','Inventario_OK.xlsx','[{\"codigo\":\"5000000000200\",\"sku\":\"UND\",\"talla\":\"N/A\",\"c1\":34,\"c2\":34,\"diferencia\":0,\"causa\":null,\"reconteos\":[],\"final\":34,\"referencia\":\"EMCAJMA271016\",\"descripcion\":\"CAJA ESCOLAR GRANDE\"},{\"codigo\":\"5000000000337\",\"sku\":\"PAR\",\"talla\":\"37\",\"c1\":23,\"c2\":23,\"diferencia\":0,\"causa\":null,\"reconteos\":[],\"final\":23,\"referencia\":\"ACPLCONDAM006\",\"descripcion\":\"PLANTILLA CONFORT DAMA NEGRA\"},{\"codigo\":\"5000000000100\",\"sku\":\"UND\",\"talla\":\"N/A\",\"c1\":600,\"c2\":500,\"diferencia\":-100,\"causa\":\"CANTIDAD\",\"reconteos\":[500],\"final\":500,\"referencia\":\"EMCAJIN241016\",\"descripcion\":\"CAJA ESCOLAR PEQUEÑA\"},{\"codigo\":\"5000000000300\",\"sku\":\"N/A\",\"talla\":\"N/A\",\"c1\":264,\"c2\":234,\"diferencia\":-30,\"causa\":\"CANTIDAD\",\"reconteos\":[264],\"final\":264,\"referencia\":\"PRUEBAS\",\"descripcion\":\"PRUBAS\"}]',1,'2026-12-18 17:04:50'),
(24,'a736cf91-0168-44a7-89d1-24b4840eee9e',NULL,35,'CONTEO_1',0,'EXPORTADO','3e78578b003097030b5472cec3d09cdf36aebb820b4c3ae37429a07bf346b849','Conteo_1.xlsx','[{\"pareja\":\"Pareja 2\",\"zona\":\"A2\",\"conteo\":1,\"codigo\":\"5000000000200\",\"cantidad\":36,\"fecha\":\"2026-12-18\",\"sku\":\"UND\",\"referencia\":\"EMCAJMA271016\",\"descripcion\":\"CAJA ESCOLAR GRANDE\",\"talla\":\"N/A\"},{\"pareja\":\"Pareja 2\",\"zona\":\"A2\",\"conteo\":1,\"codigo\":\"5000000000800\",\"cantidad\":2,\"fecha\":\"2026-12-18\",\"sku\":\"N/A\",\"referencia\":\"N/A\",\"descripcion\":\"HJKVIK\",\"talla\":\"N/A\"}]',NULL,'2026-12-18 19:34:59'),
(25,'f6c3f942-47ad-4f5e-b13a-43cedd3e0725',NULL,26,'CONTEO_1',0,'EXPORTADO','3524e168bed455212cfbf4948e3ddb55cf61bd8ba019251d00e7bdb85e91ca9c','Conteo_1.xlsx','[{\"pareja\":\"Pareja 1\",\"zona\":\"TERMINADA 1\",\"conteo\":1,\"sku\":\"444\",\"referencia\":\"CI0701010042P\",\"codigo\":\"CI072101036\",\"talla\":\"44\",\"cantidad\":1,\"fecha\":\"2026-12-22\"}]',NULL,'2026-12-22 16:21:00');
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
-- Table structure for table `invprod_catalogo_mp`
--

DROP TABLE IF EXISTS `invprod_catalogo_mp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_catalogo_mp` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(50) NOT NULL COMMENT 'Codigo de barras como texto: conserva los ceros iniciales',
  `referencia` varchar(150) NOT NULL DEFAULT 'N/A',
  `descripcion` varchar(200) NOT NULL DEFAULT 'N/A',
  `talla` varchar(10) NOT NULL DEFAULT 'N/A',
  `um` varchar(20) NOT NULL DEFAULT 'N/A' COMMENT 'UM Compra',
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_catalogo_mp` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=853 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_catalogo_mp`
--

LOCK TABLES `invprod_catalogo_mp` WRITE;
/*!40000 ALTER TABLE `invprod_catalogo_mp` DISABLE KEYS */;
INSERT INTO `invprod_catalogo_mp` VALUES
(1,'5000000000100','EMCAJIN241016','CAJA ESCOLAR PEQUEÑA','N/A','UND',1,'2026-12-18 16:44:09'),
(2,'5000000000200','EMCAJMA271016','CAJA ESCOLAR GRANDE','N/A','UND',1,'2026-12-18 16:44:09'),
(3,'5000000000334','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','34','PAR',1,'2026-12-18 16:44:09'),
(4,'5000000000335','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','35','PAR',1,'2026-12-18 16:44:09'),
(5,'5000000000336','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','36','PAR',1,'2026-12-18 16:44:09'),
(6,'5000000000337','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','37','PAR',1,'2026-12-18 16:44:09'),
(7,'5000000000338','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','38','PAR',1,'2026-12-18 16:44:09'),
(8,'5000000000339','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','39','PAR',1,'2026-12-18 16:44:09'),
(9,'5000000000340','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','40','PAR',1,'2026-12-18 16:44:09'),
(10,'5000000000341','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','41','PAR',1,'2026-12-18 16:44:09'),
(11,'5000000000342','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','42','PAR',1,'2026-12-18 16:44:09'),
(12,'5000000000343','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','43','PAR',1,'2026-12-18 16:44:09'),
(13,'5000000000344','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','44','PAR',1,'2026-12-18 16:44:09'),
(14,'5000000000345','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','45','PAR',1,'2026-12-18 16:44:09'),
(15,'5000000000346','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','46','PAR',1,'2026-12-18 16:44:09'),
(16,'5000000000347','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','47','PAR',1,'2026-12-18 16:44:09'),
(17,'5000000000333','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','33','PAR',1,'2026-12-18 16:44:09'),
(18,'5000000000348','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','48','PAR',1,'2026-12-18 16:44:09'),
(19,'5000000000433','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','33','PAR',1,'2026-12-18 16:44:09'),
(20,'5000000000434','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','34','PAR',1,'2026-12-18 16:44:09'),
(21,'5000000000435','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','35','PAR',1,'2026-12-18 16:44:09'),
(22,'5000000000436','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','36','PAR',1,'2026-12-18 16:44:09'),
(23,'5000000000437','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','37','PAR',1,'2026-12-18 16:44:09'),
(24,'5000000000438','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','38','PAR',1,'2026-12-18 16:44:09'),
(25,'5000000000439','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','39','PAR',1,'2026-12-18 16:44:09'),
(26,'5000000000440','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','40','PAR',1,'2026-12-18 16:44:09'),
(27,'5000000000441','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','41','PAR',1,'2026-12-18 16:44:09'),
(28,'5000000000442','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','42','PAR',1,'2026-12-18 16:44:09'),
(29,'5000000000443','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','43','PAR',1,'2026-12-18 16:44:09'),
(30,'5000000000444','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','44','PAR',1,'2026-12-18 16:44:09'),
(31,'5000000000445','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','45','PAR',1,'2026-12-18 16:44:09'),
(32,'5000000000446','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','46','PAR',1,'2026-12-18 16:44:09'),
(33,'5000000000447','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','47','PAR',1,'2026-12-18 16:44:09'),
(34,'5000000000448','ACPLCONHOM006','PLANTILLA CONFORT HOMBRE NEGRA','48','PAR',1,'2026-12-18 16:44:09'),
(35,'5000000032534','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','34','PAR',1,'2026-12-18 16:44:09'),
(36,'5000000032535','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','35','PAR',1,'2026-12-18 16:44:09'),
(37,'5000000032536','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','36','PAR',1,'2026-12-18 16:44:09'),
(38,'5000000032537','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','37','PAR',1,'2026-12-18 16:44:09'),
(39,'5000000032538','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','38','PAR',1,'2026-12-18 16:44:09'),
(40,'5000000032539','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','39','PAR',1,'2026-12-18 16:44:09'),
(41,'5000000032540','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','40','PAR',1,'2026-12-18 16:44:09'),
(42,'5000000032541','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','41','PAR',1,'2026-12-18 16:44:09'),
(43,'5000000032542','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','42','PAR',1,'2026-12-18 16:44:09'),
(44,'5000000032543','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','43','PAR',1,'2026-12-18 16:44:09'),
(45,'5000000032544','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','44','PAR',1,'2026-12-18 16:44:09'),
(46,'5000000032545','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','45','PAR',1,'2026-12-18 16:44:09'),
(47,'5000000032546','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','46','PAR',1,'2026-12-18 16:44:09'),
(48,'5000000032547','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','47','PAR',1,'2026-12-18 16:44:09'),
(49,'5000000032548','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','48','PAR',1,'2026-12-18 16:44:09'),
(50,'5000000032533','ACPLAEVA00006','PLANTILLA AIR EVA EXPA LICRON NEGRO','33','PAR',1,'2026-12-18 16:44:09'),
(51,'5000000000500','QUÍMATEINYE13','ADITIVO HDR 3 - KAYROS','N/A','KG',1,'2026-12-18 16:44:09'),
(52,'5000000000600','QUÍMATEINYE10','ADITIVO CATALIZADOR HDR V45_KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(53,'5000000000734','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','34','PAR',1,'2026-12-18 16:44:09'),
(54,'5000000000735','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','35','PAR',1,'2026-12-18 16:44:09'),
(55,'5000000000736','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','36','PAR',1,'2026-12-18 16:44:09'),
(56,'5000000000737','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','37','PAR',1,'2026-12-18 16:44:09'),
(57,'5000000000738','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','38','PAR',1,'2026-12-18 16:44:09'),
(58,'5000000000739','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','39','PAR',1,'2026-12-18 16:44:09'),
(59,'5000000000740','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','40','PAR',1,'2026-12-18 16:44:09'),
(60,'5000000000741','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','41','PAR',1,'2026-12-18 16:44:09'),
(61,'5000000000742','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','42','PAR',1,'2026-12-18 16:44:09'),
(62,'5000000000743','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','43','PAR',1,'2026-12-18 16:44:09'),
(63,'5000000000744','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','44','PAR',1,'2026-12-18 16:44:09'),
(64,'5000000000745','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','45','PAR',1,'2026-12-18 16:44:09'),
(65,'5000000000746','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','46','PAR',1,'2026-12-18 16:44:09'),
(66,'5000000000747','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','47','PAR',1,'2026-12-18 16:44:09'),
(67,'5000000000748','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','48','PAR',1,'2026-12-18 16:44:09'),
(68,'5000000000733','ACPLPU0000006','PLANTILLA POLIURETANO LONA NEGRA','33','PAR',1,'2026-12-18 16:44:09'),
(69,'5000000000833','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','33','PAR',1,'2026-12-18 16:44:09'),
(70,'5000000000846','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','46','PAR',1,'2026-12-18 16:44:09'),
(71,'5000000000847','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','47','PAR',1,'2026-12-18 16:44:09'),
(72,'5000000000848','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','48','PAR',1,'2026-12-18 16:44:09'),
(73,'5000000000834','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','34','PAR',1,'2026-12-18 16:44:09'),
(74,'5000000000835','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','35','PAR',1,'2026-12-18 16:44:09'),
(75,'5000000000836','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','36','PAR',1,'2026-12-18 16:44:09'),
(76,'5000000000840','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','40','PAR',1,'2026-12-18 16:44:09'),
(77,'5000000000841','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','41','PAR',1,'2026-12-18 16:44:09'),
(78,'5000000000842','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','42','PAR',1,'2026-12-18 16:44:09'),
(79,'5000000000843','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','43','PAR',1,'2026-12-18 16:44:09'),
(80,'5000000000844','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','44','PAR',1,'2026-12-18 16:44:09'),
(81,'5000000000845','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','45','PAR',1,'2026-12-18 16:44:09'),
(82,'5000000000837','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','37','PAR',1,'2026-12-18 16:44:09'),
(83,'5000000000838','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','38','PAR',1,'2026-12-18 16:44:09'),
(84,'5000000000839','ACPLPREH00502','PLANTILLA PREHORMADA GRIS BOTA','39','PAR',1,'2026-12-18 16:44:09'),
(85,'5000000000934','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','34','PAR',1,'2026-12-18 16:44:09'),
(86,'5000000000935','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','35','PAR',1,'2026-12-18 16:44:09'),
(87,'5000000000936','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','36','PAR',1,'2026-12-18 16:44:09'),
(88,'5000000000937','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','37','PAR',1,'2026-12-18 16:44:09'),
(89,'5000000000938','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','38','PAR',1,'2026-12-18 16:44:09'),
(90,'5000000000939','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','39','PAR',1,'2026-12-18 16:44:09'),
(91,'5000000000940','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','40','PAR',1,'2026-12-18 16:44:09'),
(92,'5000000000941','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','41','PAR',1,'2026-12-18 16:44:09'),
(93,'5000000000942','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','42','PAR',1,'2026-12-18 16:44:09'),
(94,'5000000000943','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','43','PAR',1,'2026-12-18 16:44:09'),
(95,'5000000000944','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','44','PAR',1,'2026-12-18 16:44:09'),
(96,'5000000000945','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','45','PAR',1,'2026-12-18 16:44:09'),
(97,'5000000000946','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','46','PAR',1,'2026-12-18 16:44:09'),
(98,'5000000000947','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','47','PAR',1,'2026-12-18 16:44:09'),
(99,'5000000000933','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','33','PAR',1,'2026-12-18 16:44:09'),
(100,'5000000000948','ACPLPREH00006','PLANTILLA PREHORMADA NEGRA BOTA','48','PAR',1,'2026-12-18 16:44:09'),
(101,'5000000001033','ACSUECAUCH006','SUELA ALPES NO 33','33','PAR',1,'2026-12-18 16:44:09'),
(102,'5000000001046','ACSUECAUCH006','SUELA ALPES NO 33','46','PAR',1,'2026-12-18 16:44:09'),
(103,'5000000001047','ACSUECAUCH006','SUELA ALPES NO 33','47','PAR',1,'2026-12-18 16:44:09'),
(104,'5000000001048','ACSUECAUCH006','SUELA ALPES NO 33','48','PAR',1,'2026-12-18 16:44:09'),
(105,'5000000001034','ACSUECAUCH006','SUELA ALPES NO 33','34','PAR',1,'2026-12-18 16:44:09'),
(106,'5000000001035','ACSUECAUCH006','SUELA ALPES NO 33','35','PAR',1,'2026-12-18 16:44:09'),
(107,'5000000001036','ACSUECAUCH006','SUELA ALPES NO 33','36','PAR',1,'2026-12-18 16:44:09'),
(108,'5000000001037','ACSUECAUCH006','SUELA ALPES NO 33','37','PAR',1,'2026-12-18 16:44:09'),
(109,'5000000001038','ACSUECAUCH006','SUELA ALPES NO 33','38','PAR',1,'2026-12-18 16:44:09'),
(110,'5000000001039','ACSUECAUCH006','SUELA ALPES NO 33','39','PAR',1,'2026-12-18 16:44:09'),
(111,'5000000001040','ACSUECAUCH006','SUELA ALPES NO 33','40','PAR',1,'2026-12-18 16:44:09'),
(112,'5000000001041','ACSUECAUCH006','SUELA ALPES NO 33','41','PAR',1,'2026-12-18 16:44:09'),
(113,'5000000001042','ACSUECAUCH006','SUELA ALPES NO 33','42','PAR',1,'2026-12-18 16:44:09'),
(114,'5000000001043','ACSUECAUCH006','SUELA ALPES NO 33','43','PAR',1,'2026-12-18 16:44:09'),
(115,'5000000001044','ACSUECAUCH006','SUELA ALPES NO 33','44','PAR',1,'2026-12-18 16:44:09'),
(116,'5000000001045','ACSUECAUCH006','SUELA ALPES NO 33','45','PAR',1,'2026-12-18 16:44:09'),
(117,'5000000002000','TETEXFR220006','FRANTEL 220 NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(118,'5000000002100','TETEXTIFRA006','TELA FRANTEL NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(119,'5000000002200','TETEXLONAH006','LONA HTR 1000 NEGRA','N/A','MT',1,'2026-12-18 16:44:09'),
(120,'5000000002500','TETEXLONHR006','LONA HIDROREPELENTE NEGRA DEXTER','N/A','MT',1,'2026-12-18 16:44:09'),
(121,'5000000002600','TETEXTFORB006','TRICOTEL 140 NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(122,'5000000002700','TETEXTFORR006','MALLA NET 1 NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(123,'5000000002800','TETEXTFORR849','MALLA NET 1 AZUL MARINO - NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(124,'5000000032600','ACCOESC060129','CORDON REDO BLANCO/VINOTINTO ESCOLAR 60','N/A','GURE',1,'2026-12-18 16:44:09'),
(125,'5000000032700','ACCORED060106','CORDON BLANCO/NEGRSO REDONDO ESCOLAR 60','N/A','GURE',1,'2026-12-18 16:44:09'),
(126,'5000000032800','ACCOESC045141','CORDON REDONDO BLANCO/CAFE ESCOLAR 45','N/A','GURE',1,'2026-12-18 16:44:09'),
(127,'5000000032900','ACCOESC045107','CORDON REDONDO BLANCO/AZUL ESCOLAR 45','N/A','GURE',1,'2026-12-18 16:44:09'),
(128,'5000000002900','ACOJPLPA02006','PASADOR PLASTICO 2 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(129,'5000000003000','QUÍMATEINYE11','ADITIVO HDR CAT 1_KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(130,'5000000003100','QUÍMATEINYE12','ADITIVO HDR CROS 2_KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(131,'5000000003200','ACCICINTA6006','CIERRE NEGRO NO 6','N/A','MT',1,'2026-12-18 16:44:09'),
(132,'5000000003400','QUÍFABRICAU26','AMARILLO BENCINA','N/A','KG',1,'2026-12-18 16:44:09'),
(133,'5000000003500','ACCISLIDE6006','CABEZA CIERRE NEGRO NO 6','N/A','UND',1,'2026-12-18 16:44:09'),
(134,'5000000033000','ACCOESC060107','CORDON REDONDO BLANCO/AZUL ESCOLAR 60','N/A','GURE',1,'2026-12-18 16:44:09'),
(135,'5000000003600','ACCISLIDE5006','CABEZA CIERRE NEGRO NO 5','N/A','UND',1,'2026-12-18 16:44:09'),
(136,'5000000033100','ACCOPLA060006','CORDON NEGRO PLANO 60','N/A','GURE',1,'2026-12-18 16:44:09'),
(137,'5000000033200','ACCOESC045106','CORDON REDONDO BLANCO/NEGRO ESCOLAR 45','N/A','GURE',1,'2026-12-18 16:44:09'),
(138,'5000000033300','ACCOESC060106','CORDON REDONDO BLANCO/NEGRO ESCOLAR 60','N/A','GURE',1,'2026-12-18 16:44:09'),
(139,'5000000033400','ACCOESC045129','CORDON REDO BLANCO/VINOTINTO ESCOLAR 45','N/A','GURE',1,'2026-12-18 16:44:09'),
(140,'5000000003700','ACCOPLA075006','CORDON NEGRO PLANO 75','N/A','GURE',1,'2026-12-18 16:44:09'),
(141,'5000000003800','ACCOPLA090006','CORDON NEGRO PLANO 90','N/A','GURE',1,'2026-12-18 16:44:09'),
(142,'5000000003900','ACCOPLA180006','CORDON NEGRO PLANO 180','N/A','GURE',1,'2026-12-18 16:44:09'),
(143,'5000000004000','ACCOPLA180111','CORDON CAFE PLANO 180','N/A','GURE',1,'2026-12-18 16:44:09'),
(144,'5000000033500','ACCORED110006','CORDON NEGRO REDONDO 110','N/A','GURE',1,'2026-12-18 16:44:09'),
(145,'5000000033600','ACCORED170006','CORDON NEGRO REDONDO 170','N/A','GURE',1,'2026-12-18 16:44:09'),
(146,'5000000004100','ACCORED090111','CORDON CAFE REDONDO 90','N/A','GURE',1,'2026-12-18 16:44:09'),
(147,'5000000004200','ACCORED110111','CORDON CAFE REDONDO 110','N/A','GURE',1,'2026-12-18 16:44:09'),
(148,'5000000004300','ACCORED090736','CORDON CAFE/OCRE REDONDO 90','N/A','GURE',1,'2026-12-18 16:44:09'),
(149,'5000000004400','ACCORED075006','CORDON NEGRO REDONDO 75','N/A','GURE',1,'2026-12-18 16:44:09'),
(150,'5000000004500','ACCORED110015','CORDON NEGRO/GRIS REDONDO 110','N/A','GURE',1,'2026-12-18 16:44:09'),
(151,'5000000033700','ACCORED120064','CORDON NEGRO/ROJO REDONDO 120','N/A','GURE',1,'2026-12-18 16:44:09'),
(152,'5000000033800','ACCORED090049','CORDON NEGRSO/AZUL REDONDO 90','N/A','GURE',1,'2026-12-18 16:44:09'),
(153,'5000000033900','ACCORED110518','CORDON CAFE/BEIGE REDONDO 110','N/A','GURE',1,'2026-12-18 16:44:09'),
(154,'5000000004600','ACCOREL110111','CORDON LINX CAFE REDONDO 1.10','N/A','GURE',1,'2026-12-18 16:44:09'),
(155,'5000000004700','ACCOREL110064','CORDON LINX NEGRO/ROJO REDONDO 1.10','N/A','GURE',1,'2026-12-18 16:44:09'),
(156,'5000000004800','ACCOREL110036','CORDON LINX NEGRO/FUCSIA REDONDO 1.10','N/A','GURE',1,'2026-12-18 16:44:09'),
(157,'5000000004900','ACCOREL110006','CORDON LINX NEGRO REDONDO 1.10','N/A','GURE',1,'2026-12-18 16:44:09'),
(158,'5000000005000','ACCOREL110015','CORDON NEGRO/GRIS REDONDO LINX 1.10','N/A','GURE',1,'2026-12-18 16:44:09'),
(159,'5000000005100','ACCOREL120064','CORDON NEGRO/ROJO REDONDO LINX 1.20','N/A','GURE',1,'2026-12-18 16:44:09'),
(160,'5000000005300','EMCAJIN221131','CAJA DOTACION NO 1 MICROCORRUGADA','N/A','UND',1,'2026-12-18 16:44:09'),
(161,'5000000005400','EMCAJIN191129','CAJA DOTACION NO 2 MICROCORRUGADA','N/A','UND',1,'2026-12-18 16:44:09'),
(162,'5000000005500','EMCAJMA684463','CAJA EMBALAJE CEMENTADA GRANDE','N/A','UND',1,'2026-12-18 16:44:09'),
(163,'5000000005600','ACELÁST400601','ELASTICO BLANCO','N/A','MT',1,'2026-12-18 16:44:09'),
(164,'5000000005700','ACELÁST400006','ELASTICO NEGRO 40mm','N/A','MT',1,'2026-12-18 16:44:09'),
(165,'5000000005800','ACELÁST800006','ELASTICO 80 MM NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(166,'5000000034000','ACHEBMARPE999','HEBILLA MARCADA PEQUENA','N/A','UND',1,'2026-12-18 16:44:09'),
(167,'5000000005900','EMCAJIN683959','CAJA EMBALAJE CEMENTADA PEQUEÑA','N/A','UND',1,'2026-12-18 16:44:09'),
(168,'5000000034100','ACHILODR13111','HILO NO 13 CAFE','N/A','UND',1,'2026-12-18 16:44:09'),
(169,'5000000006000','ACHILODR20118','HILO NO 20 BEIGE','N/A','UND',1,'2026-12-18 16:44:09'),
(170,'5000000006100','ACHILODR20601','HILO NO 20 BLANCO','N/A','UND',1,'2026-12-18 16:44:09'),
(171,'5000000006200','ACHILODR20111','HILO NO 20 CAFE','N/A','UND',1,'2026-12-18 16:44:09'),
(172,'5000000006300','ACHILODR20436','HILO NO 20 FUCSIA','N/A','UND',1,'2026-12-18 16:44:09'),
(173,'5000000006400','EMCAJMA613161','CAJA EMBALAJE SOLDADOR, 61.1X31,1X61','N/A','UND',1,'2026-12-18 16:44:09'),
(174,'5000000034200','ACHILODR20459','HILO NO 20 NARANJA','N/A','UND',1,'2026-12-18 16:44:09'),
(175,'5000000006500','ACHILODR20006','HILO NO 20 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(176,'5000000006600','ACHILODR20664','HILO NO 20 ROJO','N/A','UND',1,'2026-12-18 16:44:09'),
(177,'5000000006700','ACHILODR40118','HILO NO 40 BEIGE','N/A','UND',1,'2026-12-18 16:44:09'),
(178,'5000000006800','ACHILODR40601','HILO NO 40 BLANCO','N/A','UND',1,'2026-12-18 16:44:09'),
(179,'5000000006900','ACHILODR40111','HILO NO 40 CAFE','N/A','UND',1,'2026-12-18 16:44:09'),
(180,'5000000007000','ACHILODR40436','HILO NO 40 FUCSIA','N/A','UND',1,'2026-12-18 16:44:09'),
(181,'5000000007100','EMCAJMA351331','CAJA SOLDADOR EXTRAGRANDE:','N/A','UND',1,'2026-12-18 16:44:09'),
(182,'5000000007200','ACHILODR40006','HILO NO 40 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(183,'5000000007300','ACHILODR40664','HILO N°40 ROJO','N/A','UND',1,'2026-12-18 16:44:09'),
(184,'5000000007400','ACHILODR60601','HILO NO 60 BLANCO','N/A','UND',1,'2026-12-18 16:44:09'),
(185,'5000000007500','ACHILODR60111','HILO NO 60 CAFE','N/A','UND',1,'2026-12-18 16:44:09'),
(186,'5000000007600','EMCAJMA281132','CAJA SURENA: largo 28, ancho 11, alto 32','N/A','UND',1,'2026-12-18 16:44:09'),
(187,'5000000007700','ACHILODR60006','HILO NO 60 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(188,'5000000034300','ACHILOENC4601','HILO NO 4 ENCERADO BLANCO','N/A','UND',1,'2026-12-18 16:44:09'),
(189,'5000000034400','ACHILOENC4006','HILO NO 4 ENCERADO NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(190,'5000000034500','ACHILOULT8006','HILO NO 8 ULTIMAX NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(191,'5000000007800','ACHILOKEVLT80','HILO KEVLAR T80','N/A','UND',1,'2026-12-18 16:44:09'),
(192,'5000000007900','ACHILVIR18802','HILO 1880/2','N/A','UND',1,'2026-12-18 16:44:09'),
(193,'5000000008000','ACHILJAR18803','HILO 1880/3','N/A','UND',1,'2026-12-18 16:44:09'),
(194,'5000000008100','ACHILSTRAT940','HILO TECNICO ALTA TENACIDAD 940','N/A','UND',1,'2026-12-18 16:44:09'),
(195,'5000000034600','ACMARCALZA006','MARQUILLA CALZADO 70 NEGRA','N/A','UND',1,'2026-12-18 16:44:09'),
(196,'5000000008200','MCCARNLISA006','CARNAZA NEGRA TIPO PIEL','N/A','DCM',1,'2026-12-18 16:44:09'),
(197,'5000000008300','QUÍFABRICAU27','CAUCHO NATURAL','N/A','KG',1,'2026-12-18 16:44:09'),
(198,'5000000008400','ACMARECONFOR0','MARQUILLA E-CONFORT','N/A','UND',1,'2026-12-18 16:44:09'),
(199,'5000000008500','ACMARIMPER006','MARQUILLA IMPERIO NEGRA','N/A','UND',1,'2026-12-18 16:44:09'),
(200,'5000000034700','ACMARIMPER664','MARQUILLA IMPERIO ROJA','N/A','UND',1,'2026-12-18 16:44:09'),
(201,'5000000008600','ACMARNYLSFOCA','MARQUILLA NYLON SIN FORRO-CAUCHO','N/A','UND',1,'2026-12-18 16:44:09'),
(202,'5000000008700','ACMARNYLTEXCA','MARQUILLA NYLON TEXTIL-CAUCHO','N/A','UND',1,'2026-12-18 16:44:09'),
(203,'5000000008800','QUÍPEGANTES01','CEMENTO 396/REGIA 30','N/A','GALON',1,'2026-12-18 16:44:09'),
(204,'5000000034800','ACCICINTA5006','CIERRE NEGRO NO 5','N/A','MT',1,'2026-12-18 16:44:09'),
(205,'5000000009000','EMCINIMP3P8CM','CINTA IMPRESA 3 PULGADAS 8 cmm','N/A','UND',1,'2026-12-18 16:44:09'),
(206,'5000000009100','ACMARTERTEXCA','MARQUILLA TERMOFUSIONABLE TEXTIL CAUCHO','N/A','UND',1,'2026-12-18 16:44:09'),
(207,'5000000009200','EMCINLIS3P8CM','CINTA SIN IMP. 3 PULGADAS 8cmm','N/A','UND',1,'2026-12-18 16:44:09'),
(208,'5000000009300','QUÍMATEINYE19','COMPOSITE (POLICAR+ADIT)-PC/ABS-PARA PUN','N/A','KG',1,'2026-12-18 16:44:09'),
(209,'5000000009400','ACOJPLASHE846','OJALETE PLASTICO AMARILLO','N/A','UND',1,'2026-12-18 16:44:09'),
(210,'5000000034900','ACPCPRH200118','CONTRAFUERTE PRH 200 BEIGE','N/A','UND',1,'2026-12-18 16:44:09'),
(211,'5000000009500','ACOJPLASHE118','OJALETE PLASTICO HEXAGONAL BEIGE 3/16','N/A','UND',1,'2026-12-18 16:44:09'),
(212,'5000000035000','ACPCPRH200601','CONTRAFUERTE PRH 200 BLANCO','N/A','UND',1,'2026-12-18 16:44:09'),
(213,'5000000009600','ACCOPLA075111','CORDON PLANO CAFE 75','N/A','GURE',1,'2026-12-18 16:44:09'),
(214,'5000000010100','ACOJPLASHE502','OJALETE PLASTICO HEXAGONO GRIS 3/16','N/A','UND',1,'2026-12-18 16:44:09'),
(215,'5000000028100','MCCUSEMI16111','CUERO BOSS CAFÉ','N/A','DCM',1,'2026-12-18 16:44:09'),
(216,'5000000010200','ACOJPLASHE664','OJALETE PLAST ROJO HEXAGONAL 3/16','N/A','UND',1,'2026-12-18 16:44:09'),
(217,'5000000035100','MCCUESCO16026','CUERO ECOLAR LISO CAL.16 -18 VINO TINTO','N/A','DCM',1,'2026-12-18 16:44:09'),
(218,'5000000010400','ACOJPLASPE999','OJALETE 3/16 PEQUENO LISO','N/A','UND',1,'2026-12-18 16:44:09'),
(219,'5000000010500','MCCUSEMI16177','CUERO FLORENCIA BRAND','N/A','DCM',1,'2026-12-18 16:44:09'),
(220,'5000000010600','ACOJPLASPA118','PASADOR PLASTICO 3 BEIGE','N/A','UND',1,'2026-12-18 16:44:09'),
(221,'5000000010700','ACOJPLASPA111','PASADOR PLASTICO CAFE','N/A','UND',1,'2026-12-18 16:44:09'),
(222,'5000000039300','MCCUFORE16601','CUERO FOREST GRASO BLANCO','N/A','DCM',1,'2026-12-18 16:44:09'),
(223,'5000000010300','MCCUGRAS16006','CUERO FOREST NEGRO 18-20','N/A','DCM',1,'2026-12-18 16:44:09'),
(224,'5000000011000','ACPCDIN484307','PUNTERA DIN 4843 NO 7','N/A','PAR',1,'2026-12-18 16:44:09'),
(225,'5000000011100','ACPCDIN484310','PUNTERA DIN 4843 NO 10','N/A','PAR',1,'2026-12-18 16:44:09'),
(226,'5000000011200','ACPCDIN070006','PUNTERA DIN 700 NO 6','N/A','PAR',1,'2026-12-18 16:44:09'),
(227,'5000000038000','MCCUMOCA18949','CUERO MOCASIN AZUL','N/A','DCM',1,'2026-12-18 16:44:09'),
(228,'5000000025700','MCCUMOCA18601','CUERO MOCASIN BLANCO','N/A','DCM',1,'2026-12-18 16:44:09'),
(229,'5000000011500','ACPCTERMOPDP6','PUNTERA TERMOPLASTICO DP 6','N/A','UND',1,'2026-12-18 16:44:09'),
(230,'5000000011600','ACPCPUNEND300','ENDURLITE 300','N/A','MT',1,'2026-12-18 16:44:09'),
(231,'5000000011700','ACPCREFMETATA1','METATARZAL 33-38','N/A','PAR',1,'2026-12-18 16:44:09'),
(232,'5000000011800','ACPCREFESPINL','ESPINILLERA','N/A','UND',1,'2026-12-18 16:44:09'),
(233,'5000000011900','ACPCREFMIL949','MILON AZUL','N/A','MT',1,'2026-12-18 16:44:09'),
(234,'5000000012000','ACPCREFCONTE8','REFUERZO CONTRAFUERTE E-8','N/A','UND',1,'2026-12-18 16:44:09'),
(235,'5000000038800','MCCUMOCA18177','CUERO MOCASIN CAPELLADA MIEL','N/A','DCM',1,'2026-12-18 16:44:09'),
(236,'5000000012200','ACPCREFMIL006','MILON NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(237,'5000000017200','MCCUMOCA16006','CUERO MOCASIN NEGRO CAL.16 -18','N/A','DCM',1,'2026-12-18 16:44:09'),
(238,'5000000010800','MCCUMOCA18006','CUERO MOCASIN NEGRSO','N/A','DCM',1,'2026-12-18 16:44:09'),
(239,'5000000012400','ACPCPRH200006','CONTRAFUERTE PRH 200 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(240,'5000000042200','MCCUNAPA14006','CUERO NAPA LUXURY 14/16','N/A','DCM',1,'2026-12-18 16:44:09'),
(241,'5000000010900','MCCUGRAS16116','CUERO NEGRO GRASO TABACO','N/A','DCM',1,'2026-12-18 16:44:09'),
(242,'5000000011300','MCCUNOBU16AZU','CUERO NOBUCK AZUL NAVY','N/A','DCM',1,'2026-12-18 16:44:09'),
(243,'5000000012500','ACVEL20MM0006','VELCRO 20 MM NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(244,'5000000012600','ACVEL40MM0006','VELCRO 40 MM NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(245,'5000000012800','QUÍFABRICAU01','CAUCHO SINTETICO 1502','N/A','KG',1,'2026-12-18 16:44:09'),
(246,'5000000012900','ACELÁST200006','ELASTICO 20 M NEGRSO','N/A','MT',1,'2026-12-18 16:44:09'),
(247,'5000000035600','QUÍPEGANTES06','ENDURECEDOR','N/A','GALON',1,'2026-12-18 16:44:09'),
(248,'5000000013600','ESESD6004M502','ESPUMA GRIS 4MM D60','N/A','UND',1,'2026-12-18 16:44:09'),
(249,'5000000013700','ESESD2330M632','ESPUMA ROSADA 3 CM','N/A','UND',1,'2026-12-18 16:44:09'),
(250,'5000000014400','ACETCUIINDTEX','ETIQUETA AZUL CUIDADO CONFD TENIS','N/A','UND',1,'2026-12-18 16:44:09'),
(251,'5000000014500','ACETREUSOTECO','ETIQUETA RECOMENDACION DE USO TENIS X','N/A','UND',1,'2026-12-18 16:44:09'),
(252,'5000000014700','QUÍFABRICAU02','CAUCHO NITRILO','N/A','KG',1,'2026-12-18 16:44:09'),
(253,'5000000035700','ACHILODR13118','HILO NO 13 BEIGE','N/A','UND',1,'2026-12-18 16:44:09'),
(254,'5000000035800','EMBOBIOL37A34','BOLSA BIODEGRADABLE 30X30 PQÑ NEGRA','N/A','UND',1,'2026-12-18 16:44:09'),
(255,'5000000015000','EMBOBIOL45A35','BOLSA BIODEGRADABLE 45x35 GRD NEGRA','N/A','UND',1,'2026-12-18 16:44:09'),
(256,'5000000035900','ACHILODR20502','HILO NO 20 GRIS','N/A','UND',1,'2026-12-18 16:44:09'),
(257,'5000000015100','ACHILODR40502','HILO NO 40 GRIS','N/A','UND',1,'2026-12-18 16:44:09'),
(258,'5000000036000','ACHILODR60502','HILO NO 60 GRIS','N/A','UND',1,'2026-12-18 16:44:09'),
(259,'5000000015200','QUÍMATEINYE09','ISOCIANATO ISN 26_KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(260,'5000000015300','ACMARTERCUFPU','MARQUILLA TERMOFUSIONABLE CUERO PU','N/A','UND',1,'2026-12-18 16:44:09'),
(261,'5000000036100','ACMARTERIMPOR','MARQUILLA TERMOFUSIONABLE IMPORTADOR','N/A','UND',1,'2026-12-18 16:44:09'),
(262,'5000000015400','ACMARTERMIFPU','MARQUILLA TERMOFUSIONABLE MICROFIBRA PU','N/A','UND',1,'2026-12-18 16:44:09'),
(263,'5000000015500','ACMARTERCSFCA','MARQUILLA TERMOFUSIONABLE CAUC','N/A','UND',1,'2026-12-18 16:44:09'),
(264,'5000000015600','ACMARTERTEXTE','MARQUILLA TERMOFUSIONABLE TEXTIL TEXTIL','N/A','UND',1,'2026-12-18 16:44:09'),
(265,'5000000016000','ESYUMB10MM502','YUMBOLON 10 MM','N/A','MT',1,'2026-12-18 16:44:09'),
(266,'5000000016100','MCMICROF20048','MICROFIBRA CAFÉ 2.0','N/A','MT',1,'2026-12-18 16:44:09'),
(267,'5000000016200','ESESD2310M632','ESPUMA ROSADA 1 CM D23','N/A','UND',1,'2026-12-18 16:44:09'),
(268,'5000000016300','ESESD2320M632','ESPUMA ROSADA 2 CM D23','N/A','UND',1,'2026-12-18 16:44:09'),
(269,'5000000016400','MCMICROF20955','MICROFIBRA NOBUCKADA ORO (CAMEL)','N/A','MT',1,'2026-12-18 16:44:09'),
(270,'5000000036200','ACPCREFMIL502','MILON GRIS','N/A','MT',1,'2026-12-18 16:44:09'),
(271,'5000000016600','ACTIMAR30M601','Nylon Termofusionado Blanco 30mmx200','N/A','UND',1,'2026-12-18 16:44:09'),
(272,'5000000016700','ACOJMETAHE006','OJALETE 3/16 HEXAGONAL METALICO','N/A','UND',1,'2026-12-18 16:44:09'),
(273,'5000000016800','ACOJPLASHE006','OJALETE HEXAGONAL PLASTICO 3/16 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(274,'5000000016900','ACOJPLASOV006','OJALETE OVALADO 3/16 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(275,'5000000017000','ACOJPLASHE601','OJALETE PLAST BLN HEXAGONAL 3/16','N/A','UND',1,'2026-12-18 16:44:09'),
(276,'5000000017100','ACOJPLASRE006','OJALETE PLAST NGR REDONDO 3/16','N/A','UND',1,'2026-12-18 16:44:09'),
(277,'5000000011400','MCCUNOBU16432','CUERO NOBUCK MARRON CHOCOLATE','N/A','DCM',1,'2026-12-18 16:44:09'),
(278,'5000000017500','MCCUNOBU16NEG','CUERO NOBUCK NEGRO','N/A','DCM',1,'2026-12-18 16:44:09'),
(279,'5000000017400','MCCUNOBU16955','CUERO NOBUCK ORO','N/A','DCM',1,'2026-12-18 16:44:09'),
(280,'5000000036300','ACOJPLASHE949','OJALETE PLASTICO AZUL','N/A','UND',1,'2026-12-18 16:44:09'),
(281,'5000000036400','ACOJPLASHE436','OJALETE PLASTICO FUCSIA','N/A','UND',1,'2026-12-18 16:44:09'),
(282,'5000000017300','MCCUNOBU16636','CUERO NOBUCK SIENA','N/A','DCM',1,'2026-12-18 16:44:09'),
(283,'5000000017600','ACOJPLPA03006','PASADOR PLASTICO 3 NEGRO','N/A','UND',1,'2026-12-18 16:44:09'),
(284,'5000000036500','ACOJPLASPA664','PASADOR PLASTICO 3 ROJO','N/A','UND',1,'2026-12-18 16:44:09'),
(285,'5000000017700','QUÍMATEINYE01','PIGMENTO CAFE PARA PU 8011','N/A','KG',1,'2026-12-18 16:44:09'),
(286,'5000000036600','MCMICROF20010','SEMI MICROFIBRA NEGRA','N/A','MT',1,'2026-12-18 16:44:09'),
(287,'5000000017800','MCMICROF20047','MICROFIBRA NEGRA 2.0','N/A','MT',1,'2026-12-18 16:44:09'),
(288,'5000000017900','QUÍMATEINYE06','PIGMENTO GRIS PARA PU','N/A','KG',1,'2026-12-18 16:44:09'),
(289,'5000000018000','MCMICROF20049','MICROFIBRA BLANCA 2.0','N/A','MT',1,'2026-12-18 16:44:09'),
(290,'5000000018100','QUÍMATEINYE16','PIGMENTO HDR GRIS-011','N/A','KG',1,'2026-12-18 16:44:09'),
(291,'5000000018200','QUÍFABRICAU03','RESINA ALTOESTIRENO E260','N/A','KG',1,'2026-12-18 16:44:09'),
(292,'5000000018300','QUÍFABRICAU04','CAUCHO BLANCO','N/A','KG',1,'2026-12-18 16:44:09'),
(293,'5000000018400','QUÍFABRICAU05','MASTER NGR 1502 CORONA','N/A','KG',1,'2026-12-18 16:44:09'),
(294,'5000000018500','QUÍFABRICAU06','SILICA GRANULADA','N/A','KG',1,'2026-12-18 16:44:09'),
(295,'5000000018600','QUÍFABRICAU07','CAOLIN MAYA 325','N/A','KG',1,'2026-12-18 16:44:09'),
(296,'5000000018700','QUÍFABRICAU08','TALCO MAYA 400','N/A','KG',1,'2026-12-18 16:44:09'),
(297,'5000000018800','QUÍFABRICAU09','RIPIO','N/A','KG',1,'2026-12-18 16:44:09'),
(298,'5000000018900','QUÍFABRICAU10','MBT','N/A','KG',1,'2026-12-18 16:44:09'),
(299,'5000000019000','QUÍFABRICAU11','MBTS','N/A','KG',1,'2026-12-18 16:44:09'),
(300,'5000000019100','QUÍFABRICAU12','TMTD','N/A','KG',1,'2026-12-18 16:44:09'),
(301,'5000000019200','QUÍFABRICAU13','DPG','N/A','KG',1,'2026-12-18 16:44:09'),
(302,'5000000036700','QUÍFABRICAU14','PVI','N/A','KG',1,'2026-12-18 16:44:09'),
(303,'5000000019300','QUÍFABRICAU15','OXIDO DE ZINC','N/A','KG',1,'2026-12-18 16:44:09'),
(304,'5000000019400','QUÍFABRICAU16','ACIDO ESTEARICO','N/A','KG',1,'2026-12-18 16:44:09'),
(305,'5000000019500','QUÍFABRICAU17','ANTIOXIDANTE NO MANCHANTE','N/A','KG',1,'2026-12-18 16:44:09'),
(306,'5000000019600','QUÍFABRICAU18','STRUCTOL WB 16','N/A','KG',1,'2026-12-18 16:44:09'),
(307,'5000000019700','QUÍFABRICAU19','RESINA C90','N/A','KG',1,'2026-12-18 16:44:09'),
(308,'5000000019800','QUÍFABRICAU20','DOP','N/A','KG',1,'2026-12-18 16:44:09'),
(309,'5000000019900','QUÍFABRICAU21','DIETILENGLICOL','N/A','KG',1,'2026-12-18 16:44:09'),
(310,'5000000020000','QUÍMATEINYE18','MONOETILENGLICOL /CROS 2','N/A','KG',1,'2026-12-18 16:44:09'),
(311,'5000000020100','QUÍFABRICAU23','DIOXIDO DE TITANIO R900','N/A','KG',1,'2026-12-18 16:44:09'),
(312,'5000000020200','QUÍFABRICAU24','OXIDO DE HIERRO ROJO','N/A','KG',1,'2026-12-18 16:44:09'),
(313,'5000000020300','QUÍFABRICAU25','OXIDO DE HIERRO AMARILLO','N/A','KG',1,'2026-12-18 16:44:09'),
(314,'5000000020400','QUÍMATEINYE14','PIGMENTO HDR NEGRO 50_KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(315,'5000000036800','QUÍMATEINYE05','PIGMENTO NEGRO PARA PU','N/A','KG',1,'2026-12-18 16:44:09'),
(316,'5000000020500','QUÍFABRICAU28','AZUFRE','N/A','KG',1,'2026-12-18 16:44:09'),
(317,'5000000020600','QUÍFABRICAU29','ACEITE PLASTIFICANTE','N/A','KG',1,'2026-12-18 16:44:09'),
(318,'5000000020700','QUÍFABRICAU30','PARAFINA MEDIA','N/A','KG',1,'2026-12-18 16:44:09'),
(319,'5000000039500','PS050GENRC','ARTE BORDADO','N/A','UND',1,'2026-12-18 16:44:09'),
(320,'5000000020800','QUÍMATEINYE20','ADITIVO ANTIESTATICO','N/A','KG',1,'2026-12-18 16:44:09'),
(321,'5000000020900','QUÍMATEINYE15','POLIETER ATR 62 - KAYROS','N/A','KG',1,'2026-12-18 16:44:09'),
(322,'5000000021000','QUÍMATEINYE02','LIMPIADOR AT 20/ ARTECLEAN DS102A','N/A','GALON',1,'2026-12-18 16:44:09'),
(323,'5000000021100','QUÍMATEINYE03','CLORURO DE METILENO','N/A','KG',1,'2026-12-18 16:44:09'),
(324,'5000000021200','QUÍMATEINYE04','DESMOLDANTE BIDENSIDAD','N/A','KG',1,'2026-12-18 16:44:09'),
(325,'5000000021300','QUÍMATEINYE17','POLIOL HDR V4_KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(326,'5000000021400','ACPLPUNC70006','PT PLANTILLA PUNTERA C70','N/A','UND',1,'2026-12-18 16:44:09'),
(327,'5000000037000','QUÍMATEINYE08','COMPOSITE PARA OJALETE','N/A','UND',1,'2026-12-18 16:44:09'),
(328,'5000000037100','ACPCDIN070007','PUNTERA DIN 700 NO 7','N/A','PAR',1,'2026-12-18 16:44:09'),
(329,'5000000037200','ACPCECOTP1GRN','PUNTERA ECO TP1 GRANDE','N/A','PAR',1,'2026-12-18 16:44:09'),
(330,'5000000021500','ACREAT10MM015','REATA BICOLOR 10MM GRIS Y NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(331,'5000000021600','ACREAT20MM006','REATA negra 20 mm','N/A','MT',1,'2026-12-18 16:44:09'),
(332,'5000000021700','ACTIMAR35M006','Resina textil INTAPE 35mmx200mts NEGRA','N/A','UND',1,'2026-12-18 16:44:09'),
(333,'5000000021800','ACVIRI10T15.3','RIBETE PUNTERA # 10 15.3 CM','N/A','PAR',1,'2026-12-18 16:44:09'),
(334,'5000000022000','ACVIRI12T16.3','RIBETE PUNTERA # 12 16.3 CM','N/A','PAR',1,'2026-12-18 16:44:09'),
(335,'5000000022100','ACVIRI07T14.2','RIBETE PUNTERA # 7 14.2 CM','N/A','PAR',1,'2026-12-18 16:44:09'),
(336,'5000000022200','ACVIRI09T14.9','RIBETE PUNTERA # 9 14.9 CM','N/A','PAR',1,'2026-12-18 16:44:09'),
(337,'5000000022300','QUÍPEGANTES02','PEGA POOL/ REGIA PU EXTRA','N/A','GALON',1,'2026-12-18 16:44:09'),
(338,'5000000022400','QUÍPEGANTES03','PEGA PLAST PLUS/ Arteplack500','N/A','GALON',1,'2026-12-18 16:44:09'),
(339,'5000000022500','QUÍPEGANTES04','PEGA GOMEL 10','N/A','KG',1,'2026-12-18 16:44:09'),
(340,'5000000022600','QUÍPEGANTES05','CEMENTO 1714/ REGIA PC 214/5','N/A','GALON',1,'2026-12-18 16:44:09'),
(341,'5000000022700','ACSESRE10M115','SESGO REFLECTIVO GRIS BLANCO, 10MM','N/A','MT',1,'2026-12-18 16:44:09'),
(342,'5000000022800','QUÍPEGANTES07','CEMENTO TERMOPLASTICO GRANULADO','N/A','KG',1,'2026-12-18 16:44:09'),
(343,'5000000022900','QUÍPEGANTES08','PEGANTE HOTMELT/ARTEMELT TR42260','N/A','KG',1,'2026-12-18 16:44:09'),
(344,'5000000023000','QUÍPEGANTES09','SOLUCION CORRIENTE/ REGIA PS 602','N/A','GALON',1,'2026-12-18 16:44:09'),
(345,'5000000023100','QUÍPEGANTES10','CARDA RAPIDO/ARTECLEAN DS 102AX5GALONES','N/A','GALON',1,'2026-12-18 16:44:09'),
(346,'5000000023200','TEFORROATE436','TELA ATEKA NGR/FUCSIA # 4SX CON VELO','N/A','MT',1,'2026-12-18 16:44:09'),
(347,'5000000023300','TEFORRODOM855','DOMINUS DORADO','N/A','MT',1,'2026-12-18 16:44:09'),
(348,'5000000023400','TEFORRODOM966','DOMINUS NEGRO NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(349,'5000000023500','TEFORRODOM626','DOMINUS PLATA','N/A','MT',1,'2026-12-18 16:44:09'),
(350,'5000000023600','TEFORRODOM664','DOMINUS ROJO','N/A','MT',1,'2026-12-18 16:44:09'),
(351,'5000000023700','TEFORROLIC006','LICRON NEGRO ESP 4 GR X NT','N/A','MT',1,'2026-12-18 16:44:09'),
(352,'5000000023800','TEFORROLYC006','LICRA SPORT NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(353,'5000000023900','TESINTEART177','ARTIFLEX MIEL 1291327','N/A','MT',1,'2026-12-18 16:44:09'),
(354,'5000000024000','TESINTELAZ111','LAZIO CAFE GINA TERRA 1228475','N/A','MT',1,'2026-12-18 16:44:09'),
(355,'5000000024100','TESINTELAZ006','LAZIO PIEL NEGRO 857200','N/A','MT',1,'2026-12-18 16:44:09'),
(356,'5000000037300','TESINTETI0006','MAGNO NEGRO 10819K','N/A','MT',1,'2026-12-18 16:44:09'),
(357,'5000000024200','TESINTEROS006','ROSSY NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(358,'5000000024300','TESINTESPO846','SPORT GRASSO AMARILLO','N/A','MT',1,'2026-12-18 16:44:09'),
(359,'5000000024400','TESINTESPO111','SPORT VILDELLA CAFE COLONIAL','N/A','MT',1,'2026-12-18 16:44:09'),
(360,'5000000024500','TESINTESPO601','SPORT VILDELLA BLANCO','N/A','MT',1,'2026-12-18 16:44:09'),
(361,'5000000024600','TESINTESPO006','SPORT VILDELLA NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(362,'5000000037400','ACMARCODIBARR','STIKER CODIGO DE BARRAS','N/A','UND',1,'2026-12-18 16:44:09'),
(363,'5000000037500','TESINTELAZ502','LAZIO GRIS','N/A','MT',1,'2026-12-18 16:44:09'),
(364,'5000000037600','TETEXTIANT118','ANTIDESLIZANTE BEIGE','N/A','MT',1,'2026-12-18 16:44:09'),
(365,'5000000024700','TETEXTIANT006','ANTIDESLIZANTE NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(366,'5000000024800','TETEXTIFRA601','FRANTEL BLANCO','N/A','MT',1,'2026-12-18 16:44:09'),
(367,'5000000024900','TESINTESTR601','STROBEL INYECCION','N/A','MT',1,'2026-12-18 16:44:09'),
(368,'5000000025000','TETEXTIFOR502','LONA GRIS BRILLANTE','N/A','MT',1,'2026-12-18 16:44:09'),
(369,'5000000037700','TETEXTILON006','LONA HURACAN NEGRA','N/A','MT',1,'2026-12-18 16:44:09'),
(370,'5000000025100','TETEXFO25M006','LACOST NEGRO ESP 2.5 MM VELO','N/A','MT',1,'2026-12-18 16:44:09'),
(371,'5000000025300','ACPCMX1FLO118','CONTRAFUERTE MX16 FLOQUEADO','N/A','UND',1,'2026-12-18 16:44:09'),
(372,'5000000037800','ACCOREL120932','CORDON LINX VERDE REDONDO 120','N/A','GURE',1,'2026-12-18 16:44:09'),
(373,'5000000025400','ACCOREL110502','CORDON REDONDO LINX GRIS PERLA 110','N/A','GURE',1,'2026-12-18 16:44:09'),
(374,'5000000037900','ACCOREL100006','CORDON LINX NEGRO 100','N/A','GURE',1,'2026-12-18 16:44:09'),
(375,'5000000025500','ACCOREL130610','CORDON LINX NEGRO/BLANCO REDONDO 1.30','N/A','GURE',1,'2026-12-18 16:44:09'),
(376,'5000000025600','ACCORED090118','CORDON BEIGE REDONDO 90','N/A','GURE',1,'2026-12-18 16:44:09'),
(377,'5000000012100','MCCUNOBU16VER','CUERO NOBUCK VERDE ESMERALDA','N/A','DCM',1,'2026-12-18 16:44:09'),
(378,'5000000012300','MCCUGRAS16111','CUERO OTELLO - GRASSOCAFE','N/A','DCM',1,'2026-12-18 16:44:09'),
(379,'5000000025800','TETEXTIFRA111','TRICOTEL 140 CAFE','N/A','MT',1,'2026-12-18 16:44:09'),
(380,'5000000038100','ESYUMB05MM502','YUMBOLON 5 MM','N/A','MT',1,'2026-12-18 16:44:09'),
(381,'5000000025900','ACOJPLASHE111','OJALETE PLASTICO HEXAGONO CAFE 3/16','N/A','UND',1,'2026-12-18 16:44:09'),
(382,'5000000026000','TETEXODENABL','PLAN TEX BLANCA 1.6 (ODENA)','N/A','MT',1,'2026-12-18 16:44:09'),
(383,'5000000039600','PS060GENRC','ARTE ESTAMPADO','N/A','UND',1,'2026-12-18 16:44:09'),
(384,'5000000026200','QUÍPEGANTES11','PRIMER PU 85','N/A','GALON',1,'2026-12-18 16:44:09'),
(385,'5000000038200','ACPCPUNPLA11','PUNTERA PLASTICA NO 11','N/A','PAR',1,'2026-12-18 16:44:09'),
(386,'5000000026300','ACPCPUNPLA12','PUNTERA PLASTICA NO 12','N/A','PAR',1,'2026-12-18 16:44:09'),
(387,'5000000038300','ACPCPUNPLA05','PUNTERA PLASTICA NO 5','N/A','PAR',1,'2026-12-18 16:44:09'),
(388,'5000000026400','ACSESRESIN502','REFLECTIVO SUPERTEC PLANO','N/A','MT',1,'2026-12-18 16:44:09'),
(389,'5000000026500','ACVEL20MM601','VELCRO 20 MM BLANCO','N/A','MT',1,'2026-12-18 16:44:09'),
(390,'5000000041900','EMBOIN4150','BOLSA 41X50 BE TROST CINTA DE SEGURIDAD','N/A','UND',1,'2026-12-18 16:44:09'),
(391,'5000000039900','PS0131005','BORDADO 10*5 ESPECIAL','N/A','UND',1,'2026-12-18 16:44:09'),
(392,'5000000039800','PS0121005','BORDADO 10*5 MEDIO','N/A','UND',1,'2026-12-18 16:44:09'),
(393,'5000000039700','PS0111005','BORDADO 10*5 SENCILLO','N/A','UND',1,'2026-12-18 16:44:09'),
(394,'5000000035200','MCCUSEGU16111','CUERO SEGURIDAD CAFE','N/A','DCM',1,'2026-12-18 16:44:09'),
(395,'5000000028200','TETEXOD18632','PLANTEX ROSADA 1.8 (ODENA)','N/A','UND',1,'2026-12-18 16:44:09'),
(396,'5000000028800','TETEXFO18006','PLANTEX NEGRO 2MM','N/A','MT',1,'2026-12-18 16:44:09'),
(397,'5000000038600','TESINFO25M006','ASIA SUPRA BLANCO','N/A','MT',1,'2026-12-18 16:44:09'),
(398,'5000000029200','TESINTELAZ601','LAZIO BLANCO','N/A','MT',1,'2026-12-18 16:44:09'),
(399,'5000000040200','PS0132010','BORDADO 20*10 ESPECIAL','N/A','UND',1,'2026-12-18 16:44:09'),
(400,'5000000040100','PS0122010','BORDADO 20*10 MEDIO','N/A','UND',1,'2026-12-18 16:44:09'),
(401,'5000000040000','PS0112010','BORDADO 20*10 SENCILLO','N/A','UND',1,'2026-12-18 16:44:09'),
(402,'5000000044900','ACCISLIDE60601','CABEZA CIERRE BLANCO NO 6','N/A','UND',1,'2026-12-18 16:44:09'),
(403,'5000000045800','EMPCAJAS342712','CAJA INDIVIDUAL ELBRUS 34,0X27,5X12,0','N/A','UND',1,'2026-12-18 16:44:09'),
(404,'3000000142001','1PUC060603H','CAMISA INDIGO AZ OSC TCALLE M/L HOMBRE','XS','UND',1,'2026-12-18 16:44:09'),
(405,'3000000142002','1PUC060603H','CAMISA INDIGO AZ OSC TCALLE M/L HOMBRE','S','UND',1,'2026-12-18 16:44:09'),
(406,'3000000142003','1PUC060603H','CAMISA INDIGO AZ OSC TCALLE M/L HOMBRE','M','UND',1,'2026-12-18 16:44:09'),
(407,'3000000142004','1PUC060603H','CAMISA INDIGO AZ OSC TCALLE M/L HOMBRE','L','UND',1,'2026-12-18 16:44:09'),
(408,'3000000142005','1PUC060603H','CAMISA INDIGO AZ OSC TCALLE M/L HOMBRE','XL','UND',1,'2026-12-18 16:44:09'),
(409,'3000000142006','1PUC060603H','CAMISA INDIGO AZ OSC TCALLE M/L HOMBRE','2XL','UND',1,'2026-12-18 16:44:09'),
(410,'3000000142007','1PUC060603H','CAMISA INDIGO AZ OSC TCALLE M/L HOMBRE','3XL','UND',1,'2026-12-18 16:44:09'),
(411,'5000000027136','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','36','PAR',1,'2026-12-18 16:44:09'),
(412,'5000000027137','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','37','PAR',1,'2026-12-18 16:44:09'),
(413,'5000000027138','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','38','PAR',1,'2026-12-18 16:44:09'),
(414,'5000000027139','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','39','PAR',1,'2026-12-18 16:44:09'),
(415,'5000000038700','QUÍPEGANTES12','PEGANTE SPAGUETI BLANCO','N/A','KG',1,'2026-12-18 16:44:09'),
(416,'5000000029500','EMPCINLIS006','GRAPA POLIPROPILENO','N/A','PAQ',1,'2026-12-18 16:44:09'),
(417,'5000000029600','ACSESRE111','SESGO CAFÉ','N/A','MT',1,'2026-12-18 16:44:09'),
(418,'5000000029700','ACPCREFCONTNT10','REFUERZO CONTRAFUERTE NT 10','N/A','UND',1,'2026-12-18 16:44:09'),
(419,'5000000029800','TERESIN502','SINTETICO REFLECTIVO','N/A','MT',1,'2026-12-18 16:44:09'),
(420,'5000000029900','TETEX01SIN','TALONERA 380 BEIGE-NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(421,'5000000030000','EMROLROL601','ZUNCHO IMPRESO','N/A','ROLLO',1,'2026-12-18 16:44:09'),
(422,'5000000035300','MCCUESCO16111','CUERO ESCOLAR LISO CAL.16 -18 CAFÉ','N/A','DCM',1,'2026-12-18 16:44:09'),
(423,'5000000030200','QUÍMATEINYE99','ISOCIANATO ISN 42-KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(424,'5000000030300','QUÍMATEINYE177','POLIOL HDR F126 JH-KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(425,'5000000030400','QUÍMATEINYE66','PIGMENTO ROJO 3020','N/A','KG',1,'2026-12-18 16:44:09'),
(426,'5000000030500','QUÍMATEINYE84','PIGMENTO AMARILLO 1016','N/A','KG',1,'2026-12-18 16:44:09'),
(427,'5000000027140','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','40','PAR',1,'2026-12-18 16:44:09'),
(428,'5000000030600','QUÍMATEINYE94','PIGMENTO AZUL STD','N/A','KG',1,'2026-12-18 16:44:09'),
(429,'5000000030800','ESD26D2610M632','ESPUMA ROSADA 1 CM D26','N/A','MT',1,'2026-12-18 16:44:09'),
(430,'5000000030900','QUÍMATEINYE93','PIGMENTO VERDE 6037','N/A','KG',1,'2026-12-18 16:44:09'),
(431,'5000000031000','QUIPEGANTES99','P.U. 689/ REGIA PU RAPIDO ST','N/A','GALON',1,'2026-12-18 16:44:09'),
(432,'5000000039000','ACCORED090006','CORDON NEGRO REDONDO 90','N/A','GURE',1,'2026-12-18 16:44:09'),
(433,'5000000039100','TEFORROLYC849','LICRA SPORT MARINO','N/A','MT',1,'2026-12-18 16:44:09'),
(434,'5000000027141','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','41','PAR',1,'2026-12-18 16:44:09'),
(435,'5000000031200','EMBOLIND99','BOLSA EMPAQUE MILO','N/A','UND',1,'2026-12-18 16:44:09'),
(436,'5000000031300','EMCAJIN899','ARMADOR JUNIOR CAME.48','N/A','UND',1,'2026-12-18 16:44:09'),
(437,'5000000031400','EMCAJIN999','ARMADOR DAMA CAME.48','N/A','UND',1,'2026-12-18 16:44:09'),
(438,'5000000031500','ACETREUSOTECO93','ETIQUETA MILO SHOES (4X4) LAMINADO BRIL','N/A','UND',1,'2026-12-18 16:44:09'),
(439,'5000000031600','QUIMATEINYE00','PIGMENTO ITALCOR NEGRO','N/A','KG',1,'2026-12-18 16:44:09'),
(440,'5000000031700','QUIPEGANTES13','PEGA POOL/ REGIA PU 135/2','N/A','GALON',1,'2026-12-18 16:44:09'),
(441,'5000000031828','ACPLCON00846','PLANTILLA POLIRUBER MILO','28','PAR',1,'2026-12-18 16:44:09'),
(442,'5000000031829','ACPLCON00846','PLANTILLA POLIRUBER MILO','29','PAR',1,'2026-12-18 16:44:09'),
(443,'5000000031830','ACPLCON00846','PLANTILLA POLIRUBER MILO','30','PAR',1,'2026-12-18 16:44:09'),
(444,'5000000031831','ACPLCON00846','PLANTILLA POLIRUBER MILO','31','PAR',1,'2026-12-18 16:44:09'),
(445,'5000000031832','ACPLCON00846','PLANTILLA POLIRUBER MILO','32','PAR',1,'2026-12-18 16:44:09'),
(446,'5000000031833','ACPLCON00846','PLANTILLA POLIRUBER MILO','33','PAR',1,'2026-12-18 16:44:09'),
(447,'5000000031834','ACPLCON00846','PLANTILLA POLIRUBER MILO','34','PAR',1,'2026-12-18 16:44:09'),
(448,'5000000031835','ACPLCON00846','PLANTILLA POLIRUBER MILO','35','PAR',1,'2026-12-18 16:44:09'),
(449,'5000000031837','ACPLCON00846','PLANTILLA POLIRUBER MILO','37','PAR',1,'2026-12-18 16:44:09'),
(450,'5000000031838','ACPLCON00846','PLANTILLA POLIRUBER MILO','38','PAR',1,'2026-12-18 16:44:09'),
(451,'5000000031839','ACPLCON00846','PLANTILLA POLIRUBER MILO','39','PAR',1,'2026-12-18 16:44:09'),
(452,'5000000031840','ACPLCON00846','PLANTILLA POLIRUBER MILO','40','PAR',1,'2026-12-18 16:44:09'),
(453,'5000000031841','ACPLCON00846','PLANTILLA POLIRUBER MILO','41','PAR',1,'2026-12-18 16:44:09'),
(454,'5000000031842','ACPLCON00846','PLANTILLA POLIRUBER MILO','42','PAR',1,'2026-12-18 16:44:09'),
(455,'5000000031836','ACPLCON00846','PLANTILLA POLIRUBER MILO','36','PAR',1,'2026-12-18 16:44:09'),
(456,'5000000035400','MCCUESCO16006','CUERO ESCOLAR LISO CAL.16 -18 NEGRO','N/A','DCM',1,'2026-12-18 16:44:09'),
(457,'5000000031934','ACCSUESUEL999','SUELA ILINOIS BG/NG','34','PAR',1,'2026-12-18 16:44:09'),
(458,'5000000031935','ACCSUESUEL999','SUELA ILINOIS BG/NG','35','PAR',1,'2026-12-18 16:44:09'),
(459,'5000000031936','ACCSUESUEL999','SUELA ILINOIS BG/NG','36','PAR',1,'2026-12-18 16:44:09'),
(460,'5000000031937','ACCSUESUEL999','SUELA ILINOIS BG/NG','37','PAR',1,'2026-12-18 16:44:09'),
(461,'5000000031938','ACCSUESUEL999','SUELA ILINOIS BG/NG','38','PAR',1,'2026-12-18 16:44:09'),
(462,'5000000031939','ACCSUESUEL999','SUELA ILINOIS BG/NG','39','PAR',1,'2026-12-18 16:44:09'),
(463,'5000000031940','ACCSUESUEL999','SUELA ILINOIS BG/NG','40','PAR',1,'2026-12-18 16:44:09'),
(464,'5000000031941','ACCSUESUEL999','SUELA ILINOIS BG/NG','41','PAR',1,'2026-12-18 16:44:09'),
(465,'5000000039439','ACCSUESUEL9910','SUELA ILINOIS NG/G','39','PAR',1,'2026-12-18 16:44:09'),
(466,'5000000032034','ACCSUESUEL9910','SUELA ILINOIS NG/G','34','PAR',1,'2026-12-18 16:44:09'),
(467,'5000000032035','ACCSUESUEL9910','SUELA ILINOIS NG/G','35','PAR',1,'2026-12-18 16:44:09'),
(468,'5000000032036','ACCSUESUEL9910','SUELA ILINOIS NG/G','36','PAR',1,'2026-12-18 16:44:09'),
(469,'5000000032037','ACCSUESUEL9910','SUELA ILINOIS NG/G','37','PAR',1,'2026-12-18 16:44:09'),
(470,'5000000039438','ACCSUESUEL9910','SUELA ILINOIS NG/G','38','PAR',1,'2026-12-18 16:44:09'),
(471,'5000000028928','CAPETEXTIL934','CAPELLADA SKICHER NG VR','28','PAR',1,'2026-12-18 16:44:09'),
(472,'5000000028929','CAPETEXTIL934','CAPELLADA SKICHER NG VR','29','PAR',1,'2026-12-18 16:44:09'),
(473,'5000000028930','CAPETEXTIL934','CAPELLADA SKICHER NG VR','30','PAR',1,'2026-12-18 16:44:09'),
(474,'5000000028931','CAPETEXTIL934','CAPELLADA SKICHER NG VR','31','PAR',1,'2026-12-18 16:44:09'),
(475,'5000000028932','CAPETEXTIL934','CAPELLADA SKICHER NG VR','32','PAR',1,'2026-12-18 16:44:09'),
(476,'5000000028933','CAPETEXTIL934','CAPELLADA SKICHER NG VR','33','PAR',1,'2026-12-18 16:44:09'),
(477,'5000000028934','CAPETEXTIL934','CAPELLADA SKICHER NG VR','34','PAR',1,'2026-12-18 16:44:09'),
(478,'5000000028935','CAPETEXTIL934','CAPELLADA SKICHER NG VR','35','PAR',1,'2026-12-18 16:44:09'),
(479,'5000000028936','CAPETEXTIL934','CAPELLADA SKICHER NG VR','36','PAR',1,'2026-12-18 16:44:09'),
(480,'5000000028937','CAPETEXTIL934','CAPELLADA SKICHER NG VR','37','PAR',1,'2026-12-18 16:44:09'),
(481,'5000000028938','CAPETEXTIL934','CAPELLADA SKICHER NG VR','38','PAR',1,'2026-12-18 16:44:09'),
(482,'5000000028939','CAPETEXTIL934','CAPELLADA SKICHER NG VR','39','PAR',1,'2026-12-18 16:44:09'),
(483,'5000000028940','CAPETEXTIL934','CAPELLADA SKICHER NG VR','40','PAR',1,'2026-12-18 16:44:09'),
(484,'5000000028941','CAPETEXTIL934','CAPELLADA SKICHER NG VR','41','PAR',1,'2026-12-18 16:44:09'),
(485,'5000000028942','CAPETEXTIL934','CAPELLADA SKICHER NG VR','42','PAR',1,'2026-12-18 16:44:09'),
(486,'5000000015700','ACPCREFMETATA2','METATARZAL 39-48','N/A','PAR',1,'2026-12-18 16:44:09'),
(487,'5000000015935','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','35','PAR',1,'2026-12-18 16:44:09'),
(488,'5000000015936','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','36','PAR',1,'2026-12-18 16:44:09'),
(489,'5000000015937','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','37','PAR',1,'2026-12-18 16:44:09'),
(490,'5000000015938','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','38','PAR',1,'2026-12-18 16:44:09'),
(491,'5000000015939','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','39','PAR',1,'2026-12-18 16:44:09'),
(492,'5000000015940','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','40','PAR',1,'2026-12-18 16:44:09'),
(493,'5000000015941','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','41','PAR',1,'2026-12-18 16:44:09'),
(494,'5000000015934','ACSUEPOLIU006','SUELA PU MONODENSIDAD DAMA','34','PAR',1,'2026-12-18 16:44:09'),
(495,'5000000028300','ACPLANT006','PLANTILLA ANTIPERFORANTE KEVLAR','N/A','MT',1,'2026-12-18 16:44:09'),
(496,'5000000029000','ESD40D4010M632','ESPUMA 1 CM D40','N/A','MT',1,'2026-12-18 16:44:09'),
(497,'5000000029100','ESD26D2620M632','ESPUMA ROSADA 2CM D 26','N/A','MT',1,'2026-12-18 16:44:09'),
(498,'5000000027142','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','42','PAR',1,'2026-12-18 16:44:09'),
(499,'5000000027143','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','43','PAR',1,'2026-12-18 16:44:09'),
(500,'5000000027144','TEXTEXTILTELFITG949','CAPELLADA ELBRUS AZUL FITGO SG119','44','PAR',1,'2026-12-18 16:44:09'),
(501,'5000000046100','TEXSI99006','CARIOCA CASUAL','N/A','MT',1,'2026-12-18 16:44:09'),
(502,'5000000009800','ACCICINTA60601','CIERRE BLANCO NO 6','N/A','MT',1,'2026-12-18 16:44:09'),
(503,'5000000040900','PS0741PULG','CINTA REFLECTIVA 1 PULGADA','N/A','MT',1,'2026-12-18 16:44:09'),
(504,'5000000041000','PS0742PULG','CINTA REFLECTIVA 2 PULGADA','N/A','MT',1,'2026-12-18 16:44:09'),
(505,'5000000035500','MCCUESCO16949','CUERO ESCOLAR LISO CAL.16 -18 AZUL','N/A','DCM',1,'2026-12-18 16:44:09'),
(506,'5000000040500','PS0231005','ESTAMPADO 10*5 ESPECIAL','N/A','UND',1,'2026-12-18 16:44:09'),
(507,'5000000040400','PS0221005','ESTAMPADO 10*5 MEDIO','N/A','UND',1,'2026-12-18 16:44:09'),
(508,'5000000040300','PS0211005','ESTAMPADO 10*5 SENCILLO','N/A','UND',1,'2026-12-18 16:44:09'),
(509,'5000000040800','PS0232010','ESTAMPADO 20*10 ESPECIAL','N/A','UND',1,'2026-12-18 16:44:09'),
(510,'5000000040700','PS0222010','ESTAMPADO 20*10 MEDIO','N/A','UND',1,'2026-12-18 16:44:09'),
(511,'5000000040600','PS0212010','ESTAMPADO 20*10 SENCILLO','N/A','UND',1,'2026-12-18 16:44:09'),
(512,'5000000039200','QUIFABRICAU17','ESTEARATO DE ZINC','N/A','KG',1,'2026-12-18 16:44:09'),
(513,'5000000042300','ACMARCUETEXTE','MARQUILLA TERMOFUCIONABLE CUERO - PVC','N/A','UND',1,'2026-12-18 16:44:09'),
(514,'5000000045000','QUIMATEINYE99','MUESTRAS KAIROS','N/A','KG',1,'2026-12-18 16:44:09'),
(515,'5000000041200','QUÍMATEINYE118','PIGMENTO BEIGE','N/A','KG',1,'2026-12-18 16:44:09'),
(516,'5000000038900','QUÍMATEINYE50','PIGMENTO GRIS 7043','N/A','KG',1,'2026-12-18 16:44:09'),
(517,'5000000041100','QUÍMATEINYE459','PIGMENTO NARANJA','N/A','KG',1,'2026-12-18 16:44:09'),
(518,'5000000026100','ACPLEVALIC999','PLANTIL DAMA AIR EVA EXPANDIDA LICRON N','N/A','PAR',1,'2026-12-18 16:44:09'),
(519,'5000000029334','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','34','PAR',1,'2026-12-18 16:44:09'),
(520,'5000000029335','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','35','PAR',1,'2026-12-18 16:44:09'),
(521,'5000000001800','QUÍMATEINYE436','PIGMENTO FUCSIA','N/A','KG',1,'2026-12-18 16:44:09'),
(522,'5000000029336','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','36','PAR',1,'2026-12-18 16:44:09'),
(523,'5000000029337','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','37','PAR',1,'2026-12-18 16:44:09'),
(524,'5000000029338','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','38','PAR',1,'2026-12-18 16:44:09'),
(525,'5000000029339','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','39','PAR',1,'2026-12-18 16:44:09'),
(526,'5000000029340','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','40','PAR',1,'2026-12-18 16:44:09'),
(527,'5000000029341','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','41','PAR',1,'2026-12-18 16:44:09'),
(528,'5000000029342','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','42','PAR',1,'2026-12-18 16:44:09'),
(529,'5000000029343','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','43','PAR',1,'2026-12-18 16:44:09'),
(530,'5000000029344','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','44','PAR',1,'2026-12-18 16:44:09'),
(531,'5000000029345','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','45','PAR',1,'2026-12-18 16:44:09'),
(532,'5000000029346','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','46','PAR',1,'2026-12-18 16:44:09'),
(533,'5000000029347','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','47','PAR',1,'2026-12-18 16:44:09'),
(534,'5000000029348','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','48','PAR',1,'2026-12-18 16:44:09'),
(535,'5000000029333','ACPLPRE00111','PLANTILLA CAFE PREHORMADA','33','PAR',1,'2026-12-18 16:44:09'),
(536,'5000000041534','PLANTILLACO','PLANTILLA CONFORT','34','PAR',1,'2026-12-18 16:44:09'),
(537,'5000000041535','PLANTILLACO','PLANTILLA CONFORT','35','PAR',1,'2026-12-18 16:44:09'),
(538,'5000000041536','PLANTILLACO','PLANTILLA CONFORT','36','PAR',1,'2026-12-18 16:44:09'),
(539,'5000000041537','PLANTILLACO','PLANTILLA CONFORT','37','PAR',1,'2026-12-18 16:44:09'),
(540,'5000000041538','PLANTILLACO','PLANTILLA CONFORT','38','PAR',1,'2026-12-18 16:44:09'),
(541,'5000000028400','QUÍMATEINYE627','PIGMENTO ALUMINIO','N/A','KG',1,'2026-12-18 16:44:09'),
(542,'5000000001400','QUIMATEINYE46','POLIOL HDR G46L','N/A','KG',1,'2026-12-18 16:44:09'),
(543,'5000000001500','QUIMATEINYE27','ISOCIANATO 127X1','N/A','KG',1,'2026-12-18 16:44:09'),
(544,'5000000003300','ACMATBETEXTE6','MARQUILLA NEGRA BE TROST','N/A','UND',1,'2026-12-18 16:44:09'),
(545,'5000000002300','QUÍMATEINYE8','ISOCIANATO INS 8','N/A','KG',1,'2026-12-18 16:44:09'),
(546,'5000000002400','ACMATBETEXTE4','MARQUILLA TRANSPARENTE BE TROST','N/A','UND',1,'2026-12-18 16:44:09'),
(547,'5000000001600','QUPEGANTES10','PEGA AFIX INST. MULT.X100','N/A','UND',1,'2026-12-18 16:44:09'),
(548,'5000000041539','PLANTILLACO','PLANTILLA CONFORT','39','PAR',1,'2026-12-18 16:44:09'),
(549,'5000000041540','PLANTILLACO','PLANTILLA CONFORT','40','PAR',1,'2026-12-18 16:44:09'),
(550,'5000000041541','PLANTILLACO','PLANTILLA CONFORT','41','PAR',1,'2026-12-18 16:44:09'),
(551,'5000000041542','PLANTILLACO','PLANTILLA CONFORT','42','PAR',1,'2026-12-18 16:44:09'),
(552,'5000000041543','PLANTILLACO','PLANTILLA CONFORT','43','PAR',1,'2026-12-18 16:44:09'),
(553,'5000000041544','PLANTILLACO','PLANTILLA CONFORT','44','PAR',1,'2026-12-18 16:44:09'),
(554,'5000000041545','PLANTILLACO','PLANTILLA CONFORT','45','PAR',1,'2026-12-18 16:44:09'),
(555,'5000000041546','PLANTILLACO','PLANTILLA CONFORT','46','PAR',1,'2026-12-18 16:44:09'),
(556,'5000000041547','PLANTILLACO','PLANTILLA CONFORT','47','PAR',1,'2026-12-18 16:44:09'),
(557,'5000000041548','PLANTILLACO','PLANTILLA CONFORT','48','PAR',1,'2026-12-18 16:44:09'),
(558,'5000000041433','PLANTKEVLAR','PLANTILLA KEVLAR','33','PAR',1,'2026-12-18 16:44:09'),
(559,'5000000041434','PLANTKEVLAR','PLANTILLA KEVLAR','34','PAR',1,'2026-12-18 16:44:09'),
(560,'5000000041435','PLANTKEVLAR','PLANTILLA KEVLAR','35','PAR',1,'2026-12-18 16:44:09'),
(561,'5000000041436','PLANTKEVLAR','PLANTILLA KEVLAR','36','PAR',1,'2026-12-18 16:44:09'),
(562,'5000000041437','PLANTKEVLAR','PLANTILLA KEVLAR','37','PAR',1,'2026-12-18 16:44:09'),
(563,'5000000041438','PLANTKEVLAR','PLANTILLA KEVLAR','38','PAR',1,'2026-12-18 16:44:09'),
(564,'5000000041439','PLANTKEVLAR','PLANTILLA KEVLAR','39','PAR',1,'2026-12-18 16:44:09'),
(565,'5000000041440','PLANTKEVLAR','PLANTILLA KEVLAR','40','PAR',1,'2026-12-18 16:44:09'),
(566,'5000000041441','PLANTKEVLAR','PLANTILLA KEVLAR','41','PAR',1,'2026-12-18 16:44:09'),
(567,'5000000041442','PLANTKEVLAR','PLANTILLA KEVLAR','42','PAR',1,'2026-12-18 16:44:09'),
(568,'5000000041443','PLANTKEVLAR','PLANTILLA KEVLAR','43','PAR',1,'2026-12-18 16:44:09'),
(569,'5000000041444','PLANTKEVLAR','PLANTILLA KEVLAR','44','PAR',1,'2026-12-18 16:44:09'),
(570,'5000000041445','PLANTKEVLAR','PLANTILLA KEVLAR','45','PAR',1,'2026-12-18 16:44:09'),
(571,'5000000041446','PLANTKEVLAR','PLANTILLA KEVLAR','46','PAR',1,'2026-12-18 16:44:09'),
(572,'5000000041447','PLANTKEVLAR','PLANTILLA KEVLAR','47','PAR',1,'2026-12-18 16:44:09'),
(573,'5000000041448','PLANTKEVLAR','PLANTILLA KEVLAR','48','PAR',1,'2026-12-18 16:44:09'),
(574,'5000000042534','ACPLLET015','PLANTILLA LETONIA DAMA 110','34','PAR',1,'2026-12-18 16:44:09'),
(575,'5000000042535','ACPLLET015','PLANTILLA LETONIA DAMA 110','35','PAR',1,'2026-12-18 16:44:09'),
(576,'5000000042536','ACPLLET015','PLANTILLA LETONIA DAMA 110','36','PAR',1,'2026-12-18 16:44:09'),
(577,'5000000042537','ACPLLET015','PLANTILLA LETONIA DAMA 110','37','PAR',1,'2026-12-18 16:44:09'),
(578,'5000000032500','QUMATEINYE62794','PIGMENTO MAGENTA 4010','N/A','KG',1,'2026-12-18 16:44:09'),
(579,'5000000001200','QUIMATEINYE9001','DESMOLDANTE EKOWIPE 9001','N/A','KG',1,'2026-12-18 16:44:09'),
(580,'5000000027800','QUIMATEINYE6035','DESMOLDANTE RELAPUR S 6035 DUAL DENSITY','N/A','KG',1,'2026-12-18 16:44:09'),
(581,'5000000027900','QUIMATEINYE8016','DESMOLDANTE RELAPUR W 8016','N/A','KG',1,'2026-12-18 16:44:09'),
(582,'5000000028000','QUIMATEINYE8005','DESMOLDANTE RELAPUR W 8005','N/A','KG',1,'2026-12-18 16:44:09'),
(583,'5000000027634','ACCSUESUEL64','SUELA KRONOX','34','PAR',1,'2026-12-18 16:44:09'),
(584,'5000000027635','ACCSUESUEL64','SUELA KRONOX','35','PAR',1,'2026-12-18 16:44:09'),
(585,'5000000027636','ACCSUESUEL64','SUELA KRONOX','36','PAR',1,'2026-12-18 16:44:09'),
(586,'5000000027637','ACCSUESUEL64','SUELA KRONOX','37','PAR',1,'2026-12-18 16:44:09'),
(587,'5000000027638','ACCSUESUEL64','SUELA KRONOX','38','PAR',1,'2026-12-18 16:44:09'),
(588,'5000000027639','ACCSUESUEL64','SUELA KRONOX','39','PAR',1,'2026-12-18 16:44:09'),
(589,'5000000027640','ACCSUESUEL64','SUELA KRONOX','40','PAR',1,'2026-12-18 16:44:09'),
(590,'5000000027641','ACCSUESUEL64','SUELA KRONOX','41','PAR',1,'2026-12-18 16:44:09'),
(591,'5000000027642','ACCSUESUEL64','SUELA KRONOX','42','PAR',1,'2026-12-18 16:44:09'),
(592,'5000000027643','ACCSUESUEL64','SUELA KRONOX','43','PAR',1,'2026-12-18 16:44:09'),
(593,'5000000026633','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','33','PAR',1,'2026-12-18 16:44:09'),
(594,'5000000026634','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','34','PAR',1,'2026-12-18 16:44:09'),
(595,'5000000026635','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','35','PAR',1,'2026-12-18 16:44:09'),
(596,'5000000026636','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','36','PAR',1,'2026-12-18 16:44:09'),
(597,'5000000026637','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','37','PAR',1,'2026-12-18 16:44:09'),
(598,'5000000026638','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','38','PAR',1,'2026-12-18 16:44:09'),
(599,'5000000026639','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','39','PAR',1,'2026-12-18 16:44:09'),
(600,'5000000026640','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','40','PAR',1,'2026-12-18 16:44:09'),
(601,'5000000026641','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','41','PAR',1,'2026-12-18 16:44:09'),
(602,'5000000026642','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','42','PAR',1,'2026-12-18 16:44:09'),
(603,'5000000026643','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','43','PAR',1,'2026-12-18 16:44:09'),
(604,'5000000026644','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','44','PAR',1,'2026-12-18 16:44:09'),
(605,'5000000026645','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','45','PAR',1,'2026-12-18 16:44:09'),
(606,'5000000026646','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','46','PAR',1,'2026-12-18 16:44:09'),
(607,'5000000026647','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','47','PAR',1,'2026-12-18 16:44:09'),
(608,'5000000026648','ACCSUESUEL6325','SUELA 6325 - GALICIA DAMA NEGRO','48','PAR',1,'2026-12-18 16:44:09'),
(609,'5000000026733','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','33','PAR',1,'2026-12-18 16:44:09'),
(610,'5000000026734','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','34','PAR',1,'2026-12-18 16:44:09'),
(611,'5000000026735','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','35','PAR',1,'2026-12-18 16:44:09'),
(612,'5000000026736','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','36','PAR',1,'2026-12-18 16:44:09'),
(613,'5000000026737','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','37','PAR',1,'2026-12-18 16:44:09'),
(614,'5000000026738','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','38','PAR',1,'2026-12-18 16:44:09'),
(615,'5000000026739','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','39','PAR',1,'2026-12-18 16:44:09'),
(616,'5000000026740','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','40','PAR',1,'2026-12-18 16:44:09'),
(617,'5000000026741','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','41','PAR',1,'2026-12-18 16:44:09'),
(618,'5000000026742','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','42','PAR',1,'2026-12-18 16:44:09'),
(619,'5000000026743','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','43','PAR',1,'2026-12-18 16:44:09'),
(620,'5000000026744','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','44','PAR',1,'2026-12-18 16:44:09'),
(621,'5000000026745','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','45','PAR',1,'2026-12-18 16:44:09'),
(622,'5000000026746','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','46','PAR',1,'2026-12-18 16:44:09'),
(623,'5000000026747','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','47','PAR',1,'2026-12-18 16:44:09'),
(624,'5000000026748','ACCSUESUEL6130','SUELA 6130- LETONIA DAMA NEGRO','48','PAR',1,'2026-12-18 16:44:09'),
(625,'5000000026833','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','33','PAR',1,'2026-12-18 16:44:09'),
(626,'5000000026834','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','34','PAR',1,'2026-12-18 16:44:09'),
(627,'5000000026835','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','35','PAR',1,'2026-12-18 16:44:09'),
(628,'5000000026836','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','36','PAR',1,'2026-12-18 16:44:09'),
(629,'5000000026837','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','37','PAR',1,'2026-12-18 16:44:09'),
(630,'5000000026838','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','38','PAR',1,'2026-12-18 16:44:09'),
(631,'5000000026839','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','39','PAR',1,'2026-12-18 16:44:09'),
(632,'5000000026840','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','40','PAR',1,'2026-12-18 16:44:09'),
(633,'5000000026841','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','41','PAR',1,'2026-12-18 16:44:09'),
(634,'5000000026842','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','42','PAR',1,'2026-12-18 16:44:09'),
(635,'5000000026843','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','43','PAR',1,'2026-12-18 16:44:09'),
(636,'5000000026844','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','44','PAR',1,'2026-12-18 16:44:09'),
(637,'5000000026845','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','45','PAR',1,'2026-12-18 16:44:09'),
(638,'5000000026846','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','46','PAR',1,'2026-12-18 16:44:09'),
(639,'5000000026847','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','47','PAR',1,'2026-12-18 16:44:09'),
(640,'5000000026848','ACCSUESUEL5840','SUELA 5840- ASTON SV CABALLERO NEGRO','48','PAR',1,'2026-12-18 16:44:09'),
(641,'5000000001900','TEFOPOL4MM6','LICRON NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(642,'5000000026900','TESI151006','GANNA NEGRO 1511351','N/A','MT',1,'2026-12-18 16:44:09'),
(643,'5000000041800','TESI174006','FESTA NEGRO 1748363','N/A','MT',1,'2026-12-18 16:44:09'),
(644,'5000000001724','TEXTIL0002','CAPELLADA MILO','24','PAR',1,'2026-12-18 16:44:09'),
(645,'5000000001725','TEXTIL0002','CAPELLADA MILO','25','PAR',1,'2026-12-18 16:44:09'),
(646,'5000000001726','TEXTIL0002','CAPELLADA MILO','26','PAR',1,'2026-12-18 16:44:09'),
(647,'5000000001727','TEXTIL0002','CAPELLADA MILO','27','PAR',1,'2026-12-18 16:44:09'),
(648,'5000000001728','TEXTIL0002','CAPELLADA MILO','28','PAR',1,'2026-12-18 16:44:09'),
(649,'5000000001729','TEXTIL0002','CAPELLADA MILO','29','PAR',1,'2026-12-18 16:44:09'),
(650,'5000000001730','TEXTIL0002','CAPELLADA MILO','30','PAR',1,'2026-12-18 16:44:09'),
(651,'5000000001731','TEXTIL0002','CAPELLADA MILO','31','PAR',1,'2026-12-18 16:44:09'),
(652,'5000000001732','TEXTIL0002','CAPELLADA MILO','32','PAR',1,'2026-12-18 16:44:09'),
(653,'5000000001733','TEXTIL0002','CAPELLADA MILO','33','PAR',1,'2026-12-18 16:44:09'),
(654,'5000000001734','TEXTIL0002','CAPELLADA MILO','34','PAR',1,'2026-12-18 16:44:09'),
(655,'5000000001735','TEXTIL0002','CAPELLADA MILO','35','PAR',1,'2026-12-18 16:44:09'),
(656,'5000000001736','TEXTIL0002','CAPELLADA MILO','36','PAR',1,'2026-12-18 16:44:09'),
(657,'5000000001737','TEXTIL0002','CAPELLADA MILO','37','PAR',1,'2026-12-18 16:44:09'),
(658,'5000000001738','TEXTIL0002','CAPELLADA MILO','38','PAR',1,'2026-12-18 16:44:09'),
(659,'5000000001739','TEXTIL0002','CAPELLADA MILO','39','PAR',1,'2026-12-18 16:44:09'),
(660,'5000000001740','TEXTIL0002','CAPELLADA MILO','40','PAR',1,'2026-12-18 16:44:09'),
(661,'5000000001741','TEXTIL0002','CAPELLADA MILO','41','PAR',1,'2026-12-18 16:44:09'),
(662,'5000000001742','TEXTIL0002','CAPELLADA MILO','42','PAR',1,'2026-12-18 16:44:09'),
(663,'5000000001743','TEXTIL0002','CAPELLADA MILO','43','PAR',1,'2026-12-18 16:44:09'),
(664,'5000000001744','TEXTIL0002','CAPELLADA MILO','44','PAR',1,'2026-12-18 16:44:09'),
(665,'5000000009733','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','33','PAR',1,'2026-12-18 16:44:09'),
(666,'5000000009734','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','34','PAR',1,'2026-12-18 16:44:09'),
(667,'5000000009735','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','35','PAR',1,'2026-12-18 16:44:09'),
(668,'5000000009736','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','36','PAR',1,'2026-12-18 16:44:09'),
(669,'5000000009737','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','37','PAR',1,'2026-12-18 16:44:09'),
(670,'5000000009738','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','38','PAR',1,'2026-12-18 16:44:09'),
(671,'5000000009739','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','39','PAR',1,'2026-12-18 16:44:09'),
(672,'5000000009740','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','40','PAR',1,'2026-12-18 16:44:09'),
(673,'5000000009741','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','41','PAR',1,'2026-12-18 16:44:09'),
(674,'5000000009742','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','42','PAR',1,'2026-12-18 16:44:09'),
(675,'5000000009743','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','43','PAR',1,'2026-12-18 16:44:09'),
(676,'5000000009744','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','44','PAR',1,'2026-12-18 16:44:09'),
(677,'5000000009745','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','45','PAR',1,'2026-12-18 16:44:09'),
(678,'5000000009746','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','46','PAR',1,'2026-12-18 16:44:09'),
(679,'5000000009747','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','47','PAR',1,'2026-12-18 16:44:09'),
(680,'5000000009748','ACCSUESUEL6','SUELA REBOOK UNISEX NEGRO','48','PAR',1,'2026-12-18 16:44:09'),
(681,'5000000042538','ACPLLET015','PLANTILLA LETONIA DAMA 110','38','PAR',1,'2026-12-18 16:44:09'),
(682,'5000000014800','ACCOPLA110111','CORDON PLANO NEGRO 110','N/A','GURE',1,'2026-12-18 16:44:09'),
(683,'5000000027036','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','36','PAR',1,'2026-12-18 16:44:09'),
(684,'5000000027037','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','37','PAR',1,'2026-12-18 16:44:09'),
(685,'5000000027038','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','38','PAR',1,'2026-12-18 16:44:09'),
(686,'5000000027039','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','39','PAR',1,'2026-12-18 16:44:09'),
(687,'5000000027040','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','40','PAR',1,'2026-12-18 16:44:09'),
(688,'5000000027041','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','41','PAR',1,'2026-12-18 16:44:09'),
(689,'5000000027042','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','42','PAR',1,'2026-12-18 16:44:09'),
(690,'5000000027043','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','43','PAR',1,'2026-12-18 16:44:09'),
(691,'5000000027044','TEXTEXTILTELFITG932','CAPELLADA ELBRUS VERDE FITGO SG119','44','PAR',1,'2026-12-18 16:44:09'),
(692,'5000000042539','ACPLLET015','PLANTILLA LETONIA DAMA 110','39','PAR',1,'2026-12-18 16:44:09'),
(693,'5000000042540','ACPLLET015','PLANTILLA LETONIA DAMA 110','40','PAR',1,'2026-12-18 16:44:09'),
(694,'5000000042541','ACPLLET015','PLANTILLA LETONIA DAMA 110','41','PAR',1,'2026-12-18 16:44:09'),
(695,'5000000042542','ACPLLET015','PLANTILLA LETONIA DAMA 110','42','PAR',1,'2026-12-18 16:44:09'),
(696,'5000000042543','ACPLLET015','PLANTILLA LETONIA DAMA 110','43','PAR',1,'2026-12-18 16:44:09'),
(697,'5000000042544','ACPLLET015','PLANTILLA LETONIA DAMA 110','44','PAR',1,'2026-12-18 16:44:09'),
(698,'5000000042545','ACPLLET015','PLANTILLA LETONIA DAMA 110','45','PAR',1,'2026-12-18 16:44:09'),
(699,'5000000036900','ACPLMETA00006','PLANTILLA METALICA NO 6','N/A','PAR',1,'2026-12-18 16:44:09'),
(700,'5000000042634','ACPLRBK015','PLANTILLA RBK UNISEX 110','34','PAR',1,'2026-12-18 16:44:09'),
(701,'5000000027236','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','36','PAR',1,'2026-12-18 16:44:09'),
(702,'5000000027237','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','37','PAR',1,'2026-12-18 16:44:09'),
(703,'5000000027238','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','38','PAR',1,'2026-12-18 16:44:09'),
(704,'5000000027239','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','39','PAR',1,'2026-12-18 16:44:09'),
(705,'5000000027240','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','40','PAR',1,'2026-12-18 16:44:09'),
(706,'5000000027241','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','41','PAR',1,'2026-12-18 16:44:09'),
(707,'5000000027242','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','42','PAR',1,'2026-12-18 16:44:09'),
(708,'5000000027243','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','43','PAR',1,'2026-12-18 16:44:09'),
(709,'TEXTEXTILTELCOR932','TEXTEXTILTELCOR932','CAPELLADA ELBRUS VERDE CORDON SG119','44','PAR',1,'2026-12-18 16:44:09'),
(710,'5000000027336','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','36','PAR',1,'2026-12-18 16:44:09'),
(711,'5000000027337','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','37','PAR',1,'2026-12-18 16:44:09'),
(712,'5000000027338','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','38','PAR',1,'2026-12-18 16:44:09'),
(713,'5000000027339','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','39','PAR',1,'2026-12-18 16:44:09'),
(714,'5000000027340','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','40','PAR',1,'2026-12-18 16:44:09'),
(715,'5000000027341','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','41','PAR',1,'2026-12-18 16:44:09'),
(716,'5000000027342','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','42','PAR',1,'2026-12-18 16:44:09'),
(717,'5000000027343','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','43','PAR',1,'2026-12-18 16:44:09'),
(718,'5000000027344','TEXTEXTILTELCOR949','CAPELLADA ELBRUS AZUL CORDON SG119','44','PAR',1,'2026-12-18 16:44:09'),
(719,'5000000027436','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','36','PAR',1,'2026-12-18 16:44:09'),
(720,'5000000027437','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','37','PAR',1,'2026-12-18 16:44:09'),
(721,'5000000027438','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','38','PAR',1,'2026-12-18 16:44:09'),
(722,'5000000027439','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','39','PAR',1,'2026-12-18 16:44:09'),
(723,'5000000027440','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','40','PAR',1,'2026-12-18 16:44:09'),
(724,'5000000027441','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','41','PAR',1,'2026-12-18 16:44:09'),
(725,'5000000027442','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','42','PAR',1,'2026-12-18 16:44:09'),
(726,'5000000027443','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','43','PAR',1,'2026-12-18 16:44:09'),
(727,'5000000027444','TEXTEXTILTEN932','CAPELLADA TENIS ELBRUS VERDE SG120','44','PAR',1,'2026-12-18 16:44:09'),
(728,'5000000027536','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','36','PAR',1,'2026-12-18 16:44:09'),
(729,'5000000027537','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','37','PAR',1,'2026-12-18 16:44:09'),
(730,'5000000027538','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','38','PAR',1,'2026-12-18 16:44:09'),
(731,'5000000027539','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','39','PAR',1,'2026-12-18 16:44:09'),
(732,'5000000027540','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','40','PAR',1,'2026-12-18 16:44:09'),
(733,'5000000027541','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','41','PAR',1,'2026-12-18 16:44:09'),
(734,'5000000027542','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','42','PAR',1,'2026-12-18 16:44:09'),
(735,'5000000027543','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','43','PAR',1,'2026-12-18 16:44:09'),
(736,'5000000027544','TEXTEXTILTEN949','CAPELLADA TENIS ELBRUS AZUL SG120','44','PAR',1,'2026-12-18 16:44:09'),
(737,'5000000042635','ACPLRBK015','PLANTILLA RBK UNISEX 110','35','PAR',1,'2026-12-18 16:44:09'),
(738,'5000000014900','QUIPEGANTESPU02','PRIMER PU GRASO STX','N/A','GALON',1,'2026-12-18 16:44:09'),
(739,'5000000042636','ACPLRBK015','PLANTILLA RBK UNISEX 110','36','PAR',1,'2026-12-18 16:44:09'),
(740,'5000000028600','TETEXOD18130','ODENA CON LAMBRILLA','N/A','UND',1,'2026-12-18 16:44:09'),
(741,'5000000028700','ACSTEX4M18006','HILADILLA NEGRA 4 mm','N/A','MT',1,'2026-12-18 16:44:09'),
(742,'5000000032100','ACELÁST50006','ELASTICO NEGRO 5 cm','N/A','MT',1,'2026-12-18 16:44:09'),
(743,'5000000032200','ACCINT1500502','CINTA REFUERZO 1.5 cm GLASS FIBRA DE VID','N/A','MT',1,'2026-12-18 16:44:09'),
(744,'5000000042637','ACPLRBK015','PLANTILLA RBK UNISEX 110','37','PAR',1,'2026-12-18 16:44:09'),
(745,'5000000042400','ACMARSINTEXTE','MARQUILLA TERMOFUSIONABLE SINTETICO- PVC','N/A','UND',1,'2026-12-18 16:44:09'),
(746,'5000000032300','EMCAJINUE11','CAJA INDIVIDUAL FUELLE','N/A','UND',1,'2026-12-18 16:44:09'),
(747,'5000000013100','ACCPUNTERASF51','TERMOPLASTICO ECOFORMA BR F 51','N/A','UND',1,'2026-12-18 16:44:09'),
(748,'5000000013200','ACCPUNTERASBR70','TERMOPLASTICA ECOFORMA BR D 70/06','N/A','UND',1,'2026-12-18 16:44:09'),
(749,'5000000013300','ACCACCESORIO11013','CAMBRION 110-13','N/A','PAR',1,'2026-12-18 16:44:09'),
(750,'ACPLAST015','ACPLAST015','PLANTILLA ASTON CABALLERO 110','34','PAR',1,'2026-12-18 16:44:09'),
(751,'5000000013435','ACPLAST015','PLANTILLA ASTON CABALLERO 110','35','PAR',1,'2026-12-18 16:44:09'),
(752,'5000000013436','ACPLAST015','PLANTILLA ASTON CABALLERO 110','36','PAR',1,'2026-12-18 16:44:09'),
(753,'5000000013437','ACPLAST015','PLANTILLA ASTON CABALLERO 110','37','PAR',1,'2026-12-18 16:44:09'),
(754,'5000000013438','ACPLAST015','PLANTILLA ASTON CABALLERO 110','38','PAR',1,'2026-12-18 16:44:09'),
(755,'5000000013439','ACPLAST015','PLANTILLA ASTON CABALLERO 110','39','PAR',1,'2026-12-18 16:44:09'),
(756,'5000000013440','ACPLAST015','PLANTILLA ASTON CABALLERO 110','40','PAR',1,'2026-12-18 16:44:09'),
(757,'5000000013441','ACPLAST015','PLANTILLA ASTON CABALLERO 110','41','PAR',1,'2026-12-18 16:44:09'),
(758,'5000000013442','ACPLAST015','PLANTILLA ASTON CABALLERO 110','42','PAR',1,'2026-12-18 16:44:09'),
(759,'5000000013443','ACPLAST015','PLANTILLA ASTON CABALLERO 110','43','PAR',1,'2026-12-18 16:44:09'),
(760,'5000000013444','ACPLAST015','PLANTILLA ASTON CABALLERO 110','44','PAR',1,'2026-12-18 16:44:09'),
(761,'5000000013445','ACPLAST015','PLANTILLA ASTON CABALLERO 110','45','PAR',1,'2026-12-18 16:44:09'),
(762,'5000000013534','ACPLGAL015','PLANTILLA GALICIA DAMA 110','34','PAR',1,'2026-12-18 16:44:09'),
(763,'5000000013535','ACPLGAL015','PLANTILLA GALICIA DAMA 110','35','PAR',1,'2026-12-18 16:44:09'),
(764,'5000000013536','ACPLGAL015','PLANTILLA GALICIA DAMA 110','36','PAR',1,'2026-12-18 16:44:09'),
(765,'5000000013537','ACPLGAL015','PLANTILLA GALICIA DAMA 110','37','PAR',1,'2026-12-18 16:44:09'),
(766,'5000000013538','ACPLGAL015','PLANTILLA GALICIA DAMA 110','38','PAR',1,'2026-12-18 16:44:09'),
(767,'5000000013539','ACPLGAL015','PLANTILLA GALICIA DAMA 110','39','PAR',1,'2026-12-18 16:44:09'),
(768,'5000000013540','ACPLGAL015','PLANTILLA GALICIA DAMA 110','40','PAR',1,'2026-12-18 16:44:09'),
(769,'5000000013541','ACPLGAL015','PLANTILLA GALICIA DAMA 110','41','PAR',1,'2026-12-18 16:44:09'),
(770,'5000000013542','ACPLGAL015','PLANTILLA GALICIA DAMA 110','42','PAR',1,'2026-12-18 16:44:09'),
(771,'5000000013543','ACPLGAL015','PLANTILLA GALICIA DAMA 110','43','PAR',1,'2026-12-18 16:44:09'),
(772,'5000000013544','ACPLGAL015','PLANTILLA GALICIA DAMA 110','44','PAR',1,'2026-12-18 16:44:09'),
(773,'5000000013545','ACPLGAL015','PLANTILLA GALICIA DAMA 110','45','PAR',1,'2026-12-18 16:44:09'),
(774,'5000000042638','ACPLRBK015','PLANTILLA RBK UNISEX 110','38','PAR',1,'2026-12-18 16:44:09'),
(775,'5000000042639','ACPLRBK015','PLANTILLA RBK UNISEX 110','39','PAR',1,'2026-12-18 16:44:09'),
(776,'5000000042640','ACPLRBK015','PLANTILLA RBK UNISEX 110','40','PAR',1,'2026-12-18 16:44:09'),
(777,'5000000042641','ACPLRBK015','PLANTILLA RBK UNISEX 110','41','PAR',1,'2026-12-18 16:44:09'),
(778,'5000000042642','ACPLRBK015','PLANTILLA RBK UNISEX 110','42','PAR',1,'2026-12-18 16:44:09'),
(779,'5000000042643','ACPLRBK015','PLANTILLA RBK UNISEX 110','43','PAR',1,'2026-12-18 16:44:09'),
(780,'5000000042644','ACPLRBK015','PLANTILLA RBK UNISEX 110','44','PAR',1,'2026-12-18 16:44:09'),
(781,'5000000042645','ACPLRBK015','PLANTILLA RBK UNISEX 110','45','PAR',1,'2026-12-18 16:44:09'),
(782,'5000000041734','PLANTILLAKV','PLANTILLAKV','34','PAR',1,'2026-12-18 16:44:09'),
(783,'5000000041735','PLANTILLAKV','PLANTILLAKV','35','PAR',1,'2026-12-18 16:44:09'),
(784,'5000000041736','PLANTILLAKV','PLANTILLAKV','36','PAR',1,'2026-12-18 16:44:09'),
(785,'5000000041737','PLANTILLAKV','PLANTILLAKV','37','PAR',1,'2026-12-18 16:44:09'),
(786,'5000000041738','PLANTILLAKV','PLANTILLAKV','38','PAR',1,'2026-12-18 16:44:09'),
(787,'5000000041739','PLANTILLAKV','PLANTILLAKV','39','PAR',1,'2026-12-18 16:44:09'),
(788,'5000000041740','PLANTILLAKV','PLANTILLAKV','40','PAR',1,'2026-12-18 16:44:09'),
(789,'5000000041741','PLANTILLAKV','PLANTILLAKV','41','PAR',1,'2026-12-18 16:44:09'),
(790,'5000000041742','PLANTILLAKV','PLANTILLAKV','42','PAR',1,'2026-12-18 16:44:09'),
(791,'5000000041743','PLANTILLAKV','PLANTILLAKV','43','PAR',1,'2026-12-18 16:44:09'),
(792,'5000000041744','PLANTILLAKV','PLANTILLAKV','44','PAR',1,'2026-12-18 16:44:09'),
(793,'5000000041745','PLANTILLAKV','PLANTILLAKV','45','PAR',1,'2026-12-18 16:44:09'),
(794,'5000000041746','PLANTILLAKV','PLANTILLAKV','46','PAR',1,'2026-12-18 16:44:09'),
(795,'5000000041747','PLANTILLAKV','PLANTILLAKV','47','PAR',1,'2026-12-18 16:44:09'),
(796,'5000000041748','PLANTILLAKV','PLANTILLAKV','48','PAR',1,'2026-12-18 16:44:09'),
(797,'5000000001300','QUIPEGANTESPU01','PU GRASO STX','N/A','GALON',1,'2026-12-18 16:44:09'),
(798,'5000000038500','ACPCPUNPLA104343','PUNTERA PLASTICA NO 10 FB 4343','N/A','PAR',1,'2026-12-18 16:44:09'),
(799,'5000000001100','ACPCPUNPLA073438','PUNTERA PLASTICA NO 7 FB 3438','N/A','PAR',1,'2026-12-18 16:44:09'),
(800,'5000000009900','QUIMATEINYES39','POLIOL HDR S39','N/A','KG',1,'2026-12-18 16:44:09'),
(801,'5000000010000','QUIMATEINYE13','ISOCIANATO INS13','N/A','KG',1,'2026-12-18 16:44:09'),
(802,'5000000021900','ACENENCCOR007','CORDON NEGRO REDONDO TUBOTEX 100','N/A','GURE',1,'2026-12-18 16:44:09'),
(803,'5000000038400','ACPCPUNPLA083940','PUNTERA PLASTICA NO 8 FB 3940','N/A','PAR',1,'2026-12-18 16:44:09'),
(804,'5000000045100','TEXTEXTCART2','CARTON PIEDRA N2','N/A','UND',1,'2026-12-18 16:44:09'),
(805,'5000000045200','TESINTESTR602','HILO STROBEL CEMENTADO Terlenka # 15','N/A','UND',1,'2026-12-18 16:44:09'),
(806,'5000000045300','QUIMATEINYE355','POLIOL ELAPOL V355/112','N/A','KG',1,'2026-12-18 16:44:09'),
(807,'5000000045400','QUIMATEINYE180','ISOCIANATO 180L10','N/A','KG',1,'2026-12-18 16:44:09'),
(808,'5000000045500','QUÍMATEINYE55','ADITIVO ELACAT VR55/100','N/A','KG',1,'2026-12-18 16:44:09'),
(809,'5000000045600','ACCELAST1000006','ELASTICO 100 MM NEGRO','N/A','MT',1,'2026-12-18 16:44:09'),
(810,'5000000045700','QUIMATECEME40','LIMPIADOR VZ-40','N/A','GALON',1,'2026-12-18 16:44:09'),
(811,'5000000027700','ACPCPUNPLA094142','PUNTERA PLASTICA NO 9 FB 4142','N/A','PAR',1,'2026-12-18 16:44:09'),
(812,'5000000041300','EP03905607','PUNTERA VISITANTE','N/A','PAR',1,'2026-12-18 16:44:09'),
(813,'5000000045937','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','37','PAR',1,'2026-12-18 16:44:09'),
(814,'5000000045938','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','38','PAR',1,'2026-12-18 16:44:09'),
(815,'5000000045939','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','39','PAR',1,'2026-12-18 16:44:09'),
(816,'5000000045940','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','40','PAR',1,'2026-12-18 16:44:09'),
(817,'5000000045941','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','41','PAR',1,'2026-12-18 16:44:09'),
(818,'5000000045942','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','42','PAR',1,'2026-12-18 16:44:09'),
(819,'5000000045943','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','43','PAR',1,'2026-12-18 16:44:09'),
(820,'5000000045944','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','44','PAR',1,'2026-12-18 16:44:09'),
(821,'5000000045945','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','45','PAR',1,'2026-12-18 16:44:09'),
(822,'5000000045946','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','46','PAR',1,'2026-12-18 16:44:09'),
(823,'5000000045934','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','34','PAR',1,'2026-12-18 16:44:09'),
(824,'5000000045935','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','35','PAR',1,'2026-12-18 16:44:09'),
(825,'5000000045936','ACCSUESUEL103','SUELA CAUCHO CENTAURO CAFE','36','PAR',1,'2026-12-18 16:44:09'),
(826,'5000000046334','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','34','PAR',1,'2026-12-18 16:44:09'),
(827,'5000000046335','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','35','PAR',1,'2026-12-18 16:44:09'),
(828,'5000000046336','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','36','PAR',1,'2026-12-18 16:44:09'),
(829,'5000000046337','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','37','PAR',1,'2026-12-18 16:44:09'),
(830,'5000000046338','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','38','PAR',1,'2026-12-18 16:44:09'),
(831,'5000000046339','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','39','PAR',1,'2026-12-18 16:44:09'),
(832,'5000000046340','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','40','PAR',1,'2026-12-18 16:44:09'),
(833,'5000000046341','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','41','PAR',1,'2026-12-18 16:44:09'),
(834,'5000000046342','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','42','PAR',1,'2026-12-18 16:44:09'),
(835,'5000000046343','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','43','PAR',1,'2026-12-18 16:44:09'),
(836,'5000000046344','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','44','PAR',1,'2026-12-18 16:44:09'),
(837,'5000000046345','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','45','PAR',1,'2026-12-18 16:44:09'),
(838,'5000000046346','ACCSUESUEL118','SUELA CAUCHO CENTAURO CREPE','46','PAR',1,'2026-12-18 16:44:09'),
(839,'5000000046034','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','34','PAR',1,'2026-12-18 16:44:09'),
(840,'5000000046035','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','35','PAR',1,'2026-12-18 16:44:09'),
(841,'5000000046036','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','36','PAR',1,'2026-12-18 16:44:09'),
(842,'5000000046037','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','37','PAR',1,'2026-12-18 16:44:09'),
(843,'5000000046038','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','38','PAR',1,'2026-12-18 16:44:09'),
(844,'5000000046039','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','39','PAR',1,'2026-12-18 16:44:09'),
(845,'5000000046040','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','40','PAR',1,'2026-12-18 16:44:09'),
(846,'5000000046041','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','41','PAR',1,'2026-12-18 16:44:09'),
(847,'5000000046042','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','42','PAR',1,'2026-12-18 16:44:09'),
(848,'5000000046043','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','43','PAR',1,'2026-12-18 16:44:09'),
(849,'5000000046044','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','44','PAR',1,'2026-12-18 16:44:09'),
(850,'5000000046045','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','45','PAR',1,'2026-12-18 16:44:09'),
(851,'5000000046046','ACCSUESUEL108','SUELA CAUCHO TERRANOVA NEGRA','46','PAR',1,'2026-12-18 16:44:09'),
(852,'5000000046200','TEFORRO501','TELA OVEJERA BLANCA (PELUCHIN)','N/A','MT',1,'2026-12-18 16:44:09');
/*!40000 ALTER TABLE `invprod_catalogo_mp` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(5,'Materia Prima DIC 2026','MATERIA_PRIMA','ABIERTO',NULL,1,'2026-12-15 15:41:32'),
(6,'Pruebas','MATERIA_PRIMA','ABIERTO',NULL,1,'2026-12-21 14:19:32');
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
  `descripcion` varchar(200) DEFAULT NULL COMMENT 'Solo Materia Prima',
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
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_lectura`
--

LOCK TABLES `invprod_lectura` WRITE;
/*!40000 ALTER TABLE `invprod_lectura` DISABLE KEYS */;
INSERT INTO `invprod_lectura` VALUES
(1,'e56aa7ee-7ca8-43a2-8e49-1715b6145039',9,13,1,'CI072001047','701','CI0720010069P',NULL,'47',1.000,1,'2026-12-04 19:40:09'),
(2,'c8d80c42-1458-4428-854a-d8d94c19d4b8',9,13,1,'CI072001047','701','CI0720010069P',NULL,'47',1.000,1,'2026-12-04 19:48:29'),
(3,'a2515503-4e33-42ec-bd65-25cb9adbddcf',9,13,1,'CI0307011072','','',NULL,'72',1.000,1,'2026-12-04 19:48:51'),
(4,'4e2c7080-e9f1-4426-9ed5-a396ecf83e64',9,13,1,'CI0307011072','','',NULL,'72',-1.000,1,'2026-12-04 19:49:28'),
(5,'b9e77d07-8369-48bf-bf5a-7d583f1290ba',9,13,1,'CI0307011072','795','CI0307011070U',NULL,'72',1.000,1,'2026-12-04 19:49:28'),
(6,'bd064596-5f42-45e6-9f86-fbc259880251',16,13,1,'CI072001047','701','N/A',NULL,'47',1.000,1,'2026-12-04 19:49:44'),
(7,'0e6405ca-fd6c-4d7a-9de4-7b073fda325f',18,15,1,'CI072001038','','',NULL,'38',1.000,NULL,'2026-12-09 13:05:30'),
(8,'523cb9ea-ff95-47fe-8c80-a7ab98997907',18,15,1,'CI072001038','','',NULL,'38',-1.000,NULL,'2026-12-09 13:05:36'),
(9,'0435d483-151f-4d59-8c90-45c5584e3482',18,15,1,'CI072001038','703','CI0720010070P',NULL,'38',1.000,NULL,'2026-12-09 13:05:36'),
(10,'6a85a77e-4f5b-4f0b-b7fc-afe607a90ce1',25,15,1,'CI072001038','701','N/A',NULL,'38',1.000,NULL,'2026-12-09 13:42:31'),
(11,'ec0cb1fa-e425-42d1-ad1f-e1e357d1e074',25,15,1,'CI072001038','701','N/A',NULL,'38',1.000,NULL,'2026-12-09 13:42:33'),
(12,'efe3ab52-c876-4469-a30c-4526ab64290f',25,15,1,'CI072001038','701','N/A',NULL,'38',1.000,NULL,'2026-12-09 13:42:33'),
(13,'36f2c914-63ff-4b19-9240-ed19d57275ad',25,15,1,'CI072001038','701','N/A',NULL,'38',1.000,NULL,'2026-12-09 13:42:33'),
(14,'f5346c5d-6866-4618-a644-e27a62db86d0',25,15,1,'CI072001038','701','N/A',NULL,'38',1.000,NULL,'2026-12-09 13:42:34'),
(15,'54686465-18b8-48e7-97d4-8eb37e5bfe7d',25,15,1,'CI072001034','701','N/A',NULL,'34',1.000,NULL,'2026-12-09 13:42:36'),
(16,'9a013f1d-ba37-49a2-b2b4-7463c9cb8f68',9,13,1,'CI0307011072','795','CI0307011070U',NULL,'72',-1.000,NULL,'2026-12-09 14:13:47'),
(17,'30eb5511-c469-4de7-9df8-92a87a7d9554',9,13,1,'CI0307011072','703','CI0720010070P',NULL,'72',1.000,NULL,'2026-12-09 14:13:47'),
(18,'e0bc784f-5009-4f85-8d5e-dd6cd9a6ac33',18,15,1,'CI072001038','703','CI0720010070P',NULL,'38',-1.000,1,'2026-12-10 16:52:30'),
(19,'f727ba7e-cf47-4f47-b07f-60cb9c41b181',18,15,1,'CI072001038','765','CI0720010130P',NULL,'38',1.000,1,'2026-12-10 16:52:30'),
(20,'01508227-4f52-4a33-9be6-35722c445535',18,15,1,'CI072001038','765','CI0720010130P',NULL,'38',-1.000,1,'2026-12-10 16:52:44'),
(21,'093a6605-ede1-4cbc-9e64-c01d396bf46d',18,15,1,'CI072001038','764','CI0720010110P',NULL,'38',1.000,1,'2026-12-10 16:52:44'),
(22,'8e3cd0d3-c46a-4cb7-813c-9b1dcf600df9',18,15,1,'CI072001038','764','CI0720010110P',NULL,'38',-1.000,1,'2026-12-10 16:52:50'),
(23,'2ea4b1a0-780f-455a-8c5d-9f0beb796416',18,15,1,'CI072001038','711','CI0720010074P',NULL,'38',1.000,1,'2026-12-10 16:52:50'),
(24,'71bdbc82-2bb0-41c5-9c2b-30bd08016e57',18,15,1,'CI072001038','711','CI0720010074P',NULL,'38',-1.000,1,'2026-12-10 16:52:55'),
(25,'1db040a5-6cc2-4be8-8346-879a300c5de2',18,15,1,'CI072001038','710','CI0720010071P',NULL,'38',1.000,1,'2026-12-10 16:52:55'),
(26,'fb561dd7-3479-4e84-a029-45ee656cdea7',18,15,1,'CI072001038','710','CI0720010071P',NULL,'38',-1.000,1,'2026-12-10 16:53:00'),
(27,'53d7551d-06a1-487c-adbc-e2dc099176ba',18,15,1,'CI072001038','708','CI0720010084P',NULL,'38',1.000,1,'2026-12-10 16:53:00'),
(28,'bbbe917f-88f3-4afb-b17d-6fccbc885e13',18,15,1,'CI072001038','708','CI0720010084P',NULL,'38',-1.000,1,'2026-12-10 16:53:08'),
(29,'4e2343ec-7127-435e-a772-7dc2ba0d5e33',18,15,1,'CI072001038','707','CI0720010081P',NULL,'38',1.000,1,'2026-12-10 16:53:08'),
(30,'5c9d4f9b-fcd0-4235-9541-dd511eb27b61',18,15,1,'CI072001038','707','CI0720010081P',NULL,'38',-1.000,1,'2026-12-10 16:53:15'),
(31,'aa4f1fa2-2c1f-40ef-8cd1-8b74b60516ef',18,15,1,'CI072001038','704','CI0720010073P',NULL,'38',1.000,1,'2026-12-10 16:53:15'),
(32,'25370a50-d6c8-4613-8aaa-5d60c27d66e0',18,15,1,'CI072001038','704','CI0720010073P',NULL,'38',-1.000,1,'2026-12-10 16:53:27'),
(33,'8cda3c1a-a1fb-428f-814a-42114339e58c',18,15,1,'CI072001038','702','CI0720010077P',NULL,'38',1.000,1,'2026-12-10 16:53:27'),
(34,'376e7e59-980a-4377-b968-296e5aedaab8',18,15,1,'CI072001038','702','CI0720010077P',NULL,'38',-1.000,1,'2026-12-10 16:53:40'),
(35,'c25b62e5-5db2-4d97-9c09-47c9e5d1ee86',18,15,1,'CI072001038','701','CI0720010069P',NULL,'38',1.000,1,'2026-12-10 16:53:40'),
(36,'21ff332d-b457-40cf-b849-d9be13efcc11',18,15,1,'CI072001033','','',NULL,'33',1.000,1,'2026-12-10 16:54:06'),
(37,'dfdd6a03-16a0-4268-a63d-1fc44dc4b018',18,15,1,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:16:36'),
(38,'fad19fa2-ddf8-4388-bffe-4e562e5aad43',9,13,1,'CI072001047','701','CI0720010069P',NULL,'47',1.000,NULL,'2026-12-15 14:16:51'),
(39,'8293812a-a9b1-446c-85bd-ac4a43d8cc6d',9,13,1,'CI072001047','701','CI0720010069P',NULL,'47',1.000,NULL,'2026-12-15 14:16:52'),
(40,'07b275b8-3566-44f4-bb32-71ed2029f8e0',9,13,1,'CI072001047','701','CI0720010069P',NULL,'47',1.000,NULL,'2026-12-15 14:16:55'),
(41,'4d636fdb-105d-4612-a769-cd7a44a63233',18,15,1,'CI072001047','','',NULL,'47',-1.000,NULL,'2026-12-15 14:17:28'),
(42,'1d2d2594-d01d-4ee9-8ab7-0267ee979499',18,15,1,'CI072001047','701','CI0720010069P',NULL,'47',1.000,NULL,'2026-12-15 14:17:28'),
(43,'f69253a9-fce5-4a82-b738-608884249c30',18,15,1,'CI072001033','','',NULL,'33',-1.000,NULL,'2026-12-15 14:17:35'),
(44,'c37a3bcd-6116-49ec-8d57-01e94f50192d',18,15,1,'CI072001033','701','CI0720010069P',NULL,'33',1.000,NULL,'2026-12-15 14:17:35'),
(45,'45a1c71c-53df-4f22-abf2-4da0a208e5e4',18,16,2,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:18:17'),
(46,'30f140cb-c022-4b08-9596-7c5e33c8c847',18,16,2,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:18:18'),
(47,'27e35330-3274-4547-9d50-325ec386f78f',18,16,2,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:18:18'),
(48,'c2f26373-5fe7-42bb-a967-1cf6f64382e4',18,16,2,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:18:19'),
(49,'ed2ed873-dbb7-4a1a-b8b7-d137bdfcaeae',18,16,2,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:18:20'),
(50,'7c84e7ba-8d04-4340-828a-1923c7e44a21',18,16,2,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:18:21'),
(51,'2f95393f-1288-49e4-904d-54efc6400157',18,16,2,'CI072001047','','',NULL,'47',1.000,NULL,'2026-12-15 14:18:21'),
(52,'99c6e82b-b66a-47c9-9a5d-7584ebf0e587',18,16,2,'CI072001047','','',NULL,'47',-7.000,NULL,'2026-12-15 14:18:26'),
(53,'1c3b5c1f-11e4-4009-b61d-10b02734a166',18,16,2,'CI072001047','701','CI0720010069P',NULL,'47',7.000,NULL,'2026-12-15 14:18:26'),
(54,'20ab3aee-51d7-40e3-9920-ddd2decb9178',18,16,2,'CI072001034','','',NULL,'34',1.000,NULL,'2026-12-15 14:18:39'),
(55,'d1b71c14-b758-4c4e-ac91-8b104908a91a',18,16,2,'CI072001037','','',NULL,'37',1.000,NULL,'2026-12-15 14:18:45'),
(56,'01b888dd-b170-49b0-95a6-cd2092c51013',18,16,2,'CI072001037','','',NULL,'37',-1.000,NULL,'2026-12-15 14:18:50'),
(57,'aea28b69-2525-4ab3-b22f-ac96845d0ce8',18,16,2,'CI072001037','701','CI0720010069P',NULL,'37',1.000,NULL,'2026-12-15 14:18:50'),
(58,'389b65c9-e2c2-4a68-8c9e-ec39fceef941',18,16,2,'CI072001034','','',NULL,'34',-1.000,NULL,'2026-12-15 14:18:57'),
(59,'e67c88f7-3ffc-4691-8628-6bc4208e0dc6',18,16,2,'CI072001034','701','CI0720010069P',NULL,'34',1.000,NULL,'2026-12-15 14:18:57'),
(60,'e30be0dc-7f43-4477-a80f-856e8ea9d165',34,51,1,'5000000000100','UND','EMCAJIN241016','CAJA ESCOLAR PEQUEÑA','N/A',500.000,NULL,'2026-12-18 16:45:03'),
(61,'1208c8df-f135-406b-b1d3-50d8d6d17200',34,51,1,'5000000000100','UND','EMCAJIN241016','CAJA ESCOLAR PEQUEÑA','N/A',100.000,NULL,'2026-12-18 16:49:51'),
(62,'ebd0e298-e4e0-42f3-9a06-17498c2550f8',34,51,1,'5000000000337','PAR','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','37',23.000,NULL,'2026-12-18 16:50:11'),
(63,'109bf809-399b-4ffb-90d6-f46900a4f109',34,51,1,'5000000000300','N/A','N/A','N/A','N/A',234.000,NULL,'2026-12-18 16:50:32'),
(64,'f1fe4679-1922-4841-905f-6446a6970a56',34,51,1,'5000000000300','N/A','N/A','N/A','N/A',30.000,NULL,'2026-12-18 16:59:31'),
(65,'d8024970-6fa7-44fd-9627-4f25dd74acdf',34,51,1,'5000000000200','UND','EMCAJMA271016','CAJA ESCOLAR GRANDE','N/A',34.000,NULL,'2026-12-18 16:59:44'),
(66,'3fbd26fb-547c-42f5-8590-ca9909ee263e',34,52,2,'5000000000100','UND','EMCAJIN241016','CAJA ESCOLAR PEQUEÑA','N/A',500.000,NULL,'2026-12-18 17:03:18'),
(67,'c34e8438-9fb0-436c-b95c-b17007f0951f',34,52,2,'5000000000200','UND','EMCAJMA271016','CAJA ESCOLAR GRANDE','N/A',34.000,NULL,'2026-12-18 17:03:29'),
(68,'cc930b00-5530-40ec-a73e-ad4534c75704',34,52,2,'5000000000300','N/A','N/A','N/A','N/A',234.000,NULL,'2026-12-18 17:03:47'),
(69,'4c223e6d-91ff-4369-93a3-0722519e7350',34,52,2,'5000000000337','PAR','ACPLCONDAM006','PLANTILLA CONFORT DAMA NEGRA','37',23.000,NULL,'2026-12-18 17:04:03'),
(70,'256ad150-a7be-4cc3-952f-ee3a79df53e6',35,52,1,'5000000000200','UND','EMCAJMA271016','CAJA ESCOLAR GRANDE','N/A',36.000,NULL,'2026-12-18 19:27:55'),
(71,'bbd1bc85-7bb8-48d5-8bb4-c02fc3fdaeb0',35,52,1,'5000000000800','N/A','N/A','N/A','N/A',2.000,NULL,'2026-12-18 19:33:43'),
(72,'2c073bd0-24d7-4cda-9317-e162e40ff76d',26,27,1,'CI072101036','','',NULL,'36',1.000,NULL,'2026-12-22 16:20:48'),
(73,'68eb7edf-ac58-452c-9740-bffe1b0f121a',26,27,1,'CI072101036','','',NULL,'36',-1.000,NULL,'2026-12-22 16:20:53'),
(74,'30c58ded-50c3-4cf7-a2b0-22ab078a3f81',26,27,1,'CI072101036','444','CI0701010042P',NULL,'45',1.000,NULL,'2026-12-22 16:20:53'),
(75,'7ab3e9e7-58f0-4135-a90b-aa75b5aee153',26,27,1,'CI072101036','444','CI0701010042P',NULL,'45',1.000,NULL,'2026-12-22 16:24:51'),
(76,'75383560-e774-4583-9a23-d39e5bc6ea25',26,27,1,'CV010001640','','',NULL,'40',1.000,NULL,'2026-12-22 16:26:08'),
(77,'605c7f3a-1a03-441c-b681-852cf3d6fa7b',26,27,1,'CV010001640','','',NULL,'40',-1.000,NULL,'2026-12-22 16:26:15'),
(78,'1fa74aac-5c67-41f0-8c33-fc1a2b844f32',26,27,1,'CV010001640','103','CV0100016040P',NULL,'40',1.000,NULL,'2026-12-22 16:26:15'),
(79,'241ce53d-fb89-48e4-828f-e65c8660104a',42,27,1,'CI072101036','444','N/A',NULL,'36',1.000,NULL,'2026-12-22 16:27:21');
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
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(59,5,'Pareja 9'),
(63,6,'Pareja 1'),
(72,6,'Pareja 10'),
(73,6,'Pareja 11'),
(74,6,'Pareja 12'),
(64,6,'Pareja 2'),
(65,6,'Pareja 3'),
(66,6,'Pareja 4'),
(67,6,'Pareja 5'),
(68,6,'Pareja 6'),
(69,6,'Pareja 7'),
(70,6,'Pareja 8'),
(71,6,'Pareja 9');
/*!40000 ALTER TABLE `invprod_pareja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_producto_mp`
--

DROP TABLE IF EXISTS `invprod_producto_mp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_producto_mp` (
  `id_inventario` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `referencia` varchar(150) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL COMMENT 'vacio: captura sin credenciales',
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_inventario`,`codigo`),
  CONSTRAINT `invprod_producto_mp_ibfk_1` FOREIGN KEY (`id_inventario`) REFERENCES `invprod_inventario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_producto_mp`
--

LOCK TABLES `invprod_producto_mp` WRITE;
/*!40000 ALTER TABLE `invprod_producto_mp` DISABLE KEYS */;
INSERT INTO `invprod_producto_mp` VALUES
(5,'5000000000300','PRUEBAS','PRUBAS',NULL,'2026-12-18 16:59:31'),
(5,'5000000000800',NULL,'HJKVIK',NULL,'2026-12-18 19:33:52');
/*!40000 ALTER TABLE `invprod_producto_mp` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(4,18,1,'[{\"codigo\":\"CI072001033\",\"sku\":\"701\",\"talla\":\"33\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001038\",\"sku\":\"701\",\"talla\":\"38\",\"c1\":1,\"c2\":0,\"diferencia\":-1,\"causa\":\"SOLO_CONTEO_1\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001047\",\"sku\":\"701\",\"talla\":\"47\",\"c1\":1,\"c2\":7,\"diferencia\":6,\"causa\":\"CANTIDAD\",\"reconteos\":[7],\"final\":7},{\"codigo\":\"CI072001034\",\"sku\":\"701\",\"talla\":\"34\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1},{\"codigo\":\"CI072001037\",\"sku\":\"701\",\"talla\":\"37\",\"c1\":0,\"c2\":1,\"diferencia\":1,\"causa\":\"SOLO_CONTEO_2\",\"reconteos\":[1],\"final\":1}]',1,'2026-12-15 14:19:34'),
(5,34,0,'[{\"codigo\":\"5000000000200\",\"sku\":\"UND\",\"talla\":\"N/A\",\"c1\":34,\"c2\":34,\"diferencia\":0,\"causa\":null,\"reconteos\":[],\"final\":34},{\"codigo\":\"5000000000337\",\"sku\":\"PAR\",\"talla\":\"37\",\"c1\":23,\"c2\":23,\"diferencia\":0,\"causa\":null,\"reconteos\":[],\"final\":23},{\"codigo\":\"5000000000100\",\"sku\":\"UND\",\"talla\":\"N/A\",\"c1\":600,\"c2\":500,\"diferencia\":-100,\"causa\":\"CANTIDAD\",\"reconteos\":[],\"final\":null},{\"codigo\":\"5000000000300\",\"sku\":\"N/A\",\"talla\":\"N/A\",\"c1\":264,\"c2\":234,\"diferencia\":-30,\"causa\":\"CANTIDAD\",\"reconteos\":[],\"final\":null}]',1,'2026-12-18 17:04:16'),
(6,34,1,'[{\"codigo\":\"5000000000200\",\"sku\":\"UND\",\"talla\":\"N/A\",\"c1\":34,\"c2\":34,\"diferencia\":0,\"causa\":null,\"reconteos\":[],\"final\":34},{\"codigo\":\"5000000000337\",\"sku\":\"PAR\",\"talla\":\"37\",\"c1\":23,\"c2\":23,\"diferencia\":0,\"causa\":null,\"reconteos\":[],\"final\":23},{\"codigo\":\"5000000000100\",\"sku\":\"UND\",\"talla\":\"N/A\",\"c1\":600,\"c2\":500,\"diferencia\":-100,\"causa\":\"CANTIDAD\",\"reconteos\":[500],\"final\":500},{\"codigo\":\"5000000000300\",\"sku\":\"N/A\",\"talla\":\"N/A\",\"c1\":264,\"c2\":234,\"diferencia\":-30,\"causa\":\"CANTIDAD\",\"reconteos\":[264],\"final\":264}]',1,'2026-12-18 17:04:48');
/*!40000 ALTER TABLE `invprod_resultado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invprod_um`
--

DROP TABLE IF EXISTS `invprod_um`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `invprod_um` (
  `id_inventario` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `um` varchar(20) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL COMMENT 'vacio: captura sin credenciales',
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_inventario`,`codigo`),
  CONSTRAINT `invprod_um_ibfk_1` FOREIGN KEY (`id_inventario`) REFERENCES `invprod_inventario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invprod_um`
--

LOCK TABLES `invprod_um` WRITE;
/*!40000 ALTER TABLE `invprod_um` DISABLE KEYS */;
/*!40000 ALTER TABLE `invprod_um` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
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
(33,4,'TERMINADA 4','TERMINADA','Pendiente de conteos',0,0),
(34,5,'A1','NORMAL','Validado correctamente',1,0),
(35,5,'A2','NORMAL','Pendiente de conteos',0,0),
(36,5,'A3','NORMAL','Pendiente de conteos',0,0),
(37,5,'A4','NORMAL','Pendiente de conteos',0,0),
(38,6,'A1','NORMAL','Pendiente de conteos',0,0),
(39,6,'A2','NORMAL','Pendiente de conteos',0,0),
(40,6,'A3','NORMAL','Pendiente de conteos',0,0),
(41,6,'A4','NORMAL','Pendiente de conteos',0,0),
(42,3,'montaje','NORMAL','Pendiente de conteos',0,0);
/*!40000 ALTER TABLE `invprod_zona` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimientos`
--

DROP TABLE IF EXISTS `movimientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimientos` (
  `id_movimiento` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) NOT NULL,
  `id_bodega_origen` int(11) DEFAULT NULL,
  `id_bodega_destino` int(11) DEFAULT NULL,
  `id_usuario_responsable` int(11) NOT NULL,
  `fecha_movimiento` timestamp NOT NULL DEFAULT current_timestamp(),
  `tipo_movimiento` enum('ENTRADA','PROCESO','COMPLETO') NOT NULL,
  `cantidad` decimal(10,1) NOT NULL,
  `observaciones` text DEFAULT NULL,
  `estado_movimiento` enum('PENDIENTE','COMPLETADO','CANCELADO') DEFAULT 'COMPLETADO',
  PRIMARY KEY (`id_movimiento`),
  KEY `id_producto` (`id_producto`),
  KEY `id_bodega_origen` (`id_bodega_origen`),
  KEY `id_bodega_destino` (`id_bodega_destino`),
  KEY `id_usuario_responsable` (`id_usuario_responsable`),
  KEY `idx_movimientos_fecha` (`fecha_movimiento`),
  KEY `idx_movimientos_tipo` (`tipo_movimiento`)
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimientos`
--

LOCK TABLES `movimientos` WRITE;
/*!40000 ALTER TABLE `movimientos` DISABLE KEYS */;
INSERT INTO `movimientos` VALUES
(70,20,NULL,1,2,'2026-10-20 19:12:22','ENTRADA',800000.0,'PPCCI072001038','COMPLETADO'),
(71,20,1,7,2,'2026-10-22 15:13:16','ENTRADA',4000.0,'PPCCI072001038','COMPLETADO'),
(72,20,1,5,2,'2026-10-22 15:13:16','ENTRADA',4000.0,'PPCCI072001038','COMPLETADO'),
(73,20,23,7,3,'2026-10-26 15:02:30','COMPLETO',3999.0,'PPGCI072001038','COMPLETADO'),
(74,20,23,5,3,'2026-10-26 15:02:30','COMPLETO',3999.0,'PPGCI072001038','COMPLETADO'),
(75,20,2,23,5,'2026-10-26 18:50:36','PROCESO',2999.0,'PPMCI072001038','COMPLETADO'),
(76,20,2,23,5,'2026-10-26 19:03:11','PROCESO',3998.0,'PPMCI072001038','COMPLETADO'),
(77,20,2,23,5,'2026-10-26 19:03:33','PROCESO',1000.0,'PPMCI072001038','COMPLETADO'),
(78,20,21,2,4,'2026-10-26 19:09:49','COMPLETO',7996.0,'PPMCI072001038','COMPLETADO'),
(79,20,21,6,8,'2026-10-26 19:22:26','PROCESO',7995.0,'CI0720010110P38','COMPLETADO'),
(80,22,6,25,9,'2026-10-26 19:38:11','COMPLETO',1.0,'','COMPLETADO'),
(81,22,6,25,9,'2026-10-26 20:32:53','COMPLETO',7993.0,'','COMPLETADO'),
(82,20,1,7,2,'2026-10-28 20:51:37','PROCESO',3.0,'PPCCI072001038','COMPLETADO'),
(83,20,1,5,2,'2026-10-28 20:51:37','PROCESO',2.5,'PPCCI072001038','COMPLETADO'),
(84,20,6,25,1,'2026-10-30 15:51:45','COMPLETO',100.0,'TEST','COMPLETADO'),
(85,20,6,25,1,'2026-10-30 15:53:04','COMPLETO',100.0,'PRUEBA','COMPLETADO'),
(86,20,6,25,1,'2026-10-30 15:55:47','COMPLETO',100.0,'PRUEBA','COMPLETADO'),
(87,20,1,5,2,'2026-10-30 16:25:38','PROCESO',89999.0,'PPCCI072001038','COMPLETADO'),
(88,20,23,5,3,'2026-10-30 16:37:52','COMPLETO',59999.0,'PPGCI072001038','COMPLETADO'),
(89,20,23,5,3,'2026-10-30 16:38:25','COMPLETO',20000.0,'PPGCI072001038','COMPLETADO'),
(90,20,2,23,5,'2026-10-30 16:43:20','PROCESO',69999.0,'PPMCI072001038','COMPLETADO'),
(91,20,21,2,4,'2026-10-30 16:47:32','COMPLETO',59999.0,'PPMCI072001038','COMPLETADO'),
(92,20,21,6,8,'2026-10-30 16:55:29','PROCESO',49999.0,'CI0720010069P38','COMPLETADO'),
(93,23,6,25,9,'2026-10-30 18:30:01','COMPLETO',4.0,'','COMPLETADO'),
(94,20,1,5,2,'2026-11-03 14:43:53','PROCESO',1000.0,'PPCCI072001038','COMPLETADO'),
(95,20,1,5,2,'2026-11-03 15:43:29','PROCESO',500.0,'PPCCI072001038','COMPLETADO'),
(96,20,1,5,2,'2026-11-04 20:34:33','PROCESO',8501.0,'PPCCI072001038','COMPLETADO'),
(97,20,1,5,2,'2026-11-13 17:30:56','PROCESO',1.0,'PPCCI072001038','COMPLETADO');
/*!40000 ALTER TABLE `movimientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permisos_bodegas`
--

DROP TABLE IF EXISTS `permisos_bodegas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `permisos_bodegas` (
  `id_permiso` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `id_bodega` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_permiso`),
  UNIQUE KEY `id_usuario_2` (`id_usuario`,`id_bodega`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_bodega` (`id_bodega`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permisos_bodegas`
--

LOCK TABLES `permisos_bodegas` WRITE;
/*!40000 ALTER TABLE `permisos_bodegas` DISABLE KEYS */;
INSERT INTO `permisos_bodegas` VALUES
(1,2,5),
(2,2,7),
(3,2,8),
(4,2,9),
(5,2,10),
(6,2,11),
(7,2,12),
(8,2,13),
(9,2,14),
(10,2,15),
(11,2,16),
(12,2,17),
(13,2,18),
(14,2,19),
(31,3,5),
(32,3,7),
(33,3,8),
(34,3,9),
(35,3,10),
(36,3,11),
(37,3,12),
(38,3,13),
(39,3,14),
(40,3,15),
(41,3,16),
(42,3,17),
(43,3,18),
(44,3,19),
(50,4,2),
(49,5,23),
(51,8,21),
(52,9,6);
/*!40000 ALTER TABLE `permisos_bodegas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `codigo` varchar(50) NOT NULL,
  `caracteristica` varchar(200) DEFAULT '',
  `estado` enum('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_producto`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES
(20,'CI072001038','','ACTIVO','2026-10-20 19:12:18'),
(21,'CI0001','Ejemplo','ACTIVO','2026-10-22 00:03:53'),
(22,'CI0720010110P38','110P','ACTIVO','2026-10-26 19:22:26'),
(23,'CI0720010069P38','069P','ACTIVO','2026-10-30 16:55:29');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sesiones_escaneo`
--

DROP TABLE IF EXISTS `sesiones_escaneo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sesiones_escaneo` (
  `id_sesion` int(11) NOT NULL AUTO_INCREMENT,
  `id_bodega` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha_inicio` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_fin` timestamp NULL DEFAULT NULL,
  `estado` enum('ACTIVA','FINALIZADA','CANCELADA') DEFAULT 'ACTIVA',
  `total_productos` int(11) DEFAULT 0,
  `observaciones` text DEFAULT NULL,
  PRIMARY KEY (`id_sesion`),
  KEY `id_bodega` (`id_bodega`),
  KEY `id_usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sesiones_escaneo`
--

LOCK TABLES `sesiones_escaneo` WRITE;
/*!40000 ALTER TABLE `sesiones_escaneo` DISABLE KEYS */;
INSERT INTO `sesiones_escaneo` VALUES
(10,1,2,'2026-10-20 19:12:00','2026-10-20 19:12:22','FINALIZADA',1,NULL);
/*!40000 ALTER TABLE `sesiones_escaneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sku_productos`
--

DROP TABLE IF EXISTS `sku_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sku_productos` (
  `codigo` varchar(50) NOT NULL,
  `sku` varchar(50) NOT NULL,
  `descripcion` varchar(255) NOT NULL DEFAULT 'N/A',
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`codigo`),
  KEY `idx_sku_productos_sku` (`sku`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sku_productos`
--

LOCK TABLES `sku_productos` WRITE;
/*!40000 ALTER TABLE `sku_productos` DISABLE KEYS */;
INSERT INTO `sku_productos` VALUES
('CE004800934','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004800935','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004800936','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004800937','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004800938','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004800939','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004800940','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004800941','904CE','BALETA SINTETICO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807233','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:06:01'),
('CE004807234','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807235','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807236','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807237','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807238','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807239','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807240','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807241','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:02:40'),
('CE004807242','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:06:05'),
('CE004807243','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:06:07'),
('CE004807244','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:06:10'),
('CE004807245','903CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:06:13'),
('CE004900933','906CE','BALETA CUERO NEGRO KELLER','2026-11-26 17:06:16'),
('CE004900934','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900935','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900936','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900937','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900938','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900939','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900940','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900941','906CE','BALETA SINTETICO NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004900942','906CE','N/A','2026-11-13 16:37:52'),
('CE004900943','906CE','N/A','2026-11-13 16:37:52'),
('CE004900944','906CE','N/A','2026-11-13 16:37:52'),
('CE004900945','906CE','N/A','2026-11-13 16:37:52'),
('CE004905634','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004905635','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004905636','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004905637','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004905638','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004905639','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004905640','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE004905641','905CE','BALETA SINTETICO LIGHT NEGRO JOPLIN','2026-11-26 17:02:40'),
('CE005000933','926CE','N/A','2026-11-13 16:37:52'),
('CE005000934','926CE','N/A','2026-11-13 16:37:52'),
('CE005000935','926CE','N/A','2026-11-13 16:37:52'),
('CE005000936','926CE','N/A','2026-11-13 16:37:52'),
('CE005000937','926CE','N/A','2026-11-13 16:37:52'),
('CE005000938','926CE','N/A','2026-11-13 16:37:52'),
('CE005000939','926CE','N/A','2026-11-13 16:37:52'),
('CE005000940','926CE','N/A','2026-11-13 16:37:52'),
('CE005000941','926CE','N/A','2026-11-13 16:37:52'),
('CE005000942','926CE','N/A','2026-11-13 16:37:52'),
('CE005000943','926CE','N/A','2026-11-13 16:37:52'),
('CE005000944','926CE','N/A','2026-11-13 16:37:52'),
('CE005000945','926CE','N/A','2026-11-13 16:37:52'),
('CE005005535','926CE','BALETA SINTETICO NEGRO TACON KAHLO','2026-11-26 17:02:40'),
('CE005005536','926CE','BALETA SINTETICO NEGRO TACON KAHLO','2026-11-26 17:02:40'),
('CE005005537','926CE','BALETA SINTETICO NEGRO TACON KAHLO','2026-11-26 17:02:40'),
('CE005005538','926CE','BALETA SINTETICO NEGRO TACON KAHLO','2026-11-26 17:02:40'),
('CE005005539','926CE','BALETA SINTETICO NEGRO TACON KAHLO','2026-11-26 17:02:40'),
('CE005005540','926CE','BALETA SINTETICO NEGRO TACON KAHLO','2026-11-26 17:02:40'),
('CE005107233','907CE','N/A','2026-11-13 16:37:52'),
('CE005107234','907CE','N/A','2026-11-13 16:37:52'),
('CE005107235','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107236','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107237','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107238','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107239','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107240','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107241','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107242','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107243','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107244','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005107245','907CE','ZAPATILLA CUERO NEGRO DALTON','2026-11-26 17:02:40'),
('CE005200933','909CE','N/A','2026-11-13 16:37:52'),
('CE005200934','909CE','N/A','2026-11-13 16:37:52'),
('CE005200935','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200936','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200937','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200938','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200939','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200940','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200941','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200942','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200943','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200944','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005200945','909CE','ZAPATILLA SINTETICO NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205635','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205636','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205637','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205638','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205639','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205640','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205641','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205642','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205643','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205644','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005205645','908CE','ZAPATILLA SINTETICO LIGHT NEGRO SINCLAIR','2026-11-26 17:02:40'),
('CE005705735','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705736','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705737','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705738','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705739','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705740','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705741','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705742','943CE','TENIS SINTETICO BLANCO CARSON','2026-11-26 17:02:40'),
('CE005705835','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005705836','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005705837','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005705838','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005705839','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005705840','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005705841','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005705842','942CE','TENIS SINTETICO NEGRO CARSON','2026-11-26 17:02:40'),
('CE005900933','987CE','N/A','2026-11-13 16:37:52'),
('CE005900934','987CE','N/A','2026-11-13 16:37:52'),
('CE005900935','987CE','N/A','2026-11-13 16:37:52'),
('CE005900936','987CE','N/A','2026-11-13 16:37:52'),
('CE005900937','987CE','N/A','2026-11-13 16:37:52'),
('CE005900938','987CE','N/A','2026-11-13 16:37:52'),
('CE005900939','987CE','N/A','2026-11-13 16:37:52'),
('CE005900940','987CE','N/A','2026-11-13 16:37:52'),
('CE005900941','987CE','N/A','2026-11-13 16:37:52'),
('CE005900942','987CE','N/A','2026-11-13 16:37:52'),
('CE005900943','987CE','N/A','2026-11-13 16:37:52'),
('CE005900944','987CE','N/A','2026-11-13 16:37:52'),
('CE005900945','987CE','N/A','2026-11-13 16:37:52'),
('CE005905434','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905435','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905436','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905437','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905438','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905439','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905440','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905441','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905442','988CE','TENIS SINTÉTICO BLANCO MATISSE','2026-11-26 17:02:40'),
('CE005905535','987CE','TENIS SINTÉTICO NEGRO MATISSE','2026-11-26 17:02:40'),
('CE005905536','987CE','TENIS SINTÉTICO NEGRO MATISSE','2026-11-26 17:02:40'),
('CE005905537','987CE','TENIS SINTÉTICO NEGRO MATISSE','2026-11-26 17:02:40'),
('CE005905538','987CE','TENIS SINTÉTICO NEGRO MATISSE','2026-11-26 17:02:40'),
('CE005905539','987CE','TENIS SINTÉTICO NEGRO MATISSE','2026-11-26 17:02:40'),
('CE005905540','987CE','TENIS SINTÉTICO NEGRO MATISSE','2026-11-26 17:02:40'),
('CE005905541','987CE','TENIS SINTÉTICO NEGRO MATISSE','2026-11-26 17:02:40'),
('CE0100016111','913CE','N/A','2026-11-13 16:37:52'),
('CE010001634','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001635','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001636','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001637','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001638','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001639','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001640','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001641','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001642','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001643','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001644','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001645','913CE','BOTA CENTAURO SIENA CEMENTADA','2026-11-26 17:02:40'),
('CE010001734','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001735','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001736','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001737','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001738','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001739','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001740','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001741','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001742','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001743','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001744','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001745','912CE','BOTA CENTAURO ORO CEMENTADA','2026-11-26 17:02:40'),
('CE010001834','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001835','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001836','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001837','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001838','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001839','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001840','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001841','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001842','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001843','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001844','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010001845','911CE','BOTA CENTAURO CHOCOLATE CEMENTADA','2026-11-26 17:02:40'),
('CE010101434','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101435','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101436','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101437','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101438','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101439','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101440','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101441','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101442','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101443','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101444','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE010101445','918CE','BOTA TERRANOVA NEGRA CEMENTADA','2026-11-26 17:02:40'),
('CE031801433','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801434','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801435','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801436','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801437','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801438','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801439','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801440','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801441','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801442','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801443','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801444','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801445','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801446','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801447','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE031801448','628CE','BOTA 318 CUERO NEGRO CP CAUCHO DE RH','2026-11-26 17:02:40'),
('CE032101833','323','N/A','2026-11-13 16:37:52'),
('CE032101834','323','N/A','2026-11-13 16:37:52'),
('CE032101835','323','N/A','2026-11-13 16:37:52'),
('CE032101836','323','N/A','2026-11-13 16:37:52'),
('CE032101837','323','N/A','2026-11-13 16:37:52'),
('CE032101838','323','N/A','2026-11-13 16:37:52'),
('CE032101839','323','N/A','2026-11-13 16:37:52'),
('CE032101840','323','N/A','2026-11-13 16:37:52'),
('CE032101841','323','N/A','2026-11-13 16:37:52'),
('CE032101842','323','N/A','2026-11-13 16:37:52'),
('CE032101843','323','N/A','2026-11-13 16:37:52'),
('CE032101844','323','N/A','2026-11-13 16:37:52'),
('CE032101845','323','N/A','2026-11-13 16:37:52'),
('CE032101846','323','N/A','2026-11-13 16:37:52'),
('CE032101847','323','N/A','2026-11-13 16:37:52'),
('CE032101848','323','N/A','2026-11-13 16:37:52'),
('CE032101933','321','N/A','2026-11-13 16:37:52'),
('CE032101934','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101935','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101936','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101937','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101938','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101939','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101940','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101941','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101942','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101943','321CE','BOTA DAMA IMPERIAL COMPOSITE PU/PU CEMEN','2026-11-26 17:02:40'),
('CE032101944','321','N/A','2026-11-13 16:37:52'),
('CE032101945','321','N/A','2026-11-13 16:37:52'),
('CE032101946','321','N/A','2026-11-13 16:37:52'),
('CE032101947','321','N/A','2026-11-13 16:37:52'),
('CE032101948','321','N/A','2026-11-13 16:37:52'),
('CE032402033','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402034','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402035','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402036','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402037','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402038','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402039','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402040','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402041','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402042','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402043','324CE','BOTA DAMA IMPERIAL NEGRA COMPOSITE PU CEMENTADA','2026-11-26 17:02:40'),
('CE032402044','324','N/A','2026-11-13 16:37:52'),
('CE032402045','324','N/A','2026-11-13 16:37:52'),
('CE032402046','324','N/A','2026-11-13 16:37:52'),
('CE032402047','324','N/A','2026-11-13 16:37:52'),
('CE032402048','324','N/A','2026-11-13 16:37:52'),
('CE072001034','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001035','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001036','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001037','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001038','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001039','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001040','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001041','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001042','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001043','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001044','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CE072001045','901CE','BOTA 701 NEGRA CAUCHO CEMENTADA','2026-11-26 17:02:40'),
('CI010001033','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001034','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001035','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001036','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001037','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001038','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001039','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001040','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001041','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001042','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001043','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001044','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001045','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001046','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001047','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001048','518','BOTA 100 MILITAR MICROPIEL NEGRA CP PU','2026-11-26 17:02:40'),
('CI010001133','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001134','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001135','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001136','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001137','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001138','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001139','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001140','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001141','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001142','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001143','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001144','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001145','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001146','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001147','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001148','673','BOTA 100 MILITAR CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI010001433','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001434','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001435','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001436','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001437','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001438','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001439','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001440','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001441','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001442','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001443','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001444','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001445','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001446','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001447','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001448','598','BOTA 100 MILITAR CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010001533','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001534','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001535','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001536','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001537','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001538','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001539','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001540','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001541','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001542','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001543','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001544','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001545','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001546','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001547','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010001548','657','BOTA 100 MILITAR CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI010004733','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004734','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004735','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004736','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004737','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004738','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004739','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004740','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004741','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004742','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004743','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004744','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004745','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004746','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004747','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010004748','570','BOTA 100 MILITAR MICROP METATAR CP PU/PU','2026-11-26 17:02:40'),
('CI010101033','412','N/A','2026-11-13 16:37:52'),
('CI010101034','412','N/A','2026-11-13 16:37:52'),
('CI010101035','412','N/A','2026-11-13 16:37:52'),
('CI010101036','412','N/A','2026-11-13 16:37:52'),
('CI010101037','412','N/A','2026-11-13 16:37:52'),
('CI010101038','412','N/A','2026-11-13 16:37:52'),
('CI010101039','412','N/A','2026-11-13 16:37:52'),
('CI010101040','412','N/A','2026-11-13 16:37:52'),
('CI010101041','412','N/A','2026-11-13 16:37:52'),
('CI010101042','412','N/A','2026-11-13 16:37:52'),
('CI010101043','412','N/A','2026-11-13 16:37:52'),
('CI010101044','412','N/A','2026-11-13 16:37:52'),
('CI010101045','412','N/A','2026-11-13 16:37:52'),
('CI010101046','412','N/A','2026-11-13 16:37:52'),
('CI010101047','412','N/A','2026-11-13 16:37:52'),
('CI010101048','412','N/A','2026-11-13 16:37:52'),
('CI010201033','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201034','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201035','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201036','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201037','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201038','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201039','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201040','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201041','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201042','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201043','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201044','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201045','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201046','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201047','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201048','600','BOTIN 102 NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201133','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201134','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201135','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201136','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201137','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201138','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201139','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201140','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201141','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201142','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201143','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201144','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201145','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201146','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201147','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201148','739','BT CAFÉ SKY NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010201233','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201234','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201235','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201236','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201237','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201238','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201239','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201240','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201241','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201242','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201243','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201244','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201245','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201246','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201247','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201248','599','BOTIN 102 BLANCO CP PU DE RH','2026-11-26 17:02:40'),
('CI010201833','743','N/A','2026-11-13 16:37:52'),
('CI010201834','743','N/A','2026-11-13 16:37:52'),
('CI010201835','743','N/A','2026-11-13 16:37:52'),
('CI010201836','743','N/A','2026-11-13 16:37:52'),
('CI010201837','743','N/A','2026-11-13 16:37:52'),
('CI010201838','743','N/A','2026-11-13 16:37:52'),
('CI010201839','743','N/A','2026-11-13 16:37:52'),
('CI010201840','743','N/A','2026-11-13 16:37:52'),
('CI010201841','743','N/A','2026-11-13 16:37:52'),
('CI010201842','743','N/A','2026-11-13 16:37:52'),
('CI010201843','743','N/A','2026-11-13 16:37:52'),
('CI010201844','743','N/A','2026-11-13 16:37:52'),
('CI010201845','743','N/A','2026-11-13 16:37:52'),
('CI010201846','743','N/A','2026-11-13 16:37:52'),
('CI010201847','743','N/A','2026-11-13 16:37:52'),
('CI010201848','743','N/A','2026-11-13 16:37:52'),
('CI010206133','742','N/A','2026-11-13 16:37:52'),
('CI010206134','742','N/A','2026-11-13 16:37:52'),
('CI010206135','742','N/A','2026-11-13 16:37:52'),
('CI010206136','742','N/A','2026-11-13 16:37:52'),
('CI010206137','742','N/A','2026-11-13 16:37:52'),
('CI010206138','742','N/A','2026-11-13 16:37:52'),
('CI010206139','742','N/A','2026-11-13 16:37:52'),
('CI010206140','742','N/A','2026-11-13 16:37:52'),
('CI010206141','742','N/A','2026-11-13 16:37:52'),
('CI010206142','742','N/A','2026-11-13 16:37:52'),
('CI010206143','742','N/A','2026-11-13 16:37:52'),
('CI010206144','742','N/A','2026-11-13 16:37:52'),
('CI010206145','742','N/A','2026-11-13 16:37:52'),
('CI010206146','742','N/A','2026-11-13 16:37:52'),
('CI010206147','742','N/A','2026-11-13 16:37:52'),
('CI010206148','742','N/A','2026-11-13 16:37:52'),
('CI010301033','448','N/A','2026-11-13 16:37:52'),
('CI010301034','448','N/A','2026-11-13 16:37:52'),
('CI010301035','448','N/A','2026-11-13 16:37:52'),
('CI010301036','448','N/A','2026-11-13 16:37:52'),
('CI010301037','448','N/A','2026-11-13 16:37:52'),
('CI010301038','448','N/A','2026-11-13 16:37:52'),
('CI010301039','448','N/A','2026-11-13 16:37:52'),
('CI010301040','448','N/A','2026-11-13 16:37:52'),
('CI010301041','448','N/A','2026-11-13 16:37:52'),
('CI010301042','448','N/A','2026-11-13 16:37:52'),
('CI010301043','448','N/A','2026-11-13 16:37:52'),
('CI010301044','448','N/A','2026-11-13 16:37:52'),
('CI010301045','448','N/A','2026-11-13 16:37:52'),
('CI010301046','448','N/A','2026-11-13 16:37:52'),
('CI010301047','448','N/A','2026-11-13 16:37:52'),
('CI010301048','448','N/A','2026-11-13 16:37:52'),
('CI010301233','449','N/A','2026-11-13 16:37:52'),
('CI010301234','449','N/A','2026-11-13 16:37:52'),
('CI010301235','449','N/A','2026-11-13 16:37:52'),
('CI010301236','449','N/A','2026-11-13 16:37:52'),
('CI010301237','449','N/A','2026-11-13 16:37:52'),
('CI010301238','449','N/A','2026-11-13 16:37:52'),
('CI010301239','449','N/A','2026-11-13 16:37:52'),
('CI010301240','449','N/A','2026-11-13 16:37:52'),
('CI010301241','449','N/A','2026-11-13 16:37:52'),
('CI010301242','449','N/A','2026-11-13 16:37:52'),
('CI010301243','449','N/A','2026-11-13 16:37:52'),
('CI010301244','449','N/A','2026-11-13 16:37:52'),
('CI010301245','449','N/A','2026-11-13 16:37:52'),
('CI010301246','449','N/A','2026-11-13 16:37:52'),
('CI010301247','449','N/A','2026-11-13 16:37:52'),
('CI010301248','449','N/A','2026-11-13 16:37:52'),
('CI010302233','452','N/A','2026-11-13 16:37:52'),
('CI010302234','452','N/A','2026-11-13 16:37:52'),
('CI010302235','452','N/A','2026-11-13 16:37:52'),
('CI010302236','452','N/A','2026-11-13 16:37:52'),
('CI010302237','452','N/A','2026-11-13 16:37:52'),
('CI010302238','452','N/A','2026-11-13 16:37:52'),
('CI010302239','452','N/A','2026-11-13 16:37:52'),
('CI010302240','452','N/A','2026-11-13 16:37:52'),
('CI010302241','452','N/A','2026-11-13 16:37:52'),
('CI010302242','452','N/A','2026-11-13 16:37:52'),
('CI010302243','452','N/A','2026-11-13 16:37:52'),
('CI010302244','452','N/A','2026-11-13 16:37:52'),
('CI010302245','452','N/A','2026-11-13 16:37:52'),
('CI010302246','452','N/A','2026-11-13 16:37:52'),
('CI010302247','452','N/A','2026-11-13 16:37:52'),
('CI010302248','452','N/A','2026-11-13 16:37:52'),
('CI010401033','746','N/A','2026-11-13 16:37:52'),
('CI010401034','746','N/A','2026-11-13 16:37:52'),
('CI010401035','746','N/A','2026-11-13 16:37:52'),
('CI010401036','746','N/A','2026-11-13 16:37:52'),
('CI010401037','746','N/A','2026-11-13 16:37:52'),
('CI010401038','746','N/A','2026-11-13 16:37:52'),
('CI010401039','746','N/A','2026-11-13 16:37:52'),
('CI010401040','746','N/A','2026-11-13 16:37:52'),
('CI010401041','746','N/A','2026-11-13 16:37:52'),
('CI010401042','746','N/A','2026-11-13 16:37:52'),
('CI010401043','746','N/A','2026-11-13 16:37:52'),
('CI010401044','746','N/A','2026-11-13 16:37:52'),
('CI010401045','746','N/A','2026-11-13 16:37:52'),
('CI010401046','746','N/A','2026-11-13 16:37:52'),
('CI010401047','746','N/A','2026-11-13 16:37:52'),
('CI010401048','746','N/A','2026-11-13 16:37:52'),
('CI010401133','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401134','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401135','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401136','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401137','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401138','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401139','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401140','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401141','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401142','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401143','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401144','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401145','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401146','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401147','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010401148','745','BT C METATARSAL SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404334','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404335','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404336','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404337','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404338','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404339','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404340','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404341','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404342','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404343','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404344','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404345','747','BT CUE NG METAT SKT NG/GR PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010404733','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404734','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404735','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404736','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404737','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404738','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404739','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404740','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404741','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404742','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404743','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404744','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404745','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404746','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404747','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010404748','652','BOTIN 104 METATARSAL NGR CP PU DE RH KV','2026-11-26 17:02:40'),
('CI010501333','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501334','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501335','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501336','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501337','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501338','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501339','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501340','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501341','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501342','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501343','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501344','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501345','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501346','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501347','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010501348','687','TN X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010503933','640','N/A','2026-11-13 16:37:52'),
('CI010503934','640','N/A','2026-11-13 16:37:52'),
('CI010503935','640','N/A','2026-11-13 16:37:52'),
('CI010503936','640','N/A','2026-11-13 16:37:52'),
('CI010503937','640','N/A','2026-11-13 16:37:52'),
('CI010503938','640','N/A','2026-11-13 16:37:52'),
('CI010503939','640','N/A','2026-11-13 16:37:52'),
('CI010503940','640','N/A','2026-11-13 16:37:52'),
('CI010503941','640','N/A','2026-11-13 16:37:52'),
('CI010503942','640','N/A','2026-11-13 16:37:52'),
('CI010503943','640','N/A','2026-11-13 16:37:52'),
('CI010503944','640','N/A','2026-11-13 16:37:52'),
('CI010503945','640','N/A','2026-11-13 16:37:52'),
('CI010503946','640','N/A','2026-11-13 16:37:52'),
('CI010503947','640','N/A','2026-11-13 16:37:52'),
('CI010503948','640','N/A','2026-11-13 16:37:52'),
('CI010507033','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507034','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507035','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507036','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507037','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507038','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507039','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507040','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507041','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507042','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507043','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507044','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507045','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507046','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507047','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010507048','639','INY TENNIS 105 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010601333','476','N/A','2026-11-13 16:37:52'),
('CI010601334','476','N/A','2026-11-13 16:37:52'),
('CI010601335','476','N/A','2026-11-13 16:37:52'),
('CI010601336','476','N/A','2026-11-13 16:37:52'),
('CI010601337','476','N/A','2026-11-13 16:37:52'),
('CI010601338','476','N/A','2026-11-13 16:37:52'),
('CI010601339','476','N/A','2026-11-13 16:37:52'),
('CI010601340','476','N/A','2026-11-13 16:37:52'),
('CI010601341','476','N/A','2026-11-13 16:37:52'),
('CI010601342','476','N/A','2026-11-13 16:37:52'),
('CI010601343','476','N/A','2026-11-13 16:37:52'),
('CI010601344','476','N/A','2026-11-13 16:37:52'),
('CI010601345','476','N/A','2026-11-13 16:37:52'),
('CI010601346','476','N/A','2026-11-13 16:37:52'),
('CI010601347','476','N/A','2026-11-13 16:37:52'),
('CI010601348','476','N/A','2026-11-13 16:37:52'),
('CI010701333','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701334','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701335','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701336','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701337','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701338','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701339','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701340','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701341','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701342','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701343','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701344','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701345','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701346','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701347','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010701348','688','BT X CONFORT PP G SKT 2PU DE RH','2026-11-26 17:02:40'),
('CI010707033','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707034','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707035','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707036','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707037','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707038','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707039','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707040','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707041','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707042','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707043','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707044','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707045','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707046','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707047','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010707048','660','BOTIN 107 X CONFORT CP PU DE RH','2026-11-26 17:02:40'),
('CI010901633','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901634','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901635','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901636','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901637','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901638','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901639','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901640','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901641','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901642','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901643','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901644','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901645','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901646','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901647','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901648','732','BM ING SIENA HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901733','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901734','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901735','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901736','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901737','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901738','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901739','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901740','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901741','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901742','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901743','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901744','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901745','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901746','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901747','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901748','730','BM ING ORO HIDRO SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010901933','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901934','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901935','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901936','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901937','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901938','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901939','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901940','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901941','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901942','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901943','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901944','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901945','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901946','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901947','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010901948','629','BOTA INGE CUERO GRASO CON PUNTERA','2026-11-26 17:02:40'),
('CI010902533','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902534','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902535','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902536','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902537','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902538','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902539','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902540','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902541','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902542','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902543','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902544','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902545','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902546','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902547','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI010902548','731','BM ING OLIVO HIDR SKT NG/BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI011101033','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101034','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101035','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101036','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101037','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101038','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101039','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101040','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101041','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101042','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101043','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101044','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101045','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101046','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101047','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011101048','655','BOTA 111 MOTORIZADA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301233','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301234','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301235','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301236','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301237','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301238','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301239','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301240','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301241','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301242','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301243','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301244','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301245','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301246','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301247','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301248','519','BOTA 113 ARTICA BLANCA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI011301433','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301434','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301435','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301436','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301437','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301438','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301439','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301440','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301441','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301442','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301443','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301444','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301445','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301446','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301447','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301448','516','BOTA 113 SOLDADOR NEGRA CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301533','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301534','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301535','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301536','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301537','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301538','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301539','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301540','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301541','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301542','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301543','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301544','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301545','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301546','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301547','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011301548','517','BOTA 113 SOLDADOR CAFE CIERRE CP PU','2026-11-26 17:02:40'),
('CI011501933','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501934','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501935','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501936','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501937','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501938','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501939','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501940','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501941','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501942','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501943','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501944','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501945','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501946','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501947','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011501948','555','Bt 115 PETROLERA CUERO GRASO Cf CP PU/PU','2026-11-26 17:02:40'),
('CI011701033','634','N/A','2026-11-13 16:37:52'),
('CI011701034','634','N/A','2026-11-13 16:37:52'),
('CI011701035','634','N/A','2026-11-13 16:37:52'),
('CI011701036','634','N/A','2026-11-13 16:37:52'),
('CI011701037','634','N/A','2026-11-13 16:37:52'),
('CI011701038','634','N/A','2026-11-13 16:37:52'),
('CI011701039','634','N/A','2026-11-13 16:37:52'),
('CI011701040','634','N/A','2026-11-13 16:37:52'),
('CI011701041','634','N/A','2026-11-13 16:37:52'),
('CI011701042','634','N/A','2026-11-13 16:37:52'),
('CI011701043','634','N/A','2026-11-13 16:37:52'),
('CI011701044','634','N/A','2026-11-13 16:37:52'),
('CI011701045','634','N/A','2026-11-13 16:37:52'),
('CI011701046','634','N/A','2026-11-13 16:37:52'),
('CI011701047','634','N/A','2026-11-13 16:37:52'),
('CI011701048','634','N/A','2026-11-13 16:37:52'),
('CI011701233','647','N/A','2026-11-13 16:37:52'),
('CI011701234','647','N/A','2026-11-13 16:37:52'),
('CI011701235','647','N/A','2026-11-13 16:37:52'),
('CI011701236','647','N/A','2026-11-13 16:37:52'),
('CI011701237','647','N/A','2026-11-13 16:37:52'),
('CI011701238','647','N/A','2026-11-13 16:37:52'),
('CI011701239','647','N/A','2026-11-13 16:37:52'),
('CI011701240','647','N/A','2026-11-13 16:37:52'),
('CI011701241','647','N/A','2026-11-13 16:37:52'),
('CI011701242','647','N/A','2026-11-13 16:37:52'),
('CI011701243','647','N/A','2026-11-13 16:37:52'),
('CI011701244','647','N/A','2026-11-13 16:37:52'),
('CI011701245','647','N/A','2026-11-13 16:37:52'),
('CI011701246','647','N/A','2026-11-13 16:37:52'),
('CI011701247','647','N/A','2026-11-13 16:37:52'),
('CI011701248','647','N/A','2026-11-13 16:37:52'),
('CI011701433','632','N/A','2026-11-13 16:37:52'),
('CI011701434','632','N/A','2026-11-13 16:37:52'),
('CI011701435','632','N/A','2026-11-13 16:37:52'),
('CI011701436','632','N/A','2026-11-13 16:37:52'),
('CI011701437','632','N/A','2026-11-13 16:37:52'),
('CI011701438','632','N/A','2026-11-13 16:37:52'),
('CI011701439','632','N/A','2026-11-13 16:37:52'),
('CI011701440','632','N/A','2026-11-13 16:37:52'),
('CI011701441','632','N/A','2026-11-13 16:37:52'),
('CI011701442','632','N/A','2026-11-13 16:37:52'),
('CI011701443','632','N/A','2026-11-13 16:37:52'),
('CI011701444','632','N/A','2026-11-13 16:37:52'),
('CI011701445','632','N/A','2026-11-13 16:37:52'),
('CI011701446','632','N/A','2026-11-13 16:37:52'),
('CI011701447','632','N/A','2026-11-13 16:37:52'),
('CI011701448','632','N/A','2026-11-13 16:37:52'),
('CI011701533','633','N/A','2026-11-13 16:37:52'),
('CI011701534','633','N/A','2026-11-13 16:37:52'),
('CI011701535','633','N/A','2026-11-13 16:37:52'),
('CI011701536','633','N/A','2026-11-13 16:37:52'),
('CI011701537','633','N/A','2026-11-13 16:37:52'),
('CI011701538','633','N/A','2026-11-13 16:37:52'),
('CI011701539','633','N/A','2026-11-13 16:37:52'),
('CI011701540','633','N/A','2026-11-13 16:37:52'),
('CI011701541','633','N/A','2026-11-13 16:37:52'),
('CI011701542','633','N/A','2026-11-13 16:37:52'),
('CI011701543','633','N/A','2026-11-13 16:37:52'),
('CI011701544','633','N/A','2026-11-13 16:37:52'),
('CI011701545','633','N/A','2026-11-13 16:37:52'),
('CI011701546','633','N/A','2026-11-13 16:37:52'),
('CI011701547','633','N/A','2026-11-13 16:37:52'),
('CI011701548','633','N/A','2026-11-13 16:37:52'),
('CI011703433','650','N/A','2026-11-13 16:37:52'),
('CI011703434','650','N/A','2026-11-13 16:37:52'),
('CI011703435','650','N/A','2026-11-13 16:37:52'),
('CI011703436','650','N/A','2026-11-13 16:37:52'),
('CI011703437','650','N/A','2026-11-13 16:37:52'),
('CI011703438','650','N/A','2026-11-13 16:37:52'),
('CI011703439','650','N/A','2026-11-13 16:37:52'),
('CI011703440','650','N/A','2026-11-13 16:37:52'),
('CI011703441','650','N/A','2026-11-13 16:37:52'),
('CI011703442','650','N/A','2026-11-13 16:37:52'),
('CI011703443','650','N/A','2026-11-13 16:37:52'),
('CI011703444','650','N/A','2026-11-13 16:37:52'),
('CI011703445','650','N/A','2026-11-13 16:37:52'),
('CI011703446','650','N/A','2026-11-13 16:37:52'),
('CI011703447','650','N/A','2026-11-13 16:37:52'),
('CI011703448','650','N/A','2026-11-13 16:37:52'),
('CI011801033','439','N/A','2026-11-13 16:37:52'),
('CI011801034','439','N/A','2026-11-13 16:37:52'),
('CI011801035','439','N/A','2026-11-13 16:37:52'),
('CI011801036','439','N/A','2026-11-13 16:37:52'),
('CI011801037','439','N/A','2026-11-13 16:37:52'),
('CI011801038','439','N/A','2026-11-13 16:37:52'),
('CI011801039','439','N/A','2026-11-13 16:37:52'),
('CI011801040','439','N/A','2026-11-13 16:37:52'),
('CI011801041','439','N/A','2026-11-13 16:37:52'),
('CI011801042','439','N/A','2026-11-13 16:37:52'),
('CI011801043','439','N/A','2026-11-13 16:37:52'),
('CI011801044','439','N/A','2026-11-13 16:37:52'),
('CI011801045','439','N/A','2026-11-13 16:37:52'),
('CI011801046','439','N/A','2026-11-13 16:37:52'),
('CI011801047','439','N/A','2026-11-13 16:37:52'),
('CI011801048','439','N/A','2026-11-13 16:37:52'),
('CI015006233','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006234','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006235','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006236','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006237','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006238','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006239','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006240','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006241','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006242','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006243','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006244','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006245','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006246','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006247','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006248','761','ELBRUS HIGH V PP PU DE RH','2026-11-26 17:02:40'),
('CI015006433','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006434','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006435','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006436','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006437','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006438','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006439','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006440','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006441','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006442','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006443','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006444','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006445','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006446','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006447','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015006448','760','ELBRUS HIGH A PP PU DE RH','2026-11-26 17:02:40'),
('CI015106333','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106334','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106335','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106336','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106337','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106338','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106339','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106340','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106341','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106342','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106343','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106344','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106345','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106346','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106347','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106348','763','TENNIS ELBRUS VERDE COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106533','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106534','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106535','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106536','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106537','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106538','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106539','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106540','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106541','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106542','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106543','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106544','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106545','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106546','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106547','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015106548','762','TENNIS ELBRUS AZUL COMPOSITE PU DE RH','2026-11-26 17:02:40'),
('CI015206233','767','N/A','2026-11-13 16:37:52'),
('CI015206234','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206235','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206236','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206237','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206238','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206239','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206240','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206241','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206242','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206243','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206244','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206245','767','CAPELLADA ELBRUS VERDE FITGO SG119','2026-11-26 17:02:40'),
('CI015206246','767','N/A','2026-11-13 16:37:52'),
('CI015206247','767','N/A','2026-11-13 16:37:52'),
('CI015206248','767','N/A','2026-11-13 16:37:52'),
('CI015206433','768','N/A','2026-11-13 16:37:52'),
('CI015206434','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206435','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206436','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206437','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206438','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206439','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206440','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206441','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206442','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206443','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206444','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206445','768','CAPELLADA ELBRUS AZUL FITGO SG119','2026-11-26 17:02:40'),
('CI015206446','768','N/A','2026-11-13 16:37:52'),
('CI015206447','768','N/A','2026-11-13 16:37:52'),
('CI015206448','768','N/A','2026-11-13 16:37:52'),
('CI030601134','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601135','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601136','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601137','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601138','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601139','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601140','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601141','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601142','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601143','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601144','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030601145','784','BT 307 MF CF SKT CF CUEL FU PP 2PU RH','2026-11-26 17:02:40'),
('CI030701033','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701034','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701035','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701036','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701037','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701038','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701039','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701040','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701041','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701042','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701043','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701044','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701045','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701046','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701047','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI030701048','588','BOTA 307 MICROF NEGRA/ROJO CP PU DE RH','2026-11-26 17:02:40'),
('CI0307011072','795','N/A','2026-11-13 16:37:52'),
('CI030701134','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701135','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701136','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701137','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701138','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701139','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701140','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701141','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701142','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701143','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701144','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701145','795','MONTAJE BO 307 MC CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701433','503','N/A','2026-11-13 16:37:52'),
('CI030701434','503','N/A','2026-11-13 16:37:52'),
('CI030701435','503','N/A','2026-11-13 16:37:52'),
('CI030701436','503','N/A','2026-11-13 16:37:52'),
('CI030701437','503','N/A','2026-11-13 16:37:52'),
('CI030701438','503','N/A','2026-11-13 16:37:52'),
('CI030701439','503','N/A','2026-11-13 16:37:52'),
('CI030701440','503','N/A','2026-11-13 16:37:52'),
('CI030701441','503','N/A','2026-11-13 16:37:52'),
('CI030701442','503','N/A','2026-11-13 16:37:52'),
('CI030701443','503','N/A','2026-11-13 16:37:52'),
('CI030701444','503','N/A','2026-11-13 16:37:52'),
('CI030701445','503','N/A','2026-11-13 16:37:52'),
('CI030701446','503','N/A','2026-11-13 16:37:52'),
('CI030701447','503','N/A','2026-11-13 16:37:52'),
('CI030701448','503','N/A','2026-11-13 16:37:52'),
('CI030701533','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701534','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701535','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701536','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701537','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701538','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701539','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701540','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701541','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701542','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701543','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701544','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701545','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701546','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701547','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701548','501','BOTA 307 CHOCOLATE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701633','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701634','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701635','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701636','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701637','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701638','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701639','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701640','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701641','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701642','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701643','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701644','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701645','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701646','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701647','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701648','581','BOTA 307 NBCK SIENA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI030701833','786','N/A','2026-11-13 16:37:52'),
('CI030701834','786','N/A','2026-11-13 16:37:52'),
('CI030701835','786','N/A','2026-11-13 16:37:52'),
('CI030701836','786','N/A','2026-11-13 16:37:52'),
('CI030701837','786','N/A','2026-11-13 16:37:52'),
('CI030701838','786','N/A','2026-11-13 16:37:52'),
('CI030701839','786','N/A','2026-11-13 16:37:52'),
('CI030701840','786','N/A','2026-11-13 16:37:52'),
('CI030701841','786','N/A','2026-11-13 16:37:52'),
('CI030701842','786','N/A','2026-11-13 16:37:52'),
('CI030701843','786','N/A','2026-11-13 16:37:52'),
('CI030701844','786','N/A','2026-11-13 16:37:52'),
('CI030701845','786','N/A','2026-11-13 16:37:52'),
('CI030701846','786','N/A','2026-11-13 16:37:52'),
('CI030701847','786','N/A','2026-11-13 16:37:52'),
('CI030701848','786','N/A','2026-11-13 16:37:52'),
('CI030701933','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701934','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701935','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701936','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701937','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701938','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701939','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701940','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701941','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701942','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701943','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701944','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701945','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701946','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701947','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030701948','534','BOTA 307 CAFE/ROJA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703333','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703334','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703335','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703336','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703337','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703338','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703339','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703340','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703341','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703342','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703343','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703344','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703345','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703346','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703347','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030703348','589','BOTA 307 MICROF NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI030704133','502','N/A','2026-11-13 16:37:52'),
('CI030704134','502','N/A','2026-11-13 16:37:52'),
('CI030704135','502','N/A','2026-11-13 16:37:52'),
('CI030704136','502','N/A','2026-11-13 16:37:52'),
('CI030704137','502','N/A','2026-11-13 16:37:52'),
('CI030704138','502','N/A','2026-11-13 16:37:52'),
('CI030704139','502','N/A','2026-11-13 16:37:52'),
('CI030704140','502','N/A','2026-11-13 16:37:52'),
('CI030704141','502','N/A','2026-11-13 16:37:52'),
('CI030704142','502','N/A','2026-11-13 16:37:52'),
('CI030704143','502','N/A','2026-11-13 16:37:52'),
('CI030704144','502','N/A','2026-11-13 16:37:52'),
('CI030704145','502','N/A','2026-11-13 16:37:52'),
('CI030704146','502','N/A','2026-11-13 16:37:52'),
('CI030704147','502','N/A','2026-11-13 16:37:52'),
('CI030704148','502','N/A','2026-11-13 16:37:52'),
('CI030801133','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801134','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801135','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801136','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801137','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801138','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801139','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801140','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801141','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801142','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801143','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801144','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801145','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801146','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801147','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801148','446','BOTA 307 MICROFIBRA CAFÉ SP PU DE RH','2026-11-26 17:02:40'),
('CI030801533','430','N/A','2026-11-13 16:37:52'),
('CI030801534','430','N/A','2026-11-13 16:37:52'),
('CI030801535','430','N/A','2026-11-13 16:37:52'),
('CI030801536','430','N/A','2026-11-13 16:37:52'),
('CI030801537','430','N/A','2026-11-13 16:37:52'),
('CI030801538','430','N/A','2026-11-13 16:37:52'),
('CI030801539','430','N/A','2026-11-13 16:37:52'),
('CI030801540','430','N/A','2026-11-13 16:37:52'),
('CI030801541','430','N/A','2026-11-13 16:37:52'),
('CI030801542','430','N/A','2026-11-13 16:37:52'),
('CI030801543','430','N/A','2026-11-13 16:37:52'),
('CI030801544','430','N/A','2026-11-13 16:37:52'),
('CI030801545','430','N/A','2026-11-13 16:37:52'),
('CI030801546','430','N/A','2026-11-13 16:37:52'),
('CI030801547','430','N/A','2026-11-13 16:37:52'),
('CI030801548','430','N/A','2026-11-13 16:37:52'),
('CI030901033','625','N/A','2026-11-13 16:37:52'),
('CI030901034','625','N/A','2026-11-13 16:37:52'),
('CI030901035','625','N/A','2026-11-13 16:37:52'),
('CI030901036','625','N/A','2026-11-13 16:37:52'),
('CI030901037','625','N/A','2026-11-13 16:37:52'),
('CI030901038','625','N/A','2026-11-13 16:37:52'),
('CI030901039','625','N/A','2026-11-13 16:37:52'),
('CI030901040','625','N/A','2026-11-13 16:37:52'),
('CI030901041','625','N/A','2026-11-13 16:37:52'),
('CI030901042','625','N/A','2026-11-13 16:37:52'),
('CI030901043','625','N/A','2026-11-13 16:37:52'),
('CI030901044','625','N/A','2026-11-13 16:37:52'),
('CI030901045','625','N/A','2026-11-13 16:37:52'),
('CI030901046','625','N/A','2026-11-13 16:37:52'),
('CI030901047','625','N/A','2026-11-13 16:37:52'),
('CI030901048','625','N/A','2026-11-13 16:37:52'),
('CI031801433','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801434','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801435','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801436','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801437','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801438','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801439','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801440','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801441','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801442','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801443','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801444','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801445','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801446','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801447','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801448','511','BOTA 318 NEGRA/GRIS CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI031801533','508','N/A','2026-11-13 16:37:52'),
('CI031801534','508','N/A','2026-11-13 16:37:52'),
('CI031801535','508','N/A','2026-11-13 16:37:52'),
('CI031801536','508','N/A','2026-11-13 16:37:52'),
('CI031801537','508','N/A','2026-11-13 16:37:52'),
('CI031801538','508','N/A','2026-11-13 16:37:52'),
('CI031801539','508','N/A','2026-11-13 16:37:52'),
('CI031801540','508','N/A','2026-11-13 16:37:52'),
('CI031801541','508','N/A','2026-11-13 16:37:52'),
('CI031801542','508','N/A','2026-11-13 16:37:52'),
('CI031801543','508','N/A','2026-11-13 16:37:52'),
('CI031801544','508','N/A','2026-11-13 16:37:52'),
('CI031801545','508','N/A','2026-11-13 16:37:52'),
('CI031801546','508','N/A','2026-11-13 16:37:52'),
('CI031801547','508','N/A','2026-11-13 16:37:52'),
('CI031801548','508','N/A','2026-11-13 16:37:52'),
('CI032501033','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501034','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501035','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501036','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501037','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501038','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501039','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501040','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501041','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501042','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501043','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501044','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501045','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501046','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501047','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501048','594','ZAPATILLA 325 MICROFIBRA CP PU DE RH','2026-11-26 17:02:40'),
('CI032501233','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501234','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501235','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501236','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501237','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501238','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501239','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501240','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501241','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501242','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501243','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501244','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501245','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501246','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501247','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501248','571','ZAPATILLA 325 MICROF BL/GR CP PU DE RH','2026-11-26 17:02:40'),
('CI032501433','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501434','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501435','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501436','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501437','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501438','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501439','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501440','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501441','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501442','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501443','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501444','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501445','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501446','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501447','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501448','512','ZAPATILLA 325 CUERO NEGRO CP PU DE RH','2026-11-26 17:02:40'),
('CI032501533','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501534','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501535','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501536','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501537','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501538','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501539','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501540','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501541','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501542','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501543','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501544','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501545','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501546','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501547','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI032501548','514','ZAPATILLA 325 CUERO CAFE CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI0326010042','595','N/A','2026-11-13 16:37:52'),
('CI032701033','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701034','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701035','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701036','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701037','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701038','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701039','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701040','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701041','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701042','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701043','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701044','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701045','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701046','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701047','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701048','410','ZAPATILLA 327 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032701233','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701234','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701235','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701236','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701237','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701238','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701239','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701240','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701241','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701242','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701243','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701244','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701245','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701246','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701247','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032701248','435','ZAPATILLA IMPERIO 327 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801033','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801034','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801035','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801036','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801037','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801038','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801039','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801040','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801041','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801042','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801043','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801044','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801045','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801046','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801047','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801048','411','VALETA 328 NEGRA SP PU DE RH','2026-11-26 17:02:40'),
('CI032801233','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801234','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801235','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801236','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801237','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801238','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801239','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801240','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801241','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801242','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801243','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801244','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801245','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801246','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801247','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032801248','436','VALETA 328 BLANCA PU DE RH','2026-11-26 17:02:40'),
('CI032802233','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802234','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802235','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802236','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802237','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802238','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802239','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802240','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802241','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802242','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802243','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802244','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802245','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802246','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802247','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI032802248','445','VALETA 328 CUERO AZUL SP PU DE RH','2026-11-26 17:02:40'),
('CI037002233','630','N/A','2026-11-13 16:37:52'),
('CI037002234','630','N/A','2026-11-13 16:37:52'),
('CI037002235','630','N/A','2026-11-13 16:37:52'),
('CI037002236','630','N/A','2026-11-13 16:37:52'),
('CI037002237','630','N/A','2026-11-13 16:37:52'),
('CI037002238','630','N/A','2026-11-13 16:37:52'),
('CI037002239','630','N/A','2026-11-13 16:37:52'),
('CI037002240','630','N/A','2026-11-13 16:37:52'),
('CI037002241','630','N/A','2026-11-13 16:37:52'),
('CI037002242','630','N/A','2026-11-13 16:37:52'),
('CI037002243','630','N/A','2026-11-13 16:37:52'),
('CI037002244','630','N/A','2026-11-13 16:37:52'),
('CI037002245','630','N/A','2026-11-13 16:37:52'),
('CI037002246','630','N/A','2026-11-13 16:37:52'),
('CI037002247','630','N/A','2026-11-13 16:37:52'),
('CI037002248','630','N/A','2026-11-13 16:37:52'),
('CI040001433','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001434','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001435','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001436','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001437','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001438','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001439','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001440','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001441','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001442','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001443','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001444','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001445','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001446','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001447','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040001448','515','BOTA 400 CUERO/LONA NEGRA CP PU/PU DE RH','2026-11-26 17:02:40'),
('CI040101433','418','N/A','2026-11-13 16:37:52'),
('CI040101434','418','N/A','2026-11-13 16:37:52'),
('CI040101435','418','N/A','2026-11-13 16:37:52'),
('CI040101436','418','N/A','2026-11-13 16:37:52'),
('CI040101437','418','N/A','2026-11-13 16:37:52'),
('CI040101438','418','N/A','2026-11-13 16:37:52'),
('CI040101439','418','N/A','2026-11-13 16:37:52'),
('CI040101440','418','N/A','2026-11-13 16:37:52'),
('CI040101441','418','N/A','2026-11-13 16:37:52'),
('CI040101442','418','N/A','2026-11-13 16:37:52'),
('CI040101443','418','N/A','2026-11-13 16:37:52'),
('CI040101444','418','N/A','2026-11-13 16:37:52'),
('CI040101445','418','N/A','2026-11-13 16:37:52'),
('CI040101446','418','N/A','2026-11-13 16:37:52'),
('CI040101447','418','N/A','2026-11-13 16:37:52'),
('CI040101448','418','N/A','2026-11-13 16:37:52'),
('CI050001433','749','N/A','2026-11-13 16:37:52'),
('CI050001434','749','N/A','2026-11-13 16:37:52'),
('CI050001435','749','N/A','2026-11-13 16:37:52'),
('CI050001436','749','N/A','2026-11-13 16:37:52'),
('CI050001437','749','N/A','2026-11-13 16:37:52'),
('CI050001438','749','N/A','2026-11-13 16:37:52'),
('CI050001439','749','N/A','2026-11-13 16:37:52'),
('CI050001440','749','N/A','2026-11-13 16:37:52'),
('CI050001441','749','N/A','2026-11-13 16:37:52'),
('CI050001442','749','N/A','2026-11-13 16:37:52'),
('CI050001443','749','N/A','2026-11-13 16:37:52'),
('CI050001444','749','N/A','2026-11-13 16:37:52'),
('CI050001445','749','N/A','2026-11-13 16:37:52'),
('CI050001446','749','N/A','2026-11-13 16:37:52'),
('CI050001447','749','N/A','2026-11-13 16:37:52'),
('CI050001448','749','N/A','2026-11-13 16:37:52'),
('CI050001533','782','N/A','2026-11-13 16:37:52'),
('CI050001534','782','N/A','2026-11-13 16:37:52'),
('CI050001535','782','N/A','2026-11-13 16:37:52'),
('CI050001536','782','N/A','2026-11-13 16:37:52'),
('CI050001537','782','N/A','2026-11-13 16:37:52'),
('CI050001538','782','N/A','2026-11-13 16:37:52'),
('CI050001539','782','N/A','2026-11-13 16:37:52'),
('CI050001540','782','N/A','2026-11-13 16:37:52'),
('CI050001541','782','N/A','2026-11-13 16:37:52'),
('CI050001542','782','N/A','2026-11-13 16:37:52'),
('CI050001543','782','N/A','2026-11-13 16:37:52'),
('CI050001544','782','N/A','2026-11-13 16:37:52'),
('CI050001545','782','N/A','2026-11-13 16:37:52'),
('CI050001546','782','N/A','2026-11-13 16:37:52'),
('CI050001547','782','N/A','2026-11-13 16:37:52'),
('CI050001548','782','N/A','2026-11-13 16:37:52'),
('CI050001833','566','N/A','2026-11-13 16:37:52'),
('CI050001834','566','N/A','2026-11-13 16:37:52'),
('CI050001835','566','N/A','2026-11-13 16:37:52'),
('CI050001836','566','N/A','2026-11-13 16:37:52'),
('CI050001837','566','N/A','2026-11-13 16:37:52'),
('CI050001838','566','N/A','2026-11-13 16:37:52'),
('CI050001839','566','N/A','2026-11-13 16:37:52'),
('CI050001840','566','N/A','2026-11-13 16:37:52'),
('CI050001841','566','N/A','2026-11-13 16:37:52'),
('CI050001842','566','N/A','2026-11-13 16:37:52'),
('CI050001843','566','N/A','2026-11-13 16:37:52'),
('CI050001844','566','N/A','2026-11-13 16:37:52'),
('CI050001845','566','N/A','2026-11-13 16:37:52'),
('CI050001846','566','N/A','2026-11-13 16:37:52'),
('CI050001847','566','N/A','2026-11-13 16:37:52'),
('CI050001848','566','N/A','2026-11-13 16:37:52'),
('CI050001933','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001934','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001935','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001936','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001937','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001938','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001939','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001940','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001941','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001942','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001943','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001944','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001945','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001946','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001947','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050001948','536','BOTA 500 CUERO GRASO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI050002033','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002034','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002035','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002036','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002037','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002038','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002039','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002040','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002041','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002042','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002043','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002044','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002045','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002046','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002047','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI050002048','549','BOTA 500 NGR CUERO SEMIGRASO CP PU DE RH','2026-11-26 17:02:40'),
('CI070001133','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001134','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001135','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001136','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001137','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001138','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001139','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001140','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001141','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001142','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001143','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001144','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001145','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001146','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001147','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001148','666','CORTE BO 700 MICROFIBRA CAFE CP','2026-11-26 17:02:40'),
('CI070001233','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001234','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001235','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001236','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001237','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001238','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001239','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001240','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001241','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001242','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001243','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001244','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001245','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001246','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001247','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001248','667','CORTE BO 700 BLANCA CP','2026-11-26 17:02:40'),
('CI070001433','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001434','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001435','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001436','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001437','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001438','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001439','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001440','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001441','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001442','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001443','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001444','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001445','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001446','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001447','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001448','669','BOTA 700 CUERO NEGRO CP PU PU DE RH','2026-11-26 17:02:40'),
('CI070001533','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001534','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001535','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001536','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001537','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001538','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001539','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001540','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001541','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001542','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001543','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001544','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001545','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001546','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001547','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070001548','658','BOTA 700 CUERO CAFE CP PU DE RH','2026-11-26 17:02:40'),
('CI070002633','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002634','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002635','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002636','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002637','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002638','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002639','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002640','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002641','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002642','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002643','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002644','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002645','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002646','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002647','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070002648','670','BOTA 700 CUERO NEGRA CP PU DE RH CV','2026-11-26 17:02:40'),
('CI070003233','672','N/A','2026-11-13 16:37:52'),
('CI070003234','672','N/A','2026-11-13 16:37:52'),
('CI070003235','672','N/A','2026-11-13 16:37:52'),
('CI070003236','672','N/A','2026-11-13 16:37:52'),
('CI070003237','672','N/A','2026-11-13 16:37:52'),
('CI070003238','672','N/A','2026-11-13 16:37:52'),
('CI070003239','672','N/A','2026-11-13 16:37:52'),
('CI070003240','672','N/A','2026-11-13 16:37:52'),
('CI070003241','672','N/A','2026-11-13 16:37:52'),
('CI070003242','672','N/A','2026-11-13 16:37:52'),
('CI070003243','672','N/A','2026-11-13 16:37:52'),
('CI070003244','672','N/A','2026-11-13 16:37:52'),
('CI070003245','672','N/A','2026-11-13 16:37:52'),
('CI070003246','672','N/A','2026-11-13 16:37:52'),
('CI070003247','672','N/A','2026-11-13 16:37:52'),
('CI070003248','672','N/A','2026-11-13 16:37:52'),
('CI070003333','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003334','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003335','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003336','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003337','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003338','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003339','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003340','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003341','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003342','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003343','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003344','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003345','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003346','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003347','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003348','690','BOTA 700 NEGRA/FUCSIA CP PU DE RH','2026-11-26 17:02:40'),
('CI070003433','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003434','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003435','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003436','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003437','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003438','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003439','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003440','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003441','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003442','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003443','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003444','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003445','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003446','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003447','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070003448','668','CORTE BO 700 MICROPIEL NGR/ROJA CP','2026-11-26 17:02:40'),
('CI070004333','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004334','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004335','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004336','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004337','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004338','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004339','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004340','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004341','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004342','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004343','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004344','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004345','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004346','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004347','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004348','617','BOTA 700 CUERO NEGRO CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004533','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004534','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004535','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004536','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004537','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004538','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004539','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004540','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004541','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004542','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004543','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004544','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004545','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004546','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004547','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI070004548','656','BOTA 700 CUERO CAFE CP METATARSAL PU/PU','2026-11-26 17:02:40'),
('CI071801033','718','N/A','2026-11-13 16:37:52'),
('CI071801034','718','N/A','2026-11-13 16:37:52'),
('CI071801035','718','N/A','2026-11-13 16:37:52'),
('CI071801036','718','N/A','2026-11-13 16:37:52'),
('CI071801037','718','N/A','2026-11-13 16:37:52'),
('CI071801038','718','N/A','2026-11-13 16:37:52'),
('CI071801039','718','N/A','2026-11-13 16:37:52'),
('CI071801040','718','N/A','2026-11-13 16:37:52'),
('CI071801041','718','N/A','2026-11-13 16:37:52'),
('CI071801042','718','N/A','2026-11-13 16:37:52'),
('CI071801043','718','N/A','2026-11-13 16:37:52'),
('CI071801044','718','N/A','2026-11-13 16:37:52'),
('CI071801045','718','N/A','2026-11-13 16:37:52'),
('CI071801046','718','N/A','2026-11-13 16:37:52'),
('CI071801047','718','N/A','2026-11-13 16:37:52'),
('CI071801048','718','N/A','2026-11-13 16:37:52'),
('CI072001033','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001034','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001035','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001036','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001037','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001038','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001039','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001040','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001041','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001042','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001043','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001044','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001045','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001046','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001047','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001048','701','BM 701 NG SKT NG/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001133','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001134','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001135','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001136','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001137','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001138','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001139','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001140','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001141','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001142','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001143','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001144','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001145','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001146','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001147','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001148','713','BM 701 C SKT NG/ BG PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001233','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001234','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001235','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001236','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001237','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001238','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001239','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001240','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001241','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001242','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001243','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001244','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001245','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001246','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001247','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072001248','709','BM 701 BLANCA SKT G/G PP 2PU DE RH','2026-11-26 17:02:40'),
('CI072003333','705','N/A','2026-11-13 16:37:52'),
('CI072003334','705','N/A','2026-11-13 16:37:52'),
('CI072003335','705','N/A','2026-11-13 16:37:52'),
('CI072003336','705','N/A','2026-11-13 16:37:52'),
('CI072003337','705','N/A','2026-11-13 16:37:52'),
('CI072003338','705','N/A','2026-11-13 16:37:52'),
('CI072003339','705','N/A','2026-11-13 16:37:52'),
('CI072003340','705','N/A','2026-11-13 16:37:52'),
('CI072003341','705','N/A','2026-11-13 16:37:52'),
('CI072003342','705','N/A','2026-11-13 16:37:52'),
('CI072003343','705','N/A','2026-11-13 16:37:52'),
('CI072003344','705','N/A','2026-11-13 16:37:52'),
('CI072003345','705','N/A','2026-11-13 16:37:52'),
('CI072003346','705','N/A','2026-11-13 16:37:52'),
('CI072003347','705','N/A','2026-11-13 16:37:52'),
('CI072003348','705','N/A','2026-11-13 16:37:52'),
('CI072101033','444','N/A','2026-11-13 16:37:52'),
('CI072101034','444','N/A','2026-11-13 16:37:52'),
('CI072101035','444','N/A','2026-11-13 16:37:52'),
('CI072101036','444','N/A','2026-11-13 16:37:52'),
('CI072101037','444','N/A','2026-11-13 16:37:52'),
('CI072101038','444','N/A','2026-11-13 16:37:52'),
('CI072101039','444','N/A','2026-11-13 16:37:52'),
('CI072101040','444','N/A','2026-11-13 16:37:52'),
('CI072101041','444','N/A','2026-11-13 16:37:52'),
('CI072101042','444','N/A','2026-11-13 16:37:52'),
('CI072101043','444','N/A','2026-11-13 16:37:52'),
('CI072101044','444','N/A','2026-11-13 16:37:52'),
('CI072101045','444','N/A','2026-11-13 16:37:52'),
('CI072101046','444','N/A','2026-11-13 16:37:52'),
('CI072101047','444','N/A','2026-11-13 16:37:52'),
('CI072101048','444','N/A','2026-11-13 16:37:52'),
('CV010001633','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001634','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001635','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001636','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001637','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001638','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001639','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001640','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001641','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001642','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001643','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001644','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001645','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001646','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001647','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001648','103','BOTA 100 CENTAURO SIENA','2026-11-26 17:02:40'),
('CV010001731','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001732','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001733','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001734','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001735','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001736','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001737','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001738','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001739','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001740','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001741','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001742','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001743','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001744','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001745','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001746','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001747','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001748','102','BOTA 100 CENTAURO ORO','2026-11-26 17:02:40'),
('CV010001833','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001834','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001835','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001836','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001837','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001838','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001839','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001840','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001841','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001842','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001843','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001844','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001845','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001846','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001847','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010001848','101','BOTA 100 CENTAURO CHOCOLATE','2026-11-26 17:02:40'),
('CV010002533','159','N/A','2026-11-13 16:37:52'),
('CV010002534','159','N/A','2026-11-13 16:37:52'),
('CV010002535','159','N/A','2026-11-13 16:37:52'),
('CV010002536','159','N/A','2026-11-13 16:37:52'),
('CV010002537','159','N/A','2026-11-13 16:37:52'),
('CV010002538','159','N/A','2026-11-13 16:37:52'),
('CV010002539','159','N/A','2026-11-13 16:37:52'),
('CV010002540','159','N/A','2026-11-13 16:37:52'),
('CV010002541','159','N/A','2026-11-13 16:37:52'),
('CV010002542','159','N/A','2026-11-13 16:37:52'),
('CV010002543','159','N/A','2026-11-13 16:37:52'),
('CV010002544','159','N/A','2026-11-13 16:37:52'),
('CV010002545','159','N/A','2026-11-13 16:37:52'),
('CV010002546','159','N/A','2026-11-13 16:37:52'),
('CV010002547','159','N/A','2026-11-13 16:37:52'),
('CV010002548','159','N/A','2026-11-13 16:37:52'),
('CV010101433','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101434','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101435','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101436','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101437','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101438','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101439','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101440','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101441','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101442','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101443','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101444','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101445','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101446','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101447','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010101448','108','BOTA 101 TERRANOVA NEGRA','2026-11-26 17:02:40'),
('CV010102333','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102334','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102335','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102336','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102337','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102338','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102339','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102340','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102341','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102342','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102343','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102344','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102345','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102346','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102347','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102348','110','BOTA 101 TERRANOVA AMARILLA DE','2026-11-26 17:02:40'),
('CV010102433','107','N/A','2026-11-13 16:37:52'),
('CV010102434','107','N/A','2026-11-13 16:37:52'),
('CV010102435','107','N/A','2026-11-13 16:37:52'),
('CV010102436','107','N/A','2026-11-13 16:37:52'),
('CV010102437','107','N/A','2026-11-13 16:37:52'),
('CV010102438','107','N/A','2026-11-13 16:37:52'),
('CV010102439','107','N/A','2026-11-13 16:37:52'),
('CV010102440','107','N/A','2026-11-13 16:37:52'),
('CV010102441','107','N/A','2026-11-13 16:37:52'),
('CV010102442','107','N/A','2026-11-13 16:37:52'),
('CV010102443','107','N/A','2026-11-13 16:37:52'),
('CV010102444','107','N/A','2026-11-13 16:37:52'),
('CV010102445','107','N/A','2026-11-13 16:37:52'),
('CV010102446','107','N/A','2026-11-13 16:37:52'),
('CV010102447','107','N/A','2026-11-13 16:37:52'),
('CV010102448','107','N/A','2026-11-13 16:37:52'),
('CV010102833','114','N/A','2026-11-13 16:37:52'),
('CV010102834','114','N/A','2026-11-13 16:37:52'),
('CV010102835','114','N/A','2026-11-13 16:37:52'),
('CV010102836','114','N/A','2026-11-13 16:37:52'),
('CV010102837','114','N/A','2026-11-13 16:37:52'),
('CV010102838','114','N/A','2026-11-13 16:37:52'),
('CV010102839','114','N/A','2026-11-13 16:37:52'),
('CV010102840','114','N/A','2026-11-13 16:37:52'),
('CV010102841','114','N/A','2026-11-13 16:37:52'),
('CV010102842','114','N/A','2026-11-13 16:37:52'),
('CV010102843','114','N/A','2026-11-13 16:37:52'),
('CV010102844','114','N/A','2026-11-13 16:37:52'),
('CV010102845','114','N/A','2026-11-13 16:37:52'),
('CV010102846','114','N/A','2026-11-13 16:37:52'),
('CV010102847','114','N/A','2026-11-13 16:37:52'),
('CV010102848','114','N/A','2026-11-13 16:37:52'),
('CV010103233','109','N/A','2026-11-13 16:37:52'),
('CV010103234','109','N/A','2026-11-13 16:37:52'),
('CV010103235','109','N/A','2026-11-13 16:37:52'),
('CV010103236','109','N/A','2026-11-13 16:37:52'),
('CV010103237','109','N/A','2026-11-13 16:37:52'),
('CV010103238','109','N/A','2026-11-13 16:37:52'),
('CV010103239','109','N/A','2026-11-13 16:37:52'),
('CV010103240','109','N/A','2026-11-13 16:37:52'),
('CV010103241','109','N/A','2026-11-13 16:37:52'),
('CV010103242','109','N/A','2026-11-13 16:37:52'),
('CV010103243','109','N/A','2026-11-13 16:37:52'),
('CV010103244','109','N/A','2026-11-13 16:37:52'),
('CV010103245','109','N/A','2026-11-13 16:37:52'),
('CV010103246','109','N/A','2026-11-13 16:37:52'),
('CV010103247','109','N/A','2026-11-13 16:37:52'),
('CV010103248','109','N/A','2026-11-13 16:37:52'),
('CV010104133','119','N/A','2026-11-13 16:37:52'),
('CV010104134','119','N/A','2026-11-13 16:37:52'),
('CV010104135','119','N/A','2026-11-13 16:37:52'),
('CV010104136','119','N/A','2026-11-13 16:37:52'),
('CV010104137','119','N/A','2026-11-13 16:37:52'),
('CV010104138','119','N/A','2026-11-13 16:37:52'),
('CV010104139','119','N/A','2026-11-13 16:37:52'),
('CV010104140','119','N/A','2026-11-13 16:37:52'),
('CV010104141','119','N/A','2026-11-13 16:37:52'),
('CV010104142','119','N/A','2026-11-13 16:37:52'),
('CV010104143','119','N/A','2026-11-13 16:37:52'),
('CV010104144','119','N/A','2026-11-13 16:37:52'),
('CV010104145','119','N/A','2026-11-13 16:37:52'),
('CV010104146','119','N/A','2026-11-13 16:37:52'),
('CV010104147','119','N/A','2026-11-13 16:37:52'),
('CV010104148','119','N/A','2026-11-13 16:37:52'),
('CV010201433','106','N/A','2026-11-13 16:37:52'),
('CV010201434','106','N/A','2026-11-13 16:37:52'),
('CV010201435','106','N/A','2026-11-13 16:37:52'),
('CV010201436','106','N/A','2026-11-13 16:37:52'),
('CV010201437','106','N/A','2026-11-13 16:37:52'),
('CV010201438','106','N/A','2026-11-13 16:37:52'),
('CV010201439','106','N/A','2026-11-13 16:37:52'),
('CV010201440','106','N/A','2026-11-13 16:37:52'),
('CV010201441','106','N/A','2026-11-13 16:37:52'),
('CV010201442','106','N/A','2026-11-13 16:37:52'),
('CV010201443','106','N/A','2026-11-13 16:37:52'),
('CV010201444','106','N/A','2026-11-13 16:37:52'),
('CV010201445','106','N/A','2026-11-13 16:37:52'),
('CV010201446','106','N/A','2026-11-13 16:37:52'),
('CV010201447','106','N/A','2026-11-13 16:37:52'),
('CV010201448','106','N/A','2026-11-13 16:37:52'),
('CV010302733','111','N/A','2026-11-13 16:37:52'),
('CV010302734','111','N/A','2026-11-13 16:37:52'),
('CV010302735','111','N/A','2026-11-13 16:37:52'),
('CV010302736','111','N/A','2026-11-13 16:37:52'),
('CV010302737','111','N/A','2026-11-13 16:37:52'),
('CV010302738','111','N/A','2026-11-13 16:37:52'),
('CV010302739','111','N/A','2026-11-13 16:37:52'),
('CV010302740','111','N/A','2026-11-13 16:37:52'),
('CV010302741','111','N/A','2026-11-13 16:37:52'),
('CV010302742','111','N/A','2026-11-13 16:37:52'),
('CV010302743','111','N/A','2026-11-13 16:37:52'),
('CV010302744','111','N/A','2026-11-13 16:37:52'),
('CV010302745','111','N/A','2026-11-13 16:37:52'),
('CV010302746','111','N/A','2026-11-13 16:37:52'),
('CV010302747','111','N/A','2026-11-13 16:37:52'),
('CV010302748','111','N/A','2026-11-13 16:37:52'),
('CV010401433','201','N/A','2026-11-13 16:37:52'),
('CV010401434','201','N/A','2026-11-13 16:37:52'),
('CV010401435','201','N/A','2026-11-13 16:37:52'),
('CV010401436','201','N/A','2026-11-13 16:37:52'),
('CV010401437','201','N/A','2026-11-13 16:37:52'),
('CV010401438','201','N/A','2026-11-13 16:37:52'),
('CV010401439','201','N/A','2026-11-13 16:37:52'),
('CV010401440','201','N/A','2026-11-13 16:37:52'),
('CV010401441','201','N/A','2026-11-13 16:37:52'),
('CV010401442','201','N/A','2026-11-13 16:37:52'),
('CV010401443','201','N/A','2026-11-13 16:37:52'),
('CV010401444','201','N/A','2026-11-13 16:37:52'),
('CV010401445','201','N/A','2026-11-13 16:37:52'),
('CV010401446','201','N/A','2026-11-13 16:37:52'),
('CV010401447','201','N/A','2026-11-13 16:37:52'),
('CV010401448','201','N/A','2026-11-13 16:37:52'),
('CV010502433','242','N/A','2026-11-13 16:37:52'),
('CV010502434','242','N/A','2026-11-13 16:37:52'),
('CV010502435','242','N/A','2026-11-13 16:37:52'),
('CV010502436','242','N/A','2026-11-13 16:37:52'),
('CV010502437','242','N/A','2026-11-13 16:37:52'),
('CV010502438','242','N/A','2026-11-13 16:37:52'),
('CV010502439','242','N/A','2026-11-13 16:37:52'),
('CV010502440','242','N/A','2026-11-13 16:37:52'),
('CV010502441','242','N/A','2026-11-13 16:37:52'),
('CV010502442','242','N/A','2026-11-13 16:37:52'),
('CV010502443','242','N/A','2026-11-13 16:37:52'),
('CV010502444','242','N/A','2026-11-13 16:37:52'),
('CV010502445','242','N/A','2026-11-13 16:37:52'),
('CV010502446','242','N/A','2026-11-13 16:37:52'),
('CV010502447','242','N/A','2026-11-13 16:37:52'),
('CV010502448','242','N/A','2026-11-13 16:37:52'),
('CV010602333','115','N/A','2026-11-13 16:37:52'),
('CV010602334','115','N/A','2026-11-13 16:37:52'),
('CV010602335','115','N/A','2026-11-13 16:37:52'),
('CV010602336','115','N/A','2026-11-13 16:37:52'),
('CV010602337','115','N/A','2026-11-13 16:37:52'),
('CV010602338','115','N/A','2026-11-13 16:37:52'),
('CV010602339','115','N/A','2026-11-13 16:37:52'),
('CV010602340','115','N/A','2026-11-13 16:37:52'),
('CV010602341','115','N/A','2026-11-13 16:37:52'),
('CV010602342','115','N/A','2026-11-13 16:37:52'),
('CV010602343','115','N/A','2026-11-13 16:37:52'),
('CV010602344','115','N/A','2026-11-13 16:37:52'),
('CV010602345','115','N/A','2026-11-13 16:37:52'),
('CV010602346','115','N/A','2026-11-13 16:37:52'),
('CV010602347','115','N/A','2026-11-13 16:37:52'),
('CV010602348','115','N/A','2026-11-13 16:37:52'),
('CV010701433','113','N/A','2026-11-13 16:37:52'),
('CV010701434','113','N/A','2026-11-13 16:37:52'),
('CV010701435','113','N/A','2026-11-13 16:37:52'),
('CV010701436','113','N/A','2026-11-13 16:37:52'),
('CV010701437','113','N/A','2026-11-13 16:37:52'),
('CV010701438','113','N/A','2026-11-13 16:37:52'),
('CV010701439','113','N/A','2026-11-13 16:37:52'),
('CV010701440','113','N/A','2026-11-13 16:37:52'),
('CV010701441','113','N/A','2026-11-13 16:37:52'),
('CV010701442','113','N/A','2026-11-13 16:37:52'),
('CV010701443','113','N/A','2026-11-13 16:37:52'),
('CV010701444','113','N/A','2026-11-13 16:37:52'),
('CV010701445','113','N/A','2026-11-13 16:37:52'),
('CV010701446','113','N/A','2026-11-13 16:37:52'),
('CV010701447','113','N/A','2026-11-13 16:37:52'),
('CV010701448','113','N/A','2026-11-13 16:37:52'),
('CV010702433','156','N/A','2026-11-13 16:37:52'),
('CV010702434','156','N/A','2026-11-13 16:37:52'),
('CV010702435','156','N/A','2026-11-13 16:37:52'),
('CV010702436','156','N/A','2026-11-13 16:37:52'),
('CV010702437','156','N/A','2026-11-13 16:37:52'),
('CV010702438','156','N/A','2026-11-13 16:37:52'),
('CV010702439','156','N/A','2026-11-13 16:37:52'),
('CV010702440','156','N/A','2026-11-13 16:37:52'),
('CV010702441','156','N/A','2026-11-13 16:37:52'),
('CV010702442','156','N/A','2026-11-13 16:37:52'),
('CV010702443','156','N/A','2026-11-13 16:37:52'),
('CV010702444','156','N/A','2026-11-13 16:37:52'),
('CV010702445','156','N/A','2026-11-13 16:37:52'),
('CV010702446','156','N/A','2026-11-13 16:37:52'),
('CV010702447','156','N/A','2026-11-13 16:37:52'),
('CV010702448','156','N/A','2026-11-13 16:37:52'),
('CV010801433','205','N/A','2026-11-13 16:37:52'),
('CV010801434','205','N/A','2026-11-13 16:37:52'),
('CV010801435','205','N/A','2026-11-13 16:37:52'),
('CV010801436','205','N/A','2026-11-13 16:37:52'),
('CV010801437','205','N/A','2026-11-13 16:37:52'),
('CV010801438','205','N/A','2026-11-13 16:37:52'),
('CV010801439','205','N/A','2026-11-13 16:37:52'),
('CV010801440','205','N/A','2026-11-13 16:37:52'),
('CV010801441','205','N/A','2026-11-13 16:37:52'),
('CV010801442','205','N/A','2026-11-13 16:37:52'),
('CV010801443','205','N/A','2026-11-13 16:37:52'),
('CV010801444','205','N/A','2026-11-13 16:37:52'),
('CV010801445','205','N/A','2026-11-13 16:37:52'),
('CV010801446','205','N/A','2026-11-13 16:37:52'),
('CV010801447','205','N/A','2026-11-13 16:37:52'),
('CV010801448','205','N/A','2026-11-13 16:37:52'),
('CV010901433','203','N/A','2026-11-13 16:37:52'),
('CV010901434','203','N/A','2026-11-13 16:37:52'),
('CV010901435','203','N/A','2026-11-13 16:37:52'),
('CV010901436','203','N/A','2026-11-13 16:37:52'),
('CV010901437','203','N/A','2026-11-13 16:37:52'),
('CV010901438','203','N/A','2026-11-13 16:37:52'),
('CV010901439','203','N/A','2026-11-13 16:37:52'),
('CV010901440','203','N/A','2026-11-13 16:37:52'),
('CV010901441','203','N/A','2026-11-13 16:37:52'),
('CV010901442','203','N/A','2026-11-13 16:37:52'),
('CV010901443','203','N/A','2026-11-13 16:37:52'),
('CV010901444','203','N/A','2026-11-13 16:37:52'),
('CV010901445','203','N/A','2026-11-13 16:37:52'),
('CV010901446','203','N/A','2026-11-13 16:37:52'),
('CV010901447','203','N/A','2026-11-13 16:37:52'),
('CV010901448','203','N/A','2026-11-13 16:37:52'),
('CV011001433','105','N/A','2026-11-13 16:37:52'),
('CV011001434','105','N/A','2026-11-13 16:37:52'),
('CV011001435','105','N/A','2026-11-13 16:37:52'),
('CV011001436','105','N/A','2026-11-13 16:37:52'),
('CV011001437','105','N/A','2026-11-13 16:37:52'),
('CV011001438','105','N/A','2026-11-13 16:37:52'),
('CV011001439','105','N/A','2026-11-13 16:37:52'),
('CV011001440','105','N/A','2026-11-13 16:37:52'),
('CV011001441','105','N/A','2026-11-13 16:37:52'),
('CV011001442','105','N/A','2026-11-13 16:37:52'),
('CV011001443','105','N/A','2026-11-13 16:37:52'),
('CV011001444','105','N/A','2026-11-13 16:37:52'),
('CV011001445','105','N/A','2026-11-13 16:37:52'),
('CV011001446','105','N/A','2026-11-13 16:37:52'),
('CV011001447','105','N/A','2026-11-13 16:37:52'),
('CV011001448','105','N/A','2026-11-13 16:37:52'),
('CV011002433','104','N/A','2026-11-13 16:37:52'),
('CV011002434','104','N/A','2026-11-13 16:37:52'),
('CV011002435','104','N/A','2026-11-13 16:37:52'),
('CV011002436','104','N/A','2026-11-13 16:37:52'),
('CV011002437','104','N/A','2026-11-13 16:37:52'),
('CV011002438','104','N/A','2026-11-13 16:37:52'),
('CV011002439','104','N/A','2026-11-13 16:37:52'),
('CV011002440','104','N/A','2026-11-13 16:37:52'),
('CV011002441','104','N/A','2026-11-13 16:37:52'),
('CV011002442','104','N/A','2026-11-13 16:37:52'),
('CV011002443','104','N/A','2026-11-13 16:37:52'),
('CV011002444','104','N/A','2026-11-13 16:37:52'),
('CV011002445','104','N/A','2026-11-13 16:37:52'),
('CV011002446','104','N/A','2026-11-13 16:37:52'),
('CV011002447','104','N/A','2026-11-13 16:37:52'),
('CV011002448','104','N/A','2026-11-13 16:37:52'),
('CV011101433','112','N/A','2026-11-13 16:37:52'),
('CV011101434','112','N/A','2026-11-13 16:37:52'),
('CV011101435','112','N/A','2026-11-13 16:37:52'),
('CV011101436','112','N/A','2026-11-13 16:37:52'),
('CV011101437','112','N/A','2026-11-13 16:37:52'),
('CV011101438','112','N/A','2026-11-13 16:37:52'),
('CV011101439','112','N/A','2026-11-13 16:37:52'),
('CV011101440','112','N/A','2026-11-13 16:37:52'),
('CV011101441','112','N/A','2026-11-13 16:37:52'),
('CV011101442','112','N/A','2026-11-13 16:37:52'),
('CV011101443','112','N/A','2026-11-13 16:37:52'),
('CV011101444','112','N/A','2026-11-13 16:37:52'),
('CV011101445','112','N/A','2026-11-13 16:37:52'),
('CV011101446','112','N/A','2026-11-13 16:37:52'),
('CV011101447','112','N/A','2026-11-13 16:37:52'),
('CV011101448','112','N/A','2026-11-13 16:37:52'),
('CV011102133','123','N/A','2026-11-13 16:37:52'),
('CV011102134','123','N/A','2026-11-13 16:37:52'),
('CV011102135','123','N/A','2026-11-13 16:37:52'),
('CV011102136','123','N/A','2026-11-13 16:37:52'),
('CV011102137','123','N/A','2026-11-13 16:37:52'),
('CV011102138','123','N/A','2026-11-13 16:37:52'),
('CV011102139','123','N/A','2026-11-13 16:37:52'),
('CV011102140','123','N/A','2026-11-13 16:37:52'),
('CV011102141','123','N/A','2026-11-13 16:37:52'),
('CV011102142','123','N/A','2026-11-13 16:37:52'),
('CV011102143','123','N/A','2026-11-13 16:37:52'),
('CV011102144','123','N/A','2026-11-13 16:37:52'),
('CV011102145','123','N/A','2026-11-13 16:37:52'),
('CV011102146','123','N/A','2026-11-13 16:37:52'),
('CV011102147','123','N/A','2026-11-13 16:37:52'),
('CV011102148','123','N/A','2026-11-13 16:37:52'),
('CV011201433','117','N/A','2026-11-13 16:37:52'),
('CV011201434','117','N/A','2026-11-13 16:37:52'),
('CV011201435','117','N/A','2026-11-13 16:37:52'),
('CV011201436','117','N/A','2026-11-13 16:37:52'),
('CV011201437','117','N/A','2026-11-13 16:37:52'),
('CV011201438','117','N/A','2026-11-13 16:37:52'),
('CV011201439','117','N/A','2026-11-13 16:37:52'),
('CV011201440','117','N/A','2026-11-13 16:37:52'),
('CV011201441','117','N/A','2026-11-13 16:37:52'),
('CV011201442','117','N/A','2026-11-13 16:37:52'),
('CV011201443','117','N/A','2026-11-13 16:37:52'),
('CV011201444','117','N/A','2026-11-13 16:37:52'),
('CV011201445','117','N/A','2026-11-13 16:37:52'),
('CV011201446','117','N/A','2026-11-13 16:37:52'),
('CV011201447','117','N/A','2026-11-13 16:37:52'),
('CV011201448','117','N/A','2026-11-13 16:37:52'),
('CV011202433','118','N/A','2026-11-13 16:37:52'),
('CV011202434','118','N/A','2026-11-13 16:37:52'),
('CV011202435','118','N/A','2026-11-13 16:37:52'),
('CV011202436','118','N/A','2026-11-13 16:37:52'),
('CV011202437','118','N/A','2026-11-13 16:37:52'),
('CV011202438','118','N/A','2026-11-13 16:37:52'),
('CV011202439','118','N/A','2026-11-13 16:37:52'),
('CV011202440','118','N/A','2026-11-13 16:37:52'),
('CV011202441','118','N/A','2026-11-13 16:37:52'),
('CV011202442','118','N/A','2026-11-13 16:37:52'),
('CV011202443','118','N/A','2026-11-13 16:37:52'),
('CV011202444','118','N/A','2026-11-13 16:37:52'),
('CV011202445','118','N/A','2026-11-13 16:37:52'),
('CV011202446','118','N/A','2026-11-13 16:37:52'),
('CV011202447','118','N/A','2026-11-13 16:37:52'),
('CV011202448','118','N/A','2026-11-13 16:37:52'),
('CV011302933','121','N/A','2026-11-13 16:37:52'),
('CV011302934','121','N/A','2026-11-13 16:37:52'),
('CV011302935','121','N/A','2026-11-13 16:37:52'),
('CV011302936','121','N/A','2026-11-13 16:37:52'),
('CV011302937','121','N/A','2026-11-13 16:37:52'),
('CV011302938','121','N/A','2026-11-13 16:37:52'),
('CV011302939','121','N/A','2026-11-13 16:37:52'),
('CV011302940','121','N/A','2026-11-13 16:37:52'),
('CV011302941','121','N/A','2026-11-13 16:37:52'),
('CV011302942','121','N/A','2026-11-13 16:37:52'),
('CV011302943','121','N/A','2026-11-13 16:37:52'),
('CV011302944','121','N/A','2026-11-13 16:37:52'),
('CV011302945','121','N/A','2026-11-13 16:37:52'),
('CV011302946','121','N/A','2026-11-13 16:37:52'),
('CV011302947','121','N/A','2026-11-13 16:37:52'),
('CV011302948','121','N/A','2026-11-13 16:37:52'),
('CV011401433','122','N/A','2026-11-13 16:37:52'),
('CV011401434','122','N/A','2026-11-13 16:37:52'),
('CV011401435','122','N/A','2026-11-13 16:37:52'),
('CV011401436','122','N/A','2026-11-13 16:37:52'),
('CV011401437','122','N/A','2026-11-13 16:37:52'),
('CV011401438','122','N/A','2026-11-13 16:37:52'),
('CV011401439','122','N/A','2026-11-13 16:37:52'),
('CV011401440','122','N/A','2026-11-13 16:37:52'),
('CV011401441','122','N/A','2026-11-13 16:37:52'),
('CV011401442','122','N/A','2026-11-13 16:37:52'),
('CV011401443','122','N/A','2026-11-13 16:37:52'),
('CV011401444','122','N/A','2026-11-13 16:37:52'),
('CV011401445','122','N/A','2026-11-13 16:37:52'),
('CV011401446','122','N/A','2026-11-13 16:37:52'),
('CV011401447','122','N/A','2026-11-13 16:37:52'),
('CV011401448','122','N/A','2026-11-13 16:37:52'),
('CV011501433','204','N/A','2026-11-13 16:37:52'),
('CV011501434','204','N/A','2026-11-13 16:37:52'),
('CV011501435','204','N/A','2026-11-13 16:37:52'),
('CV011501436','204','N/A','2026-11-13 16:37:52'),
('CV011501437','204','N/A','2026-11-13 16:37:52'),
('CV011501438','204','N/A','2026-11-13 16:37:52'),
('CV011501439','204','N/A','2026-11-13 16:37:52'),
('CV011501440','204','N/A','2026-11-13 16:37:52'),
('CV011501441','204','N/A','2026-11-13 16:37:52'),
('CV011501442','204','N/A','2026-11-13 16:37:52'),
('CV011501443','204','N/A','2026-11-13 16:37:52'),
('CV011501444','204','N/A','2026-11-13 16:37:52'),
('CV011501445','204','N/A','2026-11-13 16:37:52'),
('CV011501446','204','N/A','2026-11-13 16:37:52'),
('CV011501447','204','N/A','2026-11-13 16:37:52'),
('CV011501448','204','N/A','2026-11-13 16:37:52');
/*!40000 ALTER TABLE `sku_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `id_bodega` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `contrasena` varchar(255) NOT NULL,
  `rol` enum('ADMINISTRADOR','OPERARIO','SUPERVISOR','LOGISTICA') DEFAULT NULL,
  `estado` enum('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_usuario`),
  KEY `id_bodega` (`id_bodega`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES
(1,1,'Gian','programador@calzado70.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','ADMINISTRADOR','ACTIVO','2025-06-26 17:22:26'),
(2,1,'camilo','Camilo@calzado70.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','SUPERVISOR','ACTIVO','2026-01-14 18:52:32'),
(3,23,'pepe','pepito@gmail.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','SUPERVISOR','ACTIVO','2026-01-14 19:43:54'),
(4,21,'sandra','guarnecidadproceso@calzado70.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','SUPERVISOR','ACTIVO','2026-03-09 19:54:17'),
(5,2,'juan','montaje@calzado70.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','OPERARIO','ACTIVO','2026-04-07 13:55:47'),
(7,1,'carlos','P@cazlado70.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','ADMINISTRADOR','ACTIVO','2026-05-14 20:23:10'),
(8,6,'luisa','Luisa@calzado70.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','SUPERVISOR','ACTIVO','2026-06-01 12:38:17'),
(9,25,'julian','julian@calzado70.com','$2b$10$rGlyJ5qH6BZagIPk.qGEfulU6E1yG6bSUFJa7b/OoMx9uW7GMvgPS','OPERARIO','ACTIVO','2026-08-13 20:39:55'),
(12,21,'prueba supervisor','montajecalzado@gmail.com','$2b$10$Wcv1ksBZn548pdf85GFuTe004FLyVP56dInTri7NXBHtaC/DP1tEe','SUPERVISOR','ACTIVO','2026-10-28 22:50:28');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `vista_inventario_con_observacion`
--

DROP TABLE IF EXISTS `vista_inventario_con_observacion`;
/*!50001 DROP VIEW IF EXISTS `vista_inventario_con_observacion`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vista_inventario_con_observacion` AS SELECT
 1 AS `id_inventario`,
  1 AS `id_producto`,
  1 AS `codigo`,
  1 AS `caracteristica`,
  1 AS `id_bodega`,
  1 AS `bodega`,
  1 AS `cantidad_disponible`,
  1 AS `cantidad_reservada`,
  1 AS `fecha_actualizacion`,
  1 AS `ultima_observacion` */;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'betrost'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_caracteristica_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_caracteristica_producto`(IN `p_codigo_producto` VARCHAR(50), IN `p_nueva_caracteristica` VARCHAR(255), OUT `p_mensaje` VARCHAR(255))
BEGIN
    DECLARE v_producto_existe INT;

    
    SELECT COUNT(*) INTO v_producto_existe
    FROM productos
    WHERE codigo = p_codigo_producto AND estado = 'ACTIVO';

    IF v_producto_existe = 0 THEN
        SET p_mensaje = 'Producto no encontrado o inactivo';
    ELSE
        UPDATE productos
        SET caracteristica = p_nueva_caracteristica
        WHERE codigo = p_codigo_producto;

        SET p_mensaje = 'Caracter??stica actualizada correctamente';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_agregar_producto_sesion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_agregar_producto_sesion`(IN `p_id_sesion` INT, IN `p_codigo_producto` VARCHAR(50), IN `p_cantidad` DECIMAL(10,1), OUT `p_mensaje` VARCHAR(255))
BEGIN
    DECLARE v_id_producto INT DEFAULT 0;
    DECLARE v_estado_sesion VARCHAR(20);
    DECLARE v_cantidad_actual DECIMAL(10,1) DEFAULT 0;
    DECLARE v_producto_inactivo INT DEFAULT 0;
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensaje = 'Error al agregar producto a la sesi??n';
    END;

    START TRANSACTION;
    
    SELECT estado INTO v_estado_sesion
    FROM sesiones_escaneo 
    WHERE id_sesion = p_id_sesion;
    
    IF v_estado_sesion != 'ACTIVA' THEN
        SET p_mensaje = 'La sesi??n no est?? activa';
        ROLLBACK;
    ELSE
        
        SELECT id_producto INTO v_id_producto
        FROM productos 
        WHERE codigo = p_codigo_producto AND estado = 'ACTIVO';
        
        IF v_id_producto = 0 THEN
            
            SELECT COUNT(*) INTO v_producto_inactivo
            FROM productos
            WHERE codigo = p_codigo_producto AND estado = 'INACTIVO';
            
            IF v_producto_inactivo > 0 THEN
                UPDATE productos
                SET estado = 'ACTIVO'
                WHERE codigo = p_codigo_producto;
                
                SELECT id_producto INTO v_id_producto
                FROM productos
                WHERE codigo = p_codigo_producto;
            ELSE
                
                INSERT INTO productos (codigo, caracteristica, estado, fecha_creacion)
                VALUES (p_codigo_producto, '', 'ACTIVO', NOW());
                
                SET v_id_producto = LAST_INSERT_ID();
            END IF;
        END IF;
        
        
        SELECT IFNULL(cantidad_escaneada, 0) INTO v_cantidad_actual
        FROM detalles_escaneo 
        WHERE id_sesion = p_id_sesion AND id_producto = v_id_producto;
        
        IF v_cantidad_actual > 0 THEN
            
            UPDATE detalles_escaneo 
            SET cantidad_escaneada = cantidad_escaneada + p_cantidad,
                fecha_escaneo = CURRENT_TIMESTAMP
            WHERE id_sesion = p_id_sesion AND id_producto = v_id_producto;
        ELSE
            
            INSERT INTO detalles_escaneo (id_sesion, id_producto, cantidad_escaneada)
            VALUES (p_id_sesion, v_id_producto, p_cantidad);
        END IF;
        
        SET p_mensaje = 'Producto agregado correctamente';
        COMMIT;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ajustar_inventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ajustar_inventario`(IN `p_id_bodega` INT, IN `p_codigo_producto` VARCHAR(50), IN `p_nueva_cantidad` DECIMAL(10,1), IN `p_id_usuario` INT, IN `p_motivo` TEXT, OUT `p_mensaje` VARCHAR(255))
BEGIN
    DECLARE v_id_producto INT DEFAULT 0;
    DECLARE v_cantidad_anterior DECIMAL(10,1) DEFAULT 0;
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensaje = 'Error al ajustar inventario';
    END;

    START TRANSACTION;
    
    
    SELECT id_producto INTO v_id_producto
    FROM productos 
    WHERE codigo = p_codigo_producto AND estado = 'ACTIVO';
    
    IF v_id_producto = 0 THEN
        SET p_mensaje = 'Producto no encontrado';
        ROLLBACK;
    ELSE
        
        SELECT IFNULL(cantidad_disponible, 0) INTO v_cantidad_anterior
        FROM inventario 
        WHERE id_producto = v_id_producto AND id_bodega = p_id_bodega;
        
        
        INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible)
        VALUES (v_id_producto, p_id_bodega, p_nueva_cantidad)
        ON DUPLICATE KEY UPDATE 
            cantidad_disponible = p_nueva_cantidad,
            fecha_actualizacion = CURRENT_TIMESTAMP;
        
        
        INSERT INTO movimientos (id_producto, id_bodega_destino, id_usuario_responsable, 
                               tipo_movimiento, cantidad, observaciones)
        VALUES (v_id_producto, p_id_bodega, p_id_usuario, 'AJUSTE', 
               p_nueva_cantidad - v_cantidad_anterior, p_motivo);
        
        SET p_mensaje = CONCAT('Inventario ajustado. Anterior: ', v_cantidad_anterior, ', Nuevo: ', p_nueva_cantidad);
        COMMIT;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_asignar_bodega_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_asignar_bodega_usuario`(IN `p_id_usuario` INT, IN `p_id_bodega` INT)
BEGIN

    IF NOT EXISTS (
        SELECT 1 
        FROM permisos_bodegas 
        WHERE id_usuario = p_id_usuario 
        AND id_bodega = p_id_bodega
    ) THEN

        INSERT INTO permisos_bodegas(id_usuario,id_bodega)
        VALUES(p_id_usuario,p_id_bodega);

    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_bodegas_por_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_bodegas_por_usuario`(IN `p_id_usuario` INT)
BEGIN

SELECT 
b.id_bodega,
b.nombre
FROM bodegas b
INNER JOIN permisos_bodegas pb 
ON pb.id_bodega = b.id_bodega
WHERE pb.id_usuario = p_id_usuario
AND b.estado = 'ACTIVA';

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cancelar_sesion_escaneo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cancelar_sesion_escaneo`(IN `p_id_sesion` INT, OUT `p_mensaje` VARCHAR(255))
BEGIN
    DECLARE v_estado VARCHAR(20);
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensaje = 'Error al cancelar sesi??n';
    END;

    START TRANSACTION;
    
    SELECT estado INTO v_estado
    FROM sesiones_escaneo 
    WHERE id_sesion = p_id_sesion;
    
    IF v_estado != 'ACTIVA' THEN
        SET p_mensaje = 'La sesi??n no est?? activa';
        ROLLBACK;
    ELSE
        
        DELETE FROM detalles_escaneo WHERE id_sesion = p_id_sesion;
        
        
        UPDATE sesiones_escaneo 
        SET estado = 'CANCELADA', fecha_fin = CURRENT_TIMESTAMP
        WHERE id_sesion = p_id_sesion;
        
        SET p_mensaje = 'Sesi??n cancelada correctamente';
        COMMIT;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_historial_movimientos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_historial_movimientos`()
BEGIN
    SELECT 
        b.nombre AS Bodega,
        p.codigo AS Codigo,
        p.caracteristica,
        u.nombre AS Usuario,
        m.cantidad_anterior,
        m.cantidad_nueva,
        m.fecha
    FROM historial m
    INNER JOIN productos p 
        ON m.id_producto = p.id_producto
    INNER JOIN bodegas b 
        ON m.id_bodega = b.id_bodega
    INNER JOIN usuarios u 
        ON m.id_usuario = u.id_usuario
    ORDER BY m.fecha DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_inventario_bodega` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_inventario_bodega`(IN `p_nombre_bodega` VARCHAR(100))
BEGIN
    DECLARE v_id_bodega INT;

    IF p_nombre_bodega IS NULL OR p_nombre_bodega = '' THEN
        
        SELECT 
            b.nombre AS bodega,
            p.codigo,
            p.caracteristica,
            i.cantidad_disponible,
            i.cantidad_reservada,
            i.fecha_actualizacion
        FROM inventario i
        INNER JOIN productos p ON i.id_producto = p.id_producto
        INNER JOIN bodegas b ON i.id_bodega = b.id_bodega
        WHERE i.cantidad_disponible > 0
          AND p.estado = 'ACTIVO'
        ORDER BY b.nombre, p.codigo;
    ELSE
        
        SELECT id_bodega INTO v_id_bodega
        FROM bodegas
        WHERE nombre = p_nombre_bodega
        LIMIT 1;

        IF v_id_bodega IS NOT NULL THEN
            SELECT 
                b.nombre AS bodega,
                p.codigo,
                p.caracteristica,
                i.cantidad_disponible,
                i.cantidad_reservada,
                i.fecha_actualizacion
            FROM inventario i
            INNER JOIN productos p ON i.id_producto = p.id_producto
            INNER JOIN bodegas b ON i.id_bodega = b.id_bodega
            WHERE i.id_bodega = v_id_bodega
              AND i.cantidad_disponible > 0
              AND p.estado = 'ACTIVO';
        ELSE
            SELECT 'Bodega no encontrada' AS mensaje;
        END IF;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_movimientos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_movimientos`(IN `p_id_bodega` INT, IN `p_fecha_inicio` DATE, IN `p_fecha_fin` DATE, IN `P_codigo_inteligente` VARCHAR(100))
BEGIN

	SET p_codigo_inteligente = NULLIF(TRIM(p_codigo_inteligente), "");

    SELECT 
        m.id_movimiento,
        p.codigo,
        bo.nombre AS bodega_origen,
        bd.nombre AS bodega_destino,
        u.nombre AS usuario,
        m.tipo_movimiento,
        m.cantidad,
        m.fecha_movimiento AS fecha_movimiento,
        m.observaciones
    FROM movimientos m
    INNER JOIN productos p ON m.id_producto = p.id_producto
    INNER JOIN usuarios u ON m.id_usuario_responsable = u.id_usuario
    LEFT JOIN bodegas bo ON m.id_bodega_origen = bo.id_bodega
    LEFT JOIN bodegas bd ON m.id_bodega_destino = bd.id_bodega
    WHERE 
        (p_id_bodega IS NULL OR m.id_bodega_origen = p_id_bodega OR m.id_bodega_destino = p_id_bodega)
        AND (p_fecha_inicio IS NULL OR DATE(m.fecha_movimiento) >= p_fecha_inicio)
        AND (p_fecha_fin IS NULL OR DATE(m.fecha_movimiento) <= p_fecha_fin)
		AND(P_codigo_inteligente IS NULL OR m.observaciones = P_codigo_inteligente OR m.observaciones = P_codigo_inteligente)
    ORDER BY m.fecha_movimiento DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_stock_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_stock_producto`(IN `p_codigo_producto` VARCHAR(50))
BEGIN
    SELECT 
        b.nombre AS bodega,
        p.codigo,
        p.caracteristica,
        i.cantidad_disponible,
        i.cantidad_reservada,
        i.fecha_actualizacion
    FROM inventario i
    INNER JOIN productos p ON i.id_producto = p.id_producto
    INNER JOIN bodegas b ON i.id_bodega = b.id_bodega
    WHERE p.codigo = p_codigo_producto 
    AND i.cantidad_disponible > 0
    AND p.estado = 'ACTIVO'
    ORDER BY b.nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consulta_usuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consulta_usuarios`()
BEGIN
    SELECT 
        u.id_usuario,
        u.nombre,
        u.correo,
        u.rol,
        u.estado,
        u.fecha_creacion,
        b.nombre AS nombre_bodega  
    FROM 
        usuarios u
    LEFT JOIN 
        bodegas b ON u.id_bodega = b.id_bodega;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consumo_logistica` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consumo_logistica`(IN `p_id_bodega_origen` INT, IN `p_id_bodega_destino` INT, IN `p_codigo_producto` VARCHAR(50), IN `p_cantidad` DECIMAL(10,1), IN `p_id_usuario` INT, IN `p_observaciones` TEXT, OUT `p_mensaje` VARCHAR(255))
BEGIN
    DECLARE v_id_producto INT DEFAULT NULL;
    DECLARE v_cantidad_disponible DECIMAL(10,1) DEFAULT 0;
    DECLARE v_user_exists INT DEFAULT 0;
    DECLARE v_error_message TEXT DEFAULT '';

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;
        SET p_mensaje = CONCAT('Error SQL: ', v_error_message);
        ROLLBACK;
    END;

    START TRANSACTION;

    
    SELECT COUNT(*) INTO v_user_exists
    FROM usuarios
    WHERE id_usuario = p_id_usuario;

    IF v_user_exists = 0 THEN
        SET p_mensaje = 'Usuario no existe';
        ROLLBACK;

    ELSE
        
        SELECT id_producto INTO v_id_producto
        FROM productos
        WHERE codigo = p_codigo_producto
        AND estado = 'ACTIVO'
        LIMIT 1;

        IF v_id_producto IS NULL THEN
            SET p_mensaje = 'Producto no encontrado';
            ROLLBACK;

        ELSE
            
            SELECT IFNULL(cantidad_disponible, 0) INTO v_cantidad_disponible
            FROM inventario
            WHERE id_producto = v_id_producto
            AND id_bodega = p_id_bodega_origen
            FOR UPDATE;

            IF v_cantidad_disponible < p_cantidad THEN
                SET p_mensaje = 'Stock insuficiente en Terminada Completo';
                ROLLBACK;

            ELSE
                
                UPDATE inventario
                SET cantidad_disponible = cantidad_disponible - p_cantidad,
                    fecha_actualizacion = CURRENT_TIMESTAMP
                WHERE id_producto = v_id_producto
                AND id_bodega = p_id_bodega_origen;

                
                INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible)
                VALUES (v_id_producto, p_id_bodega_destino, p_cantidad)
                ON DUPLICATE KEY UPDATE
                    cantidad_disponible = cantidad_disponible + p_cantidad,
                    fecha_actualizacion = CURRENT_TIMESTAMP;

                
                INSERT INTO movimientos (
                    id_producto,
                    id_bodega_origen,
                    id_bodega_destino,
                    id_usuario_responsable,
                    tipo_movimiento,
                    cantidad,
                    observaciones
                )
                VALUES (
                    v_id_producto,
                    p_id_bodega_origen,
                    p_id_bodega_destino,
                    p_id_usuario,
                    'ENTRADA',
                    p_cantidad,
                    CONCAT(IFNULL(p_observaciones, ''), ' PPT', p_codigo_producto)
                );

                SET p_mensaje = 'Consumo realizado correctamente';
                COMMIT;

            END IF;
        END IF;
    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consumo_terminada_proceso` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consumo_terminada_proceso`(IN `p_id_bodega_origen` INT, IN `p_id_bodega_destino` INT, IN `p_codigo_producto` VARCHAR(50), IN `p_cantidad` DECIMAL(10,1), IN `p_id_usuario` INT, IN `p_observaciones` TEXT, OUT `p_mensaje` VARCHAR(255))
BEGIN

    DECLARE v_id_producto INT DEFAULT NULL;

    DECLARE v_cantidad_disponible DECIMAL(10,1) DEFAULT 0;

    DECLARE v_user_exists INT DEFAULT 0;

    DECLARE v_error_message TEXT DEFAULT '';



    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;

        SET p_mensaje = CONCAT('Error SQL: ', v_error_message);

        ROLLBACK;

    END;



    START TRANSACTION;



    

    SELECT COUNT(*) INTO v_user_exists

    FROM usuarios

    WHERE id_usuario = p_id_usuario;



    IF v_user_exists = 0 THEN

        SET p_mensaje = 'Usuario no existe';

        ROLLBACK;



    ELSE

        

        SELECT id_producto INTO v_id_producto

        FROM productos

        WHERE codigo = p_codigo_producto

        AND estado = 'ACTIVO'

        LIMIT 1;



        IF v_id_producto IS NULL THEN

            SET p_mensaje = 'Producto no encontrado';

            ROLLBACK;



        ELSE

            

            SELECT IFNULL(cantidad_disponible, 0) INTO v_cantidad_disponible

            FROM inventario

            WHERE id_producto = v_id_producto

            AND id_bodega = p_id_bodega_origen

            FOR UPDATE;



            IF v_cantidad_disponible < p_cantidad THEN

                SET p_mensaje = 'Stock insuficiente en Terminada Proceso';

                ROLLBACK;



            ELSE

                

                UPDATE inventario

                SET cantidad_disponible = cantidad_disponible - p_cantidad,

                    fecha_actualizacion = CURRENT_TIMESTAMP

                WHERE id_producto = v_id_producto

                AND id_bodega = p_id_bodega_origen;



                

                INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible)

                VALUES (v_id_producto, p_id_bodega_destino, p_cantidad)

                ON DUPLICATE KEY UPDATE

                    cantidad_disponible = cantidad_disponible + p_cantidad,

                    fecha_actualizacion = CURRENT_TIMESTAMP;



                

                INSERT INTO movimientos (

                    id_producto,

                    id_bodega_origen,

                    id_bodega_destino,

                    id_usuario_responsable,

                    tipo_movimiento,

                    cantidad,

                    observaciones

                )

                VALUES (

                    v_id_producto,

                    p_id_bodega_origen,

                    p_id_bodega_destino,

                    p_id_usuario,

                    'COMPLETO',

                    p_cantidad,

                    CONCAT(IFNULL(p_observaciones, ''))

                );



                SET p_mensaje = 'Consumo a Terminada Completo realizado correctamente';

                COMMIT;



            END IF;

        END IF;

    END IF;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_crear_bodegas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_crear_bodegas`(IN `_nombre` VARCHAR(100), IN `_capacidad` INT(11), IN `_estado` ENUM('ACTIVA','INACTIVA'))
BEGIN

INSERT INTO bodegas (nombre, capacidad, estado, fecha_creacion)
VALUES (_nombre, _capacidad, _estado, NOW());

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_crear_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_crear_producto`(IN `_codigo` VARCHAR(50), IN `_caracteristica` VARCHAR(200))
BEGIN

DECLARE codigo_count INT DEFAULT 0;

SELECT COUNT(*) INTO codigo_count FROM productos WHERE codigo = _codigo;

IF codigo_count > 0 THEN 
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'el codigo ya esta registrado o esta inactivo',
MYSQL_ERRNO = 1062;

ELSE

INSERT INTO productos (codigo, caracteristica, estado, 	fecha_creacion)
VALUES (_codigo, _caracteristica, 'ACTIVO', NOW());

END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_bodega` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_bodega`(IN `_id_bodega` INT(11))
BEGIN

DELETE FROM bodegas

WHERE id_bodega = _id_bodega;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_permiso_bodega` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_permiso_bodega`(IN `p_id_usuario` INT, IN `p_id_bodega` INT)
BEGIN

    DELETE FROM permisos_bodegas
    WHERE id_usuario = p_id_usuario
    AND id_bodega = p_id_bodega;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_usuario`(IN `_id_usuario` INT(11))
BEGIN

DELETE FROM usuarios
WHERE id_usuario = _id_usuario;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_finalizar_producto_terminada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_finalizar_producto_terminada`(IN `p_id_producto` INT, IN `p_codigo_final` VARCHAR(50), IN `p_caracteristica` VARCHAR(50), IN `p_cantidad` DECIMAL(10,1), IN `p_bodega_consumo` INT, IN `p_bodega_destino` INT, IN `p_id_usuario` INT, IN `p_tipo_movimiento` ENUM('ENTRADA','PROCESO','COMPLETO'), IN `p_observaciones` TEXT, IN `p_crear_producto_nuevo` TINYINT, OUT `p_mensaje` VARCHAR(255))
BEGIN
    DECLARE v_id_producto_destino INT DEFAULT NULL;
    DECLARE v_cantidad_disponible DECIMAL(10,1) DEFAULT 0;
    DECLARE v_error_message TEXT DEFAULT '';

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;
        SET p_mensaje = CONCAT('Error SQL: ', v_error_message);
        ROLLBACK;
    END;

    START TRANSACTION;

    
    SELECT cantidad_disponible INTO v_cantidad_disponible
    FROM inventario
    WHERE id_producto = p_id_producto
      AND id_bodega = p_bodega_consumo
    FOR UPDATE;

    IF IFNULL(v_cantidad_disponible, 0) < p_cantidad THEN
        SET p_mensaje = CONCAT('Stock insuficiente en bodega ', p_bodega_consumo);
        ROLLBACK;

    ELSE
        
        UPDATE inventario
        SET cantidad_disponible = cantidad_disponible - p_cantidad,
            fecha_actualizacion = CURRENT_TIMESTAMP
        WHERE id_producto = p_id_producto
          AND id_bodega = p_bodega_consumo;

        
        IF p_crear_producto_nuevo = 1 THEN
            
            SELECT id_producto INTO v_id_producto_destino
            FROM productos
            WHERE codigo = p_codigo_final
            LIMIT 1;

            IF v_id_producto_destino IS NULL THEN
                INSERT INTO productos (codigo, caracteristica, estado)
                VALUES (p_codigo_final, TRIM(p_caracteristica), 'ACTIVO');
                SET v_id_producto_destino = LAST_INSERT_ID();
            ELSE
                UPDATE productos
                SET caracteristica = TRIM(p_caracteristica),
                    estado = 'ACTIVO'
                WHERE id_producto = v_id_producto_destino;
            END IF;
        ELSE
            
            SET v_id_producto_destino = p_id_producto;

            
            IF TRIM(p_caracteristica) <> '' THEN
                UPDATE productos
                SET caracteristica = TRIM(p_caracteristica),
                    estado = 'ACTIVO'
                WHERE id_producto = v_id_producto_destino;
            END IF;
        END IF;

        
        INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible)
        VALUES (v_id_producto_destino, p_bodega_destino, p_cantidad)
        ON DUPLICATE KEY UPDATE
            cantidad_disponible = cantidad_disponible + p_cantidad,
            fecha_actualizacion = CURRENT_TIMESTAMP;

        
        INSERT INTO movimientos (
            id_producto,
            id_bodega_origen,
            id_bodega_destino,
            id_usuario_responsable,
            tipo_movimiento,
            cantidad,
            observaciones
        )
        VALUES (
            p_id_producto,
            p_bodega_consumo,
            p_bodega_destino,
            p_id_usuario,
            p_tipo_movimiento,
            p_cantidad,
            p_observaciones
        );

        SET p_mensaje = CONCAT('OK - Codigo: ', p_codigo_final);
        COMMIT;

    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_finalizar_sesion_escaneo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_finalizar_sesion_escaneo`(IN `p_id_sesion` INT, OUT `p_mensaje` VARCHAR(255))
BEGIN
    DECLARE v_id_bodega INT;
    DECLARE v_id_usuario INT;
    DECLARE v_total_productos INT DEFAULT 0;
    DECLARE v_done INT DEFAULT FALSE;
    DECLARE v_id_producto INT;
    DECLARE v_cantidad INT;
    DECLARE v_codigo_producto VARCHAR(50);

    
    DECLARE cur_productos CURSOR FOR
        SELECT d.id_producto, d.cantidad_escaneada
        FROM detalles_escaneo d
        WHERE d.id_sesion = p_id_sesion;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = TRUE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensaje = 'Error al finalizar sesi??n de escaneo';
    END;

    START TRANSACTION;
    
    
    SELECT id_bodega, id_usuario INTO v_id_bodega, v_id_usuario
    FROM sesiones_escaneo 
    WHERE id_sesion = p_id_sesion AND estado = 'ACTIVA';
    
    IF v_id_bodega IS NULL THEN
        SET p_mensaje = 'Sesi??n no encontrada o no activa';
        ROLLBACK;
    ELSE
        
        OPEN cur_productos;
        read_loop: LOOP
    FETCH cur_productos INTO v_id_producto, v_cantidad;
    IF v_done THEN
        LEAVE read_loop;
    END IF;

    
    SELECT codigo 
    INTO v_codigo_producto
    FROM productos
    WHERE id_producto = v_id_producto;

    INSERT INTO inventario (id_producto, id_bodega, cantidad_disponible)
    VALUES (v_id_producto, v_id_bodega, v_cantidad)
    ON DUPLICATE KEY UPDATE 
        cantidad_disponible = cantidad_disponible + v_cantidad,
        fecha_actualizacion = CURRENT_TIMESTAMP;

    INSERT INTO movimientos (
        id_producto,
        id_bodega_destino,
        id_usuario_responsable,
        tipo_movimiento,
        cantidad,
        observaciones
    )
    VALUES (
        v_id_producto,
        v_id_bodega,
        v_id_usuario,
        'ENTRADA',
        v_cantidad,
        CONCAT('PPC', v_codigo_producto)
    );

    SET v_total_productos = v_total_productos + 1;

END LOOP;
        CLOSE cur_productos;
        
        
        UPDATE sesiones_escaneo 
        SET estado = 'FINALIZADA', 
            fecha_fin = CURRENT_TIMESTAMP,
            total_productos = v_total_productos
        WHERE id_sesion = p_id_sesion;
        
        SET p_mensaje = CONCAT('Sesi??n finalizada. ', v_total_productos, ' productos procesados');
        COMMIT;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_iniciar_sesion_escaneo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_iniciar_sesion_escaneo`(IN `p_id_bodega` INT, IN `p_id_usuario` INT, IN `p_observaciones` TEXT, OUT `p_id_sesion` INT, OUT `p_mensaje` VARCHAR(255))
proc: BEGIN
    DECLARE v_sesiones_activas INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensaje = 'Error al iniciar sesi??n de escaneo';
        SET p_id_sesion = 0;
    END;

    START TRANSACTION;
    
    IF p_id_bodega <> 1 THEN
        SET p_mensaje = 'Solo se permite iniciar sesi??n en la bodega principal';
        SET p_id_sesion = 0;
        ROLLBACK;
        LEAVE proc;
    END IF;
    
    
    SELECT COUNT(*) INTO v_sesiones_activas
    FROM sesiones_escaneo 
    WHERE id_bodega = p_id_bodega AND id_usuario = p_id_usuario AND estado = 'ACTIVA';
    
    IF v_sesiones_activas > 0 THEN
        SET p_mensaje = 'Ya tiene una sesi??n activa en esta bodega';
        SET p_id_sesion = 0;
        ROLLBACK;
    ELSE
        INSERT INTO sesiones_escaneo (id_bodega, id_usuario, observaciones)
        VALUES (p_id_bodega, p_id_usuario, p_observaciones);
        
        SET p_id_sesion = LAST_INSERT_ID();
        SET p_mensaje = 'Sesi??n iniciada correctamente';
        COMMIT;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_usuario`(IN `_id_bodega` INT, IN `_nombre` VARCHAR(100), IN `_correo` VARCHAR(150), IN `_contrasena` VARCHAR(255), IN `_rol` VARCHAR(50), IN `_estado` ENUM('ACTIVO','INACTIVO'))
BEGIN
    DECLARE user_count INT DEFAULT 0;
    
    
    SELECT COUNT(*) INTO user_count FROM usuarios WHERE correo = _correo;
    
    IF user_count > 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'El correo ya est?? registrado',
        MYSQL_ERRNO = 1062;
    ELSE
        
        INSERT INTO usuarios (id_bodega, nombre, correo, contrasena, rol, estado, fecha_creacion)
        VALUES (_id_bodega, _nombre, _correo, _contrasena, _rol, _estado, NOW());
        
        
        SELECT 
            ROW_COUNT() AS affected_rows,
            LAST_INSERT_ID() AS id_usuario;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_login` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_login`(IN `_nombre` VARCHAR(100))
BEGIN
    SELECT 
        u.id_usuario,
        u.id_bodega,
        b.nombre AS nombre_bodega,
        u.nombre,
        u.contrasena,
        u.rol
    FROM usuarios u
    LEFT JOIN bodegas b ON u.id_bodega = b.id_bodega
    WHERE u.nombre = _nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_modificar_bodega` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_modificar_bodega`(IN `_id_bodega` INT(11), IN `_nombre` VARCHAR(100), IN `_capacidad` INT(11), IN `_estado` ENUM('ACTIVA','INACTIVA'))
BEGIN

UPDATE bodegas

SET
nombre = _nombre,
capacidad = _capacidad,
estado = _estado

WHERE id_bodega = _id_bodega;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_modificar_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_modificar_usuario`(IN `_id_bodega` INT(11), IN `_nombre` VARCHAR(100), IN `_contrasena` VARCHAR(255))
BEGIN

	UPDATE usuarios

	SET 
		id_bodega = _id_bodega,
		contrasena = _contrasena
	WHERE nombre = _nombre; 

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_bodega` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_bodega`()
BEGIN

SELECT * FROM bodegas;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_bodega_por_id` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_bodega_por_id`(IN `_id_bodega` INT)
BEGIN
    SELECT 
        id_bodega,
        nombre,
        capacidad,
        estado
    FROM bodegas
    WHERE id_bodega = _id_bodega;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_usuario_id` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_usuario_id`(IN `_id_usuario` INT(11))
BEGIN

SELECT id_usuario, nombre FROM usuarios 
WHERE id_usuario = _id_usuario;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_obtener_detalle_sesion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_obtener_detalle_sesion`(IN `p_id_sesion` INT)
BEGIN
    SELECT 
        s.id_sesion,
        b.nombre AS bodega,
        u.nombre AS usuario,
        s.fecha_inicio,
        s.estado,
        s.observaciones,
        COUNT(d.id_detalle) AS total_productos_distintos,
        SUM(d.cantidad_escaneada) AS total_cantidad
    FROM sesiones_escaneo s
    INNER JOIN bodegas b ON s.id_bodega = b.id_bodega
    INNER JOIN usuarios u ON s.id_usuario = u.id_usuario
    LEFT JOIN detalles_escaneo d ON s.id_sesion = d.id_sesion
    WHERE s.id_sesion = p_id_sesion
    GROUP BY s.id_sesion, b.nombre, u.nombre, s.fecha_inicio, s.estado, s.observaciones;
    
    SELECT 
        p.codigo,
        p.caracteristica,
        d.cantidad_escaneada,
        d.fecha_escaneo
    FROM detalles_escaneo d
    INNER JOIN productos p ON d.id_producto = p.id_producto
    WHERE d.id_sesion = p_id_sesion
    ORDER BY d.fecha_escaneo DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_transferir_productos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_transferir_productos`(IN `p_id_bodega_origen` INT, IN `p_id_bodega_destino` INT, IN `p_codigo_producto` VARCHAR(50), IN `p_cantidad` DECIMAL(10,1), IN `p_id_usuario` INT, IN `p_observaciones` TEXT, IN `p_tipo_movimiento` ENUM('ENTRADA','PROCESO','COMPLETO'), OUT `p_mensaje` VARCHAR(255))
main: BEGIN

    DECLARE v_id_producto INT DEFAULT NULL;

    DECLARE v_cantidad_disponible DECIMAL(10,1) DEFAULT 0;

    DECLARE v_error_message TEXT DEFAULT '';



    DECLARE EXIT HANDLER FOR SQLEXCEPTION

    BEGIN

        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;

        SET p_mensaje = CONCAT('Error SQL: ', v_error_message);

        ROLLBACK;

    END;



    SET p_mensaje = NULL;



    START TRANSACTION;



    SELECT id_producto

    INTO v_id_producto

    FROM productos

    WHERE codigo = p_codigo_producto

      AND estado = 'ACTIVO'

    LIMIT 1;



    IF v_id_producto IS NULL THEN

        SET p_mensaje = 'Producto no encontrado';

        ROLLBACK;

        LEAVE main;

    END IF;



    IF p_tipo_movimiento IN ('COMPLETO', 'PROCESO')

       AND p_id_bodega_origen IN (23, 2, 21, 6, 25) THEN



        SET v_cantidad_disponible = 0;



        SELECT cantidad_disponible

        INTO v_cantidad_disponible

        FROM inventario

        WHERE id_producto = v_id_producto

          AND id_bodega = p_id_bodega_destino

        FOR UPDATE;



        IF IFNULL(v_cantidad_disponible, 0) < p_cantidad THEN

            SET p_mensaje = 'Stock insuficiente en bodega destino';

            ROLLBACK;

            LEAVE main;

        END IF;



        UPDATE inventario

        SET cantidad_disponible = cantidad_disponible - p_cantidad,

            fecha_actualizacion = CURRENT_TIMESTAMP

        WHERE id_producto = v_id_producto

          AND id_bodega = p_id_bodega_destino;



        INSERT INTO inventario (

            id_producto,

            id_bodega,

            cantidad_disponible

        )

        VALUES (

            v_id_producto,

            p_id_bodega_origen,

            p_cantidad

        )

        ON DUPLICATE KEY UPDATE

            cantidad_disponible = cantidad_disponible + p_cantidad,

            fecha_actualizacion = CURRENT_TIMESTAMP;



    ELSE



        SET v_cantidad_disponible = 0;



        SELECT cantidad_disponible

        INTO v_cantidad_disponible

        FROM inventario

        WHERE id_producto = v_id_producto

          AND id_bodega = p_id_bodega_origen

        FOR UPDATE;



        IF IFNULL(v_cantidad_disponible, 0) < p_cantidad THEN

            SET p_mensaje = 'Stock insuficiente en origen';

            ROLLBACK;

            LEAVE main;

        END IF;



        UPDATE inventario

        SET cantidad_disponible = cantidad_disponible - p_cantidad,

            fecha_actualizacion = CURRENT_TIMESTAMP

        WHERE id_producto = v_id_producto

          AND id_bodega = p_id_bodega_origen;



        INSERT INTO inventario (

            id_producto,

            id_bodega,

            cantidad_disponible

        )

        VALUES (

            v_id_producto,

            p_id_bodega_destino,

            p_cantidad

        )

        ON DUPLICATE KEY UPDATE

            cantidad_disponible = cantidad_disponible + p_cantidad,

            fecha_actualizacion = CURRENT_TIMESTAMP;



    END IF;



    IF NOT (p_tipo_movimiento = 'COMPLETO' AND p_id_bodega_origen = 23) THEN



        IF p_id_bodega_destino = 23

           AND p_tipo_movimiento = 'COMPLETO' THEN



            SET v_cantidad_disponible = 0;



            SELECT cantidad_disponible

            INTO v_cantidad_disponible

            FROM inventario

            WHERE id_producto = v_id_producto

              AND id_bodega = 5

            FOR UPDATE;



            IF IFNULL(v_cantidad_disponible, 0) < p_cantidad THEN

                SET p_mensaje = 'Stock insuficiente en Guarnecida Proceso';

                ROLLBACK;

                LEAVE main;

            END IF;



            UPDATE inventario

            SET cantidad_disponible = cantidad_disponible - p_cantidad,

                fecha_actualizacion = CURRENT_TIMESTAMP

            WHERE id_producto = v_id_producto

              AND id_bodega = 5;



        END IF;



        IF p_id_bodega_destino = 21

           AND p_tipo_movimiento = 'COMPLETO' THEN



            SET v_cantidad_disponible = 0;



            SELECT cantidad_disponible

            INTO v_cantidad_disponible

            FROM inventario

            WHERE id_producto = v_id_producto

              AND id_bodega = 2

            FOR UPDATE;



            IF IFNULL(v_cantidad_disponible, 0) < p_cantidad THEN

                SET p_mensaje = 'Stock insuficiente en Montaje Proceso';

                ROLLBACK;

                LEAVE main;

            END IF;



            UPDATE inventario

            SET cantidad_disponible = cantidad_disponible - p_cantidad,

                fecha_actualizacion = CURRENT_TIMESTAMP

            WHERE id_producto = v_id_producto

              AND id_bodega = 2;



            SET v_cantidad_disponible = 0;



            SELECT cantidad_disponible

            INTO v_cantidad_disponible

            FROM inventario

            WHERE id_producto = v_id_producto

              AND id_bodega = 23

            FOR UPDATE;



            IF IFNULL(v_cantidad_disponible, 0) < p_cantidad THEN

                SET p_mensaje = 'Stock insuficiente en Guarnecida Completo';

                ROLLBACK;

                LEAVE main;

            END IF;



            UPDATE inventario

            SET cantidad_disponible = cantidad_disponible - p_cantidad,

                fecha_actualizacion = CURRENT_TIMESTAMP

            WHERE id_producto = v_id_producto

              AND id_bodega = 23;



        END IF;



    END IF;



    INSERT INTO movimientos (

        id_producto,

        id_bodega_origen,

        id_bodega_destino,

        id_usuario_responsable,

        tipo_movimiento,

        cantidad,

        observaciones

    )

    VALUES (

        v_id_producto,

        p_id_bodega_origen,

        p_id_bodega_destino,

        p_id_usuario,

        p_tipo_movimiento,

        p_cantidad,

        p_observaciones

    );



    IF p_tipo_movimiento = 'COMPLETO' AND p_id_bodega_origen = 23 THEN

        SET p_mensaje = 'Consumo realizado correctamente';

    ELSE

        SET p_mensaje = 'Transferencia realizada correctamente';

    END IF;



    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `inventario_con_observacion`
--

/*!50001 DROP VIEW IF EXISTS `inventario_con_observacion`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `inventario_con_observacion` AS select `i`.`id_inventario` AS `id_inventario`,`i`.`id_producto` AS `id_producto`,`i`.`id_bodega` AS `id_bodega`,`i`.`cantidad_disponible` AS `cantidad_disponible`,`i`.`cantidad_reservada` AS `cantidad_reservada`,`i`.`fecha_actualizacion` AS `fecha_actualizacion`,(select `m`.`observaciones` from `movimientos` `m` where `m`.`id_producto` = `i`.`id_producto` and (`m`.`id_bodega_destino` = `i`.`id_bodega` or `m`.`id_bodega_origen` = `i`.`id_bodega`) order by `m`.`fecha_movimiento` desc limit 1) AS `ultima_observacion` from `inventario` `i` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_inventario_con_observacion`
--

/*!50001 DROP VIEW IF EXISTS `vista_inventario_con_observacion`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_inventario_con_observacion` AS select `i`.`id_inventario` AS `id_inventario`,`i`.`id_producto` AS `id_producto`,`p`.`codigo` AS `codigo`,`p`.`caracteristica` AS `caracteristica`,`i`.`id_bodega` AS `id_bodega`,`b`.`nombre` AS `bodega`,`i`.`cantidad_disponible` AS `cantidad_disponible`,`i`.`cantidad_reservada` AS `cantidad_reservada`,`i`.`fecha_actualizacion` AS `fecha_actualizacion`,(select `m`.`observaciones` from `movimientos` `m` where `m`.`id_producto` = `i`.`id_producto` and (`m`.`id_bodega_destino` = `i`.`id_bodega` or `m`.`id_bodega_origen` = `i`.`id_bodega`) order by `m`.`fecha_movimiento` desc limit 1) AS `ultima_observacion` from ((`inventario` `i` left join `productos` `p` on(`p`.`id_producto` = `i`.`id_producto`)) left join `bodegas` `b` on(`b`.`id_bodega` = `i`.`id_bodega`)) */;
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

-- Dump completed on 2026-12-23 11:57:15
