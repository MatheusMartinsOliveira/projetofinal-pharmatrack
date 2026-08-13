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
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_encomenda`
--

LOCK TABLES `tb_encomenda` WRITE;
/*!40000 ALTER TABLE `tb_encomenda` DISABLE KEYS */;
INSERT INTO `tb_encomenda` VALUES (1,'U2O6B6QF4F','ENTREGA RETIDA','202964',3,'matheushenriquemso123@gmail.com',3),(2,'ACH4AGF7I1','ENTREGUE','151638',1,'matheushenriquemso123@gmail.com',4),(3,'F7ERBJBMX2','ENTREGA RETIDA','024256',3,'matheushenriquemso123@gmail.com',3),(4,'9XY3JTZNJZ','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(5,'A9X5Z5DEWQ','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(6,'P9QHNFA5ZC','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(7,'5VG3RRTH01','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(8,'N7PUBB0SM6','EM SEPARAÇÃO',NULL,0,'matheushenriquemso123@gmail.com',NULL),(9,'F10EPF91DH','ENTREGUE','390996',0,'rafael.ferreira@gmail.com',3),(10,'T9LGMXG9ED','ENTREGUE','937865',2,'elaine.cardoso@gmail.com',3),(11,'T75V2SEH60','EM TRANSFERÊNCIA',NULL,0,'fábio.almeida@gmail.com',3),(12,'VW53EFR4ED','ENTREGA RETIDA','497465',3,'bruno.oliveira@outlook.com',3),(13,'NSIPZZ5FK2','EM ROTA DE ENTREGA','684268',0,'diego.nunes@gmail.com',3),(14,'FLJOOA5LQS','EM SEPARAÇÃO',NULL,0,'marina.almeida@hotmail.com',3),(15,'I6D39ZZZZG','ENTREGA RETIDA','760313',3,'lucas.lopes@outlook.com',3),(16,'J8GXBENYJQ','EM TRANSFERÊNCIA',NULL,0,'bruno.santos@gmail.com',3),(17,'4TFJGVQ4K7','EM ROTA DE ENTREGA','038528',0,'patrícia.dias@yahoo.com.br',3),(18,'KWO886VOMP','EM SEPARAÇÃO',NULL,0,'carla.ribeiro@outlook.com',3),(19,'FOGO4MVN4A','ENTREGA RETIDA','751163',3,'otávio.martins@outlook.com',4),(20,'ZFKKIBJ3J4','EM TRANSFERÊNCIA',NULL,0,'carla.araújo@yahoo.com.br',4),(21,'7I1MNBQNS6','EM TRANSFERÊNCIA',NULL,0,'ana.silva@gmail.com',4),(22,'3706I8J76B','ENTREGUE','729022',0,'elaine.souza@outlook.com',4),(23,'G9DPMRCG62','ENTREGUE','801759',0,'rafael.barbosa@yahoo.com.br',4),(24,'2I0HZ2UEP1','EM ROTA DE ENTREGA','134125',0,'rafael.ribeiro@hotmail.com',4),(25,'KOK16ZV0MW','ENTREGA RETIDA','515058',3,'diego.araújo@yahoo.com.br',4),(26,'6EHOGFQRCL','EM SEPARAÇÃO',NULL,0,'rafael.lopes@outlook.com',4),(27,'865UFRDL1E','EM SEPARAÇÃO',NULL,0,'isabela.araújo@hotmail.com',4),(28,'EQH3AV90RI','EM ROTA DE ENTREGA','083124',0,'isabela.oliveira@hotmail.com',4),(29,'AB69M64P2G','EM SEPARAÇÃO',NULL,0,'ana.ribeiro@gmail.com',6),(30,'NOVMIZWDIA','EM TRANSFERÊNCIA',NULL,0,'marina.barbosa@outlook.com',6),(31,'PSC3LKR2AQ','EM SEPARAÇÃO',NULL,0,'carla.araújo@outlook.com',6),(32,'NWLAVYF4R6','EM TRANSFERÊNCIA',NULL,0,'hugo.souza@outlook.com',6),(33,'ZCZBTTOF7J','ENTREGA RETIDA','965724',3,'isabela.oliveira@hotmail.com',6),(34,'76BOFBCIXG','EM ROTA DE ENTREGA','678008',0,'rafael.rocha@hotmail.com',6),(35,'7E4QEQPNO3','EM ROTA DE ENTREGA','761740',0,'carla.barbosa@gmail.com',6),(36,'IA4D5RGN5S','ENTREGUE','847771',0,'karina.ribeiro@outlook.com',6),(37,'RYNNEFJ7QX','ENTREGUE','298415',0,'otávio.oliveira@yahoo.com.br',6),(38,'ZTJ0WYUHVA','ENTREGA RETIDA','556130',3,'ana.nunes@yahoo.com.br',6),(39,'R16UMX1BZ9','ENTREGUE','831067',0,'joão.pereira@hotmail.com',8),(40,'VSTQQZPT49','ENTREGA RETIDA','612213',3,'fábio.nunes@yahoo.com.br',8),(41,'I9MPFLV9FU','ENTREGA RETIDA','354930',3,'karina.dias@yahoo.com.br',8),(42,'D5RXI67NFR','EM ROTA DE ENTREGA','366764',0,'marina.ribeiro@outlook.com',8),(43,'AEZ732PGOJ','EM SEPARAÇÃO',NULL,0,'patrícia.teixeira@yahoo.com.br',8),(44,'AIOCTIQ71H','EM ROTA DE ENTREGA','114893',0,'otávio.oliveira@gmail.com',8),(45,'3RUP47P9PB','ENTREGUE','640037',2,'ana.cardoso@outlook.com',8),(46,'CV0XZMAS6E','EM SEPARAÇÃO',NULL,0,'lucas.almeida@yahoo.com.br',8),(47,'OQSG5LO50D','EM TRANSFERÊNCIA',NULL,0,'gabriela.almeida@yahoo.com.br',8),(48,'0DDLZ2UHFK','EM TRANSFERÊNCIA',NULL,0,'ana.lopes@hotmail.com',8),(49,'FRFW0H9NYW','ENTREGA RETIDA','461073',3,'fábio.santos@gmail.com',10),(50,'0PZCYC3EDQ','ENTREGA RETIDA','319554',3,'lucas.nunes@gmail.com',10),(51,'AEBOG43YQ1','EM TRANSFERÊNCIA',NULL,0,'karina.ribeiro@outlook.com',10),(52,'UU3XF6MZKP','EM TRANSFERÊNCIA',NULL,0,'joão.pereira@hotmail.com',10),(53,'1GEQFNG052','ENTREGUE','232679',0,'sabrina.gomes@hotmail.com',10),(54,'QQM2PLPPJS','EM SEPARAÇÃO',NULL,0,'tiago.ribeiro@outlook.com',10),(55,'67OG3CGA4O','EM ROTA DE ENTREGA','750431',0,'marina.ribeiro@hotmail.com',10),(56,'QAGWNCXVJC','EM SEPARAÇÃO',NULL,0,'rafael.costa@yahoo.com.br',10),(57,'0XLTENC594','EM ROTA DE ENTREGA','161682',0,'gabriela.silva@outlook.com',10),(58,'T0DTW00BXM','ENTREGUE','663062',2,'isabela.rocha@outlook.com',10),(59,'6KJWSK7KEG','ENTREGA RETIDA','673420',3,'carla.teixeira@outlook.com',12),(60,'OZM4LNCZ7K','ENTREGUE','651233',0,'marina.oliveira@hotmail.com',12),(61,'0TP1YX262L','ENTREGUE','009773',2,'vanessa.dias@outlook.com',12),(62,'IW1XF266CC','EM TRANSFERÊNCIA',NULL,0,'marina.santos@gmail.com',12),(63,'IBEHMI5SKO','ENTREGA RETIDA','159425',3,'bruno.barbosa@yahoo.com.br',12),(64,'Q6PUXCMLZK','EM SEPARAÇÃO',NULL,0,'rafael.nunes@hotmail.com',12),(65,'X297GQ8ZXQ','EM TRANSFERÊNCIA',NULL,0,'isabela.santos@gmail.com',12),(66,'OLDS7QTUAC','EM ROTA DE ENTREGA','324966',0,'karina.oliveira@yahoo.com.br',12),(67,'BDAWTG7W8O','EM ROTA DE ENTREGA','694923',0,'hugo.lopes@gmail.com',12),(68,'2GEJRZQAD9','EM SEPARAÇÃO',NULL,0,'ana.almeida@hotmail.com',12),(69,'KDGA9MJ0M7','EM SEPARAÇÃO',NULL,0,'marina.costa@hotmail.com',14),(70,'ETD48AY13F','EM ROTA DE ENTREGA','723143',0,'vanessa.costa@outlook.com',14),(71,'7QSNF6AKQP','ENTREGUE','325365',0,'bruno.ribeiro@yahoo.com.br',14),(72,'OTNZEKJCBH','ENTREGA RETIDA','192520',3,'ana.silva@yahoo.com.br',14),(73,'EXM8EYGPNN','EM SEPARAÇÃO',NULL,0,'bruno.oliveira@gmail.com',14),(74,'GIGNSUV1QB','EM TRANSFERÊNCIA',NULL,0,'carla.carvalho@yahoo.com.br',14),(75,'SB0B17GW4D','EM TRANSFERÊNCIA',NULL,0,'lucas.gomes@yahoo.com.br',14),(76,'A7MSDAW5G5','EM ROTA DE ENTREGA','279584',0,'joão.costa@yahoo.com.br',14),(77,'HF59GUWGZZ','ENTREGUE','160534',1,'hugo.nunes@hotmail.com',14),(78,'WU7J29UK32','ENTREGA RETIDA','493257',3,'otávio.pereira@gmail.com',14),(79,'GKGMYJJTT1','EM TRANSFERÊNCIA',NULL,0,'karina.ferreira@outlook.com',18),(80,'Y3CAZ1O6S3','ENTREGUE','024960',0,'diego.ribeiro@hotmail.com',18),(81,'H31UQG0PZK','EM SEPARAÇÃO',NULL,0,'tiago.almeida@hotmail.com',18),(82,'7LUAY5GCQ8','ENTREGA RETIDA','323851',3,'ana.lopes@yahoo.com.br',18),(83,'03NLZ6HWDQ','EM ROTA DE ENTREGA','466001',0,'ana.martins@outlook.com',18),(84,'Z7OZ3NKIEM','EM SEPARAÇÃO',NULL,0,'diego.almeida@outlook.com',18),(85,'3S9I4WORYQ','EM TRANSFERÊNCIA',NULL,0,'elaine.martins@yahoo.com.br',18),(86,'TU451FXJTY','ENTREGUE','019528',1,'isabela.martins@hotmail.com',18),(87,'JOL2WJNZ8K','EM ROTA DE ENTREGA','991843',0,'joão.ribeiro@gmail.com',18),(88,'Q0OI459D43','ENTREGA RETIDA','273728',3,'diego.cardoso@gmail.com',18),(89,'BBCVG645JC','EM SEPARAÇÃO',NULL,0,'carla.costa@outlook.com',19),(90,'479NS1V1Q9','ENTREGA RETIDA','044576',3,'diego.martins@outlook.com',19),(91,'VMUTIFCZ9Z','EM TRANSFERÊNCIA',NULL,0,'gabriela.nunes@gmail.com',19),(92,'4D68YJFNC3','EM TRANSFERÊNCIA',NULL,0,'ana.souza@hotmail.com',19),(93,'IT9QTL0CUB','ENTREGUE','699079',0,'diego.silva@outlook.com',19),(94,'409GF4NJA1','EM ROTA DE ENTREGA','001131',0,'ana.araújo@hotmail.com',19),(95,'LDXJFS953Q','ENTREGA RETIDA','000009',3,'tiago.almeida@yahoo.com.br',19),(96,'DUX24KJHXK','ENTREGUE','676749',1,'vanessa.costa@yahoo.com.br',19),(97,'JT1PYYYO2S','EM ROTA DE ENTREGA','054462',0,'vanessa.gomes@gmail.com',19),(98,'95W8F895YM','EM SEPARAÇÃO',NULL,0,'tiago.pereira@outlook.com',19);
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
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_historico_encomenda`
--

LOCK TABLES `tb_historico_encomenda` WRITE;
/*!40000 ALTER TABLE `tb_historico_encomenda` DISABLE KEYS */;
INSERT INTO `tb_historico_encomenda` VALUES (1,'EM TRANSFERÊNCIA','2026-08-11 18:04:33','Avenida Paulista - SP',1),(2,'EM ROTA DE ENTREGA','2026-08-11 18:04:38','Rua Benjamin Constant',1),(3,'ENTREGA RETIDA','2026-08-11 18:05:18','',1),(4,'EM TRANSFERÊNCIA','2026-08-12 15:03:50','Avenida Paulista - SP',2),(5,'EM ROTA DE ENTREGA','2026-08-12 15:04:57','Rua Benjamin Constant',2),(6,'ENTREGUE','2026-08-12 15:06:16','',2),(7,'EM TRANSFERÊNCIA','2026-08-12 15:07:20','Avenida Paulista - SP',3),(8,'EM ROTA DE ENTREGA','2026-08-12 15:07:25','Rua Juscelino Kubitschek',3),(9,'ENTREGA RETIDA','2026-08-12 15:07:39','',3),(10,'ENTREGUE','2026-08-07 12:26:00','Residência do Cliente - Zona Norte',1),(11,'ENTREGUE','2026-08-10 12:15:00','Portaria do Condomínio - Zona Leste',2),(12,'EM TRANSFERÊNCIA','2026-08-03 14:26:00','Centro de Triagem - Maringá',3),(13,'ENTREGA RETIDA','2026-08-10 10:39:00','Rota Centro (tentativas esgotadas)',4),(14,'EM ROTA DE ENTREGA','2026-08-10 18:56:00','Rota Zona Leste',5),(15,'EM SEPARAÇÃO','2026-08-03 10:34:00','Centro de Distribuição - Londrina',6),(16,'ENTREGA RETIDA','2026-08-06 13:38:00','Rota Zona Norte (tentativas esgotadas)',7),(17,'EM TRANSFERÊNCIA','2026-08-08 08:07:00','Centro de Triagem - Maringá',8),(18,'EM ROTA DE ENTREGA','2026-08-09 18:55:00','Rota Zona Oeste',9),(19,'EM SEPARAÇÃO','2026-08-04 08:33:00','Centro de Distribuição - Londrina',10),(20,'ENTREGA RETIDA','2026-08-11 18:21:00','Rota Zona Norte (tentativas esgotadas)',11),(21,'EM TRANSFERÊNCIA','2026-08-09 15:08:00','Hub Logístico - Curitiba',12),(22,'EM TRANSFERÊNCIA','2026-08-05 15:26:00','Centro de Triagem - Maringá',13),(23,'ENTREGUE','2026-08-05 13:43:00','Residência do Cliente - Zona Norte',14),(24,'ENTREGUE','2026-08-12 16:15:00','Portaria do Condomínio - Zona Leste',15),(25,'EM ROTA DE ENTREGA','2026-08-07 15:14:00','Rota Zona Sul',16),(26,'ENTREGA RETIDA','2026-08-05 14:21:00','Rota Centro (tentativas esgotadas)',17),(27,'EM SEPARAÇÃO','2026-08-03 10:54:00','Centro de Distribuição - Londrina',18),(28,'EM SEPARAÇÃO','2026-08-01 07:51:00','Centro de Distribuição - Londrina',19),(29,'EM ROTA DE ENTREGA','2026-08-08 12:40:00','Rota Centro',20),(30,'EM SEPARAÇÃO','2026-08-08 11:53:00','Centro de Distribuição - Londrina',21),(31,'EM TRANSFERÊNCIA','2026-08-07 09:03:00','Centro de Triagem - Maringá',22),(32,'EM SEPARAÇÃO','2026-08-06 11:20:00','Centro de Distribuição - Londrina',23),(33,'EM TRANSFERÊNCIA','2026-08-09 07:05:00','Hub Logístico - Curitiba',24),(34,'ENTREGA RETIDA','2026-08-07 08:52:00','Rota Zona Sul (tentativas esgotadas)',25),(35,'EM ROTA DE ENTREGA','2026-08-09 08:29:00','Rota Zona Leste',26),(36,'EM ROTA DE ENTREGA','2026-08-06 17:09:00','Rota Centro',27),(37,'ENTREGUE','2026-08-12 08:18:00','Residência do Cliente - Zona Norte',28),(38,'ENTREGUE','2026-08-11 08:10:00','Portaria do Condomínio - Zona Leste',29),(39,'ENTREGA RETIDA','2026-08-10 09:25:00','Rota Centro (tentativas esgotadas)',30),(40,'ENTREGUE','2026-08-05 16:08:00','Portaria do Condomínio - Zona Leste',31),(41,'ENTREGA RETIDA','2026-08-08 15:58:00','Rota Centro (tentativas esgotadas)',32),(42,'ENTREGA RETIDA','2026-08-11 16:13:00','Rota Centro (tentativas esgotadas)',33),(43,'EM ROTA DE ENTREGA','2026-08-05 14:45:00','Rota Centro',34),(44,'EM SEPARAÇÃO','2026-08-09 07:52:00','Centro de Distribuição - Londrina',35),(45,'EM ROTA DE ENTREGA','2026-08-08 17:00:00','Rota Zona Sul',36),(46,'ENTREGUE','2026-08-08 18:27:00','Residência do Cliente - Zona Sul',37),(47,'EM SEPARAÇÃO','2026-08-08 08:19:00','Centro de Distribuição - Londrina',38),(48,'EM TRANSFERÊNCIA','2026-08-07 07:13:00','Hub Logístico - Curitiba',39),(49,'EM TRANSFERÊNCIA','2026-08-03 17:59:00','Hub Logístico - Curitiba',40),(50,'ENTREGA RETIDA','2026-08-12 11:20:00','Rota Zona Sul (tentativas esgotadas)',41),(51,'ENTREGA RETIDA','2026-08-05 12:47:00','Rota Zona Sul (tentativas esgotadas)',42),(52,'EM TRANSFERÊNCIA','2026-08-08 09:00:00','Hub Logístico - Curitiba',43),(53,'EM TRANSFERÊNCIA','2026-08-01 14:35:00','Centro de Distribuição - Londrina',44),(54,'ENTREGUE','2026-08-09 12:17:00','Residência do Cliente - Zona Norte',45),(55,'EM SEPARAÇÃO','2026-08-04 09:04:00','Centro de Distribuição - Londrina',46),(56,'EM ROTA DE ENTREGA','2026-08-08 09:23:00','Rota Centro',47),(57,'EM SEPARAÇÃO','2026-08-05 07:38:00','Centro de Distribuição - Londrina',48),(58,'EM ROTA DE ENTREGA','2026-08-07 14:44:00','Rota Zona Norte',49),(59,'ENTREGUE','2026-08-11 17:56:00','Residência do Cliente - Zona Norte',50),(60,'ENTREGA RETIDA','2026-08-05 17:59:00','Rota Centro (tentativas esgotadas)',51),(61,'ENTREGUE','2026-08-10 09:24:00','Residência do Cliente - Zona Norte',52),(62,'ENTREGUE','2026-08-07 20:30:00','Portaria do Condomínio - Zona Leste',53),(63,'EM TRANSFERÊNCIA','2026-08-06 15:05:00','Centro de Distribuição - Londrina',54),(64,'ENTREGA RETIDA','2026-08-12 10:16:00','Rota Centro (tentativas esgotadas)',55),(65,'EM SEPARAÇÃO','2026-08-06 10:10:00','Centro de Distribuição - Londrina',56),(66,'EM TRANSFERÊNCIA','2026-08-10 09:23:00','Centro de Triagem - Maringá',57),(67,'EM ROTA DE ENTREGA','2026-08-05 10:31:00','Rota Zona Sul',58),(68,'EM ROTA DE ENTREGA','2026-08-12 10:08:00','Rota Zona Oeste',59),(69,'EM SEPARAÇÃO','2026-08-10 11:28:00','Centro de Distribuição - Londrina',60),(70,'EM SEPARAÇÃO','2026-08-09 10:52:00','Centro de Distribuição - Londrina',61),(71,'EM ROTA DE ENTREGA','2026-08-10 12:45:00','Rota Zona Norte',62),(72,'ENTREGUE','2026-08-12 16:44:00','Portaria do Condomínio - Zona Leste',63),(73,'ENTREGA RETIDA','2026-08-07 18:40:00','Rota Zona Norte (tentativas esgotadas)',64),(74,'EM SEPARAÇÃO','2026-08-01 07:54:00','Centro de Distribuição - Londrina',65),(75,'EM TRANSFERÊNCIA','2026-08-05 07:45:00','Centro de Triagem - Maringá',66),(76,'EM TRANSFERÊNCIA','2026-08-02 16:52:00','Hub Logístico - Curitiba',67),(77,'EM ROTA DE ENTREGA','2026-08-09 11:44:00','Rota Centro',68),(78,'ENTREGUE','2026-08-11 18:14:00','Residência do Cliente - Centro',69),(79,'ENTREGA RETIDA','2026-08-08 12:19:00','Rota Zona Sul (tentativas esgotadas)',70),(80,'EM TRANSFERÊNCIA','2026-08-02 17:58:00','Hub Logístico - Curitiba',71),(81,'ENTREGUE','2026-08-08 18:46:00','Portaria do Condomínio - Zona Leste',72),(82,'EM SEPARAÇÃO','2026-08-07 10:29:00','Centro de Distribuição - Londrina',73),(83,'ENTREGA RETIDA','2026-08-08 15:32:00','Rota Centro (tentativas esgotadas)',74),(84,'EM ROTA DE ENTREGA','2026-08-10 17:16:00','Rota Zona Leste',75),(85,'EM SEPARAÇÃO','2026-08-09 08:52:00','Centro de Distribuição - Londrina',76),(86,'EM TRANSFERÊNCIA','2026-08-08 07:51:00','Hub Logístico - Curitiba',77),(87,'ENTREGUE','2026-08-05 11:04:00','Residência do Cliente - Zona Norte',78),(88,'EM ROTA DE ENTREGA','2026-08-06 15:42:00','Rota Centro',79),(89,'ENTREGA RETIDA','2026-08-05 10:53:00','Rota Zona Sul (tentativas esgotadas)',80),(90,'EM SEPARAÇÃO','2026-08-07 08:21:00','Centro de Distribuição - Londrina',81),(91,'ENTREGA RETIDA','2026-08-09 16:22:00','Rota Zona Sul (tentativas esgotadas)',82),(92,'EM TRANSFERÊNCIA','2026-08-07 11:06:00','Centro de Distribuição - Londrina',83),(93,'EM TRANSFERÊNCIA','2026-08-03 07:26:00','Centro de Distribuição - Londrina',84),(94,'ENTREGUE','2026-08-11 15:04:00','Portaria do Condomínio - Zona Leste',85),(95,'EM ROTA DE ENTREGA','2026-08-05 12:46:00','Rota Zona Leste',86),(96,'ENTREGA RETIDA','2026-08-09 12:46:00','Rota Centro (tentativas esgotadas)',87),(97,'ENTREGUE','2026-08-05 17:41:00','Residência do Cliente - Zona Sul',88),(98,'EM ROTA DE ENTREGA','2026-08-09 10:51:00','Rota Zona Norte',89),(99,'EM SEPARAÇÃO','2026-08-05 11:03:00','Centro de Distribuição - Londrina',90);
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
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_medicamento`
--

LOCK TABLES `tb_medicamento` WRITE;
/*!40000 ALTER TABLE `tb_medicamento` DISABLE KEYS */;
INSERT INTO `tb_medicamento` VALUES (1,'Paracetamol',5,1),(2,'Paracetamol',5,2),(3,'Dorflex',1,3),(4,'Paracetamol',5,4),(5,'Dorflex',2,5),(6,'Ibuprofeno',7,6),(7,'Loratadina',4,7),(8,'Bezetacil',1,8),(9,'Engov',1,90),(10,'Dipirona 500mg',1,1),(11,'Paracetamol 750mg',3,2),(12,'Ibuprofeno 400mg',1,3),(13,'Vitamina C 1g',1,4),(14,'Loratadina 10mg',2,5),(15,'Buscopan 10mg',1,6),(16,'Omeprazol 20mg',2,7),(17,'Vick Vaporub',2,8),(18,'Neosaldina',1,9),(19,'Engov',2,10),(20,'Benegrip',2,11),(21,'Rinosoro Solução Nasal',2,12),(22,'Dorflex',1,13),(23,'Vitamina D3 2000UI',2,14),(24,'Complexo B',2,15),(25,'Colírio Moura Brasil',1,16),(26,'Buscopan Composto',2,17),(27,'Melagrip',2,18),(28,'Multigrip',2,19),(29,'Cimegripe',1,20),(30,'Dipirona 500mg',2,21),(31,'Paracetamol 750mg',1,22),(32,'Ibuprofeno 400mg',2,23),(33,'Vitamina C 1g',1,24),(34,'Loratadina 10mg',3,25),(35,'Buscopan 10mg',1,26),(36,'Omeprazol 20mg',3,27),(37,'Vick Vaporub',2,28),(38,'Neosaldina',2,29),(39,'Engov',2,30),(40,'Benegrip',2,31),(41,'Rinosoro Solução Nasal',3,32),(42,'Dorflex',2,33),(43,'Vitamina D3 2000UI',1,34),(44,'Complexo B',1,35),(45,'Colírio Moura Brasil',2,36),(46,'Buscopan Composto',1,37),(47,'Melagrip',1,38),(48,'Multigrip',3,39),(49,'Cimegripe',2,40),(50,'Dipirona 500mg',2,41),(51,'Paracetamol 750mg',2,42),(52,'Ibuprofeno 400mg',2,43),(53,'Vitamina C 1g',2,44),(54,'Loratadina 10mg',3,45),(55,'Buscopan 10mg',3,46),(56,'Omeprazol 20mg',1,47),(57,'Vick Vaporub',1,48),(58,'Neosaldina',3,49),(59,'Engov',1,50),(60,'Benegrip',2,51),(61,'Rinosoro Solução Nasal',3,52),(62,'Dorflex',3,53),(63,'Vitamina D3 2000UI',1,54),(64,'Complexo B',3,55),(65,'Colírio Moura Brasil',2,56),(66,'Buscopan Composto',2,57),(67,'Melagrip',3,58),(68,'Multigrip',2,59),(69,'Cimegripe',2,60),(70,'Dipirona 500mg',3,61),(71,'Paracetamol 750mg',1,62),(72,'Ibuprofeno 400mg',2,63),(73,'Vitamina C 1g',1,64),(74,'Loratadina 10mg',1,65),(75,'Buscopan 10mg',2,66),(76,'Omeprazol 20mg',3,67),(77,'Vick Vaporub',3,68),(78,'Neosaldina',2,69),(79,'Engov',1,70),(80,'Benegrip',2,71),(81,'Rinosoro Solução Nasal',2,72),(82,'Dorflex',2,73),(83,'Vitamina D3 2000UI',3,74),(84,'Complexo B',2,75),(85,'Colírio Moura Brasil',2,76),(86,'Buscopan Composto',2,77),(87,'Melagrip',3,78),(88,'Multigrip',2,79),(89,'Cimegripe',3,80),(90,'Dipirona 500mg',1,81),(91,'Paracetamol 750mg',2,82),(92,'Ibuprofeno 400mg',3,83),(93,'Vitamina C 1g',1,84),(94,'Loratadina 10mg',1,85),(95,'Buscopan 10mg',1,86),(96,'Omeprazol 20mg',1,87),(97,'Vick Vaporub',2,88),(98,'Neosaldina',3,89),(99,'Engov',1,90);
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

-- Dump completed on 2026-08-13 20:06:21
