-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: project
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2019_08_19_000000_create_failed_jobs_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbladmin`
--

DROP TABLE IF EXISTS `tbladmin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbladmin` (
  `maTaiKhoan` int NOT NULL AUTO_INCREMENT,
  `tenAdmin` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tenTaiKhoan` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `password` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `maQuyen` int DEFAULT NULL,
  `tinhTrang` tinyint NOT NULL,
  PRIMARY KEY (`maTaiKhoan`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbladmin`
--

LOCK TABLES `tbladmin` WRITE;
/*!40000 ALTER TABLE `tbladmin` DISABLE KEYS */;
INSERT INTO `tbladmin` VALUES (1,'admin','admin','password','thienson@gmail.com',2,1),(2,'test','test','123','abc@gmail.com',2,0),(3,'btv','btv','btv','btv@asdasdasd.com',1,1),(4,'Sơn','sup','sup','sup@asdsadasd.com',3,1),(11,'Sĩ1','Si','123','Si@gmail.com',3,1);
/*!40000 ALTER TABLE `tbladmin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblcmt`
--

DROP TABLE IF EXISTS `tblcmt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblcmt` (
  `maCmt` int NOT NULL AUTO_INCREMENT,
  `maTin` int DEFAULT NULL,
  `maDocGia` int DEFAULT NULL,
  `noiDungCmt` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `ngayCmt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `tinhTrang` tinyint NOT NULL,
  PRIMARY KEY (`maCmt`),
  KEY `maTin` (`maTin`),
  KEY `maDocGia` (`maDocGia`),
  CONSTRAINT `tblcmt_ibfk_1` FOREIGN KEY (`maTin`) REFERENCES `tbltintuc` (`maTin`),
  CONSTRAINT `tblcmt_ibfk_2` FOREIGN KEY (`maDocGia`) REFERENCES `tbldocgia` (`maDocGia`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblcmt`
--

LOCK TABLES `tblcmt` WRITE;
/*!40000 ALTER TABLE `tblcmt` DISABLE KEYS */;
INSERT INTO `tblcmt` VALUES (58,90,13,'aaa\r\n','2025-06-16 08:46:20',1);
/*!40000 ALTER TABLE `tblcmt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbldocgia`
--

DROP TABLE IF EXISTS `tbldocgia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbldocgia` (
  `maDocGia` int NOT NULL AUTO_INCREMENT,
  `User` varchar(200) NOT NULL,
  `Pass` varchar(200) NOT NULL,
  `tenDocGia` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `sdt` int NOT NULL,
  `diaChi` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `gioiTinh` bit(1) DEFAULT NULL,
  `tinhTrang` tinyint NOT NULL,
  `maQuyen` int DEFAULT NULL,
  PRIMARY KEY (`maDocGia`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbldocgia`
--

LOCK TABLES `tbldocgia` WRITE;
/*!40000 ALTER TABLE `tbldocgia` DISABLE KEYS */;
INSERT INTO `tbldocgia` VALUES (1,'buithienson','**********','son','bts@gmail.com',0,'can tho',_binary '',1,1),(12,'bui','123','bui son','thien@gmail.com',123213123,'123',_binary '',1,1),(13,'son','son','son son','thien@gmail.com',943728409,'ss',_binary '',1,1);
/*!40000 ALTER TABLE `tbldocgia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblfiles`
--

DROP TABLE IF EXISTS `tblfiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblfiles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_size` int NOT NULL,
  `file_type` varchar(50) NOT NULL,
  `upload_date` datetime NOT NULL,
  `full_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `approve` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblfiles`
--

LOCK TABLES `tblfiles` WRITE;
/*!40000 ALTER TABLE `tblfiles` DISABLE KEYS */;
INSERT INTO `tblfiles` VALUES (1,'ư.png','uploads/ư.png',62938,'png','2025-05-26 16:08:08','','','',2),(2,'job posi.png','uploads/job posi.png',59728,'png','2025-05-26 16:13:48','admin','thien@gmail.com','0943728409',1),(3,'10.jpg','uploads/10.jpg',2633842,'jpg','2025-05-29 23:41:19','Bùi Thiên Sơn','thiensonct2003@gmail.com','0943728409',1),(4,'9.jpg','uploads/9.jpg',1057128,'jpg','2025-05-30 12:29:22','admin','thien@gmail.com','0943728409',2),(5,'CauhoiontapDienToanDamMay.docx','uploads/CauhoiontapDienToanDamMay.docx',24440,'docx','2025-06-03 16:47:05','Bùi Thiên Sơn','thien@gmail.com','0943728409',2),(6,'CauhoiontapDienToanDamMay (2).docx','uploads/CauhoiontapDienToanDamMay (2).docx',24440,'docx','2025-06-04 00:15:23','Bùi Thiên Sơn','thien@gmail.com','0943728409',1),(7,'DH22TIN.docx','uploads/DH22TIN.docx',276106,'docx','2025-06-04 04:08:04','Bùi Thiên Sơn','thien@gmail.com','0943728409',2),(8,'DH22TIN (1).docx','uploads/DH22TIN (1).docx',276106,'docx','2025-06-06 00:28:46','Bùi Thiên Sơn','thien@gmail.com','0943728409',NULL),(9,'Bao cao do an 2025.docx','uploads/Bao cao do an 2025.docx',20958,'docx','2025-08-04 14:16:03','Bùi Thiên Sơn','thien@gmail.com','0943728409',NULL),(10,'ĐỒ ÁN 1 2025.docx','uploads/ĐỒ ÁN 1 2025.docx',125904,'docx','2025-08-04 14:17:22','btv','btv@gmail.com','0943728409',NULL);
/*!40000 ALTER TABLE `tblfiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbltheloai`
--

DROP TABLE IF EXISTS `tbltheloai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbltheloai` (
  `maTheLoai` int NOT NULL AUTO_INCREMENT,
  `tenTheLoai` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`maTheLoai`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbltheloai`
--

LOCK TABLES `tbltheloai` WRITE;
/*!40000 ALTER TABLE `tbltheloai` DISABLE KEYS */;
INSERT INTO `tbltheloai` VALUES (1,'Tin Chính'),(2,'Thế Giới'),(3,'Thể Thao'),(4,'Công Nghệ'),(5,'Cộng Đồng\r\n');
/*!40000 ALTER TABLE `tbltheloai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbltintuc`
--

DROP TABLE IF EXISTS `tbltintuc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbltintuc` (
  `maTin` int NOT NULL AUTO_INCREMENT,
  `maTheLoai` int DEFAULT NULL,
  `maTaiKhoan` int DEFAULT NULL,
  `tieuDe` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `moTa` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tomTat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `noiDung` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `URLanh` varchar(100) DEFAULT NULL,
  `ngay` date DEFAULT NULL,
  `tinhTrang` tinyint DEFAULT NULL,
  `soLuotXem` int DEFAULT NULL,
  `tacGia` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`maTin`),
  KEY `maTheLoai` (`maTheLoai`),
  KEY `maTaiKhoan` (`maTaiKhoan`),
  CONSTRAINT `tbltintuc_ibfk_1` FOREIGN KEY (`maTheLoai`) REFERENCES `tbltheloai` (`maTheLoai`),
  CONSTRAINT `tbltintuc_ibfk_2` FOREIGN KEY (`maTaiKhoan`) REFERENCES `tbladmin` (`maTaiKhoan`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbltintuc`
--

LOCK TABLES `tbltintuc` WRITE;
/*!40000 ALTER TABLE `tbltintuc` DISABLE KEYS */;
INSERT INTO `tbltintuc` VALUES (90,2,3,'Hội Thảo / SEMINAR','Hội Thảo / SEMINAR','Hội Thảo / SEMINAR','<p>Đưa h&agrave;ng thời trang, nội thất, h&agrave;ng gia dụng v&agrave;o hệ thống ph&acirc;n phối nước ngo&agrave;i</p>\r\n','../avaTin/Seminar.jpg','2025-06-18',1,3,NULL),(91,3,3,'Bóng đá','Bóng đá','Bóng đá','<p>Những dấu dấu ấn nổi bật</p>\r\n','../avaTin/bongda.jpg','2025-06-18',1,0,NULL),(92,3,3,'Top các mẫu giày','Top các mẫu giày','Top các mẫu giày','<p>Top c&aacute;c mẫu gi&agrave;y hot 2025</p>\r\n','../avaTin/OIP.jpg','2025-06-03',1,2,NULL),(93,4,3,'Cộng Nghệ 2025','Cộng Nghệ 2025','Cộng Nghệ 2025','<p>Cộng Nghệ 2025</p>\r\n','../avaTin/cong nghe1.jpg','2025-06-15',1,0,NULL),(94,4,3,'Top Nhưng Phần Mềm','Top Nhưng Phần Mềm','Top Nhưng Phần Mềm','<p>Top Nhưng Phần Mềm Hot</p>\r\n','../avaTin/CN@.png','2025-06-02',1,0,NULL),(95,1,3,'ICEIR','Hội Thảo','Hội Thảo','<p>ICEIR NAM CAN THO</p>\r\n','../avaTin/hoi thao 2025.jpg','2025-08-05',1,0,NULL),(96,1,3,'Bệnh Viện DNC','Bệnh Viện','Bệnh Viện','<p>Bệnh Viện DNC</p>\r\n','../avaTin/bv dnc.jpg','2025-08-02',1,0,NULL),(97,1,3,'Tuyển Sinh 2025','Tuyển Sinh 2025','Tuyển Sinh 2025','<p>Tuyển Sinh 2025</p>\r\n','../avaTin/DNC nhan ho so.jpg','2025-07-28',1,0,NULL),(98,2,3,'Hội Nghi Spain','Hội Nghi Spain','Hội Nghi Spain','<p>Hội Nghi Spain</p>\r\n','../avaTin/Spain.jpg','2025-07-29',1,0,NULL),(99,5,3,'Sinh Hoạt Học Thuật','Sinh Hoạt Học Thuật','Sinh Hoạt Học Thuật','<p>Sinh Hoạt Học Thuật</p>\r\n','../avaTin/sinh hoat hoc thuat.jpg','2025-08-04',1,0,NULL),(101,2,11,'Hội Nghị G20','Hội Nghị G20','Hội Nghị G20','<p>Hội Nghị G20</p>\r\n','../avaTin/G20-1635819065948.jpg','2025-08-05',1,0,NULL),(102,3,11,'U23 Vô Địch','U23 Vô Địch','U23 Vô Địch','<p>U23 V&ocirc; Địch</p>\r\n','../avaTin/download.jpg','2025-07-03',1,0,NULL),(103,4,11,'Top 5 xu hướng công nghệ','Top 5 xu hướng công nghệ','Top 5 xu hướng công nghệ','<p>Top 5 xu hướng c&ocirc;ng nghệ</p>\r\n','../avaTin/WEB_xu-huong-cong-nghe-2025-1-1-1024x534.jpg','2025-05-15',1,0,NULL);
/*!40000 ALTER TABLE `tbltintuc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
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

-- Dump completed on 2025-08-08 10:54:45
