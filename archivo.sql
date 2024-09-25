-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: pineatDB
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin_users`
--

DROP TABLE IF EXISTS `admin_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admin_users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_users`
--

LOCK TABLES `admin_users` WRITE;
/*!40000 ALTER TABLE `admin_users` DISABLE KEYS */;
INSERT INTO `admin_users` VALUES (1,'Dr. Faye Swift','estrella.lind@example.com','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','sABmksj9hX','2024-09-20 18:38:53','2024-09-20 18:38:53'),(2,'Mrs. Corrine Cole','calista.hegmann@example.org','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','DONNUdgWVG','2024-09-20 18:38:53','2024-09-20 18:38:53'),(3,'Giovani Towne','simonis.mossie@example.net','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','LMlNAqmFPO','2024-09-20 18:38:53','2024-09-20 18:38:53'),(4,'Mr. Jamaal Davis I','ward.willa@example.org','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','YJXgcVuWzV','2024-09-20 18:38:53','2024-09-20 18:38:53'),(5,'Brody Jacobi','eloisa63@example.org','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','gBYSCeSQAl','2024-09-20 18:38:53','2024-09-20 18:38:53'),(6,'Mrs. Sincere Labadie','haley.farrell@example.org','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','hgsjYrF7Fk','2024-09-20 18:38:53','2024-09-20 18:38:53'),(7,'Alexandro Aufderhar','mcummings@example.org','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','1TnHLOqG10','2024-09-20 18:38:53','2024-09-20 18:38:53'),(8,'Miss Pasquale Nikolaus V','vandervort.riley@example.org','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','QL1j7cT09b','2024-09-20 18:38:53','2024-09-20 18:38:53'),(9,'Miss Otilia Weber DDS','annamarie.kautzer@example.net','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','nl1DQB2mZN','2024-09-20 18:38:53','2024-09-20 18:38:53'),(10,'Dr. Iliana Metz','della17@example.com','2024-09-20 18:38:53','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','65pzEybiM9','2024-09-20 18:38:53','2024-09-20 18:38:53'),(11,'anna','anna@anna.com','2024-09-20 18:38:53','$2y$10$xZUHP5Q02a/EkgYWEmyE3uuOubgO0pmarBFeiOTiCSEWdPl6cZQOS','LKgXYKJ4cmf58JePUYjJWInDD0IwyPeDqoxTlDrizFcsVnAznybKdtP5Spak','2024-09-20 18:38:53','2024-09-20 18:38:53');
/*!40000 ALTER TABLE `admin_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comentarios`
--

DROP TABLE IF EXISTS `comentarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comentarios` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `publicacion_id` bigint(20) unsigned NOT NULL,
  `persona_id` bigint(20) unsigned NOT NULL,
  `comentario_id` bigint(20) unsigned DEFAULT NULL,
  `contenido` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `comentarios_publicacion_id_foreign` (`publicacion_id`),
  KEY `comentarios_persona_id_foreign` (`persona_id`),
  KEY `comentarios_comentario_id_foreign` (`comentario_id`),
  CONSTRAINT `comentarios_comentario_id_foreign` FOREIGN KEY (`comentario_id`) REFERENCES `comentarios` (`id`) ON DELETE SET NULL,
  CONSTRAINT `comentarios_persona_id_foreign` FOREIGN KEY (`persona_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comentarios_publicacion_id_foreign` FOREIGN KEY (`publicacion_id`) REFERENCES `publicaciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comentarios`
--

LOCK TABLES `comentarios` WRITE;
/*!40000 ALTER TABLE `comentarios` DISABLE KEYS */;
INSERT INTO `comentarios` VALUES (1,1,2,NULL,'¡Esta receta de guacamole se ve increíble! ¿Podrías compartir los ingredientes?','2024-09-20 03:53:10','2024-09-20 06:53:18','2024-09-20 06:53:18'),(2,1,1,NULL,'Claro, los ingredientes son aguacate, cebolla, cilantro, limón, y sal.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,2,3,NULL,'Coincido, “El Buen Sabor” tiene comida casera deliciosa. ¿Qué plato recomiendas?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,2,2,3,'Definitivamente, el pastel de carne es imperdible.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,3,4,NULL,'¡Qué emocionante! ¿Habrá alguna especialidad en el evento de comida callejera?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,3,5,4,'Sí, habrá tacos de diferentes regiones y también comida asiática.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,4,6,NULL,'La ensalada César es mi favorita. ¿Tienes alguna recomendación para aderezo?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,4,1,6,'Sí, te recomiendo usar aderezo César casero con ajo y parmesano.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,5,7,NULL,'¡Estoy deseando probar el asado! ¿Cuál es tu corte de carne favorito en “La Parrilla Argentina”?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,5,2,7,'El bife de chorizo es excelente, muy tierno y sabroso.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(11,6,8,NULL,'¿Dónde se llevará a cabo el evento de maridaje de vinos? ¿Se necesita reserva?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(12,6,3,8,'El evento será en el Hotel Gourmet y sí, se recomienda hacer una reserva anticipada.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(13,7,9,NULL,'Estos brownies se ven deliciosos. ¿Cuánto tiempo de horneado recomiendas?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(14,7,4,9,'Recomiendo hornearlos durante 20-25 minutos a 180°C.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(15,8,10,NULL,'El sushi en “Sabor de Oriente” es excelente. ¿Qué plato específico recomendarías?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(16,8,5,10,'El sushi de atún y el tempura son mis favoritos.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(17,9,6,NULL,'¿Qué tipo de pasta se enseñará en el evento de cocina italiana?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(18,9,7,6,'Se enseñará a hacer pasta fresca, incluyendo raviolis y tagliatelle.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(19,10,8,NULL,'La hamburguesa vegana suena fantástica. ¿Podrías recomendar algún acompañamiento?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(20,10,9,8,'Un acompañamiento excelente sería una ensalada de col o papas al horno.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(21,11,1,NULL,'¡Me encantó la receta de brownies! ¿Tienes alguna sugerencia para variaciones?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(22,11,2,1,'Puedes añadir nueces o chispas de chocolate para darle un toque extra.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(23,12,3,NULL,'El cheesecake se ve perfecto. ¿Tienes algún consejo para evitar que se queme?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(24,12,4,3,'Asegúrate de usar un baño María y no sobrecalentar el horno.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(25,13,5,NULL,'La lasaña se ve increíble. ¿Cómo logras que las capas sean uniformes?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(26,13,6,5,'Usa una espátula para alisar cada capa y asegúrate de que la mezcla de queso esté bien distribuida.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(27,28,8,NULL,'Exercitationem reprehenderit asperiores unde praesentium.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(28,44,5,NULL,'Velit quibusdam soluta nostrum facere.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(29,11,3,NULL,'Consectetur aut et consequuntur odit quos modi.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(30,46,5,NULL,'Laborum et animi inventore dolore rerum aut voluptates.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(31,7,3,NULL,'Totam qui quia recusandae.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(32,30,6,NULL,'Molestiae quod vel optio corrupti dolores ab voluptas.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(33,8,3,NULL,'Excepturi pariatur nobis id.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(34,17,3,NULL,'Suscipit distinctio laboriosam rerum suscipit quam.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(35,39,8,NULL,'Et repellendus quod sed tenetur necessitatibus fugit.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(36,56,2,NULL,'Eum saepe ipsa voluptas quo dolor.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(37,36,10,35,'Saepe eius aut harum assumenda voluptate sint.','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(38,14,7,31,'Ratione officiis commodi velit sit minima.','2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(39,18,7,21,'Atque ut blanditiis aspernatur officiis officiis eos.','2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(40,35,10,32,'Rerum autem reiciendis et dolor consectetur molestiae architecto quibusdam.','2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(41,30,4,22,'Veritatis quasi aut dolores.','2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(42,10,4,29,'Natus eos consequatur magnam incidunt.','2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(43,51,4,42,'Voluptatum enim vitae nemo labore et quia nobis.','2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(44,32,5,26,'Aut iusto ut optio aspernatur.','2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(45,1,1,1,'Comentario de prueba','2024-09-20 06:53:18','2024-09-20 06:53:18',NULL);
/*!40000 ALTER TABLE `comentarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comunicaciones`
--

DROP TABLE IF EXISTS `comunicaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `comunicaciones` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `persona1_id` bigint(20) unsigned NOT NULL,
  `persona2_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`,`persona1_id`,`persona2_id`),
  KEY `comunicaciones_persona1_id_foreign` (`persona1_id`),
  KEY `comunicaciones_persona2_id_foreign` (`persona2_id`),
  CONSTRAINT `comunicaciones_persona1_id_foreign` FOREIGN KEY (`persona1_id`) REFERENCES `es_amigo_de` (`persona1_id`) ON DELETE CASCADE,
  CONSTRAINT `comunicaciones_persona2_id_foreign` FOREIGN KEY (`persona2_id`) REFERENCES `es_amigo_de` (`persona2_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunicaciones`
--

LOCK TABLES `comunicaciones` WRITE;
/*!40000 ALTER TABLE `comunicaciones` DISABLE KEYS */;
INSERT INTO `comunicaciones` VALUES (1,1,2,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,1,3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,2,4,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,3,4,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,4,5,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,5,6,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,6,7,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,7,8,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,8,9,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,9,10,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(11,4,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `comunicaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `es_amigo_de`
--

DROP TABLE IF EXISTS `es_amigo_de`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `es_amigo_de` (
  `persona1_id` bigint(20) unsigned NOT NULL,
  `persona2_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`persona1_id`,`persona2_id`),
  KEY `es_amigo_de_persona1_id_foreign` (`persona1_id`),
  KEY `es_amigo_de_persona2_id_foreign` (`persona2_id`),
  CONSTRAINT `es_amigo_de_persona1_id_foreign` FOREIGN KEY (`persona1_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `es_amigo_de_persona2_id_foreign` FOREIGN KEY (`persona2_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `es_amigo_de`
--

LOCK TABLES `es_amigo_de` WRITE;
/*!40000 ALTER TABLE `es_amigo_de` DISABLE KEYS */;
INSERT INTO `es_amigo_de` VALUES (1,2,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(1,3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,4,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,4,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,5,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,6,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,7,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,8,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,9,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,10,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `es_amigo_de` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estados`
--

DROP TABLE IF EXISTS `estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `estados` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `estado` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estados`
--

LOCK TABLES `estados` WRITE;
/*!40000 ALTER TABLE `estados` DISABLE KEYS */;
INSERT INTO `estados` VALUES (1,'Visto','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,'Enviado','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,'Pendiente','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos`
--

DROP TABLE IF EXISTS `eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `eventos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `publicacion_id` bigint(20) unsigned NOT NULL,
  `fecha_hora_inicio` datetime NOT NULL,
  `fecha_hora_fin` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `publicacion_id` (`publicacion_id`),
  KEY `eventos_publicacion_id_foreign` (`publicacion_id`),
  CONSTRAINT `eventos_publicacion_id_foreign` FOREIGN KEY (`publicacion_id`) REFERENCES `publicaciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
INSERT INTO `eventos` VALUES (1,3,'2024-09-15 10:00:00','2024-09-15 14:00:00','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,7,'2024-09-20 18:00:00','2024-09-20 22:00:00','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,24,'2024-09-21 13:55:12','2024-09-23 01:39:50','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(4,29,'2024-09-21 18:47:26','2024-09-22 19:07:44','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(5,31,'2024-09-21 12:15:08','2024-09-22 12:52:42','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(6,32,'2024-09-21 20:47:28','2024-09-23 02:02:48','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(7,35,'2024-09-21 21:57:20','2024-09-22 17:37:07','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(8,38,'2024-09-21 06:03:06','2024-09-22 11:13:21','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(9,39,'2024-09-21 15:56:20','2024-09-22 12:02:31','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(10,62,'2024-09-21 03:53:18','2024-09-22 03:53:18','2024-09-20 06:53:18','2024-09-20 06:53:18',NULL);
/*!40000 ALTER TABLE `eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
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
-- Table structure for table `grupos`
--

DROP TABLE IF EXISTS `grupos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `grupos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `biografia` varchar(255) DEFAULT NULL,
  `foto` blob DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupos`
--

LOCK TABLES `grupos` WRITE;
/*!40000 ALTER TABLE `grupos` DISABLE KEYS */;
INSERT INTO `grupos` VALUES (1,'Amantes del Chocolate','Un grupo para todos los que disfrutan del chocolate en todas sus formas.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,'Cocina Vegana','Recetas y consejos para una alimentación basada en plantas.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,'Foodies del Mundo','Explora las delicias culinarias de diferentes culturas y países.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,'Eventos Gastronómicos','Entérate de los mejores eventos de comida en tu ciudad.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,'Recetas Rápidas','Recetas sencillas y rápidas para aquellos con poco tiempo.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,'Café y Pastelería','Todo sobre café y deliciosas opciones de pastelería.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,'Cocina Internacional','Descubre y comparte recetas de todo el mundo.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,'Maridaje de Vinos y Comida','Tips y recetas para combinar vinos con la comida.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,'Amigos del Asado','Para los entusiastas de la parrilla y los asados.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,'Gastronomía Molecular','Experimenta con técnicas y recetas de la cocina molecular.',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `grupos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `interactuan`
--

DROP TABLE IF EXISTS `interactuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `interactuan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `persona_id` bigint(20) unsigned NOT NULL,
  `publicacion_id` bigint(20) unsigned NOT NULL,
  `like` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `persona_id` (`persona_id`,`publicacion_id`),
  KEY `interactuan_publicacion_id_foreign` (`publicacion_id`),
  CONSTRAINT `interactuan_persona_id_foreign` FOREIGN KEY (`persona_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `interactuan_publicacion_id_foreign` FOREIGN KEY (`publicacion_id`) REFERENCES `publicaciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interactuan`
--

LOCK TABLES `interactuan` WRITE;
/*!40000 ALTER TABLE `interactuan` DISABLE KEYS */;
INSERT INTO `interactuan` VALUES (1,1,1,1,'2024-09-20 03:53:10','2024-09-20 18:46:17','2024-09-20 18:46:17'),(2,2,1,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,3,2,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,4,2,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,5,3,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,6,3,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,7,4,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,8,4,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,9,5,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,10,5,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(11,1,6,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(12,2,6,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(13,3,7,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(14,4,7,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(15,5,8,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(16,6,8,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(17,7,9,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(18,8,9,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(19,9,10,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(20,10,10,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(21,10,1,1,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(22,10,2,0,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(23,10,3,1,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(24,10,4,1,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(25,10,6,0,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(26,10,7,1,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(27,10,8,1,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(28,10,9,0,'2024-09-20 06:53:16','2024-09-20 06:53:16',NULL),(29,9,1,0,'2024-09-20 06:53:18','2024-09-20 06:53:18',NULL),(31,3,1,0,'2024-09-20 18:46:53','2024-09-20 18:46:53',NULL),(32,2,12,8,'2024-09-20 18:51:25','2024-09-20 18:51:25',NULL);
/*!40000 ALTER TABLE `interactuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `llamadas`
--

DROP TABLE IF EXISTS `llamadas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `llamadas` (
  `comunicacion_id` bigint(20) unsigned NOT NULL,
  `persona1_id` bigint(20) unsigned NOT NULL,
  `persona2_id` bigint(20) unsigned NOT NULL,
  `llamada` enum('Videollamada','Llamada') NOT NULL,
  `fecha_hora_inicio` datetime NOT NULL,
  `fecha_hora_fin` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`comunicacion_id`,`persona1_id`,`persona2_id`),
  KEY `llamadas_comunicacion_id_foreign` (`comunicacion_id`),
  KEY `llamadas_persona1_id_foreign` (`persona1_id`),
  KEY `llamadas_persona2_id_foreign` (`persona2_id`),
  CONSTRAINT `llamadas_comunicacion_id_foreign` FOREIGN KEY (`comunicacion_id`) REFERENCES `comunicaciones` (`id`) ON DELETE CASCADE,
  CONSTRAINT `llamadas_persona1_id_foreign` FOREIGN KEY (`persona1_id`) REFERENCES `comunicaciones` (`persona1_id`) ON DELETE CASCADE,
  CONSTRAINT `llamadas_persona2_id_foreign` FOREIGN KEY (`persona2_id`) REFERENCES `comunicaciones` (`persona2_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `llamadas`
--

LOCK TABLES `llamadas` WRITE;
/*!40000 ALTER TABLE `llamadas` DISABLE KEYS */;
INSERT INTO `llamadas` VALUES (1,1,2,'Videollamada','2024-09-20 00:53:10','2024-09-20 01:23:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,1,3,'Llamada','2024-09-20 00:53:10','2024-09-20 01:08:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,2,4,'Videollamada','2024-09-20 00:53:10','2024-09-20 01:38:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,3,4,'Llamada','2024-09-20 00:53:10','2024-09-20 01:03:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,4,5,'Videollamada','2024-09-20 00:53:10','2024-09-20 01:53:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,5,6,'Llamada','2024-09-20 00:53:10','2024-09-20 01:13:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,6,7,'Videollamada','2024-09-20 00:53:10','2024-09-20 01:28:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,7,8,'Llamada','2024-09-20 00:53:10','2024-09-20 01:05:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,8,9,'Videollamada','2024-09-20 00:53:10','2024-09-20 01:43:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,9,10,'Llamada','2024-09-20 00:53:10','2024-09-20 01:18:10','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `llamadas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mensajes`
--

DROP TABLE IF EXISTS `mensajes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mensajes` (
  `comunicacion_id` bigint(20) unsigned NOT NULL,
  `persona1_id` bigint(20) unsigned NOT NULL,
  `persona2_id` bigint(20) unsigned NOT NULL,
  `estado_id` bigint(20) unsigned NOT NULL,
  `contenido` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`comunicacion_id`,`persona1_id`,`persona2_id`),
  KEY `mensajes_comunnicacion_id_foreign` (`comunicacion_id`),
  KEY `mensajes_persona1_id_foreign` (`persona1_id`),
  KEY `mensajes_persona2_id_foreign` (`persona2_id`),
  KEY `mensajes_estado_id_foreign` (`estado_id`),
  CONSTRAINT `mensajes_comunicacion_id_foreign` FOREIGN KEY (`comunicacion_id`) REFERENCES `comunicaciones` (`id`) ON DELETE CASCADE,
  CONSTRAINT `mensajes_estado_id_foreign` FOREIGN KEY (`estado_id`) REFERENCES `estados` (`id`) ON DELETE CASCADE,
  CONSTRAINT `mensajes_persona1_id_foreign` FOREIGN KEY (`persona1_id`) REFERENCES `comunicaciones` (`persona1_id`) ON DELETE CASCADE,
  CONSTRAINT `mensajes_persona2_id_foreign` FOREIGN KEY (`persona2_id`) REFERENCES `comunicaciones` (`persona2_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mensajes`
--

LOCK TABLES `mensajes` WRITE;
/*!40000 ALTER TABLE `mensajes` DISABLE KEYS */;
INSERT INTO `mensajes` VALUES (1,1,2,1,'Hola, ¿cómo estás?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,2,3,2,'Recibí tu mensaje, gracias.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,3,4,3,'¿Podemos hablar más tarde?','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,4,1,1,'¡Hola de nuevo!','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,1,3,2,'Nos vemos mañana.','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `mensajes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificaciones`
--

DROP TABLE IF EXISTS `notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notificaciones` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `persona_id` bigint(20) unsigned NOT NULL,
  `tipo_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notificaciones_persona_id_foreign` (`persona_id`),
  KEY `notificaciones_tipo_id_foreign` (`tipo_id`),
  CONSTRAINT `notificaciones_persona_id_foreign` FOREIGN KEY (`persona_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `notificaciones_tipo_id_foreign` FOREIGN KEY (`tipo_id`) REFERENCES `tipo_de_notificaciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificaciones`
--

LOCK TABLES `notificaciones` WRITE;
/*!40000 ALTER TABLE `notificaciones` DISABLE KEYS */;
INSERT INTO `notificaciones` VALUES (1,1,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,2,2,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,3,3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,4,4,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,5,5,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `notificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `persona_grupos`
--

DROP TABLE IF EXISTS `persona_grupos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `persona_grupos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `persona_id` bigint(20) unsigned NOT NULL,
  `grupo_id` bigint(20) unsigned NOT NULL,
  `rol_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `persona_grupo_unique` (`persona_id`,`grupo_id`),
  KEY `persona_grupos_grupo_id_foreign` (`grupo_id`),
  KEY `persona_grupos_persona_id_foreign` (`persona_id`),
  KEY `persona_grupos_rol_id_foreign` (`rol_id`),
  CONSTRAINT `persona_grupos_grupo_id_foreign` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `persona_grupos_persona_id_foreign` FOREIGN KEY (`persona_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `persona_grupos_rol_id_foreign` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persona_grupos`
--

LOCK TABLES `persona_grupos` WRITE;
/*!40000 ALTER TABLE `persona_grupos` DISABLE KEYS */;
INSERT INTO `persona_grupos` VALUES (1,1,1,3,'2024-09-20 03:53:10','2024-09-20 18:41:02','2024-09-20 18:41:02'),(2,2,1,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,3,2,2,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,4,2,3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,5,3,3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,6,3,2,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,7,4,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,8,4,3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,9,5,2,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,10,5,3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(12,1,2,1,'2024-09-20 18:42:14','2024-09-20 18:42:14',NULL);
/*!40000 ALTER TABLE `persona_grupos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personas`
--

DROP TABLE IF EXISTS `personas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `personas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `apellido` varchar(255) DEFAULT NULL,
  `biografia` varchar(255) DEFAULT NULL,
  `foto` blob DEFAULT NULL,
  `publico` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `personas_user_id_foreign` (`user_id`),
  CONSTRAINT `personas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personas`
--

LOCK TABLES `personas` WRITE;
/*!40000 ALTER TABLE `personas` DISABLE KEYS */;
INSERT INTO `personas` VALUES (1,1,'Anna','Doe','Desarrolladora apasionada por la tecnología',NULL,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,2,'John','Smith','Especialista en bases de datos y optimización',NULL,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,3,'Maria','Garcia','Diseñadora gráfica con más de 10 años de experiencia',NULL,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,4,'Carlos','Lopez','Ingeniero de software especializado en backend',NULL,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,5,'Lucia','Gomez','Investigadora en inteligencia artificial y machine learning',NULL,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,6,'Pedro','Fernandez','Experto en ciberseguridad y auditoría de sistemas',NULL,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,7,'Laura','Martinez','Frontend developer, apasionada por las interfaces de usuario',NULL,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,8,'Jose','Perez','Administrador de sistemas con amplia experiencia en Linux',NULL,0,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,9,'Daniela','Ruiz','Consultora de negocios tecnológicos',NULL,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,10,'Esteban','Morales','Desarrollador móvil especializado en iOS y Android',NULL,1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `personas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `publicacion_medias`
--

DROP TABLE IF EXISTS `publicacion_medias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `publicacion_medias` (
  `media` varchar(255) NOT NULL,
  `publicacion_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`media`,`publicacion_id`),
  KEY `publicacion_Medias_publicacion_id_foreign` (`publicacion_id`),
  CONSTRAINT `publicacion_Medias_publicacion_id_foreign` FOREIGN KEY (`publicacion_id`) REFERENCES `publicaciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publicacion_medias`
--

LOCK TABLES `publicacion_medias` WRITE;
/*!40000 ALTER TABLE `publicacion_medias` DISABLE KEYS */;
INSERT INTO `publicacion_medias` VALUES ('https://example.com/images/argentinian_parrilla.jpg',5,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/asian_sushi.jpg',8,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/brownies.jpg',7,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/cesar_salad.jpg',4,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/guacamole_recipe.jpg',1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/guacamole.jpg',1,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/italian_pasta.jpg',9,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/restaurant_review.jpg',2,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/street_food_event.jpg',3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/street_food_vendor.jpg',3,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/vegan_burger.jpg',10,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/wine_pairing.jpg',6,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),('https://example.com/images/wine_selection.jpg',6,'2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `publicacion_medias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `publicaciones`
--

DROP TABLE IF EXISTS `publicaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `publicaciones` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `persona_id` bigint(20) unsigned NOT NULL,
  `contenido` text NOT NULL,
  `url` varchar(255) NOT NULL,
  `tipo` enum('Review','Receta','Evento') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `publicaciones_persona_id_foreign` (`persona_id`),
  CONSTRAINT `publicaciones_persona_id_foreign` FOREIGN KEY (`persona_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publicaciones`
--

LOCK TABLES `publicaciones` WRITE;
/*!40000 ALTER TABLE `publicaciones` DISABLE KEYS */;
INSERT INTO `publicaciones` VALUES (1,1,'Receta fácil de guacamole, perfecta para acompañar nachos o tacos.','https://example.com/receta-guacamole','Receta','2024-09-20 03:53:10','2024-09-20 06:53:18','2024-09-20 06:53:18'),(2,2,'Review del restaurante “El Buen Sabor”, la mejor comida casera en la ciudad.','https://example.com/review-el-buen-sabor','Review','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,3,'Evento de comida callejera en el centro, con las mejores food trucks de la región.','https://example.com/evento-food-trucks','Evento','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,4,'Receta de ensalada César clásica, fresca y deliciosa.','https://example.com/receta-ensalada-cesar','Receta','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,5,'Mi experiencia en el restaurante “La Parrilla Argentina”, el mejor asado que he probado.','https://example.com/review-la-parrilla-argentina','Review','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(6,6,'Evento de maridaje de vinos y quesos, una experiencia gourmet.','https://example.com/evento-maridaje-vinos','Evento','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(7,7,'Receta de brownies caseros, muy fáciles y rápidos de hacer.','https://example.com/receta-brownies','Receta','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(8,8,'El restaurante “Sabor de Oriente” ofrece los mejores platos de la cocina asiática.','https://example.com/review-sabor-de-oriente','Review','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(9,9,'Evento de cocina italiana en el parque central, aprende a hacer pasta fresca.','https://example.com/evento-cocina-italiana','Evento','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(10,10,'Receta de hamburguesa vegana, con ingredientes naturales y sabrosos.','https://example.com/receta-hamburguesa-vegana','Receta','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(11,1,'Mi visita al restaurante “Los Tacos de Oro”, un lugar excelente para comer tacos.','https://example.com/review-tacos-de-oro','Review','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(12,2,'Evento de degustación de postres, ¡ven y disfruta las mejores dulzuras!','https://example.com/evento-degustacion-postres','Evento','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(13,3,'Receta de pasta carbonara auténtica, simple y deliciosa.','https://example.com/receta-pasta-carbonara','Receta','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(14,4,'Review del restaurante “La Cava”, un lugar perfecto para los amantes del vino.','https://example.com/review-la-cava','Review','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(15,5,'Evento de cocina fusión: combina sabores asiáticos y latinoamericanos.','https://example.com/evento-cocina-fusion','Evento','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(16,6,'Receta de pollo al curry con arroz basmati, ideal para una cena exótica.','https://example.com/receta-pollo-curry','Receta','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(17,7,'Mi opinión sobre el restaurante “Los Sabores del Mar”, el mejor lugar para comer mariscos.','https://example.com/review-sabores-del-mar','Review','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(18,8,'Evento de brunch dominical, con las mejores opciones para disfrutar en familia.','https://example.com/evento-brunch','Evento','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(19,9,'Receta de cheesecake clásico, ideal para cualquier ocasión.','https://example.com/receta-cheesecake','Receta','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(20,10,'Review del restaurante “Fuego y Sal”, un lugar imperdible para los amantes de la carne.','https://example.com/review-fuego-y-sal','Review','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(21,6,'Eius assumenda ut quos in. Non quo consequatur omnis maxime. Eum vel doloremque excepturi et totam quibusdam sunt.\n\nInventore eos reiciendis minus id eum qui velit. Perspiciatis odit illum nobis provident rerum eligendi optio. Nihil modi voluptatibus impedit accusamus. Nemo nihil inventore ut magni temporibus.\n\nQuasi impedit sunt iusto omnis dolorem praesentium quae. Et recusandae est magni minus et provident eum. Iure aut et ea totam beatae. Consectetur ad est cumque. Omnis exercitationem autem porro et quos omnis natus.','https://hackett.com/dolorem-sapiente-soluta-cupiditate.html','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(22,7,'Consectetur rem quaerat voluptatem consequatur unde non. Ipsam voluptas ut aut non. Qui et sit atque corporis quos molestias.\n\nCum sequi ab ut exercitationem. Laborum assumenda rem cum praesentium nihil. Cumque qui nisi explicabo similique.\n\nCulpa nisi perspiciatis cumque eaque quia adipisci unde. Inventore consequuntur odio beatae libero. Atque ratione vitae harum cupiditate qui quis consectetur commodi.','https://schneider.info/eligendi-dolor-iusto-est-odio.html','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(23,8,'Doloribus aut asperiores veritatis nisi harum velit. Provident voluptas enim est sed eum voluptatem explicabo et. Distinctio ut dolorem est error.\n\nSint iusto dolorem quis ea pariatur quidem at. Quia fuga occaecati hic vitae sed veniam vel. Odit qui temporibus velit vel qui ab beatae. Qui repellendus quia sapiente eveniet quaerat atque.\n\nEst sunt eaque autem qui incidunt ut iusto. Beatae nemo possimus sint alias perferendis quia consequatur. Distinctio magni rem iure explicabo. Vitae corporis et reprehenderit quis id.','http://www.howe.com/pariatur-velit-temporibus-cupiditate-quibusdam-voluptatem-iusto','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(24,2,'Enim ut dicta dolorem impedit autem non fugit. Expedita provident labore voluptatem quos earum libero. Est dolore sed dignissimos non odio dolorem eius.\n\nEum est doloremque aut odit ratione non. Fugit tempora harum non voluptatem. Maxime corporis quia dolorem atque iste iusto id.\n\nQuibusdam nemo maiores non. Commodi debitis nemo odit quis vel sed ab. Modi quo nisi sit esse quo. Itaque reiciendis et blanditiis provident.','http://cartwright.biz/aliquid-aut-totam-nobis-commodi-possimus-omnis-culpa','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(25,3,'Aspernatur possimus vitae voluptatum animi consectetur non. Eos qui et aut tenetur adipisci similique ab voluptatem. Voluptate accusantium vel est et doloribus. Iste ut dignissimos esse.\n\nDoloremque quibusdam aliquam explicabo aut voluptatem sed ipsa. Quasi eveniet dolor dolorum et officiis. Sed iusto molestias ut praesentium alias fugiat accusantium. Eum voluptas sunt deserunt omnis fuga possimus.\n\nAsperiores recusandae sit minima consectetur et tempore. Temporibus iste molestiae numquam aut et voluptas placeat perferendis. Quae mollitia illum cupiditate ea distinctio occaecati et. Eaque illum assumenda est doloremque illo voluptatum qui.','https://www.stamm.com/perspiciatis-molestiae-possimus-voluptates-cumque-est','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(26,7,'Libero voluptatem optio nisi similique est veritatis reprehenderit. Est maiores atque voluptatum error voluptatibus. Possimus aut est et. Animi inventore est aut numquam.\n\nEnim quibusdam consectetur recusandae consectetur tempora qui dignissimos. Aut rerum dolores velit quidem quia qui. Officia tenetur nesciunt voluptas aut. Ut reiciendis eligendi adipisci explicabo et.\n\nSit rerum quisquam omnis qui. Doloremque animi quia accusamus commodi ipsa. Modi excepturi provident expedita.','http://www.hodkiewicz.com/','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(27,5,'Aut sunt et et recusandae molestiae laboriosam natus. Vero ut error nemo quasi voluptate dolores sit. Dolorem aut consequuntur asperiores ut in.\n\nRatione provident doloremque et sit. Totam eveniet maxime sapiente autem maxime est et. Quis ex est qui sequi magni ut quo. Blanditiis non velit est aut.\n\nUt accusantium necessitatibus est debitis sed dolore. Deserunt numquam odio non aliquam id mollitia et. Nemo quas minima ad veritatis quo ipsum.','http://friesen.com/sed-optio-sunt-voluptas-dolorem-tempora-rerum','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(28,5,'Harum nam architecto tempore et. Dolorum rerum enim natus sit omnis. Voluptates suscipit laudantium fugit adipisci est eum.\n\nFugiat quia aut et autem reprehenderit dolor nemo. Odio tempore autem consequatur possimus libero perspiciatis hic ea.\n\nAt ex recusandae delectus aut cumque voluptatem laborum. In quia velit consequuntur sed cumque placeat.','http://www.wisozk.com/','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(29,8,'Maxime incidunt vel soluta eaque. Eveniet qui quia voluptatem id atque placeat. Eius vel pariatur enim magni in. Qui itaque sed aperiam sit qui aut eos.\n\nExercitationem temporibus dicta dolor modi officia voluptatum. Incidunt dolores sequi aliquam quis. Voluptatem voluptatum et totam ratione rerum. Magnam eaque sit sit necessitatibus.\n\nAut impedit sint aliquid pariatur deserunt aut reprehenderit. Vel officia vitae ullam laborum. Laudantium et iste quidem.','http://lynch.com/illo-ducimus-quos-ab-laudantium-commodi-repellendus','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(30,8,'Aut molestiae delectus sit deleniti sit fuga voluptatum. Est non voluptatem odio est ut quaerat voluptatem. Nobis dolore non et et.\n\nTempora architecto est vel nihil magnam velit. Voluptatem error corrupti possimus officiis. Qui optio beatae animi expedita.\n\nUt qui iure molestias quis nihil temporibus quas eum. Delectus consequatur nobis assumenda quod fuga adipisci. Accusantium eaque doloribus modi est. Voluptas ut quis et reiciendis cum soluta ut quidem.','http://www.roob.org/','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(31,9,'Id in laudantium quia consequatur praesentium voluptas. Quidem omnis iure alias ad aut aut facere.\n\nEx unde occaecati magnam accusantium ea adipisci voluptas. Exercitationem harum ea nam ut sit et sed et. Voluptas quia voluptatem esse minus neque sed odio et. Cumque eligendi iusto pariatur.\n\nOdio omnis est rerum placeat ad quae. Necessitatibus sint et nam maiores tempora debitis placeat. Esse ea nobis culpa molestiae. Sequi et pariatur aut cupiditate nulla labore. Ab sit et ab assumenda molestias.','http://www.hauck.com/quia-itaque-corporis-quia-labore-ut-nobis-reprehenderit.html','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(32,6,'Sed debitis tempore rem velit rerum. Maiores in aut assumenda officiis veniam. Suscipit nihil nemo error beatae est laboriosam. Qui et perspiciatis voluptatem atque. Nam et consequatur dolores neque.\n\nEarum architecto laboriosam temporibus non in perferendis suscipit ea. Fugiat debitis sunt quia temporibus eaque voluptas repellendus. Ut itaque nihil unde pariatur ipsam.\n\nVoluptatem et consectetur sit nihil. Rerum voluptate est saepe. Possimus mollitia quos dolores in. Ut voluptate nemo cum non ut quaerat maiores.','http://www.johns.com/','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(33,1,'Sed optio iste est ut illum dolorem. Autem molestiae officia accusantium mollitia. Cum qui quaerat quis voluptatem in. Dolorem voluptatem nam cumque voluptatem aspernatur molestiae cupiditate.\n\nQui quis velit et ab in et. Aspernatur commodi et quod numquam. Error ea odit amet optio ipsa maiores. Aut minima voluptatem esse et.\n\nVoluptas ea est quo officiis possimus quia labore. Est et eum iusto voluptas fugit qui architecto. Maiores dignissimos voluptas voluptate dolorem.','http://adams.info/ad-dolor-natus-sunt-ut-neque-enim-modi.html','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(34,9,'Rerum voluptatibus animi aut ut autem nesciunt sint. Laboriosam quisquam voluptatem enim repudiandae vitae perspiciatis tempore. Porro voluptas facere consequatur ut. Est rem quibusdam quia. Facilis doloribus libero reiciendis eos nulla fugit tempora.\n\nSuscipit sint cupiditate saepe eos nulla. Ut enim fugiat aut sunt cum. Ut unde magnam dolorem eum aperiam impedit ut.\n\nFacilis rerum ea officia occaecati consequatur. Eum culpa eum non qui aut iste. Sit veritatis iure laudantium aut molestiae. Rerum ipsam provident cupiditate vitae error earum odio. Quis quia in et quibusdam distinctio.','http://dickens.com/pariatur-voluptatibus-veniam-voluptatem-ut-unde','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(35,8,'Minima est amet cumque voluptas. Quidem pariatur architecto dolores quam. At vitae quia molestiae a reprehenderit est eaque maxime. Aperiam non quo aperiam consectetur veritatis. Aut deserunt dolor corporis maiores similique.\n\nEst vitae ducimus et quidem et molestiae consequuntur. Fuga animi aut consequatur dolore quas. Corporis iure eos a eveniet. Ut ut maxime deleniti consectetur.\n\nEt aspernatur illo quia et qui. Qui eveniet incidunt dolores aspernatur. Itaque deleniti est sint dicta quidem aut velit voluptas.','http://www.lynch.com/at-sint-quas-sed-ea-distinctio-hic.html','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(36,10,'Quisquam dignissimos ut labore sed. Hic sunt est optio minima reiciendis. Dicta fugiat omnis voluptatem pariatur.\n\nEst quidem libero provident qui ut. Odio velit consequatur aut nihil laborum. Velit quia est vel sit.\n\nPossimus ducimus dolores natus aut cumque. Id veniam est consequuntur dolorem debitis ipsam in. Voluptas et et suscipit vitae rerum sequi odio. Qui reprehenderit est dicta qui consequatur dolores modi.','http://gutmann.com/dolor-in-facere-illum-molestias-consequatur-sit','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(37,1,'Qui aspernatur porro autem eius suscipit dolores. Tempora delectus molestias consequatur sint. Voluptatibus doloremque doloribus sit dolor eum vel sed.\n\nOfficia harum rerum aliquid sint est. Sunt aut aliquid occaecati repudiandae alias ex. Labore qui in magni eum sapiente.\n\nEt in veniam vero et consectetur. Maxime accusantium voluptates omnis fugiat est. Quos sequi at et impedit sed. Aut delectus dolore consequatur sed.','https://morissette.com/cum-porro-iste-qui-similique-quae-minus-molestias-magni.html','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(38,9,'Dolor iste harum voluptatum dolor dolores itaque. Veritatis voluptatem et ipsa quis. Et magnam et sint.\n\nRerum dolor vero ipsa cupiditate corporis dolorum quasi. Dolore placeat ratione impedit voluptatem perferendis voluptas. Quo eos voluptates id voluptatem. Sunt voluptatibus autem nemo a voluptas ea omnis.\n\nDolor sit dolor quo praesentium. Et omnis quia veniam impedit quam earum reiciendis. Ea quia eaque doloribus in placeat.','http://marquardt.net/laboriosam-animi-sit-accusantium-ut','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(39,6,'Qui et voluptas cupiditate fugit architecto debitis. Placeat exercitationem omnis laudantium voluptate neque. Earum aut est sed tempore. Aut doloremque ipsum in quo incidunt qui.\n\nQuos ut totam reiciendis ipsam placeat et. Quam esse ex quam omnis. Quaerat pariatur soluta ratione eum minima qui minima. Occaecati qui assumenda nulla dolor recusandae occaecati.\n\nAnimi soluta praesentium minus eveniet. Et labore deserunt quas numquam impedit dolore. Aut eum rerum qui commodi quis aspernatur vel. Vitae ipsam quasi dolor.','http://www.yost.com/numquam-voluptas-ducimus-voluptas-est-tempore-quibusdam-quibusdam.html','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(40,9,'Eum voluptates et debitis distinctio blanditiis autem adipisci. Inventore qui alias exercitationem ad nemo. Eos aut eveniet nostrum at alias et aspernatur.\n\nQuis quae iste voluptatem iste qui. Libero blanditiis qui est praesentium. Explicabo quidem voluptatum reprehenderit veritatis possimus quo voluptas.\n\nUt corrupti aut voluptatum molestiae et laborum. Et corporis non earum ut doloribus aspernatur. Recusandae temporibus nihil et magni laboriosam.','https://borer.com/id-quas-consequuntur-ipsum-dolores.html','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(41,6,'Eius assumenda ut quos in. Non quo consequatur omnis maxime. Eum vel doloremque excepturi et totam quibusdam sunt.\n\nInventore eos reiciendis minus id eum qui velit. Perspiciatis odit illum nobis provident rerum eligendi optio. Nihil modi voluptatibus impedit accusamus. Nemo nihil inventore ut magni temporibus.\n\nQuasi impedit sunt iusto omnis dolorem praesentium quae. Et recusandae est magni minus et provident eum. Iure aut et ea totam beatae. Consectetur ad est cumque. Omnis exercitationem autem porro et quos omnis natus.','https://hackett.com/dolorem-sapiente-soluta-cupiditate.html','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(42,7,'Consectetur rem quaerat voluptatem consequatur unde non. Ipsam voluptas ut aut non. Qui et sit atque corporis quos molestias.\n\nCum sequi ab ut exercitationem. Laborum assumenda rem cum praesentium nihil. Cumque qui nisi explicabo similique.\n\nCulpa nisi perspiciatis cumque eaque quia adipisci unde. Inventore consequuntur odio beatae libero. Atque ratione vitae harum cupiditate qui quis consectetur commodi.','https://schneider.info/eligendi-dolor-iusto-est-odio.html','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(43,8,'Doloribus aut asperiores veritatis nisi harum velit. Provident voluptas enim est sed eum voluptatem explicabo et. Distinctio ut dolorem est error.\n\nSint iusto dolorem quis ea pariatur quidem at. Quia fuga occaecati hic vitae sed veniam vel. Odit qui temporibus velit vel qui ab beatae. Qui repellendus quia sapiente eveniet quaerat atque.\n\nEst sunt eaque autem qui incidunt ut iusto. Beatae nemo possimus sint alias perferendis quia consequatur. Distinctio magni rem iure explicabo. Vitae corporis et reprehenderit quis id.','http://www.howe.com/pariatur-velit-temporibus-cupiditate-quibusdam-voluptatem-iusto','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(44,2,'Enim ut dicta dolorem impedit autem non fugit. Expedita provident labore voluptatem quos earum libero. Est dolore sed dignissimos non odio dolorem eius.\n\nEum est doloremque aut odit ratione non. Fugit tempora harum non voluptatem. Maxime corporis quia dolorem atque iste iusto id.\n\nQuibusdam nemo maiores non. Commodi debitis nemo odit quis vel sed ab. Modi quo nisi sit esse quo. Itaque reiciendis et blanditiis provident.','http://cartwright.biz/aliquid-aut-totam-nobis-commodi-possimus-omnis-culpa','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(45,3,'Aspernatur possimus vitae voluptatum animi consectetur non. Eos qui et aut tenetur adipisci similique ab voluptatem. Voluptate accusantium vel est et doloribus. Iste ut dignissimos esse.\n\nDoloremque quibusdam aliquam explicabo aut voluptatem sed ipsa. Quasi eveniet dolor dolorum et officiis. Sed iusto molestias ut praesentium alias fugiat accusantium. Eum voluptas sunt deserunt omnis fuga possimus.\n\nAsperiores recusandae sit minima consectetur et tempore. Temporibus iste molestiae numquam aut et voluptas placeat perferendis. Quae mollitia illum cupiditate ea distinctio occaecati et. Eaque illum assumenda est doloremque illo voluptatum qui.','https://www.stamm.com/perspiciatis-molestiae-possimus-voluptates-cumque-est','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(46,7,'Libero voluptatem optio nisi similique est veritatis reprehenderit. Est maiores atque voluptatum error voluptatibus. Possimus aut est et. Animi inventore est aut numquam.\n\nEnim quibusdam consectetur recusandae consectetur tempora qui dignissimos. Aut rerum dolores velit quidem quia qui. Officia tenetur nesciunt voluptas aut. Ut reiciendis eligendi adipisci explicabo et.\n\nSit rerum quisquam omnis qui. Doloremque animi quia accusamus commodi ipsa. Modi excepturi provident expedita.','http://www.hodkiewicz.com/','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(47,5,'Aut sunt et et recusandae molestiae laboriosam natus. Vero ut error nemo quasi voluptate dolores sit. Dolorem aut consequuntur asperiores ut in.\n\nRatione provident doloremque et sit. Totam eveniet maxime sapiente autem maxime est et. Quis ex est qui sequi magni ut quo. Blanditiis non velit est aut.\n\nUt accusantium necessitatibus est debitis sed dolore. Deserunt numquam odio non aliquam id mollitia et. Nemo quas minima ad veritatis quo ipsum.','http://friesen.com/sed-optio-sunt-voluptas-dolorem-tempora-rerum','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(48,5,'Harum nam architecto tempore et. Dolorum rerum enim natus sit omnis. Voluptates suscipit laudantium fugit adipisci est eum.\n\nFugiat quia aut et autem reprehenderit dolor nemo. Odio tempore autem consequatur possimus libero perspiciatis hic ea.\n\nAt ex recusandae delectus aut cumque voluptatem laborum. In quia velit consequuntur sed cumque placeat.','http://www.wisozk.com/','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(49,8,'Maxime incidunt vel soluta eaque. Eveniet qui quia voluptatem id atque placeat. Eius vel pariatur enim magni in. Qui itaque sed aperiam sit qui aut eos.\n\nExercitationem temporibus dicta dolor modi officia voluptatum. Incidunt dolores sequi aliquam quis. Voluptatem voluptatum et totam ratione rerum. Magnam eaque sit sit necessitatibus.\n\nAut impedit sint aliquid pariatur deserunt aut reprehenderit. Vel officia vitae ullam laborum. Laudantium et iste quidem.','http://lynch.com/illo-ducimus-quos-ab-laudantium-commodi-repellendus','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(50,8,'Aut molestiae delectus sit deleniti sit fuga voluptatum. Est non voluptatem odio est ut quaerat voluptatem. Nobis dolore non et et.\n\nTempora architecto est vel nihil magnam velit. Voluptatem error corrupti possimus officiis. Qui optio beatae animi expedita.\n\nUt qui iure molestias quis nihil temporibus quas eum. Delectus consequatur nobis assumenda quod fuga adipisci. Accusantium eaque doloribus modi est. Voluptas ut quis et reiciendis cum soluta ut quidem.','http://www.roob.org/','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(51,9,'Id in laudantium quia consequatur praesentium voluptas. Quidem omnis iure alias ad aut aut facere.\n\nEx unde occaecati magnam accusantium ea adipisci voluptas. Exercitationem harum ea nam ut sit et sed et. Voluptas quia voluptatem esse minus neque sed odio et. Cumque eligendi iusto pariatur.\n\nOdio omnis est rerum placeat ad quae. Necessitatibus sint et nam maiores tempora debitis placeat. Esse ea nobis culpa molestiae. Sequi et pariatur aut cupiditate nulla labore. Ab sit et ab assumenda molestias.','http://www.hauck.com/quia-itaque-corporis-quia-labore-ut-nobis-reprehenderit.html','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(52,6,'Sed debitis tempore rem velit rerum. Maiores in aut assumenda officiis veniam. Suscipit nihil nemo error beatae est laboriosam. Qui et perspiciatis voluptatem atque. Nam et consequatur dolores neque.\n\nEarum architecto laboriosam temporibus non in perferendis suscipit ea. Fugiat debitis sunt quia temporibus eaque voluptas repellendus. Ut itaque nihil unde pariatur ipsam.\n\nVoluptatem et consectetur sit nihil. Rerum voluptate est saepe. Possimus mollitia quos dolores in. Ut voluptate nemo cum non ut quaerat maiores.','http://www.johns.com/','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(53,1,'Sed optio iste est ut illum dolorem. Autem molestiae officia accusantium mollitia. Cum qui quaerat quis voluptatem in. Dolorem voluptatem nam cumque voluptatem aspernatur molestiae cupiditate.\n\nQui quis velit et ab in et. Aspernatur commodi et quod numquam. Error ea odit amet optio ipsa maiores. Aut minima voluptatem esse et.\n\nVoluptas ea est quo officiis possimus quia labore. Est et eum iusto voluptas fugit qui architecto. Maiores dignissimos voluptas voluptate dolorem.','http://adams.info/ad-dolor-natus-sunt-ut-neque-enim-modi.html','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(54,9,'Rerum voluptatibus animi aut ut autem nesciunt sint. Laboriosam quisquam voluptatem enim repudiandae vitae perspiciatis tempore. Porro voluptas facere consequatur ut. Est rem quibusdam quia. Facilis doloribus libero reiciendis eos nulla fugit tempora.\n\nSuscipit sint cupiditate saepe eos nulla. Ut enim fugiat aut sunt cum. Ut unde magnam dolorem eum aperiam impedit ut.\n\nFacilis rerum ea officia occaecati consequatur. Eum culpa eum non qui aut iste. Sit veritatis iure laudantium aut molestiae. Rerum ipsam provident cupiditate vitae error earum odio. Quis quia in et quibusdam distinctio.','http://dickens.com/pariatur-voluptatibus-veniam-voluptatem-ut-unde','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(55,8,'Minima est amet cumque voluptas. Quidem pariatur architecto dolores quam. At vitae quia molestiae a reprehenderit est eaque maxime. Aperiam non quo aperiam consectetur veritatis. Aut deserunt dolor corporis maiores similique.\n\nEst vitae ducimus et quidem et molestiae consequuntur. Fuga animi aut consequatur dolore quas. Corporis iure eos a eveniet. Ut ut maxime deleniti consectetur.\n\nEt aspernatur illo quia et qui. Qui eveniet incidunt dolores aspernatur. Itaque deleniti est sint dicta quidem aut velit voluptas.','http://www.lynch.com/at-sint-quas-sed-ea-distinctio-hic.html','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(56,10,'Quisquam dignissimos ut labore sed. Hic sunt est optio minima reiciendis. Dicta fugiat omnis voluptatem pariatur.\n\nEst quidem libero provident qui ut. Odio velit consequatur aut nihil laborum. Velit quia est vel sit.\n\nPossimus ducimus dolores natus aut cumque. Id veniam est consequuntur dolorem debitis ipsam in. Voluptas et et suscipit vitae rerum sequi odio. Qui reprehenderit est dicta qui consequatur dolores modi.','http://gutmann.com/dolor-in-facere-illum-molestias-consequatur-sit','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(57,1,'Qui aspernatur porro autem eius suscipit dolores. Tempora delectus molestias consequatur sint. Voluptatibus doloremque doloribus sit dolor eum vel sed.\n\nOfficia harum rerum aliquid sint est. Sunt aut aliquid occaecati repudiandae alias ex. Labore qui in magni eum sapiente.\n\nEt in veniam vero et consectetur. Maxime accusantium voluptates omnis fugiat est. Quos sequi at et impedit sed. Aut delectus dolore consequatur sed.','https://morissette.com/cum-porro-iste-qui-similique-quae-minus-molestias-magni.html','Review','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(58,9,'Dolor iste harum voluptatum dolor dolores itaque. Veritatis voluptatem et ipsa quis. Et magnam et sint.\n\nRerum dolor vero ipsa cupiditate corporis dolorum quasi. Dolore placeat ratione impedit voluptatem perferendis voluptas. Quo eos voluptates id voluptatem. Sunt voluptatibus autem nemo a voluptas ea omnis.\n\nDolor sit dolor quo praesentium. Et omnis quia veniam impedit quam earum reiciendis. Ea quia eaque doloribus in placeat.','http://marquardt.net/laboriosam-animi-sit-accusantium-ut','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(59,6,'Qui et voluptas cupiditate fugit architecto debitis. Placeat exercitationem omnis laudantium voluptate neque. Earum aut est sed tempore. Aut doloremque ipsum in quo incidunt qui.\n\nQuos ut totam reiciendis ipsam placeat et. Quam esse ex quam omnis. Quaerat pariatur soluta ratione eum minima qui minima. Occaecati qui assumenda nulla dolor recusandae occaecati.\n\nAnimi soluta praesentium minus eveniet. Et labore deserunt quas numquam impedit dolore. Aut eum rerum qui commodi quis aspernatur vel. Vitae ipsam quasi dolor.','http://www.yost.com/numquam-voluptas-ducimus-voluptas-est-tempore-quibusdam-quibusdam.html','Evento','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(60,9,'Eum voluptates et debitis distinctio blanditiis autem adipisci. Inventore qui alias exercitationem ad nemo. Eos aut eveniet nostrum at alias et aspernatur.\n\nQuis quae iste voluptatem iste qui. Libero blanditiis qui est praesentium. Explicabo quidem voluptatum reprehenderit veritatis possimus quo voluptas.\n\nUt corrupti aut voluptatum molestiae et laborum. Et corporis non earum ut doloribus aspernatur. Recusandae temporibus nihil et magni laboriosam.','https://borer.com/id-quas-consequuntur-ipsum-dolores.html','Receta','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(61,2,'prueba','prueba.com','Review','2024-09-20 06:53:18','2024-09-20 06:53:18',NULL),(62,1,'Este es un evento de prueba','prueba.com','Evento','2024-09-20 06:53:18','2024-09-20 06:53:18',NULL);
/*!40000 ALTER TABLE `publicaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reviews` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `publicacion_id` bigint(20) unsigned NOT NULL,
  `estrellas` tinyint(1) NOT NULL CHECK (`estrellas` between 1 and 5),
  `ubicacion` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `publicacion_id` (`publicacion_id`),
  KEY `reviews_publicacion_id_foreign` (`publicacion_id`),
  CONSTRAINT `reviews_publicacion_id_foreign` FOREIGN KEY (`publicacion_id`) REFERENCES `publicaciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,2,4,'Restaurante El Gourmet, Ciudad de México','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,5,5,'Asador La Parrilla, Buenos Aires','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,8,3,'Sushi House, Tokio','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,10,4,'Vegan Delights, Los Ángeles','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,21,1,'Loweborough','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(6,22,3,'Lake Laurinefort','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(7,30,3,'Vernieland','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(8,34,1,'West Brandoborough','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(9,37,3,'New Lonzobury','2024-09-20 06:53:15','2024-09-20 06:53:15',NULL),(10,61,5,'casa','2024-09-20 06:53:18','2024-09-20 06:53:18',NULL);
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `rol` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Administrador','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,'Moderador','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,'Miembro','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_de_notificaciones`
--

DROP TABLE IF EXISTS `tipo_de_notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tipo_de_notificaciones` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tipo` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_de_notificaciones`
--

LOCK TABLES `tipo_de_notificaciones` WRITE;
/*!40000 ALTER TABLE `tipo_de_notificaciones` DISABLE KEYS */;
INSERT INTO `tipo_de_notificaciones` VALUES (1,'Mensaje','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(2,'Comentario','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(3,'Me gusta','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(4,'Mención','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL),(5,'Evento','2024-09-20 03:53:10','2024-09-20 03:53:10',NULL);
/*!40000 ALTER TABLE `tipo_de_notificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Anna Doe','anna@example.com','2024-09-20 03:53:10','hashedpassword1','token123','2024-09-20 03:53:10','2024-09-20 03:53:10'),(2,'John Smith','john@example.com',NULL,'hashedpassword2',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10'),(3,'Maria Garcia','maria@example.com','2024-09-20 03:53:10','hashedpassword3','token456','2024-09-20 03:53:10','2024-09-20 03:53:10'),(4,'Carlos Lopez','carlos@example.com',NULL,'hashedpassword4','token789','2024-09-20 03:53:10','2024-09-20 03:53:10'),(5,'Lucia Gomez','lucia@example.com','2024-09-20 03:53:10','hashedpassword5',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10'),(6,'Pedro Fernandez','pedro@example.com','2024-09-20 03:53:10','hashedpassword6','tokenABC','2024-09-20 03:53:10','2024-09-20 03:53:10'),(7,'Laura Martinez','laura@example.com',NULL,'hashedpassword7','tokenDEF','2024-09-20 03:53:10','2024-09-20 03:53:10'),(8,'Jose Perez','jose@example.com','2024-09-20 03:53:10','hashedpassword8',NULL,'2024-09-20 03:53:10','2024-09-20 03:53:10'),(9,'Daniela Ruiz','daniela@example.com','2024-09-20 03:53:10','hashedpassword9','tokenGHI','2024-09-20 03:53:10','2024-09-20 03:53:10'),(10,'Esteban Morales','esteban@example.com',NULL,'hashedpassword10','tokenJKL','2024-09-20 03:53:10','2024-09-20 03:53:10');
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

-- Dump completed on 2024-09-25 17:18:26
