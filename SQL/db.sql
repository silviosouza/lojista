-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: lojista.ddns.net    Database: spig
-- ------------------------------------------------------
-- Server version	8.4.4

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
-- Table structure for table `cab_mov`
--

DROP TABLE IF EXISTS `cab_mov`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `cab_mov` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nat_mov` int NOT NULL,
  `mov_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  `pes_id` int NOT NULL,
  `per_desco` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vlr_desco` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `caixa`
--

DROP TABLE IF EXISTS `caixa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `caixa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ope_id` int NOT NULL DEFAULT '0',
  `createdAt` date,
  `createdHr` time,
  `closedAt` datetime DEFAULT NULL,
  `vlr_fundo` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `carrinho`
--

DROP TABLE IF EXISTS `carrinho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `carrinho` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT NULL,
  `pes_id` int NOT NULL DEFAULT '1',
  `pag_forma` int DEFAULT NULL,
  `finalidade` int DEFAULT NULL,
  `per_desco` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vlr_desco` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `carrinho_itens`
--

DROP TABLE IF EXISTS `carrinho_itens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `carrinho_itens` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item` int DEFAULT NULL,
  `cart_id` int DEFAULT NULL,
  `pro_id` int DEFAULT NULL,
  `apr_id` int DEFAULT NULL,
  `qtd` decimal(18,3) DEFAULT NULL,
  `preco` decimal(13,2) DEFAULT NULL,
  `per_desco` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vlr_desco` decimal(13,2) NOT NULL DEFAULT '0.00',
  `prc_com_desco` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `categorias` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `createdAt` date,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'MATERIAL ELETRICO','2008-04-11'),(2,'MATERIAL HIDRAULICO','2008-05-06'),(3,'TINTAS E VERNIZES','2008-05-06'),(4,'MATERIAL DE PINTURA','2008-05-06'),(5,'FERRAMENTAS MANUAIS','2008-05-06'),(6,'MATERIAL ESGOTO','2008-09-15'),(7,'ACABAMENTO SANITARIO','2009-02-12'),(8,'FERRAMENTAS ELETRICAS','2009-02-12'),(9,'DIVERSOS','2009-02-12'),(10,'ACABAMENTO','2009-08-16'),(11,'FERRAGENS','2010-07-19'),(12,'ARAMES,PARAFUSOS E PREGOS','2013-09-20'),(13,'EPI - EQUIP DE PROTE�AO INDIVIDUA','2013-09-20'),(14,'TELHAS','2013-09-20'),(15,'PORTAS E JANELAS ALUMINIO','2013-09-20'),(16,'FORRO PVC','2013-09-21'),(17,'ADITIVOS E IMPERMEABILIZANTES','2013-09-21'),(18,'CIMENTO, ARGAMASSA  E DERIVADOS','2013-09-23'),(19,'PISOS E REVESTIMENTOS','2013-12-19'),(20,'TV & INTERNET','2013-12-22'),(21,'FERRO','2013-12-22'),(22,'MADEIRAS E DERIVADOS','2013-12-27'),(23,'SERRALHEIRO E MOVELEIRO','2013-12-27'),(24,'MAT FIBRA','2014-01-14'),(25,'CA�A & PESCA','2014-01-22'),(26,'MATERIAL BASICO','2017-08-01'),(27,'PEDRA','2018-01-26');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `caminho_xml` varchar(128) DEFAULT NULL,
  `estoque_id` int NOT NULL DEFAULT '1',
  `emp_nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'XML',1,'MAC Ferragens');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cxa_fechamento`
--

DROP TABLE IF EXISTS `cxa_fechamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `cxa_fechamento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cxa_id` int unsigned NOT NULL DEFAULT '0',
  `pag_nome` varchar(100) DEFAULT NULL,
  `pag_valor` decimal(13,2) NOT NULL DEFAULT '0.00',
  `apu_valor` decimal(13,2) NOT NULL DEFAULT '0.00',
  `apu_diferenca` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cxa_mov`
--

DROP TABLE IF EXISTS `cxa_mov`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `cxa_mov` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cxa_id` int NOT NULL DEFAULT '0',
  `mcx_historico` varchar(128) DEFAULT NULL,
  `mcx_valor` decimal(13,2) NOT NULL DEFAULT '0.00',
  `mcx_pago` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `doc_entrada`
--

DROP TABLE IF EXISTS `doc_entrada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `doc_entrada` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero` int DEFAULT NULL,
  `serie` varchar(4) DEFAULT NULL,
  `pes_id` int DEFAULT NULL,
  `emissao_at` datetime DEFAULT NULL,
  `doc_transp` varchar(14) DEFAULT NULL,
  `chave` varchar(45) DEFAULT NULL,
  `vbc` decimal(13,2) DEFAULT NULL,
  `vicms` decimal(13,2) DEFAULT NULL,
  `vbcst` decimal(13,2) DEFAULT NULL,
  `vst` decimal(13,2) DEFAULT NULL,
  `vtprod` decimal(13,2) DEFAULT NULL,
  `vfrete` decimal(13,2) DEFAULT NULL,
  `vseg` decimal(13,2) DEFAULT NULL,
  `vdesc` decimal(13,2) DEFAULT NULL,
  `vipi` decimal(13,2) DEFAULT NULL,
  `vpis` decimal(13,2) DEFAULT NULL,
  `vcofins` decimal(13,2) DEFAULT NULL,
  `voutro` decimal(13,2) DEFAULT NULL,
  `vnf` decimal(13,2) DEFAULT NULL,
  `infCpl` varchar(1024) DEFAULT NULL,
  `entrada_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `doc_transp`
--

DROP TABLE IF EXISTS `doc_transp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `doc_transp` (
  `id` int NOT NULL AUTO_INCREMENT,
  `doc_numero` int NOT NULL,
  `pes_id` int NOT NULL,
  `qVol` int DEFAULT NULL,
  `espvol` varchar(16) DEFAULT NULL,
  `marca` varchar(32) DEFAULT NULL,
  `pesol` decimal(13,3) DEFAULT NULL,
  `pesob` decimal(13,3) DEFAULT NULL,
  `nvol` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dup`
--

DROP TABLE IF EXISTS `dup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `dup` (
  `id` int NOT NULL AUTO_INCREMENT,
  `idDoc` int DEFAULT NULL,
  `idFat` int DEFAULT NULL,
  `nDup` varchar(16) DEFAULT NULL,
  `dVenc` date DEFAULT NULL,
  `vDup` decimal(18,2) DEFAULT NULL,
  `vPago` decimal(18,2) DEFAULT NULL,
  `dPago` date DEFAULT NULL,
  `vJuros` decimal(13,2) DEFAULT NULL,
  `state` char(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `empresas`
--

DROP TABLE IF EXISTS `empresas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `empresas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(64) DEFAULT NULL,
  `cnpjcpf` varchar(14) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresas`
--

LOCK TABLES `empresas` WRITE;
/*!40000 ALTER TABLE `empresas` DISABLE KEYS */;
INSERT INTO `empresas` VALUES (1,'ANGELA MARIA BARATA DA CONCEICAO 60643803220','20704328000104'),(2,'MARCIO ANDRE SILVA DE SOUSA','36591378200'),(3,'M DA SILVA','17586289000175');
/*!40000 ALTER TABLE `empresas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fabricantes`
--

DROP TABLE IF EXISTS `fabricantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `fabricantes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=267 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fabricantes`
--

LOCK TABLES `fabricantes` WRITE;
/*!40000 ALTER TABLE `fabricantes` DISABLE KEYS */;
INSERT INTO `fabricantes` VALUES (1,'BOSCH'),(2,'ALUMASA'),(3,'IRWIN'),(4,'SEGUNDA LINHA'),(5,'FORTLEV'),(6,'TIGRE'),(7,'COLLINS'),(8,'LIDER'),(9,'SUPER MASSA'),(10,'METALVI'),(11,'CIVIT'),(12,'BERG'),(13,'ASTRA'),(14,'HR'),(15,'KALA'),(16,'SUPER TORK'),(17,'RAMADA'),(18,'TRAMONTINA'),(19,'CARDINALI'),(20,'POLYUTIL'),(21,'CLASSINOX'),(22,'LUPERPLAST'),(23,'GERMER'),(24,'STAR'),(25,'DIVERSOS'),(26,'ATLAS'),(27,'CORTAG'),(28,'LUZARTE'),(29,'BRASILIT'),(30,'PADO/PAPAIZ'),(31,'NORTON'),(32,'DANEVA'),(33,'FAMASTIL/FOXLUX'),(34,'IBERE'),(35,'GERDAU'),(36,'TEK BOND'),(37,'SILVANA'),(38,'HERC'),(39,'ELETROMAR'),(40,'MARLUVAS'),(41,'DISMA'),(42,'PLASTIN'),(43,'GIBA'),(44,'NAMBEI, SIL,ENERGY,INDUSCABOS'),(45,'PACETA'),(46,'KRONA'),(47,'POLY-TAPE'),(48,'PLUZIE'),(49,'HEAVY DUTY'),(50,'EMPALUX'),(51,'VAP SOLUTION'),(52,'MUCAMBO'),(53,'MONFORT'),(54,'CENSI'),(55,'QUEVEKS'),(56,'SYKALIGTH'),(57,'ROMA'),(58,'NICHOLSON'),(59,'BRASCOLA'),(60,'WORKER'),(61,'BELGO'),(62,'MAYLE'),(63,'GE'),(64,'SOPRANO'),(65,'EKILON'),(66,'HIGIBAN'),(67,'STANLEY'),(68,'ALIAN�A'),(69,'BRASFORT'),(70,'DECORLUX'),(71,'COMPULUX'),(72,'PERSEU'),(73,'STAR'),(74,'VIQUA'),(75,'GLOBO'),(76,'K & F'),(77,'PULVITEC'),(78,'RIBEIRO'),(79,'GHEL PLUS'),(80,'POLITUBES'),(81,'FERRARI'),(82,'SAO ROMAO'),(83,'GRAP'),(84,'VELOZ'),(85,'THOMPSON'),(86,'CIPLA'),(87,'BELLO BAGNO'),(88,'FOXLUX'),(89,'KLERAT'),(90,'STELL'),(91,'HELLA'),(92,'SUKRAM'),(93,'CISER'),(94,'HIDRACOR'),(95,'AMANCO'),(96,'MGM'),(97,'STRONG'),(98,'JAPI'),(99,'LOTH'),(100,'MAIS FIBRA'),(101,'ESAB'),(102,'BRASFORMA'),(103,'SOCEL PLAST'),(104,'G-LIGHT'),(105,'STARRETT'),(106,'SKIL'),(107,'PERLEX'),(108,'REXON'),(109,'CORAL'),(110,'LUCONI'),(111,'LUSTER'),(112,'PHILIPS'),(113,'GRANPLAST'),(114,'EUCATEX'),(115,'KAJIMA'),(116,'ELETROMAR'),(117,'CARPLAST'),(118,'PEGA FORTE'),(119,'ENERGY'),(120,'STAR'),(121,'XADREZ'),(122,'ROFE'),(123,'SASAZAKI'),(124,'MAX'),(125,'JEMAE'),(126,'HIDROLAR'),(127,'FORMIGRES'),(128,'CARBUS'),(129,'CECOL'),(130,'PORCELLANATI'),(131,'MTX'),(132,'GOLDEN'),(133,'LORENZETTI'),(134,'POTY'),(135,'PLASFLEX'),(136,'VEDACIT'),(137,'JAUA'),(138,'CARBORUNDUM'),(139,'TAF'),(140,'MAESTRO'),(141,'JOMARCA'),(142,'LUMIBRAS'),(143,'AMAZONAS'),(144,'STAM'),(145,'LUMAR'),(146,'AMPARO'),(147,'MACLOREN'),(148,'INTECH'),(149,'RESINORTE'),(150,'FIBRAMAR'),(151,'VONDER'),(152,'UNINJET'),(153,'WHITE MARTINS'),(154,'FIORUSSI'),(155,'HAGA'),(156,'TRIUNFO'),(157,'STECK'),(158,'LEALTEX'),(159,'CELITE'),(160,'MAKITA'),(161,'ICO METAIS'),(162,'FAMASTIL'),(163,'ANAUGER'),(164,'BLUKIT'),(165,'COMPEL'),(166,'CAVALINHO'),(167,'ESQUADRISUL'),(168,'FRANK'),(169,'REAL'),(170,'MARCELA'),(171,'BELLACER'),(172,'GISELI'),(173,'ECCOFER'),(174,'REVDB'),(175,'MULTILIT'),(176,'ATC'),(177,'COBRA'),(178,'WEBER QUARTZOLIT'),(179,'CIPLAK'),(180,'LOGASA'),(181,'SUVINIL'),(182,'LUME'),(183,'VERBRAS'),(184,'FERTAK'),(185,'CERBRAS'),(186,'OUROLUX'),(187,'OTTO BAUMGART'),(188,'QUARTZOLIT'),(189,'INDIMEL'),(190,'VALEPLAST'),(191,'ALUVID'),(192,'SIEMENS'),(193,'ITAMB�'),(194,'ZARCROM'),(195,'NASSAU'),(196,'TASCHIBRA'),(197,'CRIATIVA'),(198,'IQUINE'),(199,'CHEMICOLOR'),(200,'DURIN'),(201,'GISELI'),(202,'METALGRAMPO'),(203,'KELLY'),(204,'BELLA ARTE'),(205,'WEG'),(206,'RENESOLA'),(207,'RENNER'),(208,'MAKITA'),(209,'TYROLIT'),(210,'CAN�A M�RMORES E GRANITOS'),(211,'SPARTA'),(212,'CEMAR'),(213,'GARDEM'),(214,'OLIVO'),(215,'ORBI QUIMICA'),(216,'AVANT'),(217,'DELTA'),(218,'IMPERIAL'),(219,'TRAM'),(220,'STAR'),(221,'STAR'),(222,'SEM MARCA'),(223,'DENVER'),(224,'J.G.S'),(225,'HIPER'),(226,'SELOBRAZ'),(227,'LOTUS'),(228,'DURALE'),(229,'COMPEL'),(230,'ALUTEC'),(231,'BRASILUX'),(232,'SEM'),(233,'VAP'),(234,'STANER'),(235,'STANDER'),(236,'STARTOOLS FERRAMENTAS'),(237,'LOTUS'),(238,'X- CELL'),(239,'GOLDY'),(240,'KARBON GRAFITE'),(241,'EMAVI'),(242,'GTOP-GBR'),(243,'TRC'),(244,'NEW FIX'),(245,'MXT'),(246,'VOX'),(247,'IMDEP'),(248,'IMDEPA'),(249,'PLASTILIT'),(250,'METRONIC'),(251,'LIEGE'),(252,'INTERNEED'),(253,'OVERTIME'),(254,'IMBISEG'),(255,'GBR'),(256,'DRYKO'),(257,'FER'),(258,'LUMANTI'),(259,'FENIX'),(260,'MAC ACESSORIOS'),(261,'ILUMI'),(262,'3M'),(263,'TECNOTAPE'),(264,'COBRA METAIS'),(265,'BRAS SELOS INDUSTRIA E COMERCIO DE SELOS MECANICOS LTDA'),(266,'EPX CAPACITORES LTDA');
/*!40000 ALTER TABLE `fabricantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faturas`
--

DROP TABLE IF EXISTS `faturas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `faturas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nFat` varchar(32) DEFAULT NULL,
  `vOrig` decimal(13,2) DEFAULT NULL,
  `vDesc` decimal(13,2) DEFAULT NULL,
  `vLiq` decimal(13,2) DEFAULT NULL,
  `idDoc` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `filiais`
--

DROP TABLE IF EXISTS `filiais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `filiais` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(64) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filiais`
--

LOCK TABLES `filiais` WRITE;
/*!40000 ALTER TABLE `filiais` DISABLE KEYS */;
INSERT INTO `filiais` VALUES (1,'DEPOSITO M2'),(2,'MAC');
/*!40000 ALTER TABLE `filiais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `impostos`
--

DROP TABLE IF EXISTS `impostos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `impostos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `idDoc` int DEFAULT NULL,
  `cProd` varchar(24) DEFAULT NULL,
  `icmsorig` varchar(2) DEFAULT NULL,
  `icmscst` varchar(2) DEFAULT NULL,
  `piscst` varchar(2) DEFAULT NULL,
  `pisvbc` decimal(13,2) DEFAULT NULL,
  `ppis` decimal(8,4) DEFAULT NULL,
  `vpis` decimal(13,2) DEFAULT NULL,
  `cofinscst` varchar(2) DEFAULT NULL,
  `cofinsvbc` decimal(13,2) DEFAULT NULL,
  `pcofins` decimal(8,4) DEFAULT NULL,
  `vcofins` decimal(13,2) DEFAULT NULL,
  `impostoscol` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `impostos`
--

LOCK TABLES `impostos` WRITE;
/*!40000 ALTER TABLE `impostos` DISABLE KEYS */;
/*!40000 ALTER TABLE `impostos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log`
--

DROP TABLE IF EXISTS `log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(256) NOT NULL,
  `inserted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log`
--

LOCK TABLES `log` WRITE;
/*!40000 ALTER TABLE `log` DISABLE KEYS */;
/*!40000 ALTER TABLE `log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `med`
--

DROP TABLE IF EXISTS `med`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `med` (
  `id` int NOT NULL AUTO_INCREMENT,
  `idDoc` int DEFAULT NULL,
  `cProd` varchar(24) DEFAULT NULL,
  `cProdANVISA` varchar(16) DEFAULT NULL,
  `vpmc` decimal(13,0) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `med`
--

LOCK TABLES `med` WRITE;
/*!40000 ALTER TABLE `med` DISABLE KEYS */;
/*!40000 ALTER TABLE `med` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nat_mov`
--

DROP TABLE IF EXISTS `nat_mov`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `nat_mov` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nat_mov_unique` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nat_mov`
--

LOCK TABLES `nat_mov` WRITE;
/*!40000 ALTER TABLE `nat_mov` DISABLE KEYS */;
INSERT INTO `nat_mov` VALUES (5,'Cobrança'),(3,'Doação, Brinde, Retirada'),(4,'Orçamento'),(6,'Pagamentos'),(1,'Transferência entre filiais'),(2,'Venda');
/*!40000 ALTER TABLE `nat_mov` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pag_forma`
--

DROP TABLE IF EXISTS `pag_forma`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pag_forma` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `crediario` char(1) NOT NULL DEFAULT 'N',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pag_forma`
--

LOCK TABLES `pag_forma` WRITE;
/*!40000 ALTER TABLE `pag_forma` DISABLE KEYS */;
INSERT INTO `pag_forma` VALUES (1,'Dinheiro','N'),(2,'Cartao Credito','N'),(3,'Cartao Debito','N'),(4,'PIX','N'),(5,'Credito Loja','S'),(6,'Nota de Credito','N');
/*!40000 ALTER TABLE `pag_forma` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pag_mov`
--

DROP TABLE IF EXISTS `pag_mov`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pag_mov` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cxa_id` int NOT NULL DEFAULT '0',
  `mov_id` int NOT NULL DEFAULT '0',
  `pag_forma` int NOT NULL DEFAULT '0',
  `valor` decimal(13,2) NOT NULL DEFAULT '0.00',
  `per_desco` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vlr_desco` decimal(13,2) NOT NULL DEFAULT '0.00',
  `troco` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pag_mov`
--

LOCK TABLES `pag_mov` WRITE;
/*!40000 ALTER TABLE `pag_mov` DISABLE KEYS */;
/*!40000 ALTER TABLE `pag_mov` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pag_mov_cxa`
--

DROP TABLE IF EXISTS `pag_mov_cxa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pag_mov_cxa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mov_id` int NOT NULL DEFAULT '0',
  `lcx_id` int NOT NULL DEFAULT '0',
  `pag_id` int NOT NULL DEFAULT '0',
  `valor` decimal(13,2) NOT NULL DEFAULT '0.00',
  `per_desco` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vlr_desco` decimal(13,2) NOT NULL DEFAULT '0.00',
  `troco` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pessoas`
--

DROP TABLE IF EXISTS `pessoas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pessoas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(128) DEFAULT NULL,
  `apelido` varchar(96) DEFAULT NULL,
  `doc_numero` varchar(14) DEFAULT NULL,
  `celular` varchar(11) DEFAULT NULL,
  `fixo` varchar(16) DEFAULT NULL,
  `e-mail` varchar(128) DEFAULT NULL,
  `site` varchar(64) DEFAULT NULL,
  `cep` varchar(8) DEFAULT NULL,
  `logra` varchar(64) DEFAULT NULL,
  `nro` varchar(8) DEFAULT NULL,
  `bairro` varchar(32) DEFAULT NULL,
  `mun` varchar(64) DEFAULT NULL,
  `uf` varchar(2) DEFAULT NULL,
  `ie` varchar(16) DEFAULT NULL,
  `saldo_devedor` decimal(6,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `doc_numero_UNIQUE` (`doc_numero`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pessoas`
--

LOCK TABLES `pessoas` WRITE;
/*!40000 ALTER TABLE `pessoas` DISABLE KEYS */;
INSERT INTO `pessoas` VALUES (1,'VENDA BALCAO','VENDA BALCAO','39927572000156',NULL,'1129767199',NULL,NULL,'2178010','RUA TERCEIRO SARGENTO JOAO LOPES FILHO','229','PARQUE NOVO MUNDO','Sao Paulo','SP','136164148118',0.00);
/*!40000 ALTER TABLE `pessoas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_apresentacao`
--

DROP TABLE IF EXISTS `pro_apresentacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pro_apresentacao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pro_id` int NOT NULL,
  `descricao` varchar(100) NOT NULL,
  `per_desc` decimal(10,3) NOT NULL DEFAULT '0.000',
  `qtd_un` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `pro_apresentacao_unique` (`pro_id`,`descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pro_entrada`
--

DROP TABLE IF EXISTS `pro_entrada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pro_entrada` (
  `id` int NOT NULL AUTO_INCREMENT,
  `idDoc` int DEFAULT NULL,
  `cProd` varchar(24) DEFAULT NULL,
  `cEAN` varchar(16) DEFAULT NULL,
  `xProd` varchar(128) DEFAULT NULL,
  `ncm` varchar(8) DEFAULT NULL,
  `cest` varchar(7) DEFAULT NULL,
  `cfop` int DEFAULT NULL,
  `uCom` varchar(8) DEFAULT NULL,
  `uTrib` varchar(8) DEFAULT NULL,
  `qCom` decimal(18,4) DEFAULT NULL,
  `qTrib` decimal(18,4) DEFAULT NULL,
  `vProd` decimal(18,4) DEFAULT NULL,
  `vUnCom` decimal(18,4) DEFAULT NULL,
  `cEANTrib` varchar(16) DEFAULT NULL,
  `vUnTrib` decimal(18,4) DEFAULT NULL,
  `indTot` int DEFAULT NULL,
  `xPed` varchar(16) DEFAULT NULL,
  `pcred_icms` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vcred_icms` decimal(13,2) NOT NULL DEFAULT '0.00',
  `picmsst` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vicmsst` decimal(13,2) NOT NULL DEFAULT '0.00',
  `pfrete` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vfrete` decimal(13,2) NOT NULL DEFAULT '0.00',
  `pipi` decimal(6,2) NOT NULL DEFAULT '0.00',
  `vipi` decimal(13,2) NOT NULL DEFAULT '0.00',
  `custo_adic` decimal(13,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pro_estoque`
--

DROP TABLE IF EXISTS `pro_estoque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pro_estoque` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pro_id` int NOT NULL,
  `estoque_id` int NOT NULL,
  `pro_saldo` decimal(13,3) NOT NULL DEFAULT '0.000',
  `exibir_na_venda` tinyint DEFAULT '1',
  `min` decimal(13,3) DEFAULT NULL,
  `max` decimal(13,3) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pro_faltas`
--

DROP TABLE IF EXISTS `pro_faltas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pro_faltas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pro_id` int NOT NULL DEFAULT '0',
  `pro_qtd` decimal(13,3) NOT NULL DEFAULT '0.000',
  `createdAt` datetime,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pro_mov`
--

DROP TABLE IF EXISTS `pro_mov`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pro_mov` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mov_id` int NOT NULL DEFAULT '0',
  `item` int NOT NULL DEFAULT '0',
  `pro_id` int NOT NULL,
  `apr_id` int NOT NULL DEFAULT '0',
  `pro_qtd` decimal(13,3) NOT NULL,
  `pro_preco` decimal(13,4) NOT NULL,
  `pro_per_desc` decimal(6,2) NOT NULL DEFAULT '0.00',
  `pro_vlr_desc` decimal(8,2) NOT NULL DEFAULT '0.00',
  `status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pro_precos`
--

DROP TABLE IF EXISTS `pro_precos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `pro_precos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pro_id` int DEFAULT NULL,
  `fil_id` int DEFAULT NULL,
  `preco_custo` decimal(10,4) DEFAULT NULL,
  `preco_venda` decimal(10,2) DEFAULT NULL,
  `per_ml` decimal(6,2) NOT NULL DEFAULT '0.00' COMMENT 'Margem de lucro',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_precos`
--

LOCK TABLES `pro_precos` WRITE;
/*!40000 ALTER TABLE `pro_precos` DISABLE KEYS */;
/*!40000 ALTER TABLE `pro_precos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `produtos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ean` varchar(16) DEFAULT NULL,
  `cprod` varchar(24) DEFAULT NULL,
  `nome` varchar(128) DEFAULT NULL,
  `descricao` varchar(128) DEFAULT NULL,
  `un` varchar(8) DEFAULT NULL,
  `qtd_emb` decimal(18,3) DEFAULT NULL,
  `ncm` varchar(8) DEFAULT NULL,
  `cest` varchar(7) DEFAULT NULL,
  `img` varchar(128) DEFAULT NULL,
  `sit` char(1) NOT NULL DEFAULT 'P',
  `mlv` decimal(6,2) NOT NULL DEFAULT '0.00' COMMENT 'Margem de lucro varejo',
  `mla` decimal(6,2) NOT NULL DEFAULT '0.00' COMMENT 'Margem de lucro atacado',
  `custoa` decimal(13,4) NOT NULL DEFAULT '0.0000' COMMENT 'Custo atacado',
  `custov` decimal(13,4) NOT NULL DEFAULT '0.0000' COMMENT 'Custo varejo',
  `precov` decimal(13,2) NOT NULL DEFAULT '0.00' COMMENT 'Preco varejo',
  `precoa` decimal(13,2) NOT NULL DEFAULT '0.00' COMMENT 'Preço atacado',
  `showpv` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Mostrar preço varejo',
  `showpa` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Mostrar preço atacado',
  `fab_id` int NOT NULL DEFAULT '0',
  `cat_id` int NOT NULL DEFAULT '0',
  `createdAt` date,
  PRIMARY KEY (`id`),
  UNIQUE KEY `produtos_unique_cprod` (`cprod`)
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rastro`
--

DROP TABLE IF EXISTS `rastro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `rastro` (
  `id` int NOT NULL AUTO_INCREMENT,
  `idDoc` int DEFAULT NULL,
  `cProd` varchar(24) DEFAULT NULL,
  `nLote` varchar(40) DEFAULT NULL,
  `qLote` decimal(13,3) DEFAULT NULL,
  `dFab` date DEFAULT NULL,
  `dVal` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci  COMMENT='				';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rastro`
--

LOCK TABLES `rastro` WRITE;
/*!40000 ALTER TABLE `rastro` DISABLE KEYS */;
/*!40000 ALTER TABLE `rastro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `session_id` varchar(128) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `expires` int unsigned NOT NULL,
  `data` mediumtext CHARACTER SET utf8 COLLATE utf8_bin,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_profile`
--

DROP TABLE IF EXISTS `user_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `user_profile` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(64) NOT NULL,
  `nivel` tinyint unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci  COMMENT='Perfil de usuários';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_profile`
--

LOCK TABLES `user_profile` WRITE;
/*!40000 ALTER TABLE `user_profile` DISABLE KEYS */;
INSERT INTO `user_profile` VALUES (1,'Admin',0),(2,'Operador',1);
/*!40000 ALTER TABLE `user_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(150) NOT NULL,
  `password` varchar(150) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `profile_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_UNIQUE` (`username`),
  UNIQUE KEY `email_UNIQUE` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'adm','321','silvio@spig.com.br',0),(2,'Marcelo','$2a$06$HT.EmXYUUhNo3UQMl9APmeC0SwoGsx7FtMoAWdzGicZJ4wR1J8alW','a@a',1),(3,'marcio','$2a$06$HT.EmXYUUhNo3UQMl9APmeC0SwoGsx7FtMoAWdzGicZJ4wR1J8alW','m@mac',1),(4,'elle','$2a$06$HT.EmXYUUhNo3UQMl9APmeC0SwoGsx7FtMoAWdzGicZJ4wR1J8alW','g@mac',1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'spig'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-22 20:54:44
