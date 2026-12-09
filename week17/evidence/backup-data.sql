-- MySQL dump 10.13  Distrib 26.7.0, for Win64 (x86_64)
--
-- Host: localhost    Database: toolshare_week17_source_synthetic
-- ------------------------------------------------------
-- Server version	26.7.0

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
-- Dumping data for table `storagelocation`
--

/*!40000 ALTER TABLE `storagelocation` DISABLE KEYS */;
INSERT INTO `storagelocation` VALUES ('W16-A','Week 16 Storage Room A'),('W16-B','Week 16 Storage Room B');
/*!40000 ALTER TABLE `storagelocation` ENABLE KEYS */;

--
-- Dumping data for table `member`
--

/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES (201,'Alex Rivera','09000000201','2026-01-10'),(202,'Jamie Cruz','09000000202','2026-02-15'),(203,'Taylor Santos','09000000203','2026-03-20'),(207,'Casey Morgan','09000000207','2026-12-09');
/*!40000 ALTER TABLE `member` ENABLE KEYS */;

--
-- Dumping data for table `certification`
--

/*!40000 ALTER TABLE `certification` DISABLE KEYS */;
INSERT INTO `certification` VALUES (401,'Tool Safety'),(402,'Basic Maintenance'),(403,'Equipment Handling');
/*!40000 ALTER TABLE `certification` ENABLE KEYS */;

--
-- Dumping data for table `tool`
--

/*!40000 ALTER TABLE `tool` DISABLE KEYS */;
INSERT INTO `tool` VALUES (301,'Cordless Drill','Power Tool','2025-01-15','W16-A'),(302,'Extension Ladder','Access Equipment','2025-02-20','W16-A'),(303,'Hand Saw','Hand Tool','2025-03-25','W16-B');
/*!40000 ALTER TABLE `tool` ENABLE KEYS */;

--
-- Dumping data for table `membercertification`
--

/*!40000 ALTER TABLE `membercertification` DISABLE KEYS */;
INSERT INTO `membercertification` VALUES (201,401,'2026-04-01'),(202,402,'2026-04-05'),(207,401,'2026-12-09');
/*!40000 ALTER TABLE `membercertification` ENABLE KEYS */;

--
-- Dumping data for table `toolcertification`
--

/*!40000 ALTER TABLE `toolcertification` DISABLE KEYS */;
INSERT INTO `toolcertification` VALUES (301,401),(303,402),(302,403);
/*!40000 ALTER TABLE `toolcertification` ENABLE KEYS */;

--
-- Dumping data for table `borrowing`
--

/*!40000 ALTER TABLE `borrowing` DISABLE KEYS */;
INSERT INTO `borrowing` VALUES (201,301,'2026-12-01',NULL),(201,302,'2026-12-02','2026-12-04'),(202,303,'2026-12-03',NULL);
/*!40000 ALTER TABLE `borrowing` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-09 23:30:46
