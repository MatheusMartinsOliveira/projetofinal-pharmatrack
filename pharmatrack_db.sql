CREATE DATABASE  IF NOT EXISTS `pharmatrack` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pharmatrack`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: pharmatrack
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
-- Table structure for table `tb_encomenda`
--

DROP TABLE IF EXISTS `tb_encomenda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_encomenda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo_rastreio` varchar(50) DEFAULT NULL,
  `status` enum('EM SEPARAÇÃO','EM TRANSFERÊNCIA','EM ROTA DE ENTREGA','ENTREGUE','ENTREGA RETIDA') DEFAULT 'EM SEPARAÇÃO',
  `codigo_pin` varchar(6) DEFAULT NULL,
  `tentativas_pin` int DEFAULT '0',
  `email_cliente` varchar(100) DEFAULT NULL,
  `entregador_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `entregador_id` (`entregador_id`),
  CONSTRAINT `tb_encomenda_ibfk_1` FOREIGN KEY (`entregador_id`) REFERENCES `tb_usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_encomenda`
--

LOCK TABLES `tb_encomenda` WRITE;
/*!40000 ALTER TABLE `tb_encomenda` DISABLE KEYS */;
INSERT INTO `tb_encomenda` VALUES (1,'U2O6B6QF4F','ENTREGA RETIDA','202964',3,'matheushenriquemso123@gmail.com',3),(2,'ACH4AGF7I1','ENTREGUE','151638',1,'matheushenriquemso123@gmail.com',4),(3,'F7ERBJBMX2','ENTREGA RETIDA','024256',3,'matheushenriquemso123@gmail.com',3),(4,'9XY3JTZNJZ','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(5,'A9X5Z5DEWQ','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(6,'P9QHNFA5ZC','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(7,'5VG3RRTH01','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(8,'N7PUBB0SM6','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL);
/*!40000 ALTER TABLE `tb_encomenda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_historico_encomenda`
--

DROP TABLE IF EXISTS `tb_historico_encomenda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_historico_encomenda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status` enum('EM SEPARAÇÃO','EM TRANSFERÊNCIA','EM ROTA DE ENTREGA','ENTREGUE','ENTREGA RETIDA') DEFAULT 'EM SEPARAÇÃO',
  `data` datetime NOT NULL,
  `local` varchar(255) NOT NULL,
  `encomenda_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `encomenda_id` (`encomenda_id`),
  CONSTRAINT `tb_historico_encomenda_ibfk_1` FOREIGN KEY (`encomenda_id`) REFERENCES `tb_encomenda` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_historico_encomenda`
--

LOCK TABLES `tb_historico_encomenda` WRITE;
/*!40000 ALTER TABLE `tb_historico_encomenda` DISABLE KEYS */;
INSERT INTO `tb_historico_encomenda` VALUES (1,'EM TRANSFERÊNCIA','2026-08-11 18:04:33','Avenida Paulista - SP',1),(2,'EM ROTA DE ENTREGA','2026-08-11 18:04:38','Rua Benjamin Constant',1),(3,'ENTREGA RETIDA','2026-08-11 18:05:18','',1),(4,'EM TRANSFERÊNCIA','2026-08-12 15:03:50','Avenida Paulista - SP',2),(5,'EM ROTA DE ENTREGA','2026-08-12 15:04:57','Rua Benjamin Constant',2),(6,'ENTREGUE','2026-08-12 15:06:16','',2),(7,'EM TRANSFERÊNCIA','2026-08-12 15:07:20','Avenida Paulista - SP',3),(8,'EM ROTA DE ENTREGA','2026-08-12 15:07:25','Rua Juscelino Kubitschek',3),(9,'ENTREGA RETIDA','2026-08-12 15:07:39','',3);
/*!40000 ALTER TABLE `tb_historico_encomenda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_medicamento`
--

DROP TABLE IF EXISTS `tb_medicamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_medicamento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) DEFAULT NULL,
  `quantidade` int NOT NULL,
  `encomenda_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `encomenda_id` (`encomenda_id`),
  CONSTRAINT `tb_medicamento_ibfk_1` FOREIGN KEY (`encomenda_id`) REFERENCES `tb_encomenda` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_medicamento`
--

LOCK TABLES `tb_medicamento` WRITE;
/*!40000 ALTER TABLE `tb_medicamento` DISABLE KEYS */;
INSERT INTO `tb_medicamento` VALUES (1,'Paracetamol',5,1),(2,'Paracetamol',5,2),(3,'Dorflex',1,3),(4,'Paracetamol',5,4),(5,'Dorflex',2,5),(6,'Ibuprofeno',7,6),(7,'Loratadina',4,7),(8,'Bezetacil',1,8);
/*!40000 ALTER TABLE `tb_medicamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_usuario`
--

DROP TABLE IF EXISTS `tb_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `role` enum('OPERADOR_LOGISTICO','ENTREGADOR') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_usuario`
--

LOCK TABLES `tb_usuario` WRITE;
/*!40000 ALTER TABLE `tb_usuario` DISABLE KEYS */;
INSERT INTO `tb_usuario` VALUES (1,'Matheus','matheus@gmail.com','$2a$10$jf6k.40Ow3i8mgIaTTiEyuH3IPnISdkg0Un6wpt4Ix1/GMavfHnvq','OPERADOR_LOGISTICO'),(2,'João Vitor','joaov@gmail.com','$2a$10$r56CkmeQbSc/cJ5qKrNuEOtM5ghWL0mxy4i1wpTq8nZd30PXjDcIu','OPERADOR_LOGISTICO'),(3,'Luiz Felipe','luizfelipe@gmail.com','$2a$10$mhxVSOgGFlMqXUi8AopPiexu0oFyNNnJ1ntweYQ0vjqCOICrUv6n6','ENTREGADOR'),(4,'Gustavo Maia','gustavo@gmail.com','$2a$10$4vyzK5X.yAXvyP4Xr2q26.X84mQQgN0oZeAXcEpvCi/XoTe77MHDK','ENTREGADOR');
/*!40000 ALTER TABLE `tb_usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-13 14:32:17
