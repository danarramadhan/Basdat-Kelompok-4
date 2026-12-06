-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: asramakepemimpinan
-- ------------------------------------------------------
-- Server version	5.5.5-10.11.19-MariaDB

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
-- Table structure for table `bidang`
--

DROP TABLE IF EXISTS `bidang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bidang` (
  `id_bidang` char(3) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `mentor` varchar(80) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  PRIMARY KEY (`id_bidang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bidang`
--

LOCK TABLES `bidang` WRITE;
/*!40000 ALTER TABLE `bidang` DISABLE KEYS */;
INSERT INTO `bidang` VALUES ('A01','Akademik','Dzikrian',''),('A02','Entrepreneurship','Margono',''),('A03','Birokrat','Dony','');
/*!40000 ALTER TABLE `bidang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fasilitas`
--

DROP TABLE IF EXISTS `fasilitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fasilitas` (
  `id_fasilitas` varchar(5) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_fasilitas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fasilitas`
--

LOCK TABLES `fasilitas` WRITE;
/*!40000 ALTER TABLE `fasilitas` DISABLE KEYS */;
INSERT INTO `fasilitas` VALUES ('F1','Lampu Kamar','Lampu penerangan pada kamar penghuni.','uploads/F1.jpg'),('F2','Pintu Kamar','Pintu, gagang, dan kunci kamar penghuni.',NULL),('F3','Kamar Mandi','Keran, kloset, dan saluran air kamar mandi.',NULL),('F4','Meja & Kursi','Meja dan kursi belajar di kamar penghuni.',NULL),('F5','Lemari','Lemari penyimpanan pribadi penghuni.',NULL);
/*!40000 ALTER TABLE `fasilitas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jabatan`
--

DROP TABLE IF EXISTS `jabatan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jabatan` (
  `id_jabatan` char(3) NOT NULL,
  `nama` varchar(60) NOT NULL,
  PRIMARY KEY (`id_jabatan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jabatan`
--

LOCK TABLES `jabatan` WRITE;
/*!40000 ALTER TABLE `jabatan` DISABLE KEYS */;
INSERT INTO `jabatan` VALUES ('J01','Presiden'),('J02','Koordinator Kementerian'),('J03','Sekretaris'),('J04','Bendahara'),('J05','Anggota Kementerian');
/*!40000 ALTER TABLE `jabatan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kamar`
--

DROP TABLE IF EXISTS `kamar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kamar` (
  `id_kamar` varchar(6) NOT NULL,
  `lantai` tinyint(4) NOT NULL,
  `nomor` tinyint(4) NOT NULL,
  `keterangan` text DEFAULT NULL,
  PRIMARY KEY (`id_kamar`),
  UNIQUE KEY `lantai` (`lantai`,`nomor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kamar`
--

LOCK TABLES `kamar` WRITE;
/*!40000 ALTER TABLE `kamar` DISABLE KEYS */;
INSERT INTO `kamar` VALUES ('1.03',1,3,''),('1.05',1,5,''),('1.07',1,7,''),('1.08',1,8,''),('1.09',1,9,''),('2.01',2,1,''),('2.02',2,2,''),('2.03',2,3,''),('2.05',2,5,''),('2.07',2,7,''),('2.08',2,8,''),('2.10',2,10,''),('2.11',2,11,''),('2.12',2,12,''),('3.01',3,1,''),('3.02',3,2,''),('3.03',3,3,''),('3.05',3,5,''),('3.07',3,7,''),('3.08',3,8,''),('3.09',3,9,''),('3.10',3,10,''),('3.11',3,11,''),('3.12',3,12,''),('3.13',3,13,'');
/*!40000 ALTER TABLE `kamar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kementerian`
--

DROP TABLE IF EXISTS `kementerian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kementerian` (
  `id_kementerian` char(3) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `is_bph` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_kementerian`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kementerian`
--

LOCK TABLES `kementerian` WRITE;
/*!40000 ALTER TABLE `kementerian` DISABLE KEYS */;
INSERT INTO `kementerian` VALUES ('K01','Kominfo','',0),('K02','Kemendagri','',0),('K03','Kemenag','',0),('K04','Kementakel','',0),('K05','BPH Kabinet','',1);
/*!40000 ALTER TABLE `kementerian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organisasi`
--

DROP TABLE IF EXISTS `organisasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organisasi` (
  `id` tinyint(4) NOT NULL DEFAULT 1,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `visi` text DEFAULT NULL,
  `misi` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organisasi`
--

LOCK TABLES `organisasi` WRITE;
/*!40000 ALTER TABLE `organisasi` DISABLE KEYS */;
INSERT INTO `organisasi` VALUES (1,'Kabinet Manakarya','','','');
/*!40000 ALTER TABLE `organisasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengaduan`
--

DROP TABLE IF EXISTS `pengaduan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengaduan` (
  `id_pengaduan` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `deskripsi` text NOT NULL,
  `id_kamar` varchar(6) NOT NULL,
  `id_fasilitas` varchar(5) NOT NULL,
  `status` enum('Menunggu','Diproses','Selesai') NOT NULL DEFAULT 'Menunggu',
  PRIMARY KEY (`id_pengaduan`),
  KEY `id_kamar` (`id_kamar`),
  KEY `id_fasilitas` (`id_fasilitas`),
  CONSTRAINT `pengaduan_ibfk_1` FOREIGN KEY (`id_kamar`) REFERENCES `kamar` (`id_kamar`),
  CONSTRAINT `pengaduan_ibfk_2` FOREIGN KEY (`id_fasilitas`) REFERENCES `fasilitas` (`id_fasilitas`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengaduan`
--

LOCK TABLES `pengaduan` WRITE;
/*!40000 ALTER TABLE `pengaduan` DISABLE KEYS */;
INSERT INTO `pengaduan` VALUES (1,'2026-09-04','Lampu mati','3.09','F1','Selesai'),(2,'2026-09-04','Lampu mati','3.05','F1','Selesai'),(3,'2026-09-04','Lampu redup','2.08','F1','Selesai'),(4,'2026-09-04','Lampu redup','3.09','F1','Selesai'),(5,'2026-09-13','Gagang pintu patah','2.01','F2','Selesai'),(6,'2026-09-13','Gagang pintu patah','1.05','F2','Selesai'),(7,'2026-09-13','Pintu tidak bisa ditutup','3.10','F2','Selesai'),(8,'2026-09-13','Pintu patah','3.11','F2','Selesai'),(9,'2026-09-20','Keran bocor','2.07','F3','Diproses'),(10,'2026-09-20','Air kotor','1.05','F3','Menunggu'),(11,'2026-09-20','Kloset tersumbat','3.05','F3','Menunggu'),(12,'2026-09-27','Keran bocor','2.12','F3','Menunggu'),(13,'2026-09-27','Meja & kursi rapuh','2.12','F4','Menunggu'),(14,'2026-09-27','Kaki kursi patah','3.02','F4','Menunggu'),(15,'2026-09-27','Meja miring','2.03','F4','Menunggu'),(16,'2026-09-16','Lampu konslet','1.07','F1','Diproses'),(17,'2026-09-16','Lampu konslet','1.07','F1','Diproses'),(18,'2026-09-16','Lampu konslet','1.08','F1','Diproses'),(19,'2026-09-16','Lampu mati','1.08','F1','Diproses'),(20,'2026-09-16','Gagang lemari lepas','1.09','F5','Diproses'),(21,'2026-09-20','Pintu lemari patah','2.05','F5','Menunggu'),(22,'2026-09-20','Rak lemari goyang','2.08','F5','Menunggu'),(23,'2026-09-20','Pintu lemari patah','2.10','F5','Menunggu'),(24,'2026-09-20','Pintu lemari patah','2.10','F5','Menunggu'),(25,'2026-09-20','Pintu lemari patah','2.11','F5','Menunggu'),(26,'2026-09-20','Pintu lemari patah','3.01','F5','Menunggu'),(27,'2026-09-18','Gagang lemari lepas','3.01','F5','Diproses'),(28,'2026-09-18','Meja retak','3.02','F4','Diproses'),(29,'2026-09-18','Kursi rapuh','3.03','F4','Diproses'),(30,'2026-09-18','Kaki kursi rapuh','3.03','F4','Diproses'),(31,'2026-09-18','Lampu mati','3.07','F1','Diproses'),(32,'2026-09-05','Lampu mati','3.07','F1','Selesai'),(33,'2026-09-05','Lampu redup','3.08','F1','Selesai'),(34,'2026-09-05','Lampu redup','3.12','F1','Selesai'),(35,'2026-09-05','Tidak bisa dikunci','3.12','F2','Selesai'),(36,'2026-09-05','Tidak bisa dikunci','3.13','F2','Selesai'),(37,'2026-09-09','Tidak bisa dikunci','3.13','F2','Selesai'),(38,'2026-09-09','Kunci hilang','2.02','F2','Selesai'),(39,'2026-09-09','Kunci hilang','3.08','F2','Selesai'),(40,'2026-09-09','z','1.03','F2','Selesai'),(41,'2026-09-07','Kunci hilang','1.03','F2','Selesai'),(42,'2026-09-07','Kunci hilang','1.03','F2','Selesai'),(43,'2026-12-02','Keran bocor','3.05','F3','Menunggu');
/*!40000 ALTER TABLE `pengaduan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penghuni`
--

DROP TABLE IF EXISTS `penghuni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penghuni` (
  `id_insan` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `tempat_lahir` varchar(60) NOT NULL,
  `tgl_lahir` date NOT NULL,
  `jurusan` varchar(80) NOT NULL,
  `id_kamar` varchar(6) NOT NULL,
  `id_kementerian` char(3) NOT NULL,
  `id_jabatan` char(3) NOT NULL,
  `id_bidang` char(3) NOT NULL,
  PRIMARY KEY (`id_insan`),
  KEY `id_kamar` (`id_kamar`),
  KEY `id_kementerian` (`id_kementerian`),
  KEY `id_jabatan` (`id_jabatan`),
  KEY `id_bidang` (`id_bidang`),
  CONSTRAINT `penghuni_ibfk_1` FOREIGN KEY (`id_kamar`) REFERENCES `kamar` (`id_kamar`),
  CONSTRAINT `penghuni_ibfk_2` FOREIGN KEY (`id_kementerian`) REFERENCES `kementerian` (`id_kementerian`),
  CONSTRAINT `penghuni_ibfk_3` FOREIGN KEY (`id_jabatan`) REFERENCES `jabatan` (`id_jabatan`),
  CONSTRAINT `penghuni_ibfk_4` FOREIGN KEY (`id_bidang`) REFERENCES `bidang` (`id_bidang`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penghuni`
--

LOCK TABLES `penghuni` WRITE;
/*!40000 ALTER TABLE `penghuni` DISABLE KEYS */;
INSERT INTO `penghuni` VALUES (1,'Danar Ramadhan','Indramayu','2006-09-25','Ilmu Komputer','3.09','K01','J05','A01'),(2,'Muhammad Arzal','Makassar','2006-08-28','Ilmu Komputer','3.05','K01','J05','A01'),(3,'Muhammad Rayhan Surya','Bandung','2005-12-16','Manajemen','2.08','K03','J05','A01'),(4,'Muhammad Fahri','Tanggerang','2006-12-22','Manajemen','3.09','K02','J05','A01'),(5,'M. Alfath Al Johari','Bandar Lampung','2006-10-04','Manajemen','2.01','K01','J05','A01'),(6,'Daya Magnetia','Cianjur','2006-08-30','Teknologi Hasil Hutan','1.05','K03','J05','A01'),(7,'Alwan Nujuli','Jakarta','2005-10-19','Kimia','3.10','K04','J05','A01'),(8,'Gerald','Jakarta','2007-12-02','Teknik Sipil','3.11','K04','J05','A01'),(9,'Noel Goklas','Jakarta','2005-08-26','Bioinformatika','2.07','K03','J05','A01'),(10,'Rafif Ghanial Anwar','Jakarta','2004-10-18','Biokimia','1.05','K02','J02','A01'),(11,'Muh. Abdillah Muklis','Makassar','2006-05-11','Ilmu Komputer','3.05','K01','J05','A02'),(12,'Zakariya Ibdurahman','Depok','2006-09-11','Teknik Mesin','2.12','K01','J02','A02'),(13,'Dzulfikar Najib','Cilegon','2004-02-22','Statistika','2.12','K04','J05','A02'),(14,'Ibnu Fatin','Lebak','2007-04-07','Manajemen Hutan','3.02','K05','J04','A03'),(15,'Sayid Bilal Norto Neqoro','Bogor','2004-04-26','Manajemen Agribisnis','2.03','K02','J05','A03'),(16,'Haikal Sebastian','Indramayu','2006-03-25','Agronomi dan Hortikultura','1.07','K02','J05','A03'),(17,'Muhammad Adib Zaidar','Bengkulu','2006-08-16','Ilmu dan Teknologi Kelautan','1.07','K03','J05','A03'),(18,'Endru Gracia','Bekasi','2006-01-07','Fisika','1.08','K04','J05','A03'),(19,'Muhammad Rifqiansyah','Jakarta','2004-12-04','Statistika dan Sains Data','1.08','K03','J05','A01'),(20,'Vega Ikmal Ramdhani','Tasikmalaya','2004-10-11','Ekonomi Sumberdaya dan Lingkungan','1.09','K03','J02','A01'),(21,'M. Nurfirdi arba putra','Sukabumi','2007-05-03','Silvikultur','2.05','K02','J05','A03'),(22,'Faiz Haydar Adira','Cimahi','2007-04-10','Ilmu dan Teknologi Kelautan','2.08','K03','J05','A01'),(23,'Muhammad Salim Zindani','Bandar Lampung','2006-01-05','Ekonomi Sumberdaya dan Lingkungan','2.10','K04','J05','A03'),(24,'Muhammad Naufal Alfarizi','Palembang','2006-09-05','Ilmu Ekonomi Syariah','2.10','K01','J05','A03'),(25,'Barda Naadhir Kamiil','Palembang','2006-05-28','Agronomi dan Hortikultura','2.11','K03','J05','A03'),(26,'Farhan Fahruroji','Kuningan','2006-08-11','Kecerdasan Buatan','3.01','K04','J05','A01'),(27,'I Putu Agus Adi Putra','Tambarobone','2006-03-25','Teknik Sipil dan Lingkungan','3.01','K04','J05','A02'),(28,'Bintang Nusantara Setiawan','Manokwari','2006-11-28','Kecerdasan Buatan','3.02','K04','J05','A03'),(29,'Fakhriy Annas','Jakarta','2007-06-19','Meteorologi Terapan','3.03','K04','J05','A03'),(30,'Muhammad Zidane Mardatillah','Surabaya','2006-03-16','Silvikultur','3.03','K02','J05','A01'),(31,'Arifin Muhammad Amin','Bogor','2006-01-12','Teknologi Produksi Ternak','3.07','K01','J05','A03'),(32,'Muhammad Atthar Alfarisi','Bukittinggi','2006-08-15','Statistika dan Sains Data','3.07','K04','J05','A01'),(33,'Angger Wahyu Prakoso','Semarang','2006-04-07','Teknologi Hasil Perairan','3.08','K05','J03','A03'),(34,'Arma Jasir Fadilah','Karawang','2007-07-12','Biologi','3.12','K03','J05','A02'),(35,'Muhammad Rafa Maula','Yogyakarta','2006-03-19','Agribisnis','3.12','K01','J05','A02'),(36,'Muhammad Haris Nurrohman','Cimahi','2006-04-25','Smart Agriculture','3.13','K03','J05','A03'),(37,'Glenn Emmanuel','Bandung','2006-09-04','Matematika','3.13','K01','J05','A03'),(38,'Zidny Ilman Nafi','Depok','2005-11-26','Ilmu Komputer','2.02','K04','J02','A01'),(39,'Jeremia Wira Setia Sigiro','Aek Kanopan','2006-06-25','Manajemen Kehutanan','3.08','K04','J05','A03'),(40,'Wildan','Sragen','2006-02-17','Ilmu Komputer','1.09','K05','J01','A03'),(42,'Adam Nur Alam','Marsawa','2006-08-25','Manajemen Hutan','1.03','K02','J05','A03'),(43,'Satria Fian Nugraha','Bandung','2007-02-10','Silvikultur','1.03','K01','J05','A03');
/*!40000 ALTER TABLE `penghuni` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id_user` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','insan') NOT NULL,
  `id_insan` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `id_insan` (`id_insan`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`id_insan`) REFERENCES `penghuni` (`id_insan`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2y$12$cHbdDpmD46S1wBVchqK5fuCuLOHxQ8GGfrjLP8q44dVjUdkXgvatS','admin',NULL),(2,'1','$2y$12$7gY1RfEycfSMElCKqIhdC.cWpaOqIv2RSOW08CGt9tm2UQZ8HrGiK','insan',1),(3,'2','$2y$12$C6ZiPsvFtCG0vYHtUdDdMulKUzdh.Uwv9XCq2EJdbxBTUaK.kgavG','insan',2),(4,'3','$2y$12$0QrMSk6VNY3uEGvzzztFpOIqha3wq2S15TsBG41D83okDmxvEqp7m','insan',3),(5,'4','$2y$12$K1BKlnwt1TGPQnwJUDk8jOPJEnJFddYbvocOWS149Vvr41JX6Pz5q','insan',4),(6,'5','$2y$12$09NE0LKXiXnJjracz1OtGOGQyLT8b16J90oqfqkEP4Pd51TnSL2WC','insan',5),(7,'6','$2y$12$GL4HWqwFW9x21Fvs4s7qBO1OHioYOn8zmBUbe1n0UtHJKIy/hGCTy','insan',6),(8,'7','$2y$12$I.SrACIacT7GxAsJYwyE8uQUHqldAcgZqqZee7dTqCKrWWUW9XLWe','insan',7),(9,'8','$2y$12$l3kSnQka0Exa8JRfmejwN.vjdB.5um0jAM/zeFX1/GBVRHRBugcHy','insan',8),(10,'9','$2y$12$22BKrB0COUhuecdDiWFit.llWn5ZVkQ/eSHPra2eTp70roo.1FOTO','insan',9),(11,'10','$2y$12$ZwsHL8DxHNsxmdwNx1vzpe9Vx/431P3LKQm2dpf6flMwT8XbYu57u','insan',10),(12,'11','$2y$12$ghrL4ZgZUSDR0woe8RjIseeQAvX6N.L0V0v3N.VefIV/qWDjA1QrC','insan',11),(13,'12','$2y$12$KEVdbPjGDKacH6gwHmhGAOLPfhPrQOOBJyPa9MHvLChKrnwkwuDTO','insan',12),(14,'13','$2y$12$Vlc3ViVr1J4bXznTfqJNgusmCXpcxZedWUyP4t9Y/26/1SiQ7Yda.','insan',13),(15,'14','$2y$12$XtlJel1u1xIcHA8xjJsyyOzIHheKR5/PrB4W/K0UOiPM68I53EO8a','insan',14),(16,'15','$2y$12$gsH66kH5BsWRysHoivFyhOPFkQFyUUrS7l6UCvdi0weQlZYtfJeQO','insan',15),(17,'16','$2y$12$5PU94jaGFj2N4KLI/89lT.lrP7f1D.YXdN6rV/uChwr5zPCbyQCyi','insan',16),(18,'17','$2y$12$5mke5xjJ01kIGOfgIrV8EeiaMuRfy.ExWHPS810R5wB8iEl3IzoiW','insan',17),(19,'18','$2y$12$i.W9UAWwjVw9nGOaCniWceNAhzvCCT3PjQ57df2xVJVnTiAHWJW5O','insan',18),(20,'19','$2y$12$NcwhZF/Vq3tXAcQrDFfvceczh21M691Opo.TrY.B4l4y0KZer36g2','insan',19),(21,'20','$2y$12$EK7X..MsHxa3/CO6VgZd8uae7uVZQXlf5XDPy5mFUwBR1N0fM5aze','insan',20),(22,'21','$2y$12$nTGe2QqjXi0xv3N0TyAFbOqRk38VRG5bv/ELwq6Rq1TfTPruL1ruG','insan',21),(23,'22','$2y$12$3YOO13pUxxHPo7Tlu38ileU3Rx1gpmqht0takRVGGWTKmmkkaKQ7O','insan',22),(24,'23','$2y$12$BA91Cr7q4KMCTpQEnJSX/.nnmRNQrAWt4Kb6qVY0LUXHpaaV707eW','insan',23),(25,'24','$2y$12$vKFPEopLIRPMt7F.lzRBYeS5lH5k.7WFvP/GIgt..tVLUhiPyyYBi','insan',24),(26,'25','$2y$12$kI45EnLgMI5xiFGtvJQSU.IlxwcmE/QB01JHZZXIn.4lPIVCGtEVW','insan',25),(27,'26','$2y$12$6H7BqK52Qx0K4lN0d9O/keIVMjlyxSN7vSUi0PcciPxDdrQxdwMVO','insan',26),(28,'27','$2y$12$NNvGQA/lwWDwV7rEfjh4Be5i9wLNPN4.Xv8XX4bgSwl.03k6tE85K','insan',27),(29,'28','$2y$12$atUnnl29I4RO899cRSGw3Ob8yLHzWt7qzP13053BVTi.KLeVknJH2','insan',28),(30,'29','$2y$12$gOGFch7ks/k5edA6hM.F2ubzb.6EbtRL.yFgdvXeylCUnk6cbUWQy','insan',29),(31,'30','$2y$12$yAsYSEGPVb23NRAVtrLgi.VlcsPZ.Bp2.Ulmo62IDQCfzmcDuNm6y','insan',30),(32,'31','$2y$12$MgRuwpNFxQs3ol2ZQgYql.YtxGQP9/i.LnfjTJfXM8qQ4dvG5eO0C','insan',31),(33,'32','$2y$12$xhaa42joMHDaCSfB35Nog.HBlwx8Kn9Yneor39JvVael8g2q1DmkK','insan',32),(34,'33','$2y$12$pXFrHeJhwgvq58q.6ExvqOCMiHjm98YrsLBlNlSQ2s6xBLYpVhcI6','insan',33),(35,'34','$2y$12$TFvCmdmR9Hq9QUaygqLzTej.WJf6ZBZDI2aWSJSF32hTitvO3ZT9.','insan',34),(36,'35','$2y$12$YKEE1XE2o1AnoprwEdH1m.AJItPAhMCRBTvzbm/8yAotQWYK3m62e','insan',35),(37,'36','$2y$12$OqRwGsHHAlHcmfCuEK1ft.bUkOIxNCWtX/CvJlpdJynNdMvPEwjbm','insan',36),(38,'37','$2y$12$hciIpylXFj5eAIXTGs51IeO2h9LR2mf3P6xBkdA3BPMsv97ut/Ksa','insan',37),(39,'38','$2y$12$XpF6HsgBlKX/8Vhnj53v5O.YH6UTx8ZlLol9vxrt8VzNeTuCfWFPy','insan',38),(40,'39','$2y$12$L8bYU//H.anf9hEQBTSWXeYZnvPW7O1g3XOP5eFr5fNmyvfRxU./O','insan',39),(41,'40','$2y$12$qVoTi1sMbtNx8cA67N9U5ufuw/3qdhCkM.hiAeP0mENsDzhD436yO','insan',40),(42,'42','$2y$12$2gvjsRZ1W50cEMhltKolTemJGLcmoMpZo0X3BGIYeMLmO7h/GG1iG','insan',42),(43,'43','$2y$12$pEWTDFi5mGrjiCFKqUbCyOfUBF9ftO0cf6uXPpAc5SbYl4HzINCzG','insan',43);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'asramakepemimpinan'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05 19:54:49
