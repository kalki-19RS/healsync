-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: healsync_db
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `medicine_schedule`
--

DROP TABLE IF EXISTS `medicine_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicine_schedule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `medicine_name` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `dosage_count` int DEFAULT NULL,
  `dosage_instructions` text,
  `reminder_type` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `medicine_schedule_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicine_schedule`
--

LOCK TABLES `medicine_schedule` WRITE;
/*!40000 ALTER TABLE `medicine_schedule` DISABLE KEYS */;
INSERT INTO `medicine_schedule` VALUES (1,5,'paracetamol','2025-07-30','2025-08-09',1,NULL,'Notification','2025-07-29 18:54:37'),(2,6,'krocin','2025-08-01','2025-08-06',2,NULL,'Notification','2025-07-31 09:46:27'),(3,7,'cinarest','2025-07-31','2025-08-05',2,NULL,'Both','2025-07-31 09:57:25'),(4,4,'paracetamol','2025-08-06','2025-08-08',3,NULL,'Notification','2025-07-31 10:14:08'),(5,4,'pan40','2025-08-01','2025-08-02',3,'jhkjhlhhhl','Notification','2025-07-31 10:20:28'),(6,4,'paracetamol','2025-06-19','2025-06-28',2,'after meal','Both','2025-07-31 11:22:04'),(7,4,'paracetamol','2025-07-31','2025-08-02',2,'ghcg','Notification','2025-07-31 19:22:50'),(8,4,'eno','2025-08-07','2025-08-10',2,'hihi','Notification','2025-08-06 19:21:42'),(9,4,'eno lemon','2025-08-07','2025-08-14',2,'after meal','Email','2025-08-07 10:01:23'),(10,7,'telma','2025-08-07','2025-08-14',2,'take it','Both','2025-08-07 10:41:48'),(11,9,'paracetamol','2025-08-07','2025-08-10',2,'before','Both','2025-08-07 11:36:43'),(12,4,'cinarest','2025-08-20','2025-08-20',1,'xys','Notification','2025-08-20 17:13:06'),(13,4,'krocin','2025-08-20','2025-08-20',1,'ccb','Notification','2025-08-20 17:17:35'),(14,4,'telma','2025-08-21','2025-08-22',2,'v gcgg ','Notification','2025-08-20 17:18:45'),(15,4,'pan40','2025-08-21','2025-08-21',1,'before','Notification','2025-08-21 04:27:50'),(16,10,'paracetamol','2025-08-21','2025-08-21',1,'before','Notification','2025-08-21 04:32:29'),(17,11,'desprin','2025-08-21','2025-08-21',1,'sleep','Notification','2025-08-21 10:31:11'),(18,11,'eno','2025-08-21','2025-08-21',1,'jewun kha ','Notification','2025-08-21 10:51:27');
/*!40000 ALTER TABLE `medicine_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicine_times`
--

DROP TABLE IF EXISTS `medicine_times`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicine_times` (
  `id` int NOT NULL AUTO_INCREMENT,
  `medicine_id` int NOT NULL,
  `med_time` time NOT NULL,
  PRIMARY KEY (`id`),
  KEY `medicine_id` (`medicine_id`),
  CONSTRAINT `medicine_times_ibfk_1` FOREIGN KEY (`medicine_id`) REFERENCES `medicine_schedule` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicine_times`
--

LOCK TABLES `medicine_times` WRITE;
/*!40000 ALTER TABLE `medicine_times` DISABLE KEYS */;
INSERT INTO `medicine_times` VALUES (1,8,'13:00:00'),(2,9,'16:30:00'),(3,9,'06:30:00'),(4,10,'16:15:00'),(5,11,'08:00:00'),(6,11,'20:06:00'),(7,12,'22:44:00'),(8,13,'22:48:00'),(9,14,'01:48:00'),(10,15,'09:59:00'),(11,16,'10:04:00'),(12,17,'16:02:00'),(13,18,'16:23:00');
/*!40000 ALTER TABLE `medicine_times` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('Patient','Caregiver') DEFAULT 'Patient',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Rohan Shinde','rohan@example.com','mypassword123','Patient'),(2,'Priya Singh','priya@example.com','securepass456','Caregiver'),(3,'Vishwa','vishwa@example.com','vishwa123','Patient'),(4,'ronit','ro@gmail.com','12345','Caregiver'),(5,'tushar','t@gmail.com','12345','Caregiver'),(6,'yash kakade','yas@gmail.com','12345','Patient'),(7,'mama','mama@gmail.com','12345','Caregiver'),(8,'aryan','a@gmail.com','12345','Patient'),(9,'prasanna gosavi','pg@gmail.com','12345','Patient'),(10,'swayam','sw@gmail.com','12345','Patient'),(11,'Shreya','sr@gmail.com','12345','Patient');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-28 13:35:27
