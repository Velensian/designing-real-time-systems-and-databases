CREATE DATABASE  IF NOT EXISTS `mydb` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `mydb`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: mydb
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
-- Table structure for table `calendar_plan`
--

DROP TABLE IF EXISTS `calendar_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendar_plan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `work_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendar_plan`
--

LOCK TABLES `calendar_plan` WRITE;
/*!40000 ALTER TABLE `calendar_plan` DISABLE KEYS */;
INSERT INTO `calendar_plan` VALUES (1,'Партия Диван-Книжка \"Уют\"','2026-05-10'),(2,'Партия Угловой каркас \"Престиж\"','2026-05-15'),(3,'Индивидуальный заказ \"Офис-1\"','2026-05-20'),(5,'Заказ дом.ру','2026-06-21');
/*!40000 ALTER TABLE `calendar_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `data_after_finished`
--

DROP TABLE IF EXISTS `data_after_finished`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_after_finished` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `content` varchar(100) DEFAULT NULL,
  `sorted_parts_count` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data_after_finished`
--

LOCK TABLES `data_after_finished` WRITE;
/*!40000 ALTER TABLE `data_after_finished` DISABLE KEYS */;
INSERT INTO `data_after_finished` VALUES (1,'Царга передняя','Несущий брус основания',50),(2,'Боковина подлокотника','Фанерное основание боковины',100),(3,'Задняя спинка','Рамная конструкция спинки',50);
/*!40000 ALTER TABLE `data_after_finished` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `defects`
--

DROP TABLE IF EXISTS `defects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `defects` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `defect_type` varchar(45) DEFAULT NULL,
  `defective_parts_count` int DEFAULT NULL,
  `Quality_check_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_df_qc` (`Quality_check_id`),
  CONSTRAINT `fk_df_qc` FOREIGN KEY (`Quality_check_id`) REFERENCES `quality_check` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `defects`
--

LOCK TABLES `defects` WRITE;
/*!40000 ALTER TABLE `defects` DISABLE KEYS */;
INSERT INTO `defects` VALUES (1,'Обзол','Наличие коры на брусе','значительный',18,1),(2,'Скол фанеры','Повреждение внешнего слоя','критический',25,2),(4,'Разлом','внешнее повреждение','критическое',11,3);
/*!40000 ALTER TABLE `defects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detals`
--

DROP TABLE IF EXISTS `detals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detals` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `equipment_id` int NOT NULL,
  `Data_after_finished_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_dt_eq` (`equipment_id`),
  KEY `fk_dt_daf` (`Data_after_finished_id`),
  CONSTRAINT `fk_dt_daf` FOREIGN KEY (`Data_after_finished_id`) REFERENCES `data_after_finished` (`id`),
  CONSTRAINT `fk_dt_eq` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detals`
--

LOCK TABLES `detals` WRITE;
/*!40000 ALTER TABLE `detals` DISABLE KEYS */;
INSERT INTO `detals` VALUES (1,'Царга 1900мм','Сосна, брус 50х50',1,1),(2,'Опора подлокотника','Фанера береза 15мм',3,2),(3,'Рама спинки 2000','Сборный узел',3,3);
/*!40000 ALTER TABLE `detals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipment`
--

DROP TABLE IF EXISTS `equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `content` varchar(100) DEFAULT NULL,
  `is_free` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipment`
--

LOCK TABLES `equipment` WRITE;
/*!40000 ALTER TABLE `equipment` DISABLE KEYS */;
INSERT INTO `equipment` VALUES (1,'Форматно-раскроечный станок','Распил фанеры и бруса по размерам',0),(2,'Фрезерный станок с ЧПУ','Вырезка криволинейных деталей (подлокотников)',1),(3,'Пневматический сборочный стол','Сборка каркаса на скобы и клей',1);
/*!40000 ALTER TABLE `equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `new_material_report`
--

DROP TABLE IF EXISTS `new_material_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `new_material_report` (
  `id` int NOT NULL AUTO_INCREMENT,
  `material_name` varchar(45) NOT NULL,
  `gost` varchar(45) DEFAULT NULL,
  `quantity` int NOT NULL,
  `frames_possible` int NOT NULL,
  `processing_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `material_name_UNIQUE` (`material_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `new_material_report`
--

LOCK TABLES `new_material_report` WRITE;
/*!40000 ALTER TABLE `new_material_report` DISABLE KEYS */;
INSERT INTO `new_material_report` VALUES (2,'Сосна','ГОСТ 8486-86 (Пиломатериалы)',250,40,'2025-12-18 18:01:18'),(3,'Береза','ГОСТ 2695-83 (Лиственные)',150,25,'2025-12-18 18:01:18');
/*!40000 ALTER TABLE `new_material_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `production_log`
--

DROP TABLE IF EXISTS `production_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `production_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `task_name` varchar(100) DEFAULT NULL,
  `urgency_level` varchar(45) DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  `equipment_id` int DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `equipment_id` (`equipment_id`),
  CONSTRAINT `production_log_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`),
  CONSTRAINT `production_log_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `production_log`
--

LOCK TABLES `production_log` WRITE;
/*!40000 ALTER TABLE `production_log` DISABLE KEYS */;
INSERT INTO `production_log` VALUES (1,'Диван','Срочно',1,1,'STARTED','2026-01-18 13:13:03');
/*!40000 ALTER TABLE `production_log` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `production_log_AFTER_INSERT` AFTER INSERT ON `production_log` FOR EACH ROW BEGIN
    IF NEW.status = 'STARTED' THEN
        UPDATE `staff` SET `is_free` = 0 WHERE `id` = NEW.staff_id;
        UPDATE `equipment` SET `is_free` = 0 WHERE `id` = NEW.equipment_id;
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
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_production_log_deletion` AFTER DELETE ON `production_log` FOR EACH ROW BEGIN
    -- Если удаляемая запись была в статусе 'STARTED', 
    -- значит ресурсы были заняты, и их нужно освободить.
    IF OLD.status = 'STARTED' THEN
        -- Освобождаем оборудование
        UPDATE equipment 
        SET is_free = 1 
        WHERE id = OLD.equipment_id;

        -- Освобождаем сотрудника
        UPDATE staff 
        SET is_free = 1 
        WHERE id = OLD.staff_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `production_plan`
--

DROP TABLE IF EXISTS `production_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `production_plan` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `Calendar_plan_id` int NOT NULL,
  `equipment_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_pp_cp` (`Calendar_plan_id`),
  KEY `fk_pp_eq` (`equipment_id`),
  CONSTRAINT `fk_pp_cp` FOREIGN KEY (`Calendar_plan_id`) REFERENCES `calendar_plan` (`id`),
  CONSTRAINT `fk_pp_eq` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `production_plan`
--

LOCK TABLES `production_plan` WRITE;
/*!40000 ALTER TABLE `production_plan` DISABLE KEYS */;
INSERT INTO `production_plan` VALUES (1,'Распил основания','Подготовка бруса и фанеры',1,1),(2,'Фрезеровка боковин','Изготовление радиусных деталей',2,2),(3,'Узловая сборка','Скрепление деталей каркаса',3,3);
/*!40000 ALTER TABLE `production_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quality_check`
--

DROP TABLE IF EXISTS `quality_check`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quality_check` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `detals_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_qc_dt` (`detals_id`),
  CONSTRAINT `fk_qc_dt` FOREIGN KEY (`detals_id`) REFERENCES `detals` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quality_check`
--

LOCK TABLES `quality_check` WRITE;
/*!40000 ALTER TABLE `quality_check` DISABLE KEYS */;
INSERT INTO `quality_check` VALUES (1,'Геометрия диагоналей','Проверка перекоса каркаса',1),(2,'Прочность соединений','Проверка клеевого шва и скоб',3),(3,'Проверка внешних проблем','Проверка на разломы',2);
/*!40000 ALTER TABLE `quality_check` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `raw_materials_and_detals`
--

DROP TABLE IF EXISTS `raw_materials_and_detals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `raw_materials_and_detals` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `materials` varchar(45) DEFAULT NULL,
  `detals_id` int NOT NULL,
  `type_of_raw_materials_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_rmd_dt` (`detals_id`),
  KEY `fk_rmd_trm` (`type_of_raw_materials_id`),
  CONSTRAINT `fk_rmd_dt` FOREIGN KEY (`detals_id`) REFERENCES `detals` (`id`),
  CONSTRAINT `fk_rmd_trm` FOREIGN KEY (`type_of_raw_materials_id`) REFERENCES `type_of_raw_materials` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `raw_materials_and_detals`
--

LOCK TABLES `raw_materials_and_detals` WRITE;
/*!40000 ALTER TABLE `raw_materials_and_detals` DISABLE KEYS */;
INSERT INTO `raw_materials_and_detals` VALUES (1,'Расход на царгу','Массив сосны','Сосна',1,2),(2,'Расход на боковину','Фанера 15мм','Фанера березовая',2,1);
/*!40000 ALTER TABLE `raw_materials_and_detals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `staff_full_name` varchar(100) DEFAULT NULL,
  `equipment_number` int DEFAULT NULL,
  `is_free` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Раскройщик','Специалист по распилу материалов','Алексеев А.П.',1,0),(2,'Оператор ЧПУ','Специалист по сложным деталям','Борисов Д.В.',2,1),(3,'Столяр-сборщик','Мастер финальной сборки каркаса','Григорьев С.М.',3,1);
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_equipment`
--

DROP TABLE IF EXISTS `staff_equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_equipment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `StaffName` varchar(45) DEFAULT NULL,
  `equipment_id` int NOT NULL,
  `staff_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_se_eq` (`equipment_id`),
  KEY `fk_se_st` (`staff_id`),
  CONSTRAINT `fk_se_eq` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`),
  CONSTRAINT `fk_se_st` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_equipment`
--

LOCK TABLES `staff_equipment` WRITE;
/*!40000 ALTER TABLE `staff_equipment` DISABLE KEYS */;
INSERT INTO `staff_equipment` VALUES (1,'Пост распила','Основной цех','Алексеев А.П.',1,1),(2,'Пост сборки','Сборочный участок','Григорьев С.М.',3,3);
/*!40000 ALTER TABLE `staff_equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `standarts`
--

DROP TABLE IF EXISTS `standarts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `standarts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `content` varchar(45) DEFAULT NULL,
  `Gosts` varchar(45) DEFAULT NULL,
  `Production_plan_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_st_pp` (`Production_plan_id`),
  CONSTRAINT `fk_st_pp` FOREIGN KEY (`Production_plan_id`) REFERENCES `production_plan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `standarts`
--

LOCK TABLES `standarts` WRITE;
/*!40000 ALTER TABLE `standarts` DISABLE KEYS */;
INSERT INTO `standarts` VALUES (1,'Внутренний стандарт ОТК','Влажность дерева не более 8-10%','ГОСТ 16371-2014',1);
/*!40000 ALTER TABLE `standarts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technical_tasks`
--

DROP TABLE IF EXISTS `technical_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technical_tasks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `Production_plan_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_tt_pp` (`Production_plan_id`),
  CONSTRAINT `fk_tt_pp` FOREIGN KEY (`Production_plan_id`) REFERENCES `production_plan` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technical_tasks`
--

LOCK TABLES `technical_tasks` WRITE;
/*!40000 ALTER TABLE `technical_tasks` DISABLE KEYS */;
INSERT INTO `technical_tasks` VALUES (1,'ТЗ: Каркас Книжка','Чертеж №44-Б, использование скобы 38мм',1),(2,'ТЗ: Угловой Престиж','Усиление углов металлическим уголком',2);
/*!40000 ALTER TABLE `technical_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `type_of_raw_materials`
--

DROP TABLE IF EXISTS `type_of_raw_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `type_of_raw_materials` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) NOT NULL,
  `content` varchar(45) DEFAULT 'Пиломатериал',
  `material_type` varchar(45) DEFAULT 'Древесина',
  `raw_materials_quantity` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `title_UNIQUE` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `type_of_raw_materials`
--

LOCK TABLES `type_of_raw_materials` WRITE;
/*!40000 ALTER TABLE `type_of_raw_materials` DISABLE KEYS */;
INSERT INTO `type_of_raw_materials` VALUES (1,'Фанера березовая','Лист 1525х1525 15мм','Листовой материал',150),(2,'Сосна','Брус сухой 50х50','Массив',200),(3,'Береза','Доска обрезная 25мм','Массив',125);
/*!40000 ALTER TABLE `type_of_raw_materials` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `type_of_raw_materials_BEFORE_INSERT` BEFORE INSERT ON `type_of_raw_materials` FOR EACH ROW BEGIN
    IF (SELECT COUNT(*) FROM `wood_gosts` WHERE wood_type = NEW.title) = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ошибка: Древесина не соответствует ГОСТу';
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
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `type_of_raw_materials_AFTER_INSERT` AFTER INSERT ON `type_of_raw_materials` FOR EACH ROW CALL ProcessNewMaterial(NEW.id) */;;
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
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `type_of_raw_materials_AFTER_UPDATE` AFTER UPDATE ON `type_of_raw_materials` FOR EACH ROW CALL ProcessNewMaterial(NEW.id) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `v_equipment_availability`
--

DROP TABLE IF EXISTS `v_equipment_availability`;
/*!50001 DROP VIEW IF EXISTS `v_equipment_availability`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_equipment_availability` AS SELECT 
 1 AS `id`,
 1 AS `title`,
 1 AS `is_free`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_new_material_report`
--

DROP TABLE IF EXISTS `v_new_material_report`;
/*!50001 DROP VIEW IF EXISTS `v_new_material_report`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_new_material_report` AS SELECT 
 1 AS `ID`,
 1 AS `Материал`,
 1 AS `ГОСТ`,
 1 AS `Запас_сырья`,
 1 AS `Можно_собрать_каркасов`,
 1 AS `Дата_отчета`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_resource_usage`
--

DROP TABLE IF EXISTS `v_resource_usage`;
/*!50001 DROP VIEW IF EXISTS `v_resource_usage`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_resource_usage` AS SELECT 
 1 AS `staff_id`,
 1 AS `equipment_id`,
 1 AS `status`,
 1 AS `staff_rn`,
 1 AS `equip_rn`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_staff_availability`
--

DROP TABLE IF EXISTS `v_staff_availability`;
/*!50001 DROP VIEW IF EXISTS `v_staff_availability`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_staff_availability` AS SELECT 
 1 AS `id`,
 1 AS `staff_full_name`,
 1 AS `is_free`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_type_of_raw_materials_valid`
--

DROP TABLE IF EXISTS `v_type_of_raw_materials_valid`;
/*!50001 DROP VIEW IF EXISTS `v_type_of_raw_materials_valid`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_type_of_raw_materials_valid` AS SELECT 
 1 AS `id`,
 1 AS `title`,
 1 AS `content`,
 1 AS `material_type`,
 1 AS `raw_materials_quantity`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `wood_gosts`
--

DROP TABLE IF EXISTS `wood_gosts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wood_gosts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `wood_type` varchar(45) NOT NULL,
  `gost_for_frame` varchar(45) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wood_type` (`wood_type`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wood_gosts`
--

LOCK TABLES `wood_gosts` WRITE;
/*!40000 ALTER TABLE `wood_gosts` DISABLE KEYS */;
INSERT INTO `wood_gosts` VALUES (1,'Сосна','ГОСТ 8486-86 (Пиломатериалы)'),(2,'Береза','ГОСТ 2695-83 (Лиственные)'),(3,'Бук','ГОСТ 2695-83 (Твердолиственные)'),(4,'Фанера березовая','ГОСТ 3916.1-96');
/*!40000 ALTER TABLE `wood_gosts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'mydb'
--

--
-- Dumping routines for database 'mydb'
--
/*!50003 DROP FUNCTION IF EXISTS `CalculateFrameCount` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `CalculateFrameCount`(material_quantity INT) RETURNS int
    DETERMINISTIC
BEGIN
    RETURN FLOOR(material_quantity / 5); -- Расход 5 ед. сырья на 1 каркас дивана
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `check_urgency` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `check_urgency`(days_left INT) RETURNS varchar(45) CHARSET utf8mb3
    DETERMINISTIC
BEGIN
    DECLARE urgency VARCHAR(45);
    IF days_left <= 3 THEN SET urgency = 'Срочно';
    ELSEIF days_left <= 7 THEN SET urgency = 'Средняя срочность';
    ELSE SET urgency = 'Не срочно';
    END IF;
    RETURN urgency;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_total_orders_count` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `get_total_orders_count`() RETURNS int
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE v_total INT;
    SELECT COUNT(*) INTO v_total FROM production_log;
    RETURN v_total;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ProcessNewMaterial` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `ProcessNewMaterial`(IN material_id INT)
BEGIN
    DECLARE mat_name VARCHAR(45); DECLARE mat_quantity INT;
    DECLARE mat_gost VARCHAR(45); DECLARE frames INT;
    SELECT title, raw_materials_quantity INTO mat_name, mat_quantity FROM type_of_raw_materials WHERE id = material_id;
    SELECT gost_for_frame INTO mat_gost FROM wood_gosts WHERE wood_type = mat_name;
    SET frames = CalculateFrameCount(mat_quantity);
    INSERT INTO new_material_report (material_name, gost, quantity, frames_possible, processing_date)
    VALUES (mat_name, mat_gost, mat_quantity, frames, CURRENT_TIMESTAMP)
    ON DUPLICATE KEY UPDATE quantity = VALUES(quantity), frames_possible = VALUES(frames_possible);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `start_new_task` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `start_new_task`(IN p_task_name VARCHAR(100), IN p_days_to_deadline INT)
BEGIN
    DECLARE v_urgency VARCHAR(45); DECLARE v_staff_id INT; DECLARE v_equipment_id INT;
    SET v_urgency = `check_urgency`(p_days_to_deadline);
    SELECT id INTO v_staff_id FROM staff WHERE `is_free` = 1 LIMIT 1;
    SELECT id INTO v_equipment_id FROM equipment WHERE `is_free` = 1 LIMIT 1;
    IF (v_staff_id IS NOT NULL AND v_equipment_id IS NOT NULL) THEN
        INSERT INTO production_log (`task_name`, `urgency_level`, `staff_id`, `equipment_id`, `status`) 
        VALUES (p_task_name, v_urgency, v_staff_id, v_equipment_id, 'STARTED');
    ELSE
        INSERT INTO production_log (task_name, urgency_level, `status`) VALUES (p_task_name, v_urgency, 'REJECTED');
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_equipment_availability`
--

/*!50001 DROP VIEW IF EXISTS `v_equipment_availability`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_equipment_availability` AS select `equipment`.`id` AS `id`,`equipment`.`title` AS `title`,`equipment`.`is_free` AS `is_free` from `equipment` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_new_material_report`
--

/*!50001 DROP VIEW IF EXISTS `v_new_material_report`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_new_material_report` AS select `t`.`id` AS `ID`,`t`.`title` AS `Материал`,`w`.`gost_for_frame` AS `ГОСТ`,`t`.`raw_materials_quantity` AS `Запас_сырья`,`CalculateFrameCount`(`t`.`raw_materials_quantity`) AS `Можно_собрать_каркасов`,now() AS `Дата_отчета` from (`type_of_raw_materials` `t` join `wood_gosts` `w` on((`w`.`wood_type` = `t`.`title`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_resource_usage`
--

/*!50001 DROP VIEW IF EXISTS `v_resource_usage`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_resource_usage` AS select `production_log`.`staff_id` AS `staff_id`,`production_log`.`equipment_id` AS `equipment_id`,`production_log`.`status` AS `status`,row_number() OVER (PARTITION BY `production_log`.`staff_id` ORDER BY `production_log`.`created_at` desc )  AS `staff_rn`,row_number() OVER (PARTITION BY `production_log`.`equipment_id` ORDER BY `production_log`.`created_at` desc )  AS `equip_rn` from `production_log` where (`production_log`.`status` = 'STARTED') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_staff_availability`
--

/*!50001 DROP VIEW IF EXISTS `v_staff_availability`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_staff_availability` AS select `staff`.`id` AS `id`,`staff`.`staff_full_name` AS `staff_full_name`,`staff`.`is_free` AS `is_free` from `staff` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_type_of_raw_materials_valid`
--

/*!50001 DROP VIEW IF EXISTS `v_type_of_raw_materials_valid`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_type_of_raw_materials_valid` AS select `t`.`id` AS `id`,`t`.`title` AS `title`,`t`.`content` AS `content`,`t`.`material_type` AS `material_type`,`t`.`raw_materials_quantity` AS `raw_materials_quantity` from `type_of_raw_materials` `t` where exists(select 1 from `wood_gosts` `w` where (`w`.`wood_type` = `t`.`title`)) */
/*!50002 WITH CASCADED CHECK OPTION */;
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

-- Dump completed on 2026-04-28 18:44:01
