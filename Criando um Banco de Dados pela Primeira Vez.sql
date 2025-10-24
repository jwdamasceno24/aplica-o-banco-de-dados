-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 34.237.81.165    Database: DB_03360A_JeffersonDamasceno
-- ------------------------------------------------------
-- Server version	8.0.43-0ubuntu0.24.04.1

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
-- Table structure for table `Clientes`
--

DROP TABLE IF EXISTS `Clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Clientes` (
  `ID_Cliente` int NOT NULL,
  `Nome` varchar(100) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID_Cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Clientes`
--

LOCK TABLES `Clientes` WRITE;
/*!40000 ALTER TABLE `Clientes` DISABLE KEYS */;
INSERT INTO `Clientes` VALUES (1,'Ana Oliveira','(11) 91234-5678'),(2,'Pedro Santos','(21) 98888-1122');
/*!40000 ALTER TABLE `Clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Contatos`
--

DROP TABLE IF EXISTS `Contatos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Contatos` (
  `ID` int NOT NULL,
  `Nome` varchar(100) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Contatos`
--

LOCK TABLES `Contatos` WRITE;
/*!40000 ALTER TABLE `Contatos` DISABLE KEYS */;
INSERT INTO `Contatos` VALUES (1,'Jose','1198765-4321'),(2,'Joao','2192587-6321'),(3,'Antonio','1193654-7854'),(4,'Maria','1196547-8523');
/*!40000 ALTER TABLE `Contatos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DonaVo_Cliente`
--

DROP TABLE IF EXISTS `DonaVo_Cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DonaVo_Cliente` (
  `ID_Cliente` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(100) NOT NULL,
  `Telefone` varchar(20) NOT NULL,
  `Email` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`ID_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DonaVo_Cliente`
--

LOCK TABLES `DonaVo_Cliente` WRITE;
/*!40000 ALTER TABLE `DonaVo_Cliente` DISABLE KEYS */;
INSERT INTO `DonaVo_Cliente` VALUES (1,'Maria','319999999999','marias@email.com'),(2,'João Paulo','3219876543',NULL),(3,'Paulo João','1119837465','pauloj@email.com'),(4,'João Pedro','2223456787','joaop@email.com'),(5,'Pedro Henrique','4445678899','pedroh@email.com');
/*!40000 ALTER TABLE `DonaVo_Cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DonaVo_Pedidos`
--

DROP TABLE IF EXISTS `DonaVo_Pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DonaVo_Pedidos` (
  `ID_Pedido` int NOT NULL AUTO_INCREMENT,
  `Descricao` varchar(100) NOT NULL,
  `Observacao` varchar(50) NOT NULL,
  `Data_Pedido` date NOT NULL,
  `ID_Cliente` int NOT NULL,
  `Preco` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Pedido`),
  KEY `ID_Cliente` (`ID_Cliente`),
  CONSTRAINT `DonaVo_Pedidos_ibfk_1` FOREIGN KEY (`ID_Cliente`) REFERENCES `DonaVo_Cliente` (`ID_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DonaVo_Pedidos`
--

LOCK TABLES `DonaVo_Pedidos` WRITE;
/*!40000 ALTER TABLE `DonaVo_Pedidos` DISABLE KEYS */;
INSERT INTO `DonaVo_Pedidos` VALUES (1,'Bolo de cenoura cobertura chocolate','Sem Açucar','2025-10-24',1,NULL),(2,'Bolo red Velvet','Recheio frutas vermelhas','2025-10-24',1,NULL),(3,'Bolo de coco cobertura chocolate','Confeitado','2025-10-24',2,NULL),(4,'Bolo brigadeiro','Recheado morango','2025-10-24',2,NULL),(5,'Bolo chocolate cobertura coco','Com cereja','2025-10-24',3,NULL),(6,'Bolo de Leite Ninho','recheio abacaxi','2025-10-24',3,NULL),(7,'Bolo floresta negra','Confeitado','2025-10-24',5,NULL);
/*!40000 ALTER TABLE `DonaVo_Pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DonaVo_Produto`
--

DROP TABLE IF EXISTS `DonaVo_Produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DonaVo_Produto` (
  `ID_Produto` int DEFAULT NULL,
  `Nome` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DonaVo_Produto`
--

LOCK TABLES `DonaVo_Produto` WRITE;
/*!40000 ALTER TABLE `DonaVo_Produto` DISABLE KEYS */;
/*!40000 ALTER TABLE `DonaVo_Produto` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-24 17:50:23
