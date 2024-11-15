-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: pineatdb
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_users`
--

LOCK TABLES `admin_users` WRITE;
/*!40000 ALTER TABLE `admin_users` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comentarios`
--

LOCK TABLES `comentarios` WRITE;
/*!40000 ALTER TABLE `comentarios` DISABLE KEYS */;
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
  KEY `comunicaciones_personas_foreign` (`persona1_id`,`persona2_id`),
  CONSTRAINT `comunicaciones_personas_foreign` FOREIGN KEY (`persona1_id`, `persona2_id`) REFERENCES `es_amigo_de` (`persona1_id`, `persona2_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunicaciones`
--

LOCK TABLES `comunicaciones` WRITE;
/*!40000 ALTER TABLE `comunicaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `comunicaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `es_amigo_de`
--

DROP TABLE IF EXISTS `es_amigo_de`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `es_amigo_de` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `persona1_id` bigint(20) unsigned NOT NULL,
  `persona2_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `persona_ids_unique` (`persona1_id`,`persona2_id`),
  KEY `es_amigo_de_persona2_id_foreign` (`persona2_id`),
  CONSTRAINT `es_amigo_de_persona1_id_foreign` FOREIGN KEY (`persona1_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `es_amigo_de_persona2_id_foreign` FOREIGN KEY (`persona2_id`) REFERENCES `personas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `es_amigo_de`
--

LOCK TABLES `es_amigo_de` WRITE;
/*!40000 ALTER TABLE `es_amigo_de` DISABLE KEYS */;
INSERT INTO `es_amigo_de` VALUES (1,1,10,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(2,1,11,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(3,1,9,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(4,10,7,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL);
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estados`
--

LOCK TABLES `estados` WRITE;
/*!40000 ALTER TABLE `estados` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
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
  `biografia` varchar(500) DEFAULT NULL,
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
INSERT INTO `grupos` VALUES (1,'Amantes del Chocolate','Un grupo para todos los que disfrutan del chocolate en todas sus formas.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(2,'Cocina Vegana','Recetas y consejos para una alimentación basada en plantas.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(3,'Foodies del Mundo','Explora las delicias culinarias de diferentes culturas y países.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(4,'Eventos Gastronómicos','Entérate de los mejores eventos de comida en tu ciudad.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(5,'Recetas Rápidas','Recetas sencillas y rápidas para aquellos con poco tiempo.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(6,'Café y Pastelería','Todo sobre café y deliciosas opciones de pastelería.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(7,'Cocina Internacional','Descubre y comparte recetas de todo el mundo.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(8,'Maridaje de Vinos y Comida','Tips y recetas para combinar vinos con la comida.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(9,'Amigos del Asado','Para los entusiastas de la parrilla y los asados.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL),(10,'Gastronomía Molecular','Experimenta con técnicas y recetas de la cocina molecular.',NULL,'2024-11-14 19:44:54','2024-11-14 19:44:54',NULL);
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interactuan`
--

LOCK TABLES `interactuan` WRITE;
/*!40000 ALTER TABLE `interactuan` DISABLE KEYS */;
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
  CONSTRAINT `llamadas_comunicacion_personas_foreign` FOREIGN KEY (`comunicacion_id`, `persona1_id`, `persona2_id`) REFERENCES `comunicaciones` (`id`, `persona1_id`, `persona2_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `llamadas`
--

LOCK TABLES `llamadas` WRITE;
/*!40000 ALTER TABLE `llamadas` DISABLE KEYS */;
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
  KEY `mensajes_estado_id_foreign` (`estado_id`),
  CONSTRAINT `mensajes_comunicacion_personas_foreign` FOREIGN KEY (`comunicacion_id`, `persona1_id`, `persona2_id`) REFERENCES `comunicaciones` (`id`, `persona1_id`, `persona2_id`) ON DELETE CASCADE,
  CONSTRAINT `mensajes_estado_id_foreign` FOREIGN KEY (`estado_id`) REFERENCES `estados` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mensajes`
--

LOCK TABLES `mensajes` WRITE;
/*!40000 ALTER TABLE `mensajes` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_resets_table',1),(3,'2016_06_01_000001_create_oauth_auth_codes_table',1),(4,'2016_06_01_000002_create_oauth_access_tokens_table',1),(5,'2016_06_01_000003_create_oauth_refresh_tokens_table',1),(6,'2016_06_01_000004_create_oauth_clients_table',1),(7,'2016_06_01_000005_create_oauth_personal_access_clients_table',1),(8,'2019_08_19_000000_create_failed_jobs_table',1),(9,'2019_12_14_000001_create_personal_access_tokens_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oauth_access_tokens`
--

DROP TABLE IF EXISTS `oauth_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `client_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_access_tokens_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oauth_access_tokens`
--

LOCK TABLES `oauth_access_tokens` WRITE;
/*!40000 ALTER TABLE `oauth_access_tokens` DISABLE KEYS */;
INSERT INTO `oauth_access_tokens` VALUES ('02980bd1db66ccf1a00d35015d8f2b18712878f89f94fba852504389219d625c3fdd9a394dcd6a9c',23,101,NULL,'[]',0,'2024-11-14 22:49:52','2024-11-14 22:49:52','2025-11-14 19:49:52');
/*!40000 ALTER TABLE `oauth_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oauth_auth_codes`
--

DROP TABLE IF EXISTS `oauth_auth_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `client_id` bigint(20) unsigned NOT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_auth_codes_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oauth_auth_codes`
--

LOCK TABLES `oauth_auth_codes` WRITE;
/*!40000 ALTER TABLE `oauth_auth_codes` DISABLE KEYS */;
/*!40000 ALTER TABLE `oauth_auth_codes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oauth_clients`
--

DROP TABLE IF EXISTS `oauth_clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oauth_clients` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `secret` varchar(100) DEFAULT NULL,
  `provider` varchar(255) DEFAULT NULL,
  `redirect` text NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_clients_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oauth_clients`
--

LOCK TABLES `oauth_clients` WRITE;
/*!40000 ALTER TABLE `oauth_clients` DISABLE KEYS */;
INSERT INTO `oauth_clients` VALUES (100,NULL,'Tests','wsBa0mp4jwSTYssUGHX5xoqD9IC0X95Gfpg0w3uY','users','http://localhost',0,1,0,'2024-11-14 22:43:34','2024-11-14 22:43:34'),(101,NULL,'prueba','wEsEQAZZyaURU2ohbRveH6SWS7sloIOQ1ORcuy2s','users','http://localhost',0,1,0,'2024-11-14 22:49:17','2024-11-14 22:49:17');
/*!40000 ALTER TABLE `oauth_clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oauth_personal_access_clients`
--

DROP TABLE IF EXISTS `oauth_personal_access_clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `client_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oauth_personal_access_clients`
--

LOCK TABLES `oauth_personal_access_clients` WRITE;
/*!40000 ALTER TABLE `oauth_personal_access_clients` DISABLE KEYS */;
/*!40000 ALTER TABLE `oauth_personal_access_clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oauth_refresh_tokens`
--

DROP TABLE IF EXISTS `oauth_refresh_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) NOT NULL,
  `access_token_id` varchar(100) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oauth_refresh_tokens`
--

LOCK TABLES `oauth_refresh_tokens` WRITE;
/*!40000 ALTER TABLE `oauth_refresh_tokens` DISABLE KEYS */;
INSERT INTO `oauth_refresh_tokens` VALUES ('c82795926a30b4fa3f0dbbe074bd7209cad4c843ced68f81f7ddee8787dcb449c68cd24363875028','02980bd1db66ccf1a00d35015d8f2b18712878f89f94fba852504389219d625c3fdd9a394dcd6a9c',0,'2025-11-14 19:49:52');
/*!40000 ALTER TABLE `oauth_refresh_tokens` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persona_grupos`
--

LOCK TABLES `persona_grupos` WRITE;
/*!40000 ALTER TABLE `persona_grupos` DISABLE KEYS */;
INSERT INTO `persona_grupos` VALUES (14,1,1,3,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(15,2,1,1,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(16,3,2,2,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(17,4,2,3,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(18,5,3,3,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(19,6,3,2,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(20,7,4,1,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(21,8,4,3,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(22,9,5,2,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(23,10,5,3,'2024-11-14 19:45:07','2024-11-14 19:45:07',NULL),(24,11,1,3,'2024-11-14 19:45:09','2024-11-14 19:45:09',NULL),(25,11,2,1,'2024-11-14 19:45:09','2024-11-14 19:45:09',NULL),(26,11,3,2,'2024-11-14 19:45:09','2024-11-14 19:45:09',NULL),(27,23,1,3,'2024-11-14 22:18:04','2024-11-14 22:18:04',NULL),(28,23,2,1,'2024-11-14 22:18:04','2024-11-14 22:18:04',NULL),(29,23,3,2,'2024-11-14 22:18:04','2024-11-14 22:18:04',NULL);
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
  `foto` varchar(255) DEFAULT NULL,
  `publico` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `personas_user_id_foreign` (`user_id`),
  CONSTRAINT `personas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personas`
--

LOCK TABLES `personas` WRITE;
/*!40000 ALTER TABLE `personas` DISABLE KEYS */;
INSERT INTO `personas` VALUES (1,1,'Mallie','Harvey',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(2,2,'Haskell','Windler',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(3,3,'Clara','Dare',NULL,NULL,1,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(4,4,'Demario','Kshlerin',NULL,NULL,1,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(5,5,'Lennie','Crona',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(6,6,'Jeramie','Ullrich',NULL,NULL,1,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(7,7,'Santiago','Terry',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(8,8,'Obie','Friesen',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(9,9,'Terrell','Boehm',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(10,10,'Terrance','Hoppe',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(11,11,'usuario','Nicolas',NULL,NULL,0,'2024-11-14 22:43:34','2024-11-14 22:43:34',NULL),(22,22,'Gonzalo',NULL,NULL,NULL,0,'2024-11-14 22:46:43','2024-11-14 22:46:43',NULL),(23,23,'Engoso','Gaite','Dinosaurios..','pYhnxpTj4XJ1q922XGeX7RmuX593fky3vQNz02wQbwZ0Soc6kZ.jpg',1,'2024-11-14 22:48:00','2024-11-15 00:00:24',NULL);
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
  `grupo_id` bigint(20) unsigned DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `contenido` text NOT NULL,
  `archivo` varchar(255) NOT NULL,
  `tipo` enum('Review','Receta','Evento') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `publicaciones_persona_id_foreign` (`persona_id`),
  KEY `publicaciones_grupo_id_foreign` (`grupo_id`),
  CONSTRAINT `publicaciones_grupo_id_foreign` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`),
  CONSTRAINT `publicaciones_persona_id_foreign` FOREIGN KEY (`persona_id`) REFERENCES `personas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publicaciones`
--

LOCK TABLES `publicaciones` WRITE;
/*!40000 ALTER TABLE `publicaciones` DISABLE KEYS */;
INSERT INTO `publicaciones` VALUES (1,1,NULL,'Engoso y yo','please','prueba.jpg','Receta','2024-11-14 19:44:22',NULL,NULL),(2,1,NULL,'Selfie en el laboratorio','Martin Martinez es un desubicado jajaja','prueba2.jpg','Receta','2024-11-14 19:44:22',NULL,NULL),(3,2,NULL,'y estos de soporte?','quien los invitó','prueba3.jpg','Receta','2024-11-14 19:44:22',NULL,NULL),(4,1,NULL,'rabas','altas rabas mi ñero','prueba4.jpg','Receta','2024-11-14 19:44:22',NULL,NULL),(5,1,NULL,'WAIT','deidonloveyoulikeilobu','prueba5.mp4','Receta','2024-11-14 19:44:22',NULL,NULL),(6,11,NULL,'GURISES VIERON ESTO','igual era de esperarse','prueba6.png','Receta','2024-11-14 19:44:22',NULL,NULL),(7,11,NULL,'Ayuda mi gato tiene la panza pelada','Le hicieron una ecografía hace como 2 meses y todavía sigue pelado que hago?','prueba7.jpg','Receta','2024-11-14 19:44:22',NULL,NULL),(8,11,NULL,'opinion de los tomates villeros?','yo no me los banco','prueba8.png','Receta','2024-11-14 19:44:22',NULL,NULL),(9,11,NULL,'ESTAMOS CON LOS PIBES EN MIAMI','gracias joaco por tanto','prueba9.mp4','Receta','2024-11-14 19:44:22',NULL,NULL),(10,1,NULL,'Engoso y yo','please','prueba.jpg','Receta','2024-11-14 19:45:09',NULL,NULL),(11,1,NULL,'Selfie en el laboratorio','Martin Martinez es un desubicado jajaja','prueba2.jpg','Receta','2024-11-14 19:45:09',NULL,NULL),(12,2,NULL,'y estos de soporte?','quien los invitó','prueba3.jpg','Receta','2024-11-14 19:45:09',NULL,NULL),(13,1,NULL,'rabas','altas rabas mi ñero','prueba4.jpg','Receta','2024-11-14 19:45:09',NULL,NULL),(14,1,NULL,'WAIT','deidonloveyoulikeilobu','prueba5.mp4','Receta','2024-11-14 19:45:09',NULL,NULL),(15,11,NULL,'GURISES VIERON ESTO','igual era de esperarse','prueba6.png','Receta','2024-11-14 19:45:09',NULL,NULL),(16,11,NULL,'Ayuda mi gato tiene la panza pelada','Le hicieron una ecografía hace como 2 meses y todavía sigue pelado que hago?','prueba7.jpg','Receta','2024-11-14 19:45:09',NULL,NULL),(17,11,NULL,'opinion de los tomates villeros?','yo no me los banco','prueba8.png','Receta','2024-11-14 19:45:09',NULL,NULL),(18,11,NULL,'ESTAMOS CON LOS PIBES EN MIAMI','gracias joaco por tanto','prueba9.mp4','Receta','2024-11-14 19:45:09',NULL,NULL),(19,23,NULL,'que es esto','dinosaurio?','7kxr766eLkBRhdBLsjlCEKrtorA2uY3cZLwqq9venfhCmKLgdF.png','Receta','2024-11-15 00:11:50','2024-11-15 00:11:50',NULL);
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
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
INSERT INTO `roles` VALUES (1,'Administrador','2024-11-14 19:45:04','2024-11-14 19:45:04',NULL),(2,'Moderador','2024-11-14 19:45:04','2024-11-14 19:45:04',NULL),(3,'Miembro','2024-11-14 19:45:04','2024-11-14 19:45:04',NULL);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Mallie','cassin.buford@example.org','2024-11-14 22:43:33','$2y$10$KokIurX9O1GVvy8lUP8k9Oo4oilkFg7hfR9vwuaxwxyVY.sMBdpgq','7OnbZvPrgI','2024-11-14 22:43:33','2024-11-14 22:43:33'),(2,'Haskell','noconner@example.net','2024-11-14 22:43:33','$2y$10$.XTcccF50Xe88/um2ZDCke0I/v1QOWrZYIxXdXvr290YR7.wtNL96','CKpaveBmlo','2024-11-14 22:43:34','2024-11-14 22:43:34'),(3,'Clara','mcglynn.stan@example.org','2024-11-14 22:43:33','$2y$10$fnUEaflPtPArAvaYFPcXfOH4VVVCM/P7JjaYe4VDDxChIMRN3gIuO','PfK7RF4GVk','2024-11-14 22:43:34','2024-11-14 22:43:34'),(4,'Demario','hudson.kattie@example.org','2024-11-14 22:43:33','$2y$10$bvvFKw5cXfbynSMLSGP00O10hoMFOL3iZYfrS2uJbHsYVrJBx.NoW','V4SBmKhMgv','2024-11-14 22:43:34','2024-11-14 22:43:34'),(5,'Lennie','johnathan.doyle@example.net','2024-11-14 22:43:33','$2y$10$d7ERLT9j2KbL9D2WBKP0FO.ONM5WNFR3ij28JspHrRDlQNkgu83DC','BFIVgDsN2Y','2024-11-14 22:43:34','2024-11-14 22:43:34'),(6,'Jeramie','destinee.mcdermott@example.net','2024-11-14 22:43:33','$2y$10$ZvXzsNxVBHoG2vYRXjKuauXUPOD4ajb4jCxLdUv26TwDT5QyU3ctO','PgMEoeRNVI','2024-11-14 22:43:34','2024-11-14 22:43:34'),(7,'Santiago','crist.garfield@example.org','2024-11-14 22:43:33','$2y$10$/BcX6MUrZAOn4b9k0Vs6c.x6bkyizOOF6QxPza/ONV.eonzmEdOQm','1E3iNkcVqN','2024-11-14 22:43:34','2024-11-14 22:43:34'),(8,'Obie','brando.thompson@example.org','2024-11-14 22:43:33','$2y$10$/yMhq261UsBrX2Tx6kIpZuM2YW4aDEeOZHKmnf8IiO34U9lApzUL.','yUj3b9C9A9','2024-11-14 22:43:34','2024-11-14 22:43:34'),(9,'Terrell','grimes.jerel@example.org','2024-11-14 22:43:33','$2y$10$AwQH2ZgHb9hQVMBY5yqDG.R/91nYOWhQkco/uoU8PbnjBQXcz9V0C','W4U4pZ5hmP','2024-11-14 22:43:34','2024-11-14 22:43:34'),(10,'Terrance','cwalter@example.org','2024-11-14 22:43:33','$2y$10$R5vchTzwaHAQ9OBt7zi22eSWiFou1MkJSC4IWBbpnE4EvNrwAV1Fi','mmIYKvxYSH','2024-11-14 22:43:34','2024-11-14 22:43:34'),(11,'usuario','usuario@email.com','2024-11-14 22:43:34','$2y$10$.BM/hzUiSXADDf7PCQnLjekTbbQMC.BvPVXN2OTkQy7/1zcJ1BGrG','HPqy7PBe3e','2024-11-14 22:43:34','2024-11-14 22:43:34'),(12,'Anna Doe','anna@example.com','2024-11-14 19:44:31','hashedpassword1','token123','2024-11-14 19:44:31','2024-11-14 19:44:31'),(13,'John Smith','john@example.com',NULL,'hashedpassword2',NULL,'2024-11-14 19:44:31','2024-11-14 19:44:31'),(14,'Maria Garcia','maria@example.com','2024-11-14 19:44:31','hashedpassword3','token456','2024-11-14 19:44:31','2024-11-14 19:44:31'),(15,'Carlos Lopez','carlos@example.com',NULL,'hashedpassword4','token789','2024-11-14 19:44:31','2024-11-14 19:44:31'),(16,'Lucia Gomez','lucia@example.com','2024-11-14 19:44:31','hashedpassword5',NULL,'2024-11-14 19:44:31','2024-11-14 19:44:31'),(17,'Pedro Fernandez','pedro@example.com','2024-11-14 19:44:31','hashedpassword6','tokenABC','2024-11-14 19:44:31','2024-11-14 19:44:31'),(18,'Laura Martinez','laura@example.com',NULL,'hashedpassword7','tokenDEF','2024-11-14 19:44:31','2024-11-14 19:44:31'),(19,'Jose Perez','jose@example.com','2024-11-14 19:44:31','hashedpassword8',NULL,'2024-11-14 19:44:31','2024-11-14 19:44:31'),(20,'Daniela Ruiz','daniela@example.com','2024-11-14 19:44:31','hashedpassword9','tokenGHI','2024-11-14 19:44:31','2024-11-14 19:44:31'),(21,'Esteban Morales','esteban@example.com',NULL,'hashedpassword10','tokenJKL','2024-11-14 19:44:31','2024-11-14 19:44:31'),(22,'Gonzalo','gonzaloG@gmail.com',NULL,'$2y$10$HeBflRs6ospEhYJXIdFq7OJhHtYEyO.0U5VRIkLL/IfBggV/gc6hS',NULL,'2024-11-14 22:46:43','2024-11-14 22:46:43'),(23,'Martin','martinG@gmail.com',NULL,'$2y$10$cZHEF7qbjH/ag1jhl1PIW.3jiLnjSivoYB9bOHKZOz8zZuTNDGeEC',NULL,'2024-11-14 22:48:00','2024-11-14 22:48:00');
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

-- Dump completed on 2024-11-15  3:21:59
