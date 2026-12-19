-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: medisecure
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `medisecure`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `medisecure` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `medisecure`;

--
-- Table structure for table `diagnoses`
--

DROP TABLE IF EXISTS `diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnoses` (
  `diagnosis_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `diagnosis_name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`diagnosis_id`),
  KEY `visit_id` (`visit_id`),
  CONSTRAINT `diagnoses_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diagnoses`
--

LOCK TABLES `diagnoses` WRITE;
/*!40000 ALTER TABLE `diagnoses` DISABLE KEYS */;
/*!40000 ALTER TABLE `diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discharge_records`
--

DROP TABLE IF EXISTS `discharge_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discharge_records` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `patient_id` bigint NOT NULL,
  `doctor_id` bigint NOT NULL,
  `original_instructions` text NOT NULL,
  `simplified_instructions` text,
  `telugu_instructions` text,
  `approved` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discharge_records`
--

LOCK TABLES `discharge_records` WRITE;
/*!40000 ALTER TABLE `discharge_records` DISABLE KEYS */;
INSERT INTO `discharge_records` VALUES (1,1,1,'Drink enough water. Take the prescribed medicine after food. Come for follow-up after 5 days.','Drink plenty of water.  \nTake your prescribed medicine after food.  \nCome back for a follow‑up visit in 5 days.','పొద్దున ఎక్కువ నీరు తాగండి.  \nఆహారం తర్వాత మీకు సూచించిన మందు తీసుకోండి.  \n5 రోజుల్లో ఫాలో‑అప్ సందర్శన కోసం తిరిగి రండి.',1),(2,1,1,'Take the prescribed medicine twice daily after food. Drink plenty of water and return for follow-up after 7 days.','Take the prescribed medicine twice a day after food.  \nDrink plenty of water.  \nReturn for a follow‑up after 7 days.','నిర్దేశించిన ఔషధాన్ని భోజనానికి తర్వాత రోజుకు రెండు సార్లు తీసుకోండి.  \nసరిపడా నీరు తాగండి.  \n7 రోజులకు తర్వాత ఫాలో‑అప్ కోసం తిరిగి రండి.',1),(3,1,1,'Take the prescribed medicine twice daily after food. Drink plenty of water and return for follow-up after 7 days.','Take the prescribed medicine twice a day after food.  \nDrink plenty of water.  \nReturn for a follow‑up after 7 days.','నిర్దేశించిన ఔషధాన్ని భోజనానికి తర్వాత రోజుకు రెండు సార్లు తీసుకోండి.  \nసరిపడా నీరు తాగండి.  \n7 రోజులకు తర్వాత ఫాలో‑అప్ కోసం తిరిగి రండి.',1),(4,1,1,'Drink enough water.\nTake the prescribed medicine after food.\nCome for follow-up after 5 days.','Drink plenty of water.  \nTake your medicine after meals.  \nReturn for a follow‑up visit in 5 days.','పొద్దుగా నీరు ఎక్కువగా తాగండి.  \nభోజనానికి తర్వాత మీ మందు తీసుకోండి.  \n5 రోజుల్లో ఫాలో‑అప్ సందర్శన కోసం తిరిగి రండి.',1),(5,34,23,'daily 3 tablets\ntake only light digested foods\nafter 1 week come with your test reports\nmorning 3\nafternoon 1\nnight 3','Take 3 tablets each day.  \nEat only light, easy‑to‑digest foods.  \nCome back in one week with your test reports.  \nIn the morning, take 3 tablets.  \nIn the afternoon, take 1 tablet.  \nAt night, take 3 tablets.','ప్రతి రోజూ 3 మాత్రలు తీసుకోండి.  \nసులభంగా జీర్ణమయ్యే, తేలికైన ఆహారాన్ని మాత్రమే తినండి.  \nమీ పరీక్షా నివేదికలతో ఒక వారం తర్వాత తిరిగి రండి.  \nఉదయం 3 మాత్రలు తీసుకోండి.  \nమధ్యాహ్నం 1 మాత్ర తీసుకోండి.  \nరాత్రి 3 మాత్రలు తీసుకోండి.',1),(6,10,1,'take bed rest for 5 days','Rest in bed for five days.','ఐదు రోజులు పడకపై విశ్రాంతి తీసుకోండి.',1),(7,5,1,'take rest for 5 days\neat healthy food and take fluids','Rest for five days.  \nEat healthy foods.  \nDrink plenty of fluids.','ఐదు రోజులు విశ్రాంతి తీసుకోండి.  \nఆరోగ్యకరమైన ఆహారాలు తినండి.  \nపుష్కలంగా ద్రవాలు తాగండి.',1);
/*!40000 ALTER TABLE `discharge_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  PRIMARY KEY (`doctor_id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) NOT NULL,
  `date_of_birth` varchar(255) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription_items`
--

DROP TABLE IF EXISTS `prescription_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription_items` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `prescription_id` int NOT NULL,
  `medicine_name` varchar(200) NOT NULL,
  `dosage` varchar(100) DEFAULT NULL,
  `frequency` varchar(100) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL,
  `duration` varchar(100) DEFAULT NULL,
  `instructions` text,
  PRIMARY KEY (`item_id`),
  KEY `prescription_id` (`prescription_id`),
  CONSTRAINT `prescription_items_ibfk_1` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`prescription_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription_items`
--

LOCK TABLES `prescription_items` WRITE;
/*!40000 ALTER TABLE `prescription_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `prescription_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescriptions` (
  `prescription_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `prescribed_date` date DEFAULT (curdate()),
  `dosage` varchar(255) NOT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `medicine_name` varchar(255) NOT NULL,
  `timing` varchar(255) NOT NULL,
  PRIMARY KEY (`prescription_id`),
  KEY `visit_id` (`visit_id`),
  CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `visits` (`visit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptions`
--

LOCK TABLES `prescriptions` WRITE;
/*!40000 ALTER TABLE `prescriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('PATIENT','DOCTOR','STAFF','ADMIN') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'test@gmail.com','$2a$10$Z3LJOghrEM1DtpEwHJUAJu1AUwf2jA6taE8KRiQ3aFWAR/X6FWSi6','PATIENT'),(2,'patient@123','$2a$10$85M0huRIoxnTuZwqFMKkRuIMjFpHCPlz8aTBIPAVWlxB1U36tK0f6','PATIENT'),(3,'Dotor@gmail.com','$2a$10$jexIGXmNfxx/cV/WVQGjAel1dHu0Ma9DN9g.xAMLx4GxyFaqDuqo.','DOCTOR'),(4,'Doctor@gmail.com','$2a$10$PmmFXkX94YhRoS0olO8fD.82amXEk4seh2um8YUVah.RxyCJqq1Bi','DOCTOR'),(5,'Patient@gmail.com','$2a$10$H0emP7XeHLOAg55.Uy2yJue8AlJSgaXN2iPQRWPO36yPc0g1BS9fe','PATIENT'),(6,'Priya@gmail.com','$2a$10$T0yWPjdjCrQEJ.hlebfANeDe1qyPaOOvg250u/x46dspuE91Sz2d.','PATIENT'),(7,'Patient5@gmail.com','$2a$10$fJWap9ggsxE7.U7RgaL2f.5/BejxSay833QfN7YR1prB1snpdn7ge','PATIENT'),(8,'testpatient@example.com','$2a$10$ewg4LFJ180F38hU/6sc0POy1Oy8WxgRamVVut66NOO7f1zCmBR9r2','PATIENT');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visits`
--

DROP TABLE IF EXISTS `visits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visits` (
  `visit_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `visit_date` varchar(255) DEFAULT NULL,
  `symptoms` text,
  `notes` varchar(255) DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`visit_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `visits_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`),
  CONSTRAINT `visits_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visits`
--

LOCK TABLES `visits` WRITE;
/*!40000 ALTER TABLE `visits` DISABLE KEYS */;
/*!40000 ALTER TABLE `visits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'medisecure'
--

--
-- Dumping routines for database 'medisecure'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-12 19:32:27
