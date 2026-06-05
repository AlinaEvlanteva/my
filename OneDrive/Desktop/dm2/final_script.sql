CREATE DATABASE  IF NOT EXISTS `demo_exam2026` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `demo_exam2026`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: demo_exam2026
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `id_address` int NOT NULL,
  `name_address` varchar(100) NOT NULL,
  PRIMARY KEY (`id_address`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'420151, г. Лесной, ул. Вишневая, 32'),(2,'125061, г. Лесной, ул. Подгорная, 8'),(3,'630370, г. Лесной, ул. Шоссейная, 24'),(4,'400562, г. Лесной, ул. Зеленая, 32'),(5,'614510, г. Лесной, ул. Маяковского, 47'),(6,'410542, г. Лесной, ул. Светлая, 46'),(7,'620839, г. Лесной, ул. Цветочная, 8'),(8,'443890, г. Лесной, ул. Коммунистическая, 1'),(9,'603379, г. Лесной, ул. Спортивная, 46'),(10,'603721, г. Лесной, ул. Гоголя, 41'),(11,'410172, г. Лесной, ул. Северная, 13'),(12,'614611, г. Лесной, ул. Молодежная, 50'),(13,'454311, г.Лесной, ул. Новая, 19'),(14,'660007, г.Лесной, ул. Октябрьская, 19'),(15,'603036, г. Лесной, ул. Садовая, 4'),(16,'394060, г.Лесной, ул. Фрунзе, 43'),(17,'410661, г. Лесной, ул. Школьная, 50'),(18,'625590, г. Лесной, ул. Коммунистическая, 20'),(19,'625683, г. Лесной, ул. 8 Марта'),(20,'450983, г.Лесной, ул. Комсомольская, 26'),(21,'394782, г. Лесной, ул. Чехова, 3'),(22,'603002, г. Лесной, ул. Дзержинского, 28'),(23,'450558, г. Лесной, ул. Набережная, 30'),(24,'344288, г. Лесной, ул. Чехова, 1'),(25,'614164, г.Лесной,  ул. Степная, 30'),(26,'394242, г. Лесной, ул. Коммунистическая, 43'),(27,'660540, г. Лесной, ул. Солнечная, 25'),(28,'125837, г. Лесной, ул. Шоссейная, 40'),(29,'125703, г. Лесной, ул. Партизанская, 49'),(30,'625283, г. Лесной, ул. Победы, 46'),(31,'614753, г. Лесной, ул. Полевая, 35'),(32,'426030, г. Лесной, ул. Маяковского, 44'),(33,'450375, г. Лесной ул. Клубная, 44'),(34,'625560, г. Лесной, ул. Некрасова, 12'),(35,'630201, г. Лесной, ул. Комсомольская, 17'),(36,'190949, г. Лесной, ул. Мичурина, 26');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id_category` int NOT NULL,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`id_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Общестроительные материалы'),(2,'Стеновые и фасадные материалы'),(3,'Сухие строительные смеси и гидроизоляция'),(4,'Ручной инструмент'),(5,'Защита лица, глаз, головы');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id_orders` int NOT NULL,
  `articul_orders` text,
  `date_orders` date NOT NULL,
  `date_delivery` date DEFAULT NULL,
  `id_address` int NOT NULL,
  `id_user` int NOT NULL,
  `kod` int NOT NULL,
  `status` text NOT NULL,
  PRIMARY KEY (`id_orders`),
  KEY `fk_orders_user_idx` (`id_user`),
  KEY `fk_orders_address_idx` (`id_address`),
  CONSTRAINT `fk_orders_address` FOREIGN KEY (`id_address`) REFERENCES `address` (`id_address`),
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'PMEZMH, 2, BPV4MM, 2','2025-02-27','2025-04-20',1,7,901,'Завершен'),(2,'JVL42J, 1, F895RB, 1','2024-09-28','2025-04-21',11,8,902,'Завершен'),(3,'3XBOTN, 10, 3L7RCZ, 10','2025-03-21','2025-04-22',2,9,903,'Завершен'),(4,'S72AM3, 5, 2G3280, 4','2025-02-20','2025-04-23',11,10,904,'Завершен'),(5,'MIO8YV, 2, UER2QD, 2','2025-03-17','2025-04-24',2,7,905,'Завершен'),(6,'ZR70B4, 1, LPDDM4, 1','2025-03-01','2025-04-25',15,8,906,'Завершен'),(7,'LQ48MW, 10, O43COU8, 10','2025-02-28','2025-04-26',3,9,907,'Завершен'),(8,'M26EXW, 5, K0YACK, 4','2025-03-31','2025-04-27',19,10,908,'Новый '),(9,'ASPXSG, 5, ZKQ5FF, 1','2025-04-02','2025-04-28',5,9,909,'Новый '),(10,'4WZEOT, 5, 4JR1HN, 5','2025-04-03','2025-04-29',19,10,910,'Новый ');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post`
--

DROP TABLE IF EXISTS `post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post` (
  `id_post` int NOT NULL,
  `name_post` varchar(50) NOT NULL,
  PRIMARY KEY (`id_post`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post`
--

LOCK TABLES `post` WRITE;
/*!40000 ALTER TABLE `post` DISABLE KEYS */;
INSERT INTO `post` VALUES (1,'М500'),(2,'Изостронг'),(3,'Knauf'),(4,'MixMaster'),(5,'ЛСР'),(6,'ВОЛМА'),(7,'Vinylon'),(8,'Павловский завод '),(9,'Weber'),(10,'Hesler'),(11,'Armero'),(12,'Wenzo Roma'),(13,'KILIMGRIN'),(14,'Исток'),(15,'RUIZ'),(16,'Husqvarna'),(17,'Delta');
/*!40000 ALTER TABLE `post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proizv`
--

DROP TABLE IF EXISTS `proizv`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proizv` (
  `id_proizv` int NOT NULL,
  `name_proizv` varchar(50) NOT NULL,
  PRIMARY KEY (`id_proizv`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proizv`
--

LOCK TABLES `proizv` WRITE;
/*!40000 ALTER TABLE `proizv` DISABLE KEYS */;
INSERT INTO `proizv` VALUES (1,'М500'),(2,'Изостронг'),(3,'Knauf'),(4,'MixMaster'),(5,'ЛСР'),(6,'ВОЛМА'),(7,'Vinylon'),(8,'Павловский завод '),(9,'Weber'),(10,'Hesler'),(11,'Armero'),(12,'Wenzo Roma'),(13,'KILIMGRIN'),(14,'Исток'),(15,'RUIZ'),(16,'Husqvarna'),(17,'Delta');
/*!40000 ALTER TABLE `proizv` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id_role` int NOT NULL,
  `name_role` varchar(50) NOT NULL,
  PRIMARY KEY (`id_role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Администратор'),(2,'Менеджер'),(3,'Авторизированный клиент');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tovars`
--

DROP TABLE IF EXISTS `tovars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tovars` (
  `id_tovars` int NOT NULL,
  `articul` text,
  `name_tovars` varchar(50) NOT NULL,
  `ed_izm` char(5) NOT NULL,
  `price` int NOT NULL,
  `id_post` int NOT NULL,
  `id_proizv` int NOT NULL,
  `id_category` int NOT NULL,
  `skidka` int NOT NULL,
  `quantity` int NOT NULL,
  `description` text,
  `photo` text,
  PRIMARY KEY (`id_tovars`),
  KEY `fk_tovars_category_idx` (`id_category`),
  KEY `fk_tovars_post_idx` (`id_post`),
  KEY `fk_tocars_proizv_idx` (`id_proizv`),
  CONSTRAINT `fk_tocars_proizv` FOREIGN KEY (`id_proizv`) REFERENCES `proizv` (`id_proizv`),
  CONSTRAINT `fk_tovars_category` FOREIGN KEY (`id_category`) REFERENCES `category` (`id_category`),
  CONSTRAINT `fk_tovars_post` FOREIGN KEY (`id_post`) REFERENCES `post` (`id_post`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tovars`
--

LOCK TABLES `tovars` WRITE;
/*!40000 ALTER TABLE `tovars` DISABLE KEYS */;
INSERT INTO `tovars` VALUES (1,'PMEZMH','Цемент','шт.',440,1,1,1,8,34,'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг','PMEZMH.jpg'),(2,'BPV4MM','Пленка техническая','шт.',8,2,2,1,8,2,'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м','BPV4MM.jpg'),(3,'JVL42J','Пленка техническая','шт.',13,2,2,1,4,34,'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м','JVL42J.jpg'),(4,'F895RB','Песок строительный','шт.',102,3,3,1,6,7,'Песок строительный 50 кг','F895RB.jpg'),(5,'3XBOTN','Керамзит фракция','шт.',110,4,4,1,5,21,'Керамзит фракция 10-20 мм 0,05 куб.м','3XBOTN.jpg'),(6,'3L7RCZ','Газобетон','шт.',7400,5,5,2,2,20,'Газобетон ЛСР 100х250х625 мм D400','3L7RCZ.jpg'),(7,'S72AM3','Пазогребневая плита ','шт.',500,6,6,2,5,35,'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая','S72AM3.jpg'),(8,'2G3280','Угол наружный','шт.',795,7,7,2,9,20,'Угол наружный Vinylon 3050 мм серо-голубой','2G3280.jpg'),(9,'MIO8YV','Кирпич','шт.',30,6,6,2,9,31,'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF','MIO8YV.jpg'),(10,'UER2QD','Скоба для пазогребневой плиты','шт.',25,3,3,2,8,27,'Скоба для пазогребневой плиты Knauf С1 120х100 мм','UER2QD.jpg'),(11,'ZR70B4','Кирпич','шт.',16,8,8,2,3,0,'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF',''),(12,'LPDDM4','Штукатурка гипсовая','шт.',500,3,3,3,6,38,'Штукатурка гипсовая Knauf Ротбанд 30 кг',''),(13,'LQ48MW','Штукатурка гипсовая','шт.',462,9,9,3,6,33,'Штукатурка гипсовая Knauf МП-75 машинная 30 кг',''),(14,'O43COU','Шпаклевка','шт.',750,6,6,3,1,16,'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг',''),(15,'M26EXW','Клей для плитки, керамогранита и камня','шт.',340,3,3,3,8,0,'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг',''),(16,'K0YACK','Смесь цементно-песчаная','шт.',160,4,4,3,8,19,'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг',''),(17,'ASPXSG','Ровнитель','шт.',711,9,9,3,10,20,'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг',''),(18,'ZKQ5FF','Лезвие для ножа ','шт.',65,10,10,4,6,6,'Лезвие для ножа Hesler 18 мм прямое (10 шт.)',''),(19,'4WZEOT','Лезвие для ножа ','шт.',110,11,11,4,6,17,'Лезвие для ножа Armero 18 мм прямое (10 шт.)',''),(20,'4JR1HN','Шпатель','шт.',26,10,10,4,6,7,'Шпатель малярный 100 мм с пластиковой ручкой',''),(21,'Z3XFSP','Нож строительный ','шт.',63,10,10,4,8,5,'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус',''),(22,'I6MH89','Валик','шт.',326,12,12,4,12,3,'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой',''),(23,'83M5ME','Кисть','шт.',122,11,11,4,9,26,'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе',''),(24,'61PGH3','Очки защитные','шт.',184,13,13,5,6,25,'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами',''),(25,'GN6ICZ','Каска защитная ','шт.',154,14,14,5,15,8,'Каска защитная Исток (КАС001О) оранжевая',''),(26,'Z3LO0U','Очки защитные ','шт.',228,15,15,5,9,11,'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами',''),(27,'QHNOKR','Маска защитная','шт.',251,14,14,5,2,22,'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая',''),(28,'EQ6RKO','Подшлемник','шт.',36,16,16,5,17,22,'Подшлемник для каски одноразовый',''),(29,'81F1WG','Каска защитная','шт.',1500,17,17,5,2,13,'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая',''),(30,'0YGHZ7','Очки защитные ','шт.',700,16,16,5,9,36,'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами','');
/*!40000 ALTER TABLE `tovars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id_user` int NOT NULL,
  `id_role` int NOT NULL,
  `fio` varchar(80) NOT NULL,
  `login` text NOT NULL,
  `password` text NOT NULL,
  PRIMARY KEY (`id_user`),
  KEY `fk_user_role_idx` (`id_role`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`id_role`) REFERENCES `role` (`id_role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,1,'Ворсин Петр Евгеньевич','94d5ous@gmail.com','uzWC67'),(2,1,'Старикова Елена Павловна','uth4iz@mail.com','2L6KZG'),(3,1,'Одинцов Серафим Артёмович','yzls62@outlook.com','JlFRCZ'),(4,2,'Степанов Михаил Артёмович','1diph5e@tutanota.com','8ntwUp'),(5,2,'Ворсин Петр Евгеньевич','tjde7c@yahoo.com','YOyhfR'),(6,2,'Старикова Елена Павловна','wpmrc3do@tutanota.com','RSbvHv'),(7,3,'Михайлюк Анна Вячеславовна','5d4zbu@tutanota.com','rwVDh9'),(8,3,'Ситдикова Елена Анатольевна','ptec8ym@yahoo.com','LdNyos'),(9,3,'Никифорова Весения Николаевна','1qz4kw@mail.com','gynQMT'),(10,3,'Сазонов Руслан Германович','4np6se@mail.com','AtnDjr');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-05 19:40:28
