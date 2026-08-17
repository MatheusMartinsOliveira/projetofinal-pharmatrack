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
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_encomenda`
--

LOCK TABLES `tb_encomenda` WRITE;
/*!40000 ALTER TABLE `tb_encomenda` DISABLE KEYS */;
INSERT INTO `tb_encomenda` VALUES (101,'958VWFY1R7','EM TRANSFERÊNCIA',NULL,0,'matheushenriquemso123@gmail.com',3),(102,'P6E5R8IGUZ','EM ROTA DE ENTREGA','193692',0,'matheushenriquemso123@gmail.com',3),(103,'TMYY7QC55J','EM TRANSFERÊNCIA',NULL,0,'matheushenriquemso123@gmail.com',3),(104,'NQHIMF6NL7','ENTREGA RETIDA','183380',3,'matheushenriquemso123@gmail.com',4),(105,'1PAOB6RPTT','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',3),(106,'LNAGYDV6EW','ENTREGUE','228292',0,'matheushenriquemso123@gmail.com',3),(107,'1IWFU2V897','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',6),(108,'08NAF32V1D','ENTREGA RETIDA','867262',3,'matheushenriquemso123@gmail.com',3),(109,'AHHXSQ3EKH','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',6),(110,'GIVQENGB7H','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',19),(111,'BUY0C36X16','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',19),(112,'SWI81OAIDH','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',10),(113,'5QAQMZI0FK','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',10),(114,'BKYBU7SLY5','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',4),(115,'LLVFK2L583','ENTREGUE','249477',0,'matheushenriquemso123@gmail.com',4),(116,'BYI8WG1P32','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(117,'LHHKBH3ACP','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(118,'REZ6Z6ANPS','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(119,'C49IJ4LASL','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(120,'30S1CN9UVQ','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(121,'XRGM9EPI31','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(122,'Y43BX1YKRI','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(123,'94339869MT','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(124,'0K64AQESKY','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_historico_encomenda`
--

LOCK TABLES `tb_historico_encomenda` WRITE;
/*!40000 ALTER TABLE `tb_historico_encomenda` DISABLE KEYS */;
INSERT INTO `tb_historico_encomenda` VALUES (106,'EM TRANSFERÊNCIA','2026-08-16 23:47:55','Avenida Paulista - SP',104),(107,'EM ROTA DE ENTREGA','2026-08-16 23:48:00','Rua Benjamin Constant',104),(108,'ENTREGA RETIDA','2026-08-16 23:48:14','',104),(109,'EM TRANSFERÊNCIA','2026-08-16 23:48:55','Jardim Morumbi',115),(110,'EM ROTA DE ENTREGA','2026-08-16 23:49:03','Rua Juscelino Kubitschek',115),(111,'ENTREGUE','2026-08-16 23:49:49','',115),(112,'EM TRANSFERÊNCIA','2026-08-16 23:50:10','Avenida Paulista - SP',101),(113,'EM TRANSFERÊNCIA','2026-08-16 23:50:19','Jardim Morumbi',102),(114,'EM ROTA DE ENTREGA','2026-08-16 23:50:41','Avenida Harry Prochet',102),(115,'EM TRANSFERÊNCIA','2026-08-16 23:51:45','Avenida 9 de julho',103),(116,'EM TRANSFERÊNCIA','2026-08-16 23:52:54','Rua Primeiro de Março - RJ',106),(117,'EM ROTA DE ENTREGA','2026-08-16 23:53:14','Rua dos Coqueiros',106),(118,'ENTREGUE','2026-08-16 23:53:33','',106),(119,'EM TRANSFERÊNCIA','2026-08-16 23:54:01','Avenida Portugal - RJ',108),(120,'EM ROTA DE ENTREGA','2026-08-16 23:54:29','Rua Theodoro Victorelli',108),(121,'ENTREGA RETIDA','2026-08-16 23:54:49','',108);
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
) ENGINE=InnoDB AUTO_INCREMENT=126 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_medicamento`
--

LOCK TABLES `tb_medicamento` WRITE;
/*!40000 ALTER TABLE `tb_medicamento` DISABLE KEYS */;
INSERT INTO `tb_medicamento` VALUES (102,'Paracetamol',1,101),(103,'Dorflex',3,102),(104,'Ibuprofeno',2,103),(105,'Loratadina',7,104),(106,'Bezetacil',10,105),(107,'Dipirona',15,106),(108,'Ácido acetilsalicílico',80,107),(109,'Cetirizina',2,108),(110,'Simeticona',12,109),(111,'Omeprazol',5,110),(112,'Hidróxido de magnésio',7,111),(113,'Carbonato de cálcio',2,112),(114,'Vitamina C',5,113),(115,'Dimenidrinato',6,114),(116,'Mebendazol',3,115),(117,'Nimesulida',5,116),(118,'Acetilcisteína',3,117),(119,'Ibuprofeno',9,118),(120,'Loratadina',1,119),(121,'Dipirona',6,120),(122,'Paracetamol',1,121),(123,'Dorflex',14,122),(124,'Bezetacil',5,123),(125,'Dipirona',9,124);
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
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_usuario`
--

LOCK TABLES `tb_usuario` WRITE;
/*!40000 ALTER TABLE `tb_usuario` DISABLE KEYS */;
INSERT INTO `tb_usuario` VALUES (1,'Matheus','matheus@gmail.com','$2a$10$jf6k.40Ow3i8mgIaTTiEyuH3IPnISdkg0Un6wpt4Ix1/GMavfHnvq','OPERADOR_LOGISTICO'),(2,'João Vitor','joaov@gmail.com','$2a$10$r56CkmeQbSc/cJ5qKrNuEOtM5ghWL0mxy4i1wpTq8nZd30PXjDcIu','OPERADOR_LOGISTICO'),(3,'Luiz Felipe','luizfelipe@gmail.com','$2a$10$mhxVSOgGFlMqXUi8AopPiexu0oFyNNnJ1ntweYQ0vjqCOICrUv6n6','ENTREGADOR'),(4,'Gustavo Maia','gustavo@gmail.com','$2a$10$4vyzK5X.yAXvyP4Xr2q26.X84mQQgN0oZeAXcEpvCi/XoTe77MHDK','ENTREGADOR'),(5,'Roberto Gabriel Galvão','roberto_gabriel_galvao@centroin.com.br','$2a$10$voOBnKa1ypdfatMgQoFLy.8GKaxA2w24b17vf78kQsVPwHQj7TEFC','OPERADOR_LOGISTICO'),(6,'Márcio Sérgio das Neves','marcio_dasneves@elevaconsultancy.com.br','$2a$10$HnHogZkwr8xlF3/qkjKkpu9w8xcc4hpSyNeIy9MjdX7m.GIHdRPTy','ENTREGADOR'),(7,'Cláudia Adriana Novaes','claudia_adriana_novaes@stembalagens.com.br','$2a$10$lNr9ZJ05NnaJHhuyaqa7BOCq1mcvkfdxsSTz3VV.cgH/AC5p8TBbq','OPERADOR_LOGISTICO'),(8,'Sandra Vera dos Santos','sandraveradossantos@gabrielresende.com','$2a$10$oH.k57X5LfNX2LsEvHpJ9ulg9ETCIbx3Y11GFKcqrFE5kfgP5z0Z2','ENTREGADOR'),(9,'Roberto Francisco Ryan Martins','robertofranciscomartins@digitalsj.com.br','$2a$10$Ixoyos6vzGutVOkdBo9zgeVd0YEiPN8xy5m5xD/iQlGT1675IcWl2','OPERADOR_LOGISTICO'),(10,'Nair Heloise Mendes','nair.heloise.mendes@larioja.com.br','$2a$10$qmXwmw/btbwjxgiJIxTVjulq4Qw6TyBlqRAszy28vbDWwZVbPJmIO','ENTREGADOR'),(11,'Priscila Daiane Teixeira','priscila_daiane_teixeira@eanac.com.br','$2a$10$vMIEWE3PluVFOGNw3w4dduMjK9WXp8Q8.dvlBFKOkFQfXCV.J6l0C','OPERADOR_LOGISTICO'),(12,'Marli Antonella Lorena Rodrigues','marli_antonella_rodrigues@prokopetz.com.br','$2a$10$oLTIfLc8NQLIVKhLw8djSOVgRQk5FrADQaNYeEoZ6V52RyM1Br6cC','ENTREGADOR'),(13,'Caio Victor Vitor da Conceição','caio_daconceicao@premierpet.com.br','$2a$10$TVgXLMshZ8T50WVnLjy./uvjmEC0NrxT0ID2hEQNHrSLOZgC9ElHC','OPERADOR_LOGISTICO'),(14,'Lorenzo César Freitas','lorenzo.cesar.freitas@cvc.com.br','$2a$10$7RG0jLtPFrnDpm2s1a28DebojQitYbh0tLZg1o/1MpaW1tkulBKQu','ENTREGADOR'),(15,'Rebeca Antônia Malu Corte Real','rebeca-cortereal93@trone.com.br','$2a$10$v7jG7ts9oEINUxdy.BirxOBq2Z0Itp5gaPXfoYH1nhMDPF.IrHZrm','OPERADOR_LOGISTICO'),(16,'Tomás Heitor Souza','tomas_heitor_souza@tvglobo.com.br','$2a$10$YaxKCsk7s0cuob.KtSRFOuDwC.zMOi.cXVVPegCvS.Ta2eHDCQKBa','OPERADOR_LOGISTICO'),(17,'Juliana Marina Carla Duarte','juliana_marina_duarte@gustavoscoelho.com.br','$2a$10$4Xc8v4zSKLleGN6vyILsMO1TcBxEElfCAYIPOLwjDeVGHQ9VFK0CC','OPERADOR_LOGISTICO'),(18,'Sônia Gabriela Gomes','soniagabrielagomes@superacomunicacao.com.br','$2a$10$3ZLgRNjYCmjtsnZo4iInZ.mYGGwXHrMMwnx1B8csS4d/AfZFrskba','ENTREGADOR'),(19,'Roberto Kaique Rezende','roberto_kaique_rezende@nextel.com.br','$2a$10$zlw3Q6h5bl91JEWMySm8N.0I99N0HYb.yS9dObGm8TH.ic67UyH7a','ENTREGADOR'),(20,'Natália Antônia Oliveira','natalia-oliveira74@clinicamedicofacil.com.br','$2a$10$Rbp6TLqCdCx5lZa4pXtloexjK7Yi/XQOH94U2g9Lzlz/VamKWh.He','OPERADOR_LOGISTICO');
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

-- Dump completed on 2026-08-17  0:03:18
