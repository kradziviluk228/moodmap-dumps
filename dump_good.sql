-- MySQL dump 10.13  Distrib 8.0.36-28, for Linux (x86_64)
--
-- Host: localhost    Database: MoodMap
-- ------------------------------------------------------
-- Server version	8.0.36-28.1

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
/*!50717 SELECT COUNT(*) INTO @rocksdb_has_p_s_session_variables FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'performance_schema' AND TABLE_NAME = 'session_variables' */;
/*!50717 SET @rocksdb_get_is_supported = IF (@rocksdb_has_p_s_session_variables, 'SELECT COUNT(*) INTO @rocksdb_is_supported FROM performance_schema.session_variables WHERE VARIABLE_NAME=\'rocksdb_bulk_load\'', 'SELECT 0') */;
/*!50717 PREPARE s FROM @rocksdb_get_is_supported */;
/*!50717 EXECUTE s */;
/*!50717 DEALLOCATE PREPARE s */;
/*!50717 SET @rocksdb_enable_bulk_load = IF (@rocksdb_is_supported, 'SET SESSION rocksdb_bulk_load = 1', 'SET @rocksdb_dummy_bulk_load = 0') */;
/*!50717 PREPARE s FROM @rocksdb_enable_bulk_load */;
/*!50717 EXECUTE s */;
/*!50717 DEALLOCATE PREPARE s */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` tinytext COLLATE utf8mb4_general_ci NOT NULL,
  `role` varchar(50) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'user',
  `password` tinytext COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'kradziviluk@gmail.com','admin','$2y$10$.3WUVK3ykCDWWuUXyN9h/.7jDI6IQCIkge1k7Hg.TSJHz/t3MR/Iu'),(2,'vanvinia@gmail.com','admin','$2y$10$Fbw7Sl/hsZAF3o7C7geN/OUl/cIl4ZtViKrHhs0VR10vI.fNuUjFa'),(3,'xiushabaranovskaya@yandex.ru','user','$2y$10$n9LNhZm9KCOKy3YA4RjIFOoLZa9.DS1UtJzPqSWKjbQ2z/PMdnK/O'),(4,'tron@m.com','user','$2y$10$diORwyZhG3BtT4xhx5m1ZOxsDhIM0tkDl1J1FYi9sQQLR7nyNq.xG'),(5,'tronina.05@mail.ru','user','$2y$10$aar6wRDbC.Pl/Oy5eLPncu.bLbjkE0U6dySD1rnE84o6ScnCgocle'),(6,'k1@gmail.com','user','$2y$10$ZHCFoenSmihwUK2g.kyjT.LvEUCz1Ok8nOBIaCdd9fgMSWLDR8Ay2'),(7,'dd@fddvf','user','$2y$10$2C5F40PdnepjwYVFerGOIuUf/A2nk3WQCnvn.uSF8/wM8vU1sXecC'),(8,'testcat@gmail.com','user','$2y$10$GOu0CLvavBtkMADc0U.mkuzNgScSvCjKJBnQXDdjeI4dfW3WT2vti'),(25,'kradziviluk1@gmail.com','user','$2y$10$lJ/EWWm9sbT7SdFBlgcl2e73d6lEvRZjNHOI/tRXH9AVu6gzj1tP.'),(26,'Test1@tt.com','user','$2y$10$cd60rdGTc1c0Zpl8G6GG/uPDAFIxO1vJEgRHT/kdVOfOZ2Jo/wPP2'),(27,'Test2@ff.com','user','$2y$10$pr/YqDbIFah5OXVYaORmKOfQKsrJ8hfV/Banl.mZrCeNXdCC5Hel6'),(28,'ff@dew','user','$2y$10$3.ax0/gy0DSdlUET2Id6MOO.Wxk.g8ZfzXkUqkO.YFTRp9GRDN7si'),(29,'kra@hgfgh','user','$2y$10$I8dUETzWVqA5rzMENCXqUu6H5SFSpokfjZYzPjh4XNVB4FTSA.YSC'),(30,'DDD@gfcfgh','user','$2y$10$c1O5.BSdVYCwdR5sm.3H6.oRiKlcycz41Au.3BRilQ/hiZyEw1RDu'),(31,'kra@fdf','user','$2y$10$BVQnRnug0429q.VIgZJ.uOqPQx8RLuw.VKRhy2Ab5l4bufsPWwW7G'),(32,'kradzivi@gmail.com','user','$2y$10$5l4G/w/cjL4UoTS0z8IFF.ud78ZAlZcYZro.YmZBQY6ftU9K.16hq'),(33,'kra@vhv','user','$2y$10$3z6cxZjh6E.kc/S83WNdRulJyIfshcxQqJ/F86Rr/nexDIzfn8Dnq'),(34,'a1@gmail.com','user','$2y$10$ulGTfbcCyHnzPcdt2.vEZuacnkrYXnIFG2ijcYFJdq6u6Qm7dUqPe');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
/*!50112 SET @disable_bulk_load = IF (@is_rocksdb_supported, 'SET SESSION rocksdb_bulk_load = @old_rocksdb_bulk_load', 'SET @dummy_rocksdb_bulk_load = 0') */;
/*!50112 PREPARE s FROM @disable_bulk_load */;
/*!50112 EXECUTE s */;
/*!50112 DEALLOCATE PREPARE s */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23 12:27:17
