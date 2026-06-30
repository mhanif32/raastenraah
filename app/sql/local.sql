-- MySQL dump 10.13  Distrib 8.0.35, for Win64 (x86_64)
--
-- Host: ::1    Database: local
-- ------------------------------------------------------
-- Server version	8.0.35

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
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_commentmeta`
--

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint unsigned NOT NULL DEFAULT '0',
  `comment_author` tinytext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_author_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_karma` int NOT NULL DEFAULT '0',
  `comment_approved` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'comment',
  `comment_parent` bigint unsigned NOT NULL DEFAULT '0',
  `user_id` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_comments`
--

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES (1,1,'A WordPress Commenter','wapuu@wordpress.example','https://wordpress.org/','','2026-03-06 19:03:41','2026-03-06 19:03:41','Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://gravatar.com/\">Gravatar</a>.',0,'1','','comment',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_name` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_image` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_target` varchar(25) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_description` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_visible` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'Y',
  `link_owner` bigint unsigned NOT NULL DEFAULT '1',
  `link_rating` int NOT NULL DEFAULT '0',
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_notes` mediumtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `link_rss` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_links`
--

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `option_value` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `autoload` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=408 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_options`
--

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES (1,'cron','a:11:{i:1782759825;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1782759826;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1782761198;a:3:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1782761203;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1782763421;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1782765221;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1782767021;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1782833344;a:1:{s:21:\"ai1wm_storage_cleanup\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1783191825;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1783282137;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on');
INSERT INTO `wp_options` VALUES (2,'siteurl','http://raastenraah.local','on');
INSERT INTO `wp_options` VALUES (3,'home','http://raastenraah.local','on');
INSERT INTO `wp_options` VALUES (4,'blogname','RaastenRaah','on');
INSERT INTO `wp_options` VALUES (5,'blogdescription','','on');
INSERT INTO `wp_options` VALUES (6,'users_can_register','0','on');
INSERT INTO `wp_options` VALUES (7,'admin_email','dev-email@wpengine.local','on');
INSERT INTO `wp_options` VALUES (8,'start_of_week','1','on');
INSERT INTO `wp_options` VALUES (9,'use_balanceTags','0','on');
INSERT INTO `wp_options` VALUES (10,'use_smilies','1','on');
INSERT INTO `wp_options` VALUES (11,'require_name_email','1','on');
INSERT INTO `wp_options` VALUES (12,'comments_notify','1','on');
INSERT INTO `wp_options` VALUES (13,'posts_per_rss','10','on');
INSERT INTO `wp_options` VALUES (14,'rss_use_excerpt','0','on');
INSERT INTO `wp_options` VALUES (15,'mailserver_url','mail.example.com','on');
INSERT INTO `wp_options` VALUES (16,'mailserver_login','login@example.com','on');
INSERT INTO `wp_options` VALUES (17,'mailserver_pass','','on');
INSERT INTO `wp_options` VALUES (18,'mailserver_port','110','on');
INSERT INTO `wp_options` VALUES (19,'default_category','1','on');
INSERT INTO `wp_options` VALUES (20,'default_comment_status','open','on');
INSERT INTO `wp_options` VALUES (21,'default_ping_status','open','on');
INSERT INTO `wp_options` VALUES (22,'default_pingback_flag','1','on');
INSERT INTO `wp_options` VALUES (23,'posts_per_page','10','on');
INSERT INTO `wp_options` VALUES (24,'date_format','F j, Y','on');
INSERT INTO `wp_options` VALUES (25,'time_format','g:i a','on');
INSERT INTO `wp_options` VALUES (26,'links_updated_date_format','F j, Y g:i a','on');
INSERT INTO `wp_options` VALUES (27,'comment_moderation','0','on');
INSERT INTO `wp_options` VALUES (28,'moderation_notify','1','on');
INSERT INTO `wp_options` VALUES (29,'permalink_structure','/%postname%/','on');
INSERT INTO `wp_options` VALUES (30,'rewrite_rules','a:95:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:38:\"index.php?&page_id=7&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','on');
INSERT INTO `wp_options` VALUES (31,'hack_file','0','on');
INSERT INTO `wp_options` VALUES (32,'blog_charset','UTF-8','on');
INSERT INTO `wp_options` VALUES (33,'moderation_keys','','off');
INSERT INTO `wp_options` VALUES (34,'active_plugins','a:1:{i:0;s:51:\"all-in-one-wp-migration/all-in-one-wp-migration.php\";}','on');
INSERT INTO `wp_options` VALUES (35,'category_base','','on');
INSERT INTO `wp_options` VALUES (36,'ping_sites','https://rpc.pingomatic.com/','on');
INSERT INTO `wp_options` VALUES (37,'comment_max_links','2','on');
INSERT INTO `wp_options` VALUES (38,'gmt_offset','0','on');
INSERT INTO `wp_options` VALUES (39,'default_email_category','1','on');
INSERT INTO `wp_options` VALUES (40,'recently_edited','','off');
INSERT INTO `wp_options` VALUES (41,'template','raasten-modern','on');
INSERT INTO `wp_options` VALUES (42,'stylesheet','raasten-modern','on');
INSERT INTO `wp_options` VALUES (43,'comment_registration','0','on');
INSERT INTO `wp_options` VALUES (44,'html_type','text/html','on');
INSERT INTO `wp_options` VALUES (45,'use_trackback','0','on');
INSERT INTO `wp_options` VALUES (46,'default_role','subscriber','on');
INSERT INTO `wp_options` VALUES (47,'db_version','60717','on');
INSERT INTO `wp_options` VALUES (48,'uploads_use_yearmonth_folders','1','on');
INSERT INTO `wp_options` VALUES (49,'upload_path','','on');
INSERT INTO `wp_options` VALUES (50,'blog_public','1','on');
INSERT INTO `wp_options` VALUES (51,'default_link_category','2','on');
INSERT INTO `wp_options` VALUES (52,'show_on_front','page','on');
INSERT INTO `wp_options` VALUES (53,'tag_base','','on');
INSERT INTO `wp_options` VALUES (54,'show_avatars','1','on');
INSERT INTO `wp_options` VALUES (55,'avatar_rating','G','on');
INSERT INTO `wp_options` VALUES (56,'upload_url_path','','on');
INSERT INTO `wp_options` VALUES (57,'thumbnail_size_w','150','on');
INSERT INTO `wp_options` VALUES (58,'thumbnail_size_h','150','on');
INSERT INTO `wp_options` VALUES (59,'thumbnail_crop','1','on');
INSERT INTO `wp_options` VALUES (60,'medium_size_w','300','on');
INSERT INTO `wp_options` VALUES (61,'medium_size_h','300','on');
INSERT INTO `wp_options` VALUES (62,'avatar_default','mystery','on');
INSERT INTO `wp_options` VALUES (63,'large_size_w','1024','on');
INSERT INTO `wp_options` VALUES (64,'large_size_h','1024','on');
INSERT INTO `wp_options` VALUES (65,'image_default_link_type','none','on');
INSERT INTO `wp_options` VALUES (66,'image_default_size','','on');
INSERT INTO `wp_options` VALUES (67,'image_default_align','','on');
INSERT INTO `wp_options` VALUES (68,'close_comments_for_old_posts','0','on');
INSERT INTO `wp_options` VALUES (69,'close_comments_days_old','14','on');
INSERT INTO `wp_options` VALUES (70,'thread_comments','1','on');
INSERT INTO `wp_options` VALUES (71,'thread_comments_depth','5','on');
INSERT INTO `wp_options` VALUES (72,'page_comments','0','on');
INSERT INTO `wp_options` VALUES (73,'comments_per_page','50','on');
INSERT INTO `wp_options` VALUES (74,'default_comments_page','newest','on');
INSERT INTO `wp_options` VALUES (75,'comment_order','asc','on');
INSERT INTO `wp_options` VALUES (76,'sticky_posts','a:0:{}','on');
INSERT INTO `wp_options` VALUES (77,'widget_categories','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (78,'widget_text','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (79,'widget_rss','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (80,'uninstall_plugins','a:0:{}','off');
INSERT INTO `wp_options` VALUES (81,'timezone_string','','on');
INSERT INTO `wp_options` VALUES (82,'page_for_posts','0','on');
INSERT INTO `wp_options` VALUES (83,'page_on_front','7','on');
INSERT INTO `wp_options` VALUES (84,'default_post_format','0','on');
INSERT INTO `wp_options` VALUES (85,'link_manager_enabled','0','on');
INSERT INTO `wp_options` VALUES (86,'finished_splitting_shared_terms','1','on');
INSERT INTO `wp_options` VALUES (87,'site_icon','0','on');
INSERT INTO `wp_options` VALUES (88,'medium_large_size_w','768','on');
INSERT INTO `wp_options` VALUES (89,'medium_large_size_h','0','on');
INSERT INTO `wp_options` VALUES (90,'wp_page_for_privacy_policy','3','on');
INSERT INTO `wp_options` VALUES (91,'show_comments_cookies_opt_in','1','on');
INSERT INTO `wp_options` VALUES (92,'admin_email_lifespan','1788375821','on');
INSERT INTO `wp_options` VALUES (93,'disallowed_keys','','off');
INSERT INTO `wp_options` VALUES (94,'comment_previously_approved','1','on');
INSERT INTO `wp_options` VALUES (95,'auto_plugin_theme_update_emails','a:0:{}','off');
INSERT INTO `wp_options` VALUES (96,'auto_update_core_dev','enabled','on');
INSERT INTO `wp_options` VALUES (97,'auto_update_core_minor','enabled','on');
INSERT INTO `wp_options` VALUES (98,'auto_update_core_major','enabled','on');
INSERT INTO `wp_options` VALUES (99,'wp_force_deactivated_plugins','a:0:{}','on');
INSERT INTO `wp_options` VALUES (100,'wp_attachment_pages_enabled','0','on');
INSERT INTO `wp_options` VALUES (101,'wp_notes_notify','1','on');
INSERT INTO `wp_options` VALUES (102,'initial_db_version','60717','on');
INSERT INTO `wp_options` VALUES (103,'wp_user_roles','a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}','on');
INSERT INTO `wp_options` VALUES (104,'fresh_site','0','off');
INSERT INTO `wp_options` VALUES (105,'user_count','1','off');
INSERT INTO `wp_options` VALUES (106,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (107,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}','auto');
INSERT INTO `wp_options` VALUES (108,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (109,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (110,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (111,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (112,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (113,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (114,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (115,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (116,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (117,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (118,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (119,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (120,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (121,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (122,'_transient_wp_core_block_css_files','a:2:{s:7:\"version\";s:5:\"6.9.1\";s:5:\"files\";a:584:{i:0;s:31:\"accordion-heading/style-rtl.css\";i:1;s:35:\"accordion-heading/style-rtl.min.css\";i:2;s:27:\"accordion-heading/style.css\";i:3;s:31:\"accordion-heading/style.min.css\";i:4;s:28:\"accordion-item/style-rtl.css\";i:5;s:32:\"accordion-item/style-rtl.min.css\";i:6;s:24:\"accordion-item/style.css\";i:7;s:28:\"accordion-item/style.min.css\";i:8;s:29:\"accordion-panel/style-rtl.css\";i:9;s:33:\"accordion-panel/style-rtl.min.css\";i:10;s:25:\"accordion-panel/style.css\";i:11;s:29:\"accordion-panel/style.min.css\";i:12;s:23:\"accordion/style-rtl.css\";i:13;s:27:\"accordion/style-rtl.min.css\";i:14;s:19:\"accordion/style.css\";i:15;s:23:\"accordion/style.min.css\";i:16;s:23:\"archives/editor-rtl.css\";i:17;s:27:\"archives/editor-rtl.min.css\";i:18;s:19:\"archives/editor.css\";i:19;s:23:\"archives/editor.min.css\";i:20;s:22:\"archives/style-rtl.css\";i:21;s:26:\"archives/style-rtl.min.css\";i:22;s:18:\"archives/style.css\";i:23;s:22:\"archives/style.min.css\";i:24;s:20:\"audio/editor-rtl.css\";i:25;s:24:\"audio/editor-rtl.min.css\";i:26;s:16:\"audio/editor.css\";i:27;s:20:\"audio/editor.min.css\";i:28;s:19:\"audio/style-rtl.css\";i:29;s:23:\"audio/style-rtl.min.css\";i:30;s:15:\"audio/style.css\";i:31;s:19:\"audio/style.min.css\";i:32;s:19:\"audio/theme-rtl.css\";i:33;s:23:\"audio/theme-rtl.min.css\";i:34;s:15:\"audio/theme.css\";i:35;s:19:\"audio/theme.min.css\";i:36;s:21:\"avatar/editor-rtl.css\";i:37;s:25:\"avatar/editor-rtl.min.css\";i:38;s:17:\"avatar/editor.css\";i:39;s:21:\"avatar/editor.min.css\";i:40;s:20:\"avatar/style-rtl.css\";i:41;s:24:\"avatar/style-rtl.min.css\";i:42;s:16:\"avatar/style.css\";i:43;s:20:\"avatar/style.min.css\";i:44;s:21:\"button/editor-rtl.css\";i:45;s:25:\"button/editor-rtl.min.css\";i:46;s:17:\"button/editor.css\";i:47;s:21:\"button/editor.min.css\";i:48;s:20:\"button/style-rtl.css\";i:49;s:24:\"button/style-rtl.min.css\";i:50;s:16:\"button/style.css\";i:51;s:20:\"button/style.min.css\";i:52;s:22:\"buttons/editor-rtl.css\";i:53;s:26:\"buttons/editor-rtl.min.css\";i:54;s:18:\"buttons/editor.css\";i:55;s:22:\"buttons/editor.min.css\";i:56;s:21:\"buttons/style-rtl.css\";i:57;s:25:\"buttons/style-rtl.min.css\";i:58;s:17:\"buttons/style.css\";i:59;s:21:\"buttons/style.min.css\";i:60;s:22:\"calendar/style-rtl.css\";i:61;s:26:\"calendar/style-rtl.min.css\";i:62;s:18:\"calendar/style.css\";i:63;s:22:\"calendar/style.min.css\";i:64;s:25:\"categories/editor-rtl.css\";i:65;s:29:\"categories/editor-rtl.min.css\";i:66;s:21:\"categories/editor.css\";i:67;s:25:\"categories/editor.min.css\";i:68;s:24:\"categories/style-rtl.css\";i:69;s:28:\"categories/style-rtl.min.css\";i:70;s:20:\"categories/style.css\";i:71;s:24:\"categories/style.min.css\";i:72;s:19:\"code/editor-rtl.css\";i:73;s:23:\"code/editor-rtl.min.css\";i:74;s:15:\"code/editor.css\";i:75;s:19:\"code/editor.min.css\";i:76;s:18:\"code/style-rtl.css\";i:77;s:22:\"code/style-rtl.min.css\";i:78;s:14:\"code/style.css\";i:79;s:18:\"code/style.min.css\";i:80;s:18:\"code/theme-rtl.css\";i:81;s:22:\"code/theme-rtl.min.css\";i:82;s:14:\"code/theme.css\";i:83;s:18:\"code/theme.min.css\";i:84;s:22:\"columns/editor-rtl.css\";i:85;s:26:\"columns/editor-rtl.min.css\";i:86;s:18:\"columns/editor.css\";i:87;s:22:\"columns/editor.min.css\";i:88;s:21:\"columns/style-rtl.css\";i:89;s:25:\"columns/style-rtl.min.css\";i:90;s:17:\"columns/style.css\";i:91;s:21:\"columns/style.min.css\";i:92;s:33:\"comment-author-name/style-rtl.css\";i:93;s:37:\"comment-author-name/style-rtl.min.css\";i:94;s:29:\"comment-author-name/style.css\";i:95;s:33:\"comment-author-name/style.min.css\";i:96;s:29:\"comment-content/style-rtl.css\";i:97;s:33:\"comment-content/style-rtl.min.css\";i:98;s:25:\"comment-content/style.css\";i:99;s:29:\"comment-content/style.min.css\";i:100;s:26:\"comment-date/style-rtl.css\";i:101;s:30:\"comment-date/style-rtl.min.css\";i:102;s:22:\"comment-date/style.css\";i:103;s:26:\"comment-date/style.min.css\";i:104;s:31:\"comment-edit-link/style-rtl.css\";i:105;s:35:\"comment-edit-link/style-rtl.min.css\";i:106;s:27:\"comment-edit-link/style.css\";i:107;s:31:\"comment-edit-link/style.min.css\";i:108;s:32:\"comment-reply-link/style-rtl.css\";i:109;s:36:\"comment-reply-link/style-rtl.min.css\";i:110;s:28:\"comment-reply-link/style.css\";i:111;s:32:\"comment-reply-link/style.min.css\";i:112;s:30:\"comment-template/style-rtl.css\";i:113;s:34:\"comment-template/style-rtl.min.css\";i:114;s:26:\"comment-template/style.css\";i:115;s:30:\"comment-template/style.min.css\";i:116;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:117;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:118;s:38:\"comments-pagination-numbers/editor.css\";i:119;s:42:\"comments-pagination-numbers/editor.min.css\";i:120;s:34:\"comments-pagination/editor-rtl.css\";i:121;s:38:\"comments-pagination/editor-rtl.min.css\";i:122;s:30:\"comments-pagination/editor.css\";i:123;s:34:\"comments-pagination/editor.min.css\";i:124;s:33:\"comments-pagination/style-rtl.css\";i:125;s:37:\"comments-pagination/style-rtl.min.css\";i:126;s:29:\"comments-pagination/style.css\";i:127;s:33:\"comments-pagination/style.min.css\";i:128;s:29:\"comments-title/editor-rtl.css\";i:129;s:33:\"comments-title/editor-rtl.min.css\";i:130;s:25:\"comments-title/editor.css\";i:131;s:29:\"comments-title/editor.min.css\";i:132;s:23:\"comments/editor-rtl.css\";i:133;s:27:\"comments/editor-rtl.min.css\";i:134;s:19:\"comments/editor.css\";i:135;s:23:\"comments/editor.min.css\";i:136;s:22:\"comments/style-rtl.css\";i:137;s:26:\"comments/style-rtl.min.css\";i:138;s:18:\"comments/style.css\";i:139;s:22:\"comments/style.min.css\";i:140;s:20:\"cover/editor-rtl.css\";i:141;s:24:\"cover/editor-rtl.min.css\";i:142;s:16:\"cover/editor.css\";i:143;s:20:\"cover/editor.min.css\";i:144;s:19:\"cover/style-rtl.css\";i:145;s:23:\"cover/style-rtl.min.css\";i:146;s:15:\"cover/style.css\";i:147;s:19:\"cover/style.min.css\";i:148;s:22:\"details/editor-rtl.css\";i:149;s:26:\"details/editor-rtl.min.css\";i:150;s:18:\"details/editor.css\";i:151;s:22:\"details/editor.min.css\";i:152;s:21:\"details/style-rtl.css\";i:153;s:25:\"details/style-rtl.min.css\";i:154;s:17:\"details/style.css\";i:155;s:21:\"details/style.min.css\";i:156;s:20:\"embed/editor-rtl.css\";i:157;s:24:\"embed/editor-rtl.min.css\";i:158;s:16:\"embed/editor.css\";i:159;s:20:\"embed/editor.min.css\";i:160;s:19:\"embed/style-rtl.css\";i:161;s:23:\"embed/style-rtl.min.css\";i:162;s:15:\"embed/style.css\";i:163;s:19:\"embed/style.min.css\";i:164;s:19:\"embed/theme-rtl.css\";i:165;s:23:\"embed/theme-rtl.min.css\";i:166;s:15:\"embed/theme.css\";i:167;s:19:\"embed/theme.min.css\";i:168;s:19:\"file/editor-rtl.css\";i:169;s:23:\"file/editor-rtl.min.css\";i:170;s:15:\"file/editor.css\";i:171;s:19:\"file/editor.min.css\";i:172;s:18:\"file/style-rtl.css\";i:173;s:22:\"file/style-rtl.min.css\";i:174;s:14:\"file/style.css\";i:175;s:18:\"file/style.min.css\";i:176;s:23:\"footnotes/style-rtl.css\";i:177;s:27:\"footnotes/style-rtl.min.css\";i:178;s:19:\"footnotes/style.css\";i:179;s:23:\"footnotes/style.min.css\";i:180;s:23:\"freeform/editor-rtl.css\";i:181;s:27:\"freeform/editor-rtl.min.css\";i:182;s:19:\"freeform/editor.css\";i:183;s:23:\"freeform/editor.min.css\";i:184;s:22:\"gallery/editor-rtl.css\";i:185;s:26:\"gallery/editor-rtl.min.css\";i:186;s:18:\"gallery/editor.css\";i:187;s:22:\"gallery/editor.min.css\";i:188;s:21:\"gallery/style-rtl.css\";i:189;s:25:\"gallery/style-rtl.min.css\";i:190;s:17:\"gallery/style.css\";i:191;s:21:\"gallery/style.min.css\";i:192;s:21:\"gallery/theme-rtl.css\";i:193;s:25:\"gallery/theme-rtl.min.css\";i:194;s:17:\"gallery/theme.css\";i:195;s:21:\"gallery/theme.min.css\";i:196;s:20:\"group/editor-rtl.css\";i:197;s:24:\"group/editor-rtl.min.css\";i:198;s:16:\"group/editor.css\";i:199;s:20:\"group/editor.min.css\";i:200;s:19:\"group/style-rtl.css\";i:201;s:23:\"group/style-rtl.min.css\";i:202;s:15:\"group/style.css\";i:203;s:19:\"group/style.min.css\";i:204;s:19:\"group/theme-rtl.css\";i:205;s:23:\"group/theme-rtl.min.css\";i:206;s:15:\"group/theme.css\";i:207;s:19:\"group/theme.min.css\";i:208;s:21:\"heading/style-rtl.css\";i:209;s:25:\"heading/style-rtl.min.css\";i:210;s:17:\"heading/style.css\";i:211;s:21:\"heading/style.min.css\";i:212;s:19:\"html/editor-rtl.css\";i:213;s:23:\"html/editor-rtl.min.css\";i:214;s:15:\"html/editor.css\";i:215;s:19:\"html/editor.min.css\";i:216;s:20:\"image/editor-rtl.css\";i:217;s:24:\"image/editor-rtl.min.css\";i:218;s:16:\"image/editor.css\";i:219;s:20:\"image/editor.min.css\";i:220;s:19:\"image/style-rtl.css\";i:221;s:23:\"image/style-rtl.min.css\";i:222;s:15:\"image/style.css\";i:223;s:19:\"image/style.min.css\";i:224;s:19:\"image/theme-rtl.css\";i:225;s:23:\"image/theme-rtl.min.css\";i:226;s:15:\"image/theme.css\";i:227;s:19:\"image/theme.min.css\";i:228;s:29:\"latest-comments/style-rtl.css\";i:229;s:33:\"latest-comments/style-rtl.min.css\";i:230;s:25:\"latest-comments/style.css\";i:231;s:29:\"latest-comments/style.min.css\";i:232;s:27:\"latest-posts/editor-rtl.css\";i:233;s:31:\"latest-posts/editor-rtl.min.css\";i:234;s:23:\"latest-posts/editor.css\";i:235;s:27:\"latest-posts/editor.min.css\";i:236;s:26:\"latest-posts/style-rtl.css\";i:237;s:30:\"latest-posts/style-rtl.min.css\";i:238;s:22:\"latest-posts/style.css\";i:239;s:26:\"latest-posts/style.min.css\";i:240;s:18:\"list/style-rtl.css\";i:241;s:22:\"list/style-rtl.min.css\";i:242;s:14:\"list/style.css\";i:243;s:18:\"list/style.min.css\";i:244;s:22:\"loginout/style-rtl.css\";i:245;s:26:\"loginout/style-rtl.min.css\";i:246;s:18:\"loginout/style.css\";i:247;s:22:\"loginout/style.min.css\";i:248;s:19:\"math/editor-rtl.css\";i:249;s:23:\"math/editor-rtl.min.css\";i:250;s:15:\"math/editor.css\";i:251;s:19:\"math/editor.min.css\";i:252;s:18:\"math/style-rtl.css\";i:253;s:22:\"math/style-rtl.min.css\";i:254;s:14:\"math/style.css\";i:255;s:18:\"math/style.min.css\";i:256;s:25:\"media-text/editor-rtl.css\";i:257;s:29:\"media-text/editor-rtl.min.css\";i:258;s:21:\"media-text/editor.css\";i:259;s:25:\"media-text/editor.min.css\";i:260;s:24:\"media-text/style-rtl.css\";i:261;s:28:\"media-text/style-rtl.min.css\";i:262;s:20:\"media-text/style.css\";i:263;s:24:\"media-text/style.min.css\";i:264;s:19:\"more/editor-rtl.css\";i:265;s:23:\"more/editor-rtl.min.css\";i:266;s:15:\"more/editor.css\";i:267;s:19:\"more/editor.min.css\";i:268;s:30:\"navigation-link/editor-rtl.css\";i:269;s:34:\"navigation-link/editor-rtl.min.css\";i:270;s:26:\"navigation-link/editor.css\";i:271;s:30:\"navigation-link/editor.min.css\";i:272;s:29:\"navigation-link/style-rtl.css\";i:273;s:33:\"navigation-link/style-rtl.min.css\";i:274;s:25:\"navigation-link/style.css\";i:275;s:29:\"navigation-link/style.min.css\";i:276;s:33:\"navigation-submenu/editor-rtl.css\";i:277;s:37:\"navigation-submenu/editor-rtl.min.css\";i:278;s:29:\"navigation-submenu/editor.css\";i:279;s:33:\"navigation-submenu/editor.min.css\";i:280;s:25:\"navigation/editor-rtl.css\";i:281;s:29:\"navigation/editor-rtl.min.css\";i:282;s:21:\"navigation/editor.css\";i:283;s:25:\"navigation/editor.min.css\";i:284;s:24:\"navigation/style-rtl.css\";i:285;s:28:\"navigation/style-rtl.min.css\";i:286;s:20:\"navigation/style.css\";i:287;s:24:\"navigation/style.min.css\";i:288;s:23:\"nextpage/editor-rtl.css\";i:289;s:27:\"nextpage/editor-rtl.min.css\";i:290;s:19:\"nextpage/editor.css\";i:291;s:23:\"nextpage/editor.min.css\";i:292;s:24:\"page-list/editor-rtl.css\";i:293;s:28:\"page-list/editor-rtl.min.css\";i:294;s:20:\"page-list/editor.css\";i:295;s:24:\"page-list/editor.min.css\";i:296;s:23:\"page-list/style-rtl.css\";i:297;s:27:\"page-list/style-rtl.min.css\";i:298;s:19:\"page-list/style.css\";i:299;s:23:\"page-list/style.min.css\";i:300;s:24:\"paragraph/editor-rtl.css\";i:301;s:28:\"paragraph/editor-rtl.min.css\";i:302;s:20:\"paragraph/editor.css\";i:303;s:24:\"paragraph/editor.min.css\";i:304;s:23:\"paragraph/style-rtl.css\";i:305;s:27:\"paragraph/style-rtl.min.css\";i:306;s:19:\"paragraph/style.css\";i:307;s:23:\"paragraph/style.min.css\";i:308;s:35:\"post-author-biography/style-rtl.css\";i:309;s:39:\"post-author-biography/style-rtl.min.css\";i:310;s:31:\"post-author-biography/style.css\";i:311;s:35:\"post-author-biography/style.min.css\";i:312;s:30:\"post-author-name/style-rtl.css\";i:313;s:34:\"post-author-name/style-rtl.min.css\";i:314;s:26:\"post-author-name/style.css\";i:315;s:30:\"post-author-name/style.min.css\";i:316;s:25:\"post-author/style-rtl.css\";i:317;s:29:\"post-author/style-rtl.min.css\";i:318;s:21:\"post-author/style.css\";i:319;s:25:\"post-author/style.min.css\";i:320;s:33:\"post-comments-count/style-rtl.css\";i:321;s:37:\"post-comments-count/style-rtl.min.css\";i:322;s:29:\"post-comments-count/style.css\";i:323;s:33:\"post-comments-count/style.min.css\";i:324;s:33:\"post-comments-form/editor-rtl.css\";i:325;s:37:\"post-comments-form/editor-rtl.min.css\";i:326;s:29:\"post-comments-form/editor.css\";i:327;s:33:\"post-comments-form/editor.min.css\";i:328;s:32:\"post-comments-form/style-rtl.css\";i:329;s:36:\"post-comments-form/style-rtl.min.css\";i:330;s:28:\"post-comments-form/style.css\";i:331;s:32:\"post-comments-form/style.min.css\";i:332;s:32:\"post-comments-link/style-rtl.css\";i:333;s:36:\"post-comments-link/style-rtl.min.css\";i:334;s:28:\"post-comments-link/style.css\";i:335;s:32:\"post-comments-link/style.min.css\";i:336;s:26:\"post-content/style-rtl.css\";i:337;s:30:\"post-content/style-rtl.min.css\";i:338;s:22:\"post-content/style.css\";i:339;s:26:\"post-content/style.min.css\";i:340;s:23:\"post-date/style-rtl.css\";i:341;s:27:\"post-date/style-rtl.min.css\";i:342;s:19:\"post-date/style.css\";i:343;s:23:\"post-date/style.min.css\";i:344;s:27:\"post-excerpt/editor-rtl.css\";i:345;s:31:\"post-excerpt/editor-rtl.min.css\";i:346;s:23:\"post-excerpt/editor.css\";i:347;s:27:\"post-excerpt/editor.min.css\";i:348;s:26:\"post-excerpt/style-rtl.css\";i:349;s:30:\"post-excerpt/style-rtl.min.css\";i:350;s:22:\"post-excerpt/style.css\";i:351;s:26:\"post-excerpt/style.min.css\";i:352;s:34:\"post-featured-image/editor-rtl.css\";i:353;s:38:\"post-featured-image/editor-rtl.min.css\";i:354;s:30:\"post-featured-image/editor.css\";i:355;s:34:\"post-featured-image/editor.min.css\";i:356;s:33:\"post-featured-image/style-rtl.css\";i:357;s:37:\"post-featured-image/style-rtl.min.css\";i:358;s:29:\"post-featured-image/style.css\";i:359;s:33:\"post-featured-image/style.min.css\";i:360;s:34:\"post-navigation-link/style-rtl.css\";i:361;s:38:\"post-navigation-link/style-rtl.min.css\";i:362;s:30:\"post-navigation-link/style.css\";i:363;s:34:\"post-navigation-link/style.min.css\";i:364;s:27:\"post-template/style-rtl.css\";i:365;s:31:\"post-template/style-rtl.min.css\";i:366;s:23:\"post-template/style.css\";i:367;s:27:\"post-template/style.min.css\";i:368;s:24:\"post-terms/style-rtl.css\";i:369;s:28:\"post-terms/style-rtl.min.css\";i:370;s:20:\"post-terms/style.css\";i:371;s:24:\"post-terms/style.min.css\";i:372;s:31:\"post-time-to-read/style-rtl.css\";i:373;s:35:\"post-time-to-read/style-rtl.min.css\";i:374;s:27:\"post-time-to-read/style.css\";i:375;s:31:\"post-time-to-read/style.min.css\";i:376;s:24:\"post-title/style-rtl.css\";i:377;s:28:\"post-title/style-rtl.min.css\";i:378;s:20:\"post-title/style.css\";i:379;s:24:\"post-title/style.min.css\";i:380;s:26:\"preformatted/style-rtl.css\";i:381;s:30:\"preformatted/style-rtl.min.css\";i:382;s:22:\"preformatted/style.css\";i:383;s:26:\"preformatted/style.min.css\";i:384;s:24:\"pullquote/editor-rtl.css\";i:385;s:28:\"pullquote/editor-rtl.min.css\";i:386;s:20:\"pullquote/editor.css\";i:387;s:24:\"pullquote/editor.min.css\";i:388;s:23:\"pullquote/style-rtl.css\";i:389;s:27:\"pullquote/style-rtl.min.css\";i:390;s:19:\"pullquote/style.css\";i:391;s:23:\"pullquote/style.min.css\";i:392;s:23:\"pullquote/theme-rtl.css\";i:393;s:27:\"pullquote/theme-rtl.min.css\";i:394;s:19:\"pullquote/theme.css\";i:395;s:23:\"pullquote/theme.min.css\";i:396;s:39:\"query-pagination-numbers/editor-rtl.css\";i:397;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:398;s:35:\"query-pagination-numbers/editor.css\";i:399;s:39:\"query-pagination-numbers/editor.min.css\";i:400;s:31:\"query-pagination/editor-rtl.css\";i:401;s:35:\"query-pagination/editor-rtl.min.css\";i:402;s:27:\"query-pagination/editor.css\";i:403;s:31:\"query-pagination/editor.min.css\";i:404;s:30:\"query-pagination/style-rtl.css\";i:405;s:34:\"query-pagination/style-rtl.min.css\";i:406;s:26:\"query-pagination/style.css\";i:407;s:30:\"query-pagination/style.min.css\";i:408;s:25:\"query-title/style-rtl.css\";i:409;s:29:\"query-title/style-rtl.min.css\";i:410;s:21:\"query-title/style.css\";i:411;s:25:\"query-title/style.min.css\";i:412;s:25:\"query-total/style-rtl.css\";i:413;s:29:\"query-total/style-rtl.min.css\";i:414;s:21:\"query-total/style.css\";i:415;s:25:\"query-total/style.min.css\";i:416;s:20:\"query/editor-rtl.css\";i:417;s:24:\"query/editor-rtl.min.css\";i:418;s:16:\"query/editor.css\";i:419;s:20:\"query/editor.min.css\";i:420;s:19:\"quote/style-rtl.css\";i:421;s:23:\"quote/style-rtl.min.css\";i:422;s:15:\"quote/style.css\";i:423;s:19:\"quote/style.min.css\";i:424;s:19:\"quote/theme-rtl.css\";i:425;s:23:\"quote/theme-rtl.min.css\";i:426;s:15:\"quote/theme.css\";i:427;s:19:\"quote/theme.min.css\";i:428;s:23:\"read-more/style-rtl.css\";i:429;s:27:\"read-more/style-rtl.min.css\";i:430;s:19:\"read-more/style.css\";i:431;s:23:\"read-more/style.min.css\";i:432;s:18:\"rss/editor-rtl.css\";i:433;s:22:\"rss/editor-rtl.min.css\";i:434;s:14:\"rss/editor.css\";i:435;s:18:\"rss/editor.min.css\";i:436;s:17:\"rss/style-rtl.css\";i:437;s:21:\"rss/style-rtl.min.css\";i:438;s:13:\"rss/style.css\";i:439;s:17:\"rss/style.min.css\";i:440;s:21:\"search/editor-rtl.css\";i:441;s:25:\"search/editor-rtl.min.css\";i:442;s:17:\"search/editor.css\";i:443;s:21:\"search/editor.min.css\";i:444;s:20:\"search/style-rtl.css\";i:445;s:24:\"search/style-rtl.min.css\";i:446;s:16:\"search/style.css\";i:447;s:20:\"search/style.min.css\";i:448;s:20:\"search/theme-rtl.css\";i:449;s:24:\"search/theme-rtl.min.css\";i:450;s:16:\"search/theme.css\";i:451;s:20:\"search/theme.min.css\";i:452;s:24:\"separator/editor-rtl.css\";i:453;s:28:\"separator/editor-rtl.min.css\";i:454;s:20:\"separator/editor.css\";i:455;s:24:\"separator/editor.min.css\";i:456;s:23:\"separator/style-rtl.css\";i:457;s:27:\"separator/style-rtl.min.css\";i:458;s:19:\"separator/style.css\";i:459;s:23:\"separator/style.min.css\";i:460;s:23:\"separator/theme-rtl.css\";i:461;s:27:\"separator/theme-rtl.min.css\";i:462;s:19:\"separator/theme.css\";i:463;s:23:\"separator/theme.min.css\";i:464;s:24:\"shortcode/editor-rtl.css\";i:465;s:28:\"shortcode/editor-rtl.min.css\";i:466;s:20:\"shortcode/editor.css\";i:467;s:24:\"shortcode/editor.min.css\";i:468;s:24:\"site-logo/editor-rtl.css\";i:469;s:28:\"site-logo/editor-rtl.min.css\";i:470;s:20:\"site-logo/editor.css\";i:471;s:24:\"site-logo/editor.min.css\";i:472;s:23:\"site-logo/style-rtl.css\";i:473;s:27:\"site-logo/style-rtl.min.css\";i:474;s:19:\"site-logo/style.css\";i:475;s:23:\"site-logo/style.min.css\";i:476;s:27:\"site-tagline/editor-rtl.css\";i:477;s:31:\"site-tagline/editor-rtl.min.css\";i:478;s:23:\"site-tagline/editor.css\";i:479;s:27:\"site-tagline/editor.min.css\";i:480;s:26:\"site-tagline/style-rtl.css\";i:481;s:30:\"site-tagline/style-rtl.min.css\";i:482;s:22:\"site-tagline/style.css\";i:483;s:26:\"site-tagline/style.min.css\";i:484;s:25:\"site-title/editor-rtl.css\";i:485;s:29:\"site-title/editor-rtl.min.css\";i:486;s:21:\"site-title/editor.css\";i:487;s:25:\"site-title/editor.min.css\";i:488;s:24:\"site-title/style-rtl.css\";i:489;s:28:\"site-title/style-rtl.min.css\";i:490;s:20:\"site-title/style.css\";i:491;s:24:\"site-title/style.min.css\";i:492;s:26:\"social-link/editor-rtl.css\";i:493;s:30:\"social-link/editor-rtl.min.css\";i:494;s:22:\"social-link/editor.css\";i:495;s:26:\"social-link/editor.min.css\";i:496;s:27:\"social-links/editor-rtl.css\";i:497;s:31:\"social-links/editor-rtl.min.css\";i:498;s:23:\"social-links/editor.css\";i:499;s:27:\"social-links/editor.min.css\";i:500;s:26:\"social-links/style-rtl.css\";i:501;s:30:\"social-links/style-rtl.min.css\";i:502;s:22:\"social-links/style.css\";i:503;s:26:\"social-links/style.min.css\";i:504;s:21:\"spacer/editor-rtl.css\";i:505;s:25:\"spacer/editor-rtl.min.css\";i:506;s:17:\"spacer/editor.css\";i:507;s:21:\"spacer/editor.min.css\";i:508;s:20:\"spacer/style-rtl.css\";i:509;s:24:\"spacer/style-rtl.min.css\";i:510;s:16:\"spacer/style.css\";i:511;s:20:\"spacer/style.min.css\";i:512;s:20:\"table/editor-rtl.css\";i:513;s:24:\"table/editor-rtl.min.css\";i:514;s:16:\"table/editor.css\";i:515;s:20:\"table/editor.min.css\";i:516;s:19:\"table/style-rtl.css\";i:517;s:23:\"table/style-rtl.min.css\";i:518;s:15:\"table/style.css\";i:519;s:19:\"table/style.min.css\";i:520;s:19:\"table/theme-rtl.css\";i:521;s:23:\"table/theme-rtl.min.css\";i:522;s:15:\"table/theme.css\";i:523;s:19:\"table/theme.min.css\";i:524;s:24:\"tag-cloud/editor-rtl.css\";i:525;s:28:\"tag-cloud/editor-rtl.min.css\";i:526;s:20:\"tag-cloud/editor.css\";i:527;s:24:\"tag-cloud/editor.min.css\";i:528;s:23:\"tag-cloud/style-rtl.css\";i:529;s:27:\"tag-cloud/style-rtl.min.css\";i:530;s:19:\"tag-cloud/style.css\";i:531;s:23:\"tag-cloud/style.min.css\";i:532;s:28:\"template-part/editor-rtl.css\";i:533;s:32:\"template-part/editor-rtl.min.css\";i:534;s:24:\"template-part/editor.css\";i:535;s:28:\"template-part/editor.min.css\";i:536;s:27:\"template-part/theme-rtl.css\";i:537;s:31:\"template-part/theme-rtl.min.css\";i:538;s:23:\"template-part/theme.css\";i:539;s:27:\"template-part/theme.min.css\";i:540;s:24:\"term-count/style-rtl.css\";i:541;s:28:\"term-count/style-rtl.min.css\";i:542;s:20:\"term-count/style.css\";i:543;s:24:\"term-count/style.min.css\";i:544;s:30:\"term-description/style-rtl.css\";i:545;s:34:\"term-description/style-rtl.min.css\";i:546;s:26:\"term-description/style.css\";i:547;s:30:\"term-description/style.min.css\";i:548;s:23:\"term-name/style-rtl.css\";i:549;s:27:\"term-name/style-rtl.min.css\";i:550;s:19:\"term-name/style.css\";i:551;s:23:\"term-name/style.min.css\";i:552;s:28:\"term-template/editor-rtl.css\";i:553;s:32:\"term-template/editor-rtl.min.css\";i:554;s:24:\"term-template/editor.css\";i:555;s:28:\"term-template/editor.min.css\";i:556;s:27:\"term-template/style-rtl.css\";i:557;s:31:\"term-template/style-rtl.min.css\";i:558;s:23:\"term-template/style.css\";i:559;s:27:\"term-template/style.min.css\";i:560;s:27:\"text-columns/editor-rtl.css\";i:561;s:31:\"text-columns/editor-rtl.min.css\";i:562;s:23:\"text-columns/editor.css\";i:563;s:27:\"text-columns/editor.min.css\";i:564;s:26:\"text-columns/style-rtl.css\";i:565;s:30:\"text-columns/style-rtl.min.css\";i:566;s:22:\"text-columns/style.css\";i:567;s:26:\"text-columns/style.min.css\";i:568;s:19:\"verse/style-rtl.css\";i:569;s:23:\"verse/style-rtl.min.css\";i:570;s:15:\"verse/style.css\";i:571;s:19:\"verse/style.min.css\";i:572;s:20:\"video/editor-rtl.css\";i:573;s:24:\"video/editor-rtl.min.css\";i:574;s:16:\"video/editor.css\";i:575;s:20:\"video/editor.min.css\";i:576;s:19:\"video/style-rtl.css\";i:577;s:23:\"video/style-rtl.min.css\";i:578;s:15:\"video/style.css\";i:579;s:19:\"video/style.min.css\";i:580;s:19:\"video/theme-rtl.css\";i:581;s:23:\"video/theme-rtl.min.css\";i:582;s:15:\"video/theme.css\";i:583;s:19:\"video/theme.min.css\";}}','on');
INSERT INTO `wp_options` VALUES (126,'recovery_keys','a:0:{}','off');
INSERT INTO `wp_options` VALUES (127,'WPLANG','','auto');
INSERT INTO `wp_options` VALUES (128,'_site_transient_update_core','O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:7:\"upgrade\";s:8:\"download\";s:56:\"http://downloads.wordpress.org/release/wordpress-7.0.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:56:\"http://downloads.wordpress.org/release/wordpress-7.0.zip\";s:10:\"no_content\";s:67:\"http://downloads.wordpress.org/release/wordpress-7.0-no-content.zip\";s:11:\"new_bundled\";s:68:\"http://downloads.wordpress.org/release/wordpress-7.0-new-bundled.zip\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:3:\"7.0\";s:7:\"version\";s:3:\"7.0\";s:11:\"php_version\";s:3:\"7.4\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1782758813;s:15:\"version_checked\";s:5:\"6.9.1\";s:12:\"translations\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (129,'theme_mods_twentytwentyfive','a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1772825221;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off');
INSERT INTO `wp_options` VALUES (130,'_transient_wp_styles_for_blocks','a:2:{s:4:\"hash\";s:32:\"4ad6ed4956ef7f814db220c22a123393\";s:6:\"blocks\";a:6:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:18:\"core/term-template\";s:120:\":where(.wp-block-term-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-term-template.is-layout-grid){gap: 1.25em;}\";s:12:\"core/columns\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}','on');
INSERT INTO `wp_options` VALUES (136,'_site_transient_update_themes','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1782754053;s:7:\"checked\";a:4:{s:14:\"raasten-modern\";s:3:\"1.0\";s:16:\"twentytwentyfive\";s:3:\"1.4\";s:16:\"twentytwentyfour\";s:3:\"1.4\";s:17:\"twentytwentythree\";s:3:\"1.6\";}s:8:\"response\";a:2:{s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.5\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.5.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}s:16:\"twentytwentyfour\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfour\";s:11:\"new_version\";s:3:\"1.5\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfour/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfour.1.5.zip\";s:8:\"requires\";s:3:\"6.4\";s:12:\"requires_php\";s:3:\"7.0\";}}s:9:\"no_update\";a:1:{s:17:\"twentytwentythree\";a:6:{s:5:\"theme\";s:17:\"twentytwentythree\";s:11:\"new_version\";s:3:\"1.6\";s:3:\"url\";s:47:\"https://wordpress.org/themes/twentytwentythree/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/theme/twentytwentythree.1.6.zip\";s:8:\"requires\";s:3:\"6.1\";s:12:\"requires_php\";s:3:\"5.6\";}}s:12:\"translations\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (144,'can_compress_scripts','0','on');
INSERT INTO `wp_options` VALUES (155,'current_theme','Raasten Raah Modern','auto');
INSERT INTO `wp_options` VALUES (156,'theme_mods_raasten-modern','a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:4:{s:7:\"primary\";i:2;s:15:\"culture-society\";i:10;s:17:\"islamic-teachings\";i:9;s:13:\"media-gallery\";i:11;}s:18:\"custom_css_post_id\";i:-1;}','on');
INSERT INTO `wp_options` VALUES (157,'theme_switched','','auto');
INSERT INTO `wp_options` VALUES (162,'finished_updating_comment_type','1','auto');
INSERT INTO `wp_options` VALUES (207,'nav_menu_options','a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (222,'_transient_health-check-site-status-result','{\"good\":17,\"recommended\":3,\"critical\":1}','on');
INSERT INTO `wp_options` VALUES (289,'_site_transient_wp_plugin_dependencies_plugin_data','a:0:{}','off');
INSERT INTO `wp_options` VALUES (290,'recently_activated','a:0:{}','off');
INSERT INTO `wp_options` VALUES (312,'advance-custom-html-redirect','1','auto');
INSERT INTO `wp_options` VALUES (313,'fs_lite_accounts','a:4:{s:11:\"plugin_data\";a:1:{s:19:\"advance-custom-html\";a:6:{s:16:\"plugin_main_file\";O:8:\"stdClass\":1:{s:4:\"path\";s:43:\"advance-custom-html/advance-custom-html.php\";}s:30:\"is_diagnostic_tracking_allowed\";b:0;s:30:\"is_extensions_tracking_allowed\";b:0;s:24:\"is_user_tracking_allowed\";b:0;s:24:\"is_site_tracking_allowed\";b:0;s:26:\"is_events_tracking_allowed\";b:0;}}s:5:\"users\";a:0:{}s:5:\"sites\";a:0:{}s:13:\"admin_notices\";a:1:{s:19:\"advance-custom-html\";a:1:{s:18:\"activation_pending\";a:6:{s:7:\"message\";s:184:\"You should receive a confirmation email for Advance Custom HTML to your mailbox at dev-email@wpengine.local. Please make sure you click the button in that email to complete the opt-in.\";s:5:\"title\";s:7:\"Thanks!\";s:4:\"type\";s:7:\"success\";s:2:\"id\";s:18:\"activation_pending\";s:11:\"dismissible\";s:4:\"true\";s:6:\"sticky\";s:4:\"true\";}}}}','auto');
INSERT INTO `wp_options` VALUES (314,'unique_id','60789efae1079f741343fce3c04ded66','auto');
INSERT INTO `wp_options` VALUES (378,'_site_transient_timeout_php_check_617fc4d260191bf0de418d0d961f5a43','1783348734','off');
INSERT INTO `wp_options` VALUES (379,'_site_transient_php_check_617fc4d260191bf0de418d0d961f5a43','a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:3:\"7.4\";s:12:\"is_supported\";b:0;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}','off');
INSERT INTO `wp_options` VALUES (383,'_site_transient_timeout_browser_16fee37559dbd42b448204446d02089f','1783351180','off');
INSERT INTO `wp_options` VALUES (384,'_site_transient_browser_16fee37559dbd42b448204446d02089f','a:10:{s:4:\"name\";s:6:\"Chrome\";s:7:\"version\";s:9:\"149.0.0.0\";s:8:\"platform\";s:7:\"Windows\";s:10:\"update_url\";s:29:\"https://www.google.com/chrome\";s:7:\"img_src\";s:43:\"http://s.w.org/images/browsers/chrome.png?1\";s:11:\"img_src_ssl\";s:44:\"https://s.w.org/images/browsers/chrome.png?1\";s:15:\"current_version\";s:2:\"18\";s:7:\"upgrade\";b:0;s:8:\"insecure\";b:0;s:6:\"mobile\";b:0;}','off');
INSERT INTO `wp_options` VALUES (387,'_site_transient_timeout_poptags_40cd750bba9870f18aada2478b24840a','1782757228','off');
INSERT INTO `wp_options` VALUES (388,'_site_transient_poptags_40cd750bba9870f18aada2478b24840a','O:8:\"stdClass\":100:{s:11:\"woocommerce\";a:3:{s:4:\"name\";s:11:\"woocommerce\";s:4:\"slug\";s:11:\"woocommerce\";s:5:\"count\";i:9761;}s:6:\"widget\";a:3:{s:4:\"name\";s:6:\"widget\";s:4:\"slug\";s:6:\"widget\";s:5:\"count\";i:5057;}s:5:\"admin\";a:3:{s:4:\"name\";s:5:\"admin\";s:4:\"slug\";s:5:\"admin\";s:5:\"count\";i:2905;}s:3:\"seo\";a:3:{s:4:\"name\";s:3:\"seo\";s:4:\"slug\";s:3:\"seo\";s:5:\"count\";i:2861;}s:4:\"post\";a:3:{s:4:\"name\";s:4:\"post\";s:4:\"slug\";s:4:\"post\";s:5:\"count\";i:2801;}s:9:\"shortcode\";a:3:{s:4:\"name\";s:9:\"shortcode\";s:4:\"slug\";s:9:\"shortcode\";s:5:\"count\";i:2299;}s:5:\"posts\";a:3:{s:4:\"name\";s:5:\"posts\";s:4:\"slug\";s:5:\"posts\";s:5:\"count\";i:2199;}s:8:\"comments\";a:3:{s:4:\"name\";s:8:\"comments\";s:4:\"slug\";s:8:\"comments\";s:5:\"count\";i:2007;}s:9:\"ecommerce\";a:3:{s:4:\"name\";s:9:\"ecommerce\";s:4:\"slug\";s:9:\"ecommerce\";s:5:\"count\";i:1854;}s:6:\"images\";a:3:{s:4:\"name\";s:6:\"images\";s:4:\"slug\";s:6:\"images\";s:5:\"count\";i:1745;}s:8:\"security\";a:3:{s:4:\"name\";s:8:\"security\";s:4:\"slug\";s:8:\"security\";s:5:\"count\";i:1741;}s:2:\"ai\";a:3:{s:4:\"name\";s:2:\"AI\";s:4:\"slug\";s:2:\"ai\";s:5:\"count\";i:1672;}s:5:\"image\";a:3:{s:4:\"name\";s:5:\"image\";s:4:\"slug\";s:5:\"image\";s:5:\"count\";i:1636;}s:5:\"email\";a:3:{s:4:\"name\";s:5:\"email\";s:4:\"slug\";s:5:\"email\";s:5:\"count\";i:1620;}s:6:\"google\";a:3:{s:4:\"name\";s:6:\"google\";s:4:\"slug\";s:6:\"google\";s:5:\"count\";i:1570;}s:8:\"facebook\";a:3:{s:4:\"name\";s:8:\"facebook\";s:4:\"slug\";s:8:\"facebook\";s:5:\"count\";i:1522;}s:7:\"twitter\";a:3:{s:4:\"name\";s:7:\"twitter\";s:4:\"slug\";s:7:\"twitter\";s:5:\"count\";i:1513;}s:7:\"gallery\";a:3:{s:4:\"name\";s:7:\"gallery\";s:4:\"slug\";s:7:\"gallery\";s:5:\"count\";i:1437;}s:5:\"login\";a:3:{s:4:\"name\";s:5:\"login\";s:4:\"slug\";s:5:\"login\";s:5:\"count\";i:1374;}s:9:\"gutenberg\";a:3:{s:4:\"name\";s:9:\"gutenberg\";s:4:\"slug\";s:9:\"gutenberg\";s:5:\"count\";i:1340;}s:9:\"analytics\";a:3:{s:4:\"name\";s:9:\"analytics\";s:4:\"slug\";s:9:\"analytics\";s:5:\"count\";i:1325;}s:7:\"sidebar\";a:3:{s:4:\"name\";s:7:\"sidebar\";s:4:\"slug\";s:7:\"sidebar\";s:5:\"count\";i:1324;}s:9:\"elementor\";a:3:{s:4:\"name\";s:9:\"elementor\";s:4:\"slug\";s:9:\"elementor\";s:5:\"count\";i:1287;}s:6:\"social\";a:3:{s:4:\"name\";s:6:\"social\";s:4:\"slug\";s:6:\"social\";s:5:\"count\";i:1201;}s:5:\"block\";a:3:{s:4:\"name\";s:5:\"block\";s:4:\"slug\";s:5:\"block\";s:5:\"count\";i:1168;}s:4:\"page\";a:3:{s:4:\"name\";s:4:\"page\";s:4:\"slug\";s:4:\"page\";s:5:\"count\";i:1155;}s:7:\"payment\";a:3:{s:4:\"name\";s:7:\"payment\";s:4:\"slug\";s:7:\"payment\";s:5:\"count\";i:1155;}s:7:\"content\";a:3:{s:4:\"name\";s:7:\"content\";s:4:\"slug\";s:7:\"content\";s:5:\"count\";i:1135;}s:5:\"video\";a:3:{s:4:\"name\";s:5:\"video\";s:4:\"slug\";s:5:\"video\";s:5:\"count\";i:1127;}s:15:\"payment-gateway\";a:3:{s:4:\"name\";s:15:\"payment gateway\";s:4:\"slug\";s:15:\"payment-gateway\";s:5:\"count\";i:1099;}s:7:\"widgets\";a:3:{s:4:\"name\";s:7:\"widgets\";s:4:\"slug\";s:7:\"widgets\";s:5:\"count\";i:1050;}s:10:\"e-commerce\";a:3:{s:4:\"name\";s:10:\"e-commerce\";s:4:\"slug\";s:10:\"e-commerce\";s:5:\"count\";i:1047;}s:5:\"media\";a:3:{s:4:\"name\";s:5:\"media\";s:4:\"slug\";s:5:\"media\";s:5:\"count\";i:1013;}s:6:\"slider\";a:3:{s:4:\"name\";s:6:\"slider\";s:4:\"slug\";s:6:\"slider\";s:5:\"count\";i:1011;}s:11:\"performance\";a:3:{s:4:\"name\";s:11:\"performance\";s:4:\"slug\";s:11:\"performance\";s:5:\"count\";i:998;}s:4:\"spam\";a:3:{s:4:\"name\";s:4:\"spam\";s:4:\"slug\";s:4:\"spam\";s:5:\"count\";i:980;}s:5:\"links\";a:3:{s:4:\"name\";s:5:\"links\";s:4:\"slug\";s:5:\"links\";s:5:\"count\";i:967;}s:4:\"form\";a:3:{s:4:\"name\";s:4:\"form\";s:4:\"slug\";s:4:\"form\";s:5:\"count\";i:939;}s:6:\"search\";a:3:{s:4:\"name\";s:6:\"search\";s:4:\"slug\";s:6:\"search\";s:5:\"count\";i:926;}s:12:\"contact-form\";a:3:{s:4:\"name\";s:12:\"contact form\";s:4:\"slug\";s:12:\"contact-form\";s:5:\"count\";i:919;}s:6:\"editor\";a:3:{s:4:\"name\";s:6:\"editor\";s:4:\"slug\";s:6:\"editor\";s:5:\"count\";i:866;}s:5:\"embed\";a:3:{s:4:\"name\";s:5:\"embed\";s:4:\"slug\";s:5:\"embed\";s:5:\"count\";i:836;}s:4:\"chat\";a:3:{s:4:\"name\";s:4:\"chat\";s:4:\"slug\";s:4:\"chat\";s:5:\"count\";i:830;}s:4:\"menu\";a:3:{s:4:\"name\";s:4:\"menu\";s:4:\"slug\";s:4:\"menu\";s:5:\"count\";i:805;}s:8:\"shipping\";a:3:{s:4:\"name\";s:8:\"shipping\";s:4:\"slug\";s:8:\"shipping\";s:5:\"count\";i:805;}s:3:\"rss\";a:3:{s:4:\"name\";s:3:\"rss\";s:4:\"slug\";s:3:\"rss\";s:5:\"count\";i:798;}s:10:\"buddypress\";a:3:{s:4:\"name\";s:10:\"buddypress\";s:4:\"slug\";s:10:\"buddypress\";s:5:\"count\";i:783;}s:14:\"contact-form-7\";a:3:{s:4:\"name\";s:14:\"contact form 7\";s:4:\"slug\";s:14:\"contact-form-7\";s:5:\"count\";i:777;}s:3:\"api\";a:3:{s:4:\"name\";s:3:\"api\";s:4:\"slug\";s:3:\"api\";s:5:\"count\";i:766;}s:5:\"pages\";a:3:{s:4:\"name\";s:5:\"pages\";s:4:\"slug\";s:5:\"pages\";s:5:\"count\";i:764;}s:4:\"feed\";a:3:{s:4:\"name\";s:4:\"feed\";s:4:\"slug\";s:4:\"feed\";s:5:\"count\";i:748;}s:9:\"dashboard\";a:3:{s:4:\"name\";s:9:\"dashboard\";s:4:\"slug\";s:9:\"dashboard\";s:5:\"count\";i:747;}s:9:\"marketing\";a:3:{s:4:\"name\";s:9:\"marketing\";s:4:\"slug\";s:9:\"marketing\";s:5:\"count\";i:734;}s:4:\"ajax\";a:3:{s:4:\"name\";s:4:\"ajax\";s:4:\"slug\";s:4:\"ajax\";s:5:\"count\";i:727;}s:8:\"checkout\";a:3:{s:4:\"name\";s:8:\"checkout\";s:4:\"slug\";s:8:\"checkout\";s:5:\"count\";i:725;}s:7:\"chatbot\";a:3:{s:4:\"name\";s:7:\"chatbot\";s:4:\"slug\";s:7:\"chatbot\";s:5:\"count\";i:724;}s:5:\"forms\";a:3:{s:4:\"name\";s:5:\"forms\";s:4:\"slug\";s:5:\"forms\";s:5:\"count\";i:723;}s:7:\"youtube\";a:3:{s:4:\"name\";s:7:\"youtube\";s:4:\"slug\";s:7:\"youtube\";s:5:\"count\";i:714;}s:8:\"category\";a:3:{s:4:\"name\";s:8:\"category\";s:4:\"slug\";s:8:\"category\";s:5:\"count\";i:711;}s:9:\"affiliate\";a:3:{s:4:\"name\";s:9:\"affiliate\";s:4:\"slug\";s:9:\"affiliate\";s:5:\"count\";i:699;}s:10:\"responsive\";a:3:{s:4:\"name\";s:10:\"responsive\";s:4:\"slug\";s:10:\"responsive\";s:5:\"count\";i:685;}s:6:\"blocks\";a:3:{s:4:\"name\";s:6:\"blocks\";s:4:\"slug\";s:6:\"blocks\";s:5:\"count\";i:683;}s:8:\"calendar\";a:3:{s:4:\"name\";s:8:\"calendar\";s:4:\"slug\";s:8:\"calendar\";s:5:\"count\";i:678;}s:8:\"payments\";a:3:{s:4:\"name\";s:8:\"payments\";s:4:\"slug\";s:8:\"payments\";s:5:\"count\";i:674;}s:6:\"events\";a:3:{s:4:\"name\";s:6:\"events\";s:4:\"slug\";s:6:\"events\";s:5:\"count\";i:669;}s:6:\"jquery\";a:3:{s:4:\"name\";s:6:\"jquery\";s:4:\"slug\";s:6:\"jquery\";s:5:\"count\";i:664;}s:5:\"popup\";a:3:{s:4:\"name\";s:5:\"popup\";s:4:\"slug\";s:5:\"popup\";s:5:\"count\";i:662;}s:3:\"css\";a:3:{s:4:\"name\";s:3:\"css\";s:4:\"slug\";s:3:\"css\";s:5:\"count\";i:652;}s:7:\"contact\";a:3:{s:4:\"name\";s:7:\"contact\";s:4:\"slug\";s:7:\"contact\";s:5:\"count\";i:643;}s:10:\"automation\";a:3:{s:4:\"name\";s:10:\"automation\";s:4:\"slug\";s:10:\"automation\";s:5:\"count\";i:628;}s:4:\"link\";a:3:{s:4:\"name\";s:4:\"link\";s:4:\"slug\";s:4:\"link\";s:5:\"count\";i:624;}s:5:\"share\";a:3:{s:4:\"name\";s:5:\"share\";s:4:\"slug\";s:5:\"share\";s:5:\"count\";i:622;}s:10:\"javascript\";a:3:{s:4:\"name\";s:10:\"javascript\";s:4:\"slug\";s:10:\"javascript\";s:5:\"count\";i:616;}s:3:\"ads\";a:3:{s:4:\"name\";s:3:\"ads\";s:4:\"slug\";s:3:\"ads\";s:5:\"count\";i:616;}s:8:\"tracking\";a:3:{s:4:\"name\";s:8:\"tracking\";s:4:\"slug\";s:8:\"tracking\";s:5:\"count\";i:610;}s:10:\"categories\";a:3:{s:4:\"name\";s:10:\"categories\";s:4:\"slug\";s:10:\"categories\";s:5:\"count\";i:589;}s:5:\"theme\";a:3:{s:4:\"name\";s:5:\"theme\";s:4:\"slug\";s:5:\"theme\";s:5:\"count\";i:585;}s:10:\"newsletter\";a:3:{s:4:\"name\";s:10:\"newsletter\";s:4:\"slug\";s:10:\"newsletter\";s:5:\"count\";i:580;}s:6:\"custom\";a:3:{s:4:\"name\";s:6:\"custom\";s:4:\"slug\";s:6:\"custom\";s:5:\"count\";i:575;}s:6:\"button\";a:3:{s:4:\"name\";s:6:\"button\";s:4:\"slug\";s:6:\"button\";s:5:\"count\";i:573;}s:7:\"comment\";a:3:{s:4:\"name\";s:7:\"comment\";s:4:\"slug\";s:7:\"comment\";s:5:\"count\";i:572;}s:9:\"live-chat\";a:3:{s:4:\"name\";s:9:\"live chat\";s:4:\"slug\";s:9:\"live-chat\";s:5:\"count\";i:572;}s:10:\"navigation\";a:3:{s:4:\"name\";s:10:\"navigation\";s:4:\"slug\";s:10:\"navigation\";s:5:\"count\";i:561;}s:12:\"social-media\";a:3:{s:4:\"name\";s:12:\"social media\";s:4:\"slug\";s:12:\"social-media\";s:5:\"count\";i:554;}s:5:\"users\";a:3:{s:4:\"name\";s:5:\"users\";s:4:\"slug\";s:5:\"users\";s:5:\"count\";i:551;}s:6:\"import\";a:3:{s:4:\"name\";s:6:\"import\";s:4:\"slug\";s:6:\"import\";s:5:\"count\";i:548;}s:4:\"tags\";a:3:{s:4:\"name\";s:4:\"tags\";s:4:\"slug\";s:4:\"tags\";s:5:\"count\";i:547;}s:7:\"booking\";a:3:{s:4:\"name\";s:7:\"booking\";s:4:\"slug\";s:7:\"booking\";s:5:\"count\";i:546;}s:4:\"user\";a:3:{s:4:\"name\";s:4:\"user\";s:4:\"slug\";s:4:\"user\";s:5:\"count\";i:540;}s:8:\"redirect\";a:3:{s:4:\"name\";s:8:\"redirect\";s:4:\"slug\";s:8:\"redirect\";s:5:\"count\";i:538;}s:4:\"gdpr\";a:3:{s:4:\"name\";s:4:\"GDPR\";s:4:\"slug\";s:4:\"gdpr\";s:5:\"count\";i:533;}s:6:\"mobile\";a:3:{s:4:\"name\";s:6:\"mobile\";s:4:\"slug\";s:6:\"mobile\";s:5:\"count\";i:532;}s:7:\"gateway\";a:3:{s:4:\"name\";s:7:\"gateway\";s:4:\"slug\";s:7:\"gateway\";s:5:\"count\";i:526;}s:5:\"cache\";a:3:{s:4:\"name\";s:5:\"cache\";s:4:\"slug\";s:5:\"cache\";s:5:\"count\";i:517;}s:10:\"statistics\";a:3:{s:4:\"name\";s:10:\"statistics\";s:4:\"slug\";s:10:\"statistics\";s:5:\"count\";i:512;}s:12:\"notification\";a:3:{s:4:\"name\";s:12:\"notification\";s:4:\"slug\";s:12:\"notification\";s:5:\"count\";i:505;}s:13:\"accessibility\";a:3:{s:4:\"name\";s:13:\"accessibility\";s:4:\"slug\";s:13:\"accessibility\";s:5:\"count\";i:488;}s:8:\"products\";a:3:{s:4:\"name\";s:8:\"products\";s:4:\"slug\";s:8:\"products\";s:5:\"count\";i:482;}s:5:\"stats\";a:3:{s:4:\"name\";s:5:\"stats\";s:4:\"slug\";s:5:\"stats\";s:5:\"count\";i:477;}s:7:\"reviews\";a:3:{s:4:\"name\";s:7:\"reviews\";s:4:\"slug\";s:7:\"reviews\";s:5:\"count\";i:474;}}','off');
INSERT INTO `wp_options` VALUES (391,'ai1wm_secret_key','HDNo3g6JhJdJ','auto');
INSERT INTO `wp_options` VALUES (392,'ai1wm_status_gasfoggn2w48','a:3:{s:4:\"type\";s:8:\"download\";s:7:\"message\";s:358:\"<a href=\"http://raastenraah.local/wp-content/ai1wm-backups/raastenraah-local-20260629-152930-wy131iqjokaf.wpress\" class=\"ai1wm-button-green ai1wm-emphasize ai1wm-button-download\" title=\"raastenraah.local\" download=\"raastenraah-local-20260629-152930-wy131iqjokaf.wpress\">\n							<span>Download raastenraah.local</span>\n							<em>Size: 141 MB</em>\n							</a>\";s:7:\"archive\";s:53:\"raastenraah-local-20260629-152930-wy131iqjokaf.wpress\";}','off');
INSERT INTO `wp_options` VALUES (393,'ai1wm_status','a:2:{s:4:\"type\";s:8:\"download\";s:7:\"message\";s:358:\"<a href=\"http://raastenraah.local/wp-content/ai1wm-backups/raastenraah-local-20260629-152930-wy131iqjokaf.wpress\" class=\"ai1wm-button-green ai1wm-emphasize ai1wm-button-download\" title=\"raastenraah.local\" download=\"raastenraah-local-20260629-152930-wy131iqjokaf.wpress\">\n							<span>Download raastenraah.local</span>\n							<em>Size: 141 MB</em>\n							</a>\";}','auto');
INSERT INTO `wp_options` VALUES (400,'_site_transient_ai1wm_last_check_for_updates','1782753970','off');
INSERT INTO `wp_options` VALUES (401,'ai1wm_updater','a:0:{}','auto');
INSERT INTO `wp_options` VALUES (403,'_site_transient_timeout_theme_roots','1782755850','off');
INSERT INTO `wp_options` VALUES (404,'_site_transient_theme_roots','a:4:{s:14:\"raasten-modern\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";}','off');
INSERT INTO `wp_options` VALUES (405,'_site_transient_timeout_wp_theme_files_patterns-7a8e49c42026588a6a993b446ee1131b','1782757583','off');
INSERT INTO `wp_options` VALUES (406,'_site_transient_wp_theme_files_patterns-7a8e49c42026588a6a993b446ee1131b','a:2:{s:7:\"version\";s:3:\"1.0\";s:8:\"patterns\";a:0:{}}','off');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=583 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_postmeta`
--

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES (2,3,'_wp_page_template','default');
INSERT INTO `wp_postmeta` VALUES (4,7,'_edit_lock','1772911273:1');
INSERT INTO `wp_postmeta` VALUES (8,10,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (9,10,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (10,10,'_menu_item_object_id','7');
INSERT INTO `wp_postmeta` VALUES (11,10,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (12,10,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (13,10,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (14,10,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (15,10,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (16,10,'_menu_item_orphaned','1772895505');
INSERT INTO `wp_postmeta` VALUES (26,12,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (27,12,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (28,12,'_menu_item_object_id','7');
INSERT INTO `wp_postmeta` VALUES (29,12,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (30,12,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (31,12,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (32,12,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (33,12,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (35,13,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (36,13,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (37,13,'_menu_item_object_id','7');
INSERT INTO `wp_postmeta` VALUES (38,13,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (39,13,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (40,13,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (41,13,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (42,13,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (43,13,'_menu_item_orphaned','1772896515');
INSERT INTO `wp_postmeta` VALUES (44,15,'_edit_lock','1773000777:1');
INSERT INTO `wp_postmeta` VALUES (45,17,'_edit_lock','1773000946:1');
INSERT INTO `wp_postmeta` VALUES (46,19,'_edit_lock','1773002490:1');
INSERT INTO `wp_postmeta` VALUES (47,21,'_edit_lock','1773001291:1');
INSERT INTO `wp_postmeta` VALUES (48,23,'_edit_lock','1773001759:1');
INSERT INTO `wp_postmeta` VALUES (49,25,'_edit_lock','1773002799:1');
INSERT INTO `wp_postmeta` VALUES (104,33,'_edit_lock','1773003478:1');
INSERT INTO `wp_postmeta` VALUES (105,35,'_edit_lock','1773004022:1');
INSERT INTO `wp_postmeta` VALUES (106,37,'_edit_lock','1773003776:1');
INSERT INTO `wp_postmeta` VALUES (107,39,'_edit_lock','1773003581:1');
INSERT INTO `wp_postmeta` VALUES (108,41,'_edit_lock','1773004168:1');
INSERT INTO `wp_postmeta` VALUES (109,43,'_edit_lock','1773004417:1');
INSERT INTO `wp_postmeta` VALUES (128,47,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (129,47,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (130,47,'_menu_item_object_id','39');
INSERT INTO `wp_postmeta` VALUES (131,47,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (132,47,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (133,47,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (134,47,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (135,47,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (136,47,'_menu_item_orphaned','1772984593');
INSERT INTO `wp_postmeta` VALUES (137,48,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (138,48,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (139,48,'_menu_item_object_id','37');
INSERT INTO `wp_postmeta` VALUES (140,48,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (141,48,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (142,48,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (143,48,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (144,48,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (145,48,'_menu_item_orphaned','1772984594');
INSERT INTO `wp_postmeta` VALUES (146,49,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (147,49,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (148,49,'_menu_item_object_id','35');
INSERT INTO `wp_postmeta` VALUES (149,49,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (150,49,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (151,49,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (152,49,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (153,49,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (154,49,'_menu_item_orphaned','1772984594');
INSERT INTO `wp_postmeta` VALUES (155,50,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (156,50,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (157,50,'_menu_item_object_id','33');
INSERT INTO `wp_postmeta` VALUES (158,50,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (159,50,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (160,50,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (161,50,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (162,50,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (163,50,'_menu_item_orphaned','1772984594');
INSERT INTO `wp_postmeta` VALUES (308,12,'_wp_old_date','2026-03-07');
INSERT INTO `wp_postmeta` VALUES (417,79,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (418,79,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (419,79,'_menu_item_object_id','25');
INSERT INTO `wp_postmeta` VALUES (420,79,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (421,79,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (422,79,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (423,79,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (424,79,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (426,80,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (427,80,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (428,80,'_menu_item_object_id','23');
INSERT INTO `wp_postmeta` VALUES (429,80,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (430,80,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (431,80,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (432,80,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (433,80,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (435,81,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (436,81,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (437,81,'_menu_item_object_id','21');
INSERT INTO `wp_postmeta` VALUES (438,81,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (439,81,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (440,81,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (441,81,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (442,81,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (444,82,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (445,82,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (446,82,'_menu_item_object_id','19');
INSERT INTO `wp_postmeta` VALUES (447,82,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (448,82,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (449,82,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (450,82,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (451,82,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (453,83,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (454,83,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (455,83,'_menu_item_object_id','17');
INSERT INTO `wp_postmeta` VALUES (456,83,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (457,83,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (458,83,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (459,83,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (460,83,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (462,84,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (463,84,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (464,84,'_menu_item_object_id','15');
INSERT INTO `wp_postmeta` VALUES (465,84,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (466,84,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (467,84,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (468,84,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (469,84,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (471,85,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (472,85,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (473,85,'_menu_item_object_id','39');
INSERT INTO `wp_postmeta` VALUES (474,85,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (475,85,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (476,85,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (477,85,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (478,85,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (480,86,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (481,86,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (482,86,'_menu_item_object_id','37');
INSERT INTO `wp_postmeta` VALUES (483,86,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (484,86,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (485,86,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (486,86,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (487,86,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (489,87,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (490,87,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (491,87,'_menu_item_object_id','35');
INSERT INTO `wp_postmeta` VALUES (492,87,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (493,87,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (494,87,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (495,87,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (496,87,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (498,88,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (499,88,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (500,88,'_menu_item_object_id','33');
INSERT INTO `wp_postmeta` VALUES (501,88,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (502,88,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (503,88,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (504,88,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (505,88,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (507,89,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (508,89,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (509,89,'_menu_item_object_id','43');
INSERT INTO `wp_postmeta` VALUES (510,89,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (511,89,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (512,89,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (513,89,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (514,89,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (516,90,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (517,90,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (518,90,'_menu_item_object_id','41');
INSERT INTO `wp_postmeta` VALUES (519,90,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (520,90,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (521,90,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (522,90,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (523,90,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (526,15,'_wp_page_template','page-quran.php');
INSERT INTO `wp_postmeta` VALUES (527,17,'_wp_page_template','page-tafseer.php');
INSERT INTO `wp_postmeta` VALUES (529,15,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (530,15,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (531,93,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (532,94,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (534,96,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (536,98,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (537,99,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (538,21,'_wp_page_template','page-sahaba.php');
INSERT INTO `wp_postmeta` VALUES (539,23,'_wp_page_template','page-imma.php');
INSERT INTO `wp_postmeta` VALUES (540,19,'_wp_page_template','page-hadith.php');
INSERT INTO `wp_postmeta` VALUES (541,104,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (542,25,'_wp_page_template','page-history.php');
INSERT INTO `wp_postmeta` VALUES (543,33,'_wp_page_template','page-balochi.php');
INSERT INTO `wp_postmeta` VALUES (544,39,'_wp_page_template','page-kagdo.php');
INSERT INTO `wp_postmeta` VALUES (545,37,'_wp_page_template','page-mat-gahar.php');
INSERT INTO `wp_postmeta` VALUES (546,35,'_wp_page_template','page-modern-muslim.php');
INSERT INTO `wp_postmeta` VALUES (547,41,'_wp_page_template','page-audio.php');
INSERT INTO `wp_postmeta` VALUES (548,43,'_wp_page_template','page-web-media.php');
INSERT INTO `wp_postmeta` VALUES (549,113,'_edit_lock','1773005130:1');
INSERT INTO `wp_postmeta` VALUES (550,113,'_wp_page_template','page-azan.php');
INSERT INTO `wp_postmeta` VALUES (552,117,'_edit_lock','1773005074:1');
INSERT INTO `wp_postmeta` VALUES (553,117,'_wp_page_template','page-prayer-times.php');
INSERT INTO `wp_postmeta` VALUES (554,120,'_edit_lock','1773005258:1');
INSERT INTO `wp_postmeta` VALUES (555,120,'_wp_page_template','page-zakat.php');
INSERT INTO `wp_postmeta` VALUES (556,122,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (557,123,'_edit_lock','1773005656:1');
INSERT INTO `wp_postmeta` VALUES (558,123,'_wp_page_template','page-ramadan.php');
INSERT INTO `wp_postmeta` VALUES (559,125,'footnotes','');
INSERT INTO `wp_postmeta` VALUES (560,127,'_edit_lock','1773005701:1');
INSERT INTO `wp_postmeta` VALUES (561,127,'_wp_page_template','page-contact.php');
INSERT INTO `wp_postmeta` VALUES (563,130,'_edit_lock','1773005924:1');
INSERT INTO `wp_postmeta` VALUES (564,130,'_wp_page_template','page-gallery.php');
INSERT INTO `wp_postmeta` VALUES (565,132,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (566,132,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (567,132,'_menu_item_object_id','130');
INSERT INTO `wp_postmeta` VALUES (568,132,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (569,132,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (570,132,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (571,132,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (572,132,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (573,132,'_menu_item_orphaned','1773005959');
INSERT INTO `wp_postmeta` VALUES (574,133,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (575,133,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (576,133,'_menu_item_object_id','127');
INSERT INTO `wp_postmeta` VALUES (577,133,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (578,133,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (579,133,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (580,133,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (581,133,'_menu_item_url','');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint unsigned NOT NULL DEFAULT '0',
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_title` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_excerpt` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `post_password` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `post_name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `to_ping` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `pinged` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_parent` bigint unsigned NOT NULL DEFAULT '0',
  `guid` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `menu_order` int NOT NULL DEFAULT '0',
  `post_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_count` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=135 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_posts`
--

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES (1,1,'2026-03-06 19:03:41','2026-03-06 19:03:41','<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->','Hello world!','','publish','open','open','','hello-world','','','2026-03-06 19:03:41','2026-03-06 19:03:41','',0,'http://raastenraah.local/?p=1',0,'post','',1);
INSERT INTO `wp_posts` VALUES (3,1,'2026-03-06 19:03:41','2026-03-06 19:03:41','<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we are</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Our website address is: http://raastenraah.local.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comments</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Media</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Embedded content from other websites</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we share your data with</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How long we retain your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What rights you have over your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Where your data is sent</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p>\n<!-- /wp:paragraph -->\n','Privacy Policy','','draft','closed','open','','privacy-policy','','','2026-03-06 19:03:41','2026-03-06 19:03:41','',0,'http://raastenraah.local/?page_id=3',0,'page','',0);
INSERT INTO `wp_posts` VALUES (4,0,'2026-03-06 19:04:45','2026-03-06 19:04:45','<!-- wp:page-list /-->','Navigation','','publish','closed','closed','','navigation','','','2026-03-06 19:04:45','2026-03-06 19:04:45','',0,'http://raastenraah.local/navigation/',0,'wp_navigation','',0);
INSERT INTO `wp_posts` VALUES (7,1,'2026-03-07 14:55:38','2026-03-07 14:55:38','','اولی تاک','','publish','closed','closed','','home','','','2026-03-07 15:18:59','2026-03-07 15:18:59','',0,'http://raastenraah.local/?page_id=7',0,'page','',0);
INSERT INTO `wp_posts` VALUES (8,1,'2026-03-07 14:55:38','2026-03-07 14:55:38','','Home','','inherit','closed','closed','','7-revision-v1','','','2026-03-07 14:55:38','2026-03-07 14:55:38','',7,'http://raastenraah.local/?p=8',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (10,1,'2026-03-07 14:58:25','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-03-07 14:58:25','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=10',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (12,1,'2026-03-08 21:40:13','2026-03-07 15:12:22',' ','','','publish','closed','closed','','12','','','2026-03-08 21:40:13','2026-03-08 21:40:13','',0,'http://raastenraah.local/?p=12',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (13,1,'2026-03-07 15:15:15','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-03-07 15:15:15','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=13',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (14,1,'2026-03-07 15:18:59','2026-03-07 15:18:59','','اولی تاک','','inherit','closed','closed','','7-revision-v1','','','2026-03-07 15:18:59','2026-03-07 15:18:59','',7,'http://raastenraah.local/?p=14',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (15,1,'2026-03-08 15:24:45','2026-03-08 15:24:45','<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:html -->\n<div class=\"surah-section\">\n    <h2 class=\"surah-name\">سورة الفاتحة</h2>\n    <div class=\"bismillah\">بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ</div>\n    \n    <div class=\"ayat-row\">\n        <span class=\"arabic-font\">الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ﴿١﴾</span>\n        <p class=\"translation\">سب تعریفیں اللہ ہی کے لیے ہیں جو تمام جہانوں کا پالنے والا ہے</p>\n    </div>\n</div>\n<!-- /wp:html -->','تلاوت قرآن کریم','','publish','closed','closed','','%d8%aa%d9%84%d8%a7%d9%88%d8%aa-%d9%82%d8%b1%d8%a2%d9%86-%da%a9%d8%b1%db%8c%d9%85','','','2026-03-08 20:12:51','2026-03-08 20:12:51','',0,'http://raastenraah.local/?page_id=15',0,'page','',0);
INSERT INTO `wp_posts` VALUES (16,1,'2026-03-08 15:24:45','2026-03-08 15:24:45','','تلاوت قرآن کریم','','inherit','closed','closed','','15-revision-v1','','','2026-03-08 15:24:45','2026-03-08 15:24:45','',15,'http://raastenraah.local/?p=16',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (17,1,'2026-03-08 15:25:37','2026-03-08 15:25:37','<!-- wp:html -->\n<div class=\"tafseer-box\">\n    <div class=\"ayat-display\">\n        <span class=\"arabic-text\">الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ﴿١﴾</span>\n    </div>\n    \n    <div class=\"tafseer-text\">\n        <h3>تفسیرِ ابنِ کثیر:</h3>\n        <p>\n            اللہ تعالیٰ نے اپنی کتاب کی ابتدا اپنی حمد سے کی ہے۔ \"حمد\" کے معنی ہیں زبان سے کسی کی ایسی تعریف کرنا جو اس کے اختیاری کمالات پر مبنی ہو...\n        </p>\n    </div>\n    \n    <div class=\"tafseer-reference\">\n        <span>حوالہ: جلد 1، صفحہ 45</span>\n    </div>\n</div>\n<!-- /wp:html -->','تفسیر قرآن','','publish','closed','closed','','%d8%aa%d9%81%d8%b3%db%8c%d8%b1-%d9%82%d8%b1%d8%a2%d9%86','','','2026-03-08 20:13:36','2026-03-08 20:13:36','',0,'http://raastenraah.local/?page_id=17',0,'page','',0);
INSERT INTO `wp_posts` VALUES (18,1,'2026-03-08 15:25:37','2026-03-08 15:25:37','','تفسیر قرآن','','inherit','closed','closed','','17-revision-v1','','','2026-03-08 15:25:37','2026-03-08 15:25:37','',17,'http://raastenraah.local/?p=18',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (19,1,'2026-03-08 15:26:48','2026-03-08 15:26:48','<!-- wp:html -->\n<div class=\"hadith-box\">\n    <span class=\"hadith-arabic\">قَالَ رَسُولُ اللَّهِ ﷺ: «خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ»</span>\n    <div class=\"hadith-urdu\">\n        رسول اللہ ﷺ نے فرمایا: \"تم میں سے بہترین شخص وہ ہے جو قرآن سیکھے اور اسے دوسروں کو سکھائے۔\"\n    </div>\n    <div class=\"hadith-ref\">صحیح بخاری: 5027</div>\n</div>\n<div class=\"hadith-box\">\n    <span class=\"hadith-arabic\">«مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا، سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ»</span>\n    <div class=\"hadith-urdu\">\n        رسول اللہ ﷺ نے فرمایا: \"جو شخص علم کی تلاش میں کسی راستے پر چلے، اللہ تعالیٰ اس کے بدلے اس کے لیے جنت کا راستہ آسان کر دیتا ہے۔\"\n    </div>\n    <div class=\"hadith-ref\">\n        <span><i class=\"fa-solid fa-book\"></i> صحیح مسلم: 2699</span>\n    </div>\n</div>\n\n<!-- /wp:html -->','حدیث نبوی','','publish','closed','closed','','%d8%ad%d8%af%db%8c%d8%ab-%d9%86%d8%a8%d9%88%db%8c','','','2026-03-08 20:34:27','2026-03-08 20:34:27','',0,'http://raastenraah.local/?page_id=19',0,'page','',0);
INSERT INTO `wp_posts` VALUES (20,1,'2026-03-08 15:26:48','2026-03-08 15:26:48','','حدیث نبوی','','inherit','closed','closed','','19-revision-v1','','','2026-03-08 15:26:48','2026-03-08 15:26:48','',19,'http://raastenraah.local/?p=20',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (21,1,'2026-03-08 15:27:12','2026-03-08 15:27:12','<!-- wp:html -->\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>حضرت ابوبکر صدیق رضی اللہ عنہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ رضی اللہ عنہ مردوں میں سب سے پہلے اسلام لانے والے اور نبی کریم ﷺ کے قریبی ساتھی تھے۔ آپ اسلام کے پہلے خلیفہ بنے اور دین کی اشاعت میں بے مثال قربانیاں دیں...</p>\n        </div>\n    </div>\n</div>\n\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>حضرت عمر فاروق رضی اللہ عنہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ رضی اللہ عنہ اسلام کے دوسرے خلیفہ تھے۔ آپ کے دورِ خلافت میں عدل و انصاف کی مثالیں قائم ہوئیں اور اسلامی سلطنت کی سرحدیں بہت وسیع ہوئیں...</p>\n        </div>\n    </div>\n</div>\n<!-- /wp:html -->','صحابہ اکرام','','publish','closed','closed','','%d8%b5%d8%ad%d8%a7%d8%a8%db%81-%d8%a7%da%a9%d8%b1%d8%a7%d9%85','','','2026-03-08 20:16:36','2026-03-08 20:16:36','',0,'http://raastenraah.local/?page_id=21',0,'page','',0);
INSERT INTO `wp_posts` VALUES (22,1,'2026-03-08 15:27:12','2026-03-08 15:27:12','','صحابہ اکرام','','inherit','closed','closed','','21-revision-v1','','','2026-03-08 15:27:12','2026-03-08 15:27:12','',21,'http://raastenraah.local/?p=22',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (23,1,'2026-03-08 15:27:41','2026-03-08 15:27:41','<!-- wp:html -->\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>امام ابو حنیفہ رحمہ اللہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ فقہ حنفی کے بانی اور عظیم محدث تھے۔ آپ کی علمی خدمات اور تقویٰ پوری امتِ مسلمہ کے لیے مشعلِ راہ ہے...</p>\n        </div>\n    </div>\n</div>\n\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>امام شافعی رحمہ اللہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ فقہ شافعی کے بانی اور علم و ادب کے ماہر تھے۔ آپ نے احادیث اور فقہ کے امتزاج سے اسلامی قوانین کو مرتب کیا...</p>\n        </div>\n    </div>\n</div>\n<!-- /wp:html -->','ائمہ اکرام','','publish','closed','closed','','%d8%a7%d8%a6%d9%85%db%81-%d8%a7%da%a9%d8%b1%d8%a7%d9%85','','','2026-03-08 20:22:21','2026-03-08 20:22:21','',0,'http://raastenraah.local/?page_id=23',0,'page','',0);
INSERT INTO `wp_posts` VALUES (24,1,'2026-03-08 15:27:41','2026-03-08 15:27:41','','ائمہ اکرام','','inherit','closed','closed','','23-revision-v1','','','2026-03-08 15:27:41','2026-03-08 15:27:41','',23,'http://raastenraah.local/?p=24',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (25,1,'2026-03-08 15:28:49','2026-03-08 15:28:49','<!-- wp:html -->\n<div class=\"history-timeline\">\n    <div class=\"history-event\">\n        <span class=\"event-date\">1 ہجری</span>\n        <div class=\"event-details\">\n            <p>نبی کریم ﷺ کی مکہ سے مدینہ ہجرت اور پہلی اسلامی ریاست کا قیام۔</p>\n        </div>\n    </div>\n\n    <div class=\"history-event\">\n        <span class=\"event-date\">2 ہجری</span>\n        <div class=\"event-details\">\n            <p>غزوہ بدر - حق اور باطل کے درمیان پہلا بڑا معرکہ جس میں مسلمانوں کو فتح حاصل ہوئی۔</p>\n        </div>\n    </div>\n</div>\n<!-- /wp:html -->','تاریخ اسلام','','publish','closed','closed','','%d8%aa%d8%a7%d8%b1%db%8c%d8%ae-%d8%a7%d8%b3%d9%84%d8%a7%d9%85','','','2026-03-08 20:42:19','2026-03-08 20:42:19','',0,'http://raastenraah.local/?page_id=25',0,'page','',0);
INSERT INTO `wp_posts` VALUES (26,1,'2026-03-08 15:28:50','2026-03-08 15:28:50','','تاریخ اسلام','','inherit','closed','closed','','25-revision-v1','','','2026-03-08 15:28:50','2026-03-08 15:28:50','',25,'http://raastenraah.local/?p=26',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (33,1,'2026-03-08 15:39:11','2026-03-08 15:39:11','<!-- wp:html -->\n<div class=\"balochi-content-box\">\n    <span class=\"poet-name\">مست توکلی</span>\n    <div class=\"poetry-text\">\n        <p>بیا پہ مئی دیوان ءَ، مئی وشیں لبزانک ءَ</p>\n        <p>بلوچی میار جلیں، مئی جندئے پجار ءَ</p>\n    </div>\n</div>\n\n<div class=\"balochi-content-box\">\n    <span class=\"poet-name\">سید ظہور شاہ ہاشمی</span>\n    <div class=\"poetry-text\">\n        <p>نازیناں تئی نام ءَ، اے گلیں مئی وتن</p>\n    </div>\n</div>\n<!-- /wp:html -->','بلوچی لبزانک','','publish','closed','closed','','%d8%a8%d9%84%d9%88%da%86%db%8c-%d9%84%d8%a8%d8%b2%d8%a7%d9%86%da%a9','','','2026-03-08 20:47:11','2026-03-08 20:47:11','',0,'http://raastenraah.local/?page_id=33',0,'page','',0);
INSERT INTO `wp_posts` VALUES (34,1,'2026-03-08 15:39:11','2026-03-08 15:39:11','','بلوچی لبزانک','','inherit','closed','closed','','33-revision-v1','','','2026-03-08 15:39:11','2026-03-08 15:39:11','',33,'http://raastenraah.local/?p=34',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (35,1,'2026-03-08 15:39:35','2026-03-08 15:39:35','<!-- wp:html -->\n<div class=\"modern-info-box\">\n    <p>آج کی تیزی سے بدلتی ہوئی دنیا میں مسلمانوں کو درپیش چیلنجز اور ان کے حل کے حوالے سے فکری اور عملی گفتگو...</p>\n</div>\n<!-- /wp:html -->','مسلمان مروچی ءیں چہان','','publish','closed','closed','','%d9%85%d8%b3%d9%84%d9%85%d8%a7%d9%86-%d9%85%d8%b1%d9%88%da%86%db%8c-%d8%a1%db%8c%da%ba-%da%86%db%81%d8%a7%d9%86','','','2026-03-08 21:04:37','2026-03-08 21:04:37','',0,'http://raastenraah.local/?page_id=35',0,'page','',0);
INSERT INTO `wp_posts` VALUES (36,1,'2026-03-08 15:39:35','2026-03-08 15:39:35','','مسلمان مروچی ءیں چہان','','inherit','closed','closed','','35-revision-v1','','','2026-03-08 15:39:35','2026-03-08 15:39:35','',35,'http://raastenraah.local/?p=36',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (37,1,'2026-03-08 15:39:59','2026-03-08 15:39:59','<!-- wp:html -->\n<div class=\"dewan-info-box\">\n    <span class=\"dewan-title\">دیوان کا مقصد</span>\n    <p>اس دیوان کا مقصد خواتین کی تعلیم و تربیت، اسلامی روایات کی پاسداری اور معاشرتی مسائل پر بات چیت کے لیے ایک پلیٹ فارم مہیا کرنا ہے...</p>\n</div>\n<!-- /wp:html -->','ماتء گہارانی دیوان','','publish','closed','closed','','%d9%85%d8%a7%d8%aa%d8%a1-%da%af%db%81%d8%a7%d8%b1%d8%a7%d9%86%db%8c-%d8%af%db%8c%d9%88%d8%a7%d9%86','','','2026-03-08 21:02:12','2026-03-08 21:02:12','',0,'http://raastenraah.local/?page_id=37',0,'page','',0);
INSERT INTO `wp_posts` VALUES (38,1,'2026-03-08 15:39:59','2026-03-08 15:39:59','','ماتء گہارانی دیوان','','inherit','closed','closed','','37-revision-v1','','','2026-03-08 15:39:59','2026-03-08 15:39:59','',37,'http://raastenraah.local/?p=38',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (39,1,'2026-03-08 15:40:21','2026-03-08 15:40:21','<!-- wp:html -->\n<div class=\"kagdo-info-box\">\n    <span class=\"kagdo-title\">کراچی کی ثقافت</span>\n    <p>کراچی نہ صرف روشنیوں کا شہر ہے بلکہ یہ مختلف ثقافتوں اور تہذیبوں کا گہوارہ بھی ہے۔ یہاں کی سماجی زندگی اور روایات اپنی مثال آپ ہیں...</p>\n</div>\n<!-- /wp:html -->','کاگدو کراچ','','publish','closed','closed','','%da%a9%d8%a7%da%af%d8%af%d9%88-%da%a9%d8%b1%d8%a7%da%86','','','2026-03-08 20:58:39','2026-03-08 20:58:39','',0,'http://raastenraah.local/?page_id=39',0,'page','',0);
INSERT INTO `wp_posts` VALUES (40,1,'2026-03-08 15:40:21','2026-03-08 15:40:21','','کاگدو کراچ','','inherit','closed','closed','','39-revision-v1','','','2026-03-08 15:40:21','2026-03-08 15:40:21','',39,'http://raastenraah.local/?p=40',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (41,1,'2026-03-08 15:40:44','2026-03-08 15:40:44','<!-- wp:html -->\n<div class=\"audio-list\">\n    <div class=\"audio-item\">\n        <div class=\"audio-info\">تلاوتِ قرآنِ کریم - سورہ الفاتحہ</div>\n        <audio controls class=\"audio-player\">\n            <source src=\"آپ_کی_آڈیو_فائل_کا_لنک\" type=\"audio/mpeg\">\n            آپ کا براؤزر آڈیو پلیئر کو سپورٹ نہیں کرتا۔\n        </audio>\n    </div>\n\n    <div class=\"audio-item\">\n        <div class=\"audio-info\">بیان - فضائلِ صحابہ کرام</div>\n        <audio controls class=\"audio-player\">\n            <source src=\"دوسری_آڈیو_فائل_کا_لنک\" type=\"audio/mpeg\">\n        </audio>\n    </div>\n</div>\n<!-- /wp:html -->','آڈیو گیلری','','publish','closed','closed','','%d8%a2%da%88%db%8c%d9%88-%da%af%db%8c%d9%84%d8%b1%db%8c','','','2026-03-08 21:07:39','2026-03-08 21:07:39','',0,'http://raastenraah.local/?page_id=41',0,'page','',0);
INSERT INTO `wp_posts` VALUES (42,1,'2026-03-08 15:40:44','2026-03-08 15:40:44','','آڈیو گیلری','','inherit','closed','closed','','41-revision-v1','','','2026-03-08 15:40:44','2026-03-08 15:40:44','',41,'http://raastenraah.local/?p=42',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (43,1,'2026-03-08 15:41:10','2026-03-08 15:41:10','<!-- wp:html -->\n<div class=\"video-grid\">\n    <div class=\"video-item\">\n        <div class=\"video-wrapper\">\n            <iframe src=\"https://www.youtube.com/embed/آپ_کی_ویڈیو_آئی_ڈی\" frameborder=\"0\" allowfullscreen></iframe>\n        </div>\n        <div class=\"video-caption\">اسلامی تاریخ - مختصر ڈاکومنٹری</div>\n    </div>\n\n    <div class=\"video-item\">\n        <div class=\"video-wrapper\">\n            <iframe src=\"https://www.youtube.com/embed/دوسری_ویڈیو_آئی_ڈی\" frameborder=\"0\" allowfullscreen></iframe>\n        </div>\n        <div class=\"video-caption\">قرآنی واقعات اور اسباق</div>\n    </div>\n</div>\n<!-- /wp:html -->','آن ویب میڈیا گیلری','','publish','closed','closed','','%d8%a2%d9%86-%d9%88%db%8c%d8%a8-%d9%85%db%8c%da%88%db%8c%d8%a7-%da%af%db%8c%d9%84%d8%b1%db%8c','','','2026-03-08 21:10:03','2026-03-08 21:10:03','',0,'http://raastenraah.local/?page_id=43',0,'page','',0);
INSERT INTO `wp_posts` VALUES (44,1,'2026-03-08 15:41:10','2026-03-08 15:41:10','','آن ویب میڈیا گیلری','','inherit','closed','closed','','43-revision-v1','','','2026-03-08 15:41:10','2026-03-08 15:41:10','',43,'http://raastenraah.local/?p=44',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (47,1,'2026-03-08 15:43:13','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-03-08 15:43:13','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=47',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (48,1,'2026-03-08 15:43:13','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-03-08 15:43:13','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=48',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (49,1,'2026-03-08 15:43:14','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-03-08 15:43:14','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=49',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (50,1,'2026-03-08 15:43:14','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-03-08 15:43:14','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=50',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (79,1,'2026-03-08 16:30:28','2026-03-08 16:30:28',' ','','','publish','closed','closed','','79','','','2026-03-08 16:30:28','2026-03-08 16:30:28','',0,'http://raastenraah.local/?p=79',6,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (80,1,'2026-03-08 16:30:28','2026-03-08 16:30:28',' ','','','publish','closed','closed','','80','','','2026-03-08 16:30:28','2026-03-08 16:30:28','',0,'http://raastenraah.local/?p=80',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (81,1,'2026-03-08 16:30:28','2026-03-08 16:30:28',' ','','','publish','closed','closed','','81','','','2026-03-08 16:30:28','2026-03-08 16:30:28','',0,'http://raastenraah.local/?p=81',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (82,1,'2026-03-08 16:30:28','2026-03-08 16:30:28',' ','','','publish','closed','closed','','82','','','2026-03-08 16:30:28','2026-03-08 16:30:28','',0,'http://raastenraah.local/?p=82',5,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (83,1,'2026-03-08 16:30:28','2026-03-08 16:30:28',' ','','','publish','closed','closed','','83','','','2026-03-08 16:30:28','2026-03-08 16:30:28','',0,'http://raastenraah.local/?p=83',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (84,1,'2026-03-08 16:30:28','2026-03-08 16:30:28',' ','','','publish','closed','closed','','84','','','2026-03-08 16:30:28','2026-03-08 16:30:28','',0,'http://raastenraah.local/?p=84',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (85,1,'2026-03-08 16:31:30','2026-03-08 16:31:30',' ','','','publish','closed','closed','','85','','','2026-03-08 16:31:30','2026-03-08 16:31:30','',0,'http://raastenraah.local/?p=85',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (86,1,'2026-03-08 16:31:30','2026-03-08 16:31:30',' ','','','publish','closed','closed','','86','','','2026-03-08 16:31:30','2026-03-08 16:31:30','',0,'http://raastenraah.local/?p=86',4,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (87,1,'2026-03-08 16:31:30','2026-03-08 16:31:30',' ','','','publish','closed','closed','','87','','','2026-03-08 16:31:30','2026-03-08 16:31:30','',0,'http://raastenraah.local/?p=87',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (88,1,'2026-03-08 16:31:30','2026-03-08 16:31:30',' ','','','publish','closed','closed','','88','','','2026-03-08 16:31:30','2026-03-08 16:31:30','',0,'http://raastenraah.local/?p=88',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (89,1,'2026-03-08 16:32:13','2026-03-08 16:32:13',' ','','','publish','closed','closed','','89','','','2026-03-08 16:32:13','2026-03-08 16:32:13','',0,'http://raastenraah.local/?p=89',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (90,1,'2026-03-08 16:32:13','2026-03-08 16:32:13',' ','','','publish','closed','closed','','90','','','2026-03-08 16:32:13','2026-03-08 16:32:13','',0,'http://raastenraah.local/?p=90',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (93,1,'2026-03-08 20:00:37','2026-03-08 20:00:37','<!-- wp:paragraph -->\n<p>بسم اللہ</p>\n<!-- /wp:paragraph -->','تلاوت قرآن کریم','','inherit','closed','closed','','15-revision-v1','','','2026-03-08 20:00:37','2026-03-08 20:00:37','',15,'http://raastenraah.local/?p=93',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (94,1,'2026-03-08 20:00:53','2026-03-08 20:00:53','<!-- wp:paragraph {\"align\":\"right\"} -->\n<p class=\"has-text-align-right\"><strong>بسم اللہ</strong></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','تلاوت قرآن کریم','','inherit','closed','closed','','15-revision-v1','','','2026-03-08 20:00:53','2026-03-08 20:00:53','',15,'http://raastenraah.local/?p=94',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (96,1,'2026-03-08 20:08:43','2026-03-08 20:08:43','<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:html -->\n<div class=\"surah-section\">\n    <h2 class=\"surah-name\">سورة الفاتحة</h2>\n    <div class=\"bismillah\">بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ</div>\n    \n    <div class=\"ayat-row\">\n        <span class=\"arabic-font\">الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ﴿١﴾</span>\n        <p class=\"translation\">سب تعریفیں اللہ ہی کے لیے ہیں جو تمام جہانوں کا پالنے والا ہے</p>\n    </div>\n</div>\n<!-- /wp:html -->','تلاوت قرآن کریم','','inherit','closed','closed','','15-revision-v1','','','2026-03-08 20:08:43','2026-03-08 20:08:43','',15,'http://raastenraah.local/?p=96',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (98,1,'2026-03-08 20:09:37','2026-03-08 20:09:37','<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:bplugins/custom-html {\"uniqueId\":\"ch4d3f62f5\",\"HTML\":\"\\u003cdiv class=\\u0022surah-section\\u0022\\u003e\\n    \\u003ch2 class=\\u0022surah-name\\u0022\\u003eسورة الفاتحة\\u003c/h2\\u003e\\n    \\u003cdiv class=\\u0022bismillah\\u0022\\u003eبِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\\u003c/div\\u003e\\n    \\n    \\u003cdiv class=\\u0022ayat-row\\u0022\\u003e\\n        \\u003cspan class=\\u0022arabic-font\\u0022\\u003eالْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ﴿١﴾\\u003c/span\\u003e\\n        \\u003cp class=\\u0022translation\\u0022\\u003eسب تعریفیں اللہ ہی کے لیے ہیں جو تمام جہانوں کا پالنے والا ہے\\u003c/p\\u003e\\n    \\u003c/div\\u003e\\n\\u003c/div\\u003e\"} /-->','تلاوت قرآن کریم','','inherit','closed','closed','','15-revision-v1','','','2026-03-08 20:09:37','2026-03-08 20:09:37','',15,'http://raastenraah.local/?p=98',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (99,1,'2026-03-08 20:12:51','2026-03-08 20:12:51','<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->\n\n<!-- wp:html -->\n<div class=\"surah-section\">\n    <h2 class=\"surah-name\">سورة الفاتحة</h2>\n    <div class=\"bismillah\">بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ</div>\n    \n    <div class=\"ayat-row\">\n        <span class=\"arabic-font\">الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ﴿١﴾</span>\n        <p class=\"translation\">سب تعریفیں اللہ ہی کے لیے ہیں جو تمام جہانوں کا پالنے والا ہے</p>\n    </div>\n</div>\n<!-- /wp:html -->','تلاوت قرآن کریم','','inherit','closed','closed','','15-revision-v1','','','2026-03-08 20:12:51','2026-03-08 20:12:51','',15,'http://raastenraah.local/?p=99',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (100,1,'2026-03-08 20:13:36','2026-03-08 20:13:36','<!-- wp:html -->\n<div class=\"tafseer-box\">\n    <div class=\"ayat-display\">\n        <span class=\"arabic-text\">الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ﴿١﴾</span>\n    </div>\n    \n    <div class=\"tafseer-text\">\n        <h3>تفسیرِ ابنِ کثیر:</h3>\n        <p>\n            اللہ تعالیٰ نے اپنی کتاب کی ابتدا اپنی حمد سے کی ہے۔ \"حمد\" کے معنی ہیں زبان سے کسی کی ایسی تعریف کرنا جو اس کے اختیاری کمالات پر مبنی ہو...\n        </p>\n    </div>\n    \n    <div class=\"tafseer-reference\">\n        <span>حوالہ: جلد 1، صفحہ 45</span>\n    </div>\n</div>\n<!-- /wp:html -->','تفسیر قرآن','','inherit','closed','closed','','17-revision-v1','','','2026-03-08 20:13:36','2026-03-08 20:13:36','',17,'http://raastenraah.local/?p=100',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (101,1,'2026-03-08 20:16:08','2026-03-08 20:16:08','<!-- wp:html -->\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>حضرت ابوبکر صدیق رضی اللہ عنہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ رضی اللہ عنہ مردوں میں سب سے پہلے اسلام لانے والے اور نبی کریم ﷺ کے قریبی ساتھی تھے۔ آپ اسلام کے پہلے خلیفہ بنے اور دین کی اشاعت میں بے مثال قربانیاں دیں...</p>\n        </div>\n    </div>\n</div>\n\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>حضرت عمر فاروق رضی اللہ عنہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ رضی اللہ عنہ اسلام کے دوسرے خلیفہ تھے۔ آپ کے دورِ خلافت میں عدل و انصاف کی مثالیں قائم ہوئیں اور اسلامی سلطنت کی سرحدیں بہت وسیع ہوئیں...</p>\n        </div>\n    </div>\n</div>\n<!-- /wp:html -->','صحابہ اکرام','','inherit','closed','closed','','21-revision-v1','','','2026-03-08 20:16:08','2026-03-08 20:16:08','',21,'http://raastenraah.local/?p=101',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (102,1,'2026-03-08 20:22:06','2026-03-08 20:22:06','<!-- wp:html -->\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>امام ابو حنیفہ رحمہ اللہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ فقہ حنفی کے بانی اور عظیم محدث تھے۔ آپ کی علمی خدمات اور تقویٰ پوری امتِ مسلمہ کے لیے مشعلِ راہ ہے...</p>\n        </div>\n    </div>\n</div>\n\n<div class=\"sahaba-profile\">\n    <div class=\"sahaba-info\">\n        <h2>امام شافعی رحمہ اللہ</h2>\n        <div class=\"sahaba-bio\">\n            <p>آپ فقہ شافعی کے بانی اور علم و ادب کے ماہر تھے۔ آپ نے احادیث اور فقہ کے امتزاج سے اسلامی قوانین کو مرتب کیا...</p>\n        </div>\n    </div>\n</div>\n<!-- /wp:html -->','ائمہ اکرام','','inherit','closed','closed','','23-revision-v1','','','2026-03-08 20:22:06','2026-03-08 20:22:06','',23,'http://raastenraah.local/?p=102',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (103,1,'2026-03-08 20:30:06','2026-03-08 20:30:06','<!-- wp:html -->\n<div class=\"hadith-box\">\n    <span class=\"hadith-arabic\">قَالَ رَسُولُ اللَّهِ ﷺ: «خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ»</span>\n    <div class=\"hadith-urdu\">\n        رسول اللہ ﷺ نے فرمایا: \"تم میں سے بہترین شخص وہ ہے جو قرآن سیکھے اور اسے دوسروں کو سکھائے۔\"\n    </div>\n    <div class=\"hadith-ref\">صحیح بخاری: 5027</div>\n</div>\n<!-- /wp:html -->','حدیث نبوی','','inherit','closed','closed','','19-revision-v1','','','2026-03-08 20:30:06','2026-03-08 20:30:06','',19,'http://raastenraah.local/?p=103',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (104,1,'2026-03-08 20:31:28','2026-03-08 20:31:28','<!-- wp:html -->\n<div class=\"hadith-box\">\n    <span class=\"hadith-arabic\">قَالَ رَسُولُ اللَّهِ ﷺ: «خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ»</span>\n    <div class=\"hadith-urdu\">\n        رسول اللہ ﷺ نے فرمایا: \"تم میں سے بہترین شخص وہ ہے جو قرآن سیکھے اور اسے دوسروں کو سکھائے۔\"\n    </div>\n    <div class=\"hadith-ref\">صحیح بخاری: 5027</div>\n</div>\n<div class=\"hadith-box\">\n    <span class=\"hadith-arabic\">«مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا، سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ»</span>\n    <div class=\"hadith-urdu\">\n        رسول اللہ ﷺ نے فرمایا: \"جو شخص علم کی تلاش میں کسی راستے پر چلے، اللہ تعالیٰ اس کے بدلے اس کے لیے جنت کا راستہ آسان کر دیتا ہے۔\"\n    </div>\n    <div class=\"hadith-ref\">\n        <span><i class=\"fa-solid fa-book\"></i> صحیح مسلم: 2699</span>\n    </div>\n</div>\n<!-- /wp:html -->','حدیث نبوی','','inherit','closed','closed','','19-autosave-v1','','','2026-03-08 20:31:28','2026-03-08 20:31:28','',19,'http://raastenraah.local/?p=104',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (105,1,'2026-03-08 20:34:27','2026-03-08 20:34:27','<!-- wp:html -->\n<div class=\"hadith-box\">\n    <span class=\"hadith-arabic\">قَالَ رَسُولُ اللَّهِ ﷺ: «خَيْرُكُمْ مَنْ تَعَلَّمَ الْقُرْآنَ وَعَلَّمَهُ»</span>\n    <div class=\"hadith-urdu\">\n        رسول اللہ ﷺ نے فرمایا: \"تم میں سے بہترین شخص وہ ہے جو قرآن سیکھے اور اسے دوسروں کو سکھائے۔\"\n    </div>\n    <div class=\"hadith-ref\">صحیح بخاری: 5027</div>\n</div>\n<div class=\"hadith-box\">\n    <span class=\"hadith-arabic\">«مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا، سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ»</span>\n    <div class=\"hadith-urdu\">\n        رسول اللہ ﷺ نے فرمایا: \"جو شخص علم کی تلاش میں کسی راستے پر چلے، اللہ تعالیٰ اس کے بدلے اس کے لیے جنت کا راستہ آسان کر دیتا ہے۔\"\n    </div>\n    <div class=\"hadith-ref\">\n        <span><i class=\"fa-solid fa-book\"></i> صحیح مسلم: 2699</span>\n    </div>\n</div>\n\n<!-- /wp:html -->','حدیث نبوی','','inherit','closed','closed','','19-revision-v1','','','2026-03-08 20:34:27','2026-03-08 20:34:27','',19,'http://raastenraah.local/?p=105',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (106,1,'2026-03-08 20:42:19','2026-03-08 20:42:19','<!-- wp:html -->\n<div class=\"history-timeline\">\n    <div class=\"history-event\">\n        <span class=\"event-date\">1 ہجری</span>\n        <div class=\"event-details\">\n            <p>نبی کریم ﷺ کی مکہ سے مدینہ ہجرت اور پہلی اسلامی ریاست کا قیام۔</p>\n        </div>\n    </div>\n\n    <div class=\"history-event\">\n        <span class=\"event-date\">2 ہجری</span>\n        <div class=\"event-details\">\n            <p>غزوہ بدر - حق اور باطل کے درمیان پہلا بڑا معرکہ جس میں مسلمانوں کو فتح حاصل ہوئی۔</p>\n        </div>\n    </div>\n</div>\n<!-- /wp:html -->','تاریخ اسلام','','inherit','closed','closed','','25-revision-v1','','','2026-03-08 20:42:19','2026-03-08 20:42:19','',25,'http://raastenraah.local/?p=106',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (107,1,'2026-03-08 20:47:11','2026-03-08 20:47:11','<!-- wp:html -->\n<div class=\"balochi-content-box\">\n    <span class=\"poet-name\">مست توکلی</span>\n    <div class=\"poetry-text\">\n        <p>بیا پہ مئی دیوان ءَ، مئی وشیں لبزانک ءَ</p>\n        <p>بلوچی میار جلیں، مئی جندئے پجار ءَ</p>\n    </div>\n</div>\n\n<div class=\"balochi-content-box\">\n    <span class=\"poet-name\">سید ظہور شاہ ہاشمی</span>\n    <div class=\"poetry-text\">\n        <p>نازیناں تئی نام ءَ، اے گلیں مئی وتن</p>\n    </div>\n</div>\n<!-- /wp:html -->','بلوچی لبزانک','','inherit','closed','closed','','33-revision-v1','','','2026-03-08 20:47:11','2026-03-08 20:47:11','',33,'http://raastenraah.local/?p=107',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (108,1,'2026-03-08 20:58:39','2026-03-08 20:58:39','<!-- wp:html -->\n<div class=\"kagdo-info-box\">\n    <span class=\"kagdo-title\">کراچی کی ثقافت</span>\n    <p>کراچی نہ صرف روشنیوں کا شہر ہے بلکہ یہ مختلف ثقافتوں اور تہذیبوں کا گہوارہ بھی ہے۔ یہاں کی سماجی زندگی اور روایات اپنی مثال آپ ہیں...</p>\n</div>\n<!-- /wp:html -->','کاگدو کراچ','','inherit','closed','closed','','39-revision-v1','','','2026-03-08 20:58:39','2026-03-08 20:58:39','',39,'http://raastenraah.local/?p=108',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (109,1,'2026-03-08 21:02:12','2026-03-08 21:02:12','<!-- wp:html -->\n<div class=\"dewan-info-box\">\n    <span class=\"dewan-title\">دیوان کا مقصد</span>\n    <p>اس دیوان کا مقصد خواتین کی تعلیم و تربیت، اسلامی روایات کی پاسداری اور معاشرتی مسائل پر بات چیت کے لیے ایک پلیٹ فارم مہیا کرنا ہے...</p>\n</div>\n<!-- /wp:html -->','ماتء گہارانی دیوان','','inherit','closed','closed','','37-revision-v1','','','2026-03-08 21:02:12','2026-03-08 21:02:12','',37,'http://raastenraah.local/?p=109',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (110,1,'2026-03-08 21:04:37','2026-03-08 21:04:37','<!-- wp:html -->\n<div class=\"modern-info-box\">\n    <p>آج کی تیزی سے بدلتی ہوئی دنیا میں مسلمانوں کو درپیش چیلنجز اور ان کے حل کے حوالے سے فکری اور عملی گفتگو...</p>\n</div>\n<!-- /wp:html -->','مسلمان مروچی ءیں چہان','','inherit','closed','closed','','35-revision-v1','','','2026-03-08 21:04:37','2026-03-08 21:04:37','',35,'http://raastenraah.local/?p=110',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (111,1,'2026-03-08 21:07:39','2026-03-08 21:07:39','<!-- wp:html -->\n<div class=\"audio-list\">\n    <div class=\"audio-item\">\n        <div class=\"audio-info\">تلاوتِ قرآنِ کریم - سورہ الفاتحہ</div>\n        <audio controls class=\"audio-player\">\n            <source src=\"آپ_کی_آڈیو_فائل_کا_لنک\" type=\"audio/mpeg\">\n            آپ کا براؤزر آڈیو پلیئر کو سپورٹ نہیں کرتا۔\n        </audio>\n    </div>\n\n    <div class=\"audio-item\">\n        <div class=\"audio-info\">بیان - فضائلِ صحابہ کرام</div>\n        <audio controls class=\"audio-player\">\n            <source src=\"دوسری_آڈیو_فائل_کا_لنک\" type=\"audio/mpeg\">\n        </audio>\n    </div>\n</div>\n<!-- /wp:html -->','آڈیو گیلری','','inherit','closed','closed','','41-revision-v1','','','2026-03-08 21:07:39','2026-03-08 21:07:39','',41,'http://raastenraah.local/?p=111',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (112,1,'2026-03-08 21:10:03','2026-03-08 21:10:03','<!-- wp:html -->\n<div class=\"video-grid\">\n    <div class=\"video-item\">\n        <div class=\"video-wrapper\">\n            <iframe src=\"https://www.youtube.com/embed/آپ_کی_ویڈیو_آئی_ڈی\" frameborder=\"0\" allowfullscreen></iframe>\n        </div>\n        <div class=\"video-caption\">اسلامی تاریخ - مختصر ڈاکومنٹری</div>\n    </div>\n\n    <div class=\"video-item\">\n        <div class=\"video-wrapper\">\n            <iframe src=\"https://www.youtube.com/embed/دوسری_ویڈیو_آئی_ڈی\" frameborder=\"0\" allowfullscreen></iframe>\n        </div>\n        <div class=\"video-caption\">قرآنی واقعات اور اسباق</div>\n    </div>\n</div>\n<!-- /wp:html -->','آن ویب میڈیا گیلری','','inherit','closed','closed','','43-revision-v1','','','2026-03-08 21:10:03','2026-03-08 21:10:03','',43,'http://raastenraah.local/?p=112',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (113,1,'2026-03-08 21:13:59','2026-03-08 21:13:59','<!-- wp:html -->\n<div class=\"azan-box\">\n    <h2 style=\"color: #f39c12;\">اذان کے کلمات</h2>\n    <span class=\"azan-arabic\">اَللهُ اَكْبَرُ اَللهُ اَكْبَرُ</span>\n    <div class=\"azan-translation\">اللہ سب سے بڑا ہے، اللہ سب سے بڑا ہے</div>\n</div>\n\n<div class=\"azan-box\" style=\"border-color: #27ae60; background: #f0f9f4;\">\n    <h2 style=\"color: #27ae60;\">اقامت کے کلمات</h2>\n    <p>اقامت کے کلمات اذان کی طرح ہیں، مگر حی علی الفلاح کے بعد \"قد قامت الصلوٰۃ\" دو بار کہا جاتا ہے...</p>\n</div>\n<!-- /wp:html -->','اذان و اقامت','','publish','closed','closed','','%d8%a7%d8%b0%d8%a7%d9%86-%d9%88-%d8%a7%d9%82%d8%a7%d9%85%d8%aa','','','2026-03-08 21:15:37','2026-03-08 21:15:37','',0,'http://raastenraah.local/?page_id=113',0,'page','',0);
INSERT INTO `wp_posts` VALUES (114,1,'2026-03-08 21:13:59','2026-03-08 21:13:59','','اذان و اقامت','','inherit','closed','closed','','113-revision-v1','','','2026-03-08 21:13:59','2026-03-08 21:13:59','',113,'http://raastenraah.local/?p=114',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (116,1,'2026-03-08 21:15:37','2026-03-08 21:15:37','<!-- wp:html -->\n<div class=\"azan-box\">\n    <h2 style=\"color: #f39c12;\">اذان کے کلمات</h2>\n    <span class=\"azan-arabic\">اَللهُ اَكْبَرُ اَللهُ اَكْبَرُ</span>\n    <div class=\"azan-translation\">اللہ سب سے بڑا ہے، اللہ سب سے بڑا ہے</div>\n</div>\n\n<div class=\"azan-box\" style=\"border-color: #27ae60; background: #f0f9f4;\">\n    <h2 style=\"color: #27ae60;\">اقامت کے کلمات</h2>\n    <p>اقامت کے کلمات اذان کی طرح ہیں، مگر حی علی الفلاح کے بعد \"قد قامت الصلوٰۃ\" دو بار کہا جاتا ہے...</p>\n</div>\n<!-- /wp:html -->','اذان و اقامت','','inherit','closed','closed','','113-revision-v1','','','2026-03-08 21:15:37','2026-03-08 21:15:37','',113,'http://raastenraah.local/?p=116',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (117,1,'2026-03-08 21:17:58','2026-03-08 21:17:58','<!-- wp:html -->\n<table class=\"prayer-table\">\n    <thead>\n        <tr>\n            <th>نماز</th>\n            <th>اذان</th>\n            <th>جماعت</th>\n        </tr>\n    </thead>\n    <tbody>\n        <tr>\n            <td>فجر</td>\n            <td>05:15 AM</td>\n            <td>05:45 AM</td>\n        </tr>\n        <tr>\n            <td>ظہر</td>\n            <td>12:45 PM</td>\n            <td>01:30 PM</td>\n        </tr>\n        <tr>\n            <td>عصر</td>\n            <td>04:30 PM</td>\n            <td>05:00 PM</td>\n        </tr>\n        <tr>\n            <td>مغرب</td>\n            <td>06:35 PM</td>\n            <td>06:40 PM</td>\n        </tr>\n        <tr>\n            <td>عشاء</td>\n            <td>08:00 PM</td>\n            <td>08:30 PM</td>\n        </tr>\n        <tr style=\"background: #fcf3cf;\">\n            <td>جمعہ</td>\n            <td>12:45 PM</td>\n            <td>01:45 PM</td>\n        </tr>\n    </tbody>\n</table>\n<!-- /wp:html -->','نماز کے اوقات','','publish','closed','closed','','%d9%86%d9%85%d8%a7%d8%b2-%da%a9%db%92-%d8%a7%d9%88%d9%82%d8%a7%d8%aa','','','2026-03-08 21:18:19','2026-03-08 21:18:19','',0,'http://raastenraah.local/?page_id=117',0,'page','',0);
INSERT INTO `wp_posts` VALUES (118,1,'2026-03-08 21:17:58','2026-03-08 21:17:58','','نماز کے اوقات','','inherit','closed','closed','','117-revision-v1','','','2026-03-08 21:17:58','2026-03-08 21:17:58','',117,'http://raastenraah.local/?p=118',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (119,1,'2026-03-08 21:18:19','2026-03-08 21:18:19','<!-- wp:html -->\n<table class=\"prayer-table\">\n    <thead>\n        <tr>\n            <th>نماز</th>\n            <th>اذان</th>\n            <th>جماعت</th>\n        </tr>\n    </thead>\n    <tbody>\n        <tr>\n            <td>فجر</td>\n            <td>05:15 AM</td>\n            <td>05:45 AM</td>\n        </tr>\n        <tr>\n            <td>ظہر</td>\n            <td>12:45 PM</td>\n            <td>01:30 PM</td>\n        </tr>\n        <tr>\n            <td>عصر</td>\n            <td>04:30 PM</td>\n            <td>05:00 PM</td>\n        </tr>\n        <tr>\n            <td>مغرب</td>\n            <td>06:35 PM</td>\n            <td>06:40 PM</td>\n        </tr>\n        <tr>\n            <td>عشاء</td>\n            <td>08:00 PM</td>\n            <td>08:30 PM</td>\n        </tr>\n        <tr style=\"background: #fcf3cf;\">\n            <td>جمعہ</td>\n            <td>12:45 PM</td>\n            <td>01:45 PM</td>\n        </tr>\n    </tbody>\n</table>\n<!-- /wp:html -->','نماز کے اوقات','','inherit','closed','closed','','117-revision-v1','','','2026-03-08 21:18:19','2026-03-08 21:18:19','',117,'http://raastenraah.local/?p=119',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (120,1,'2026-03-08 21:26:28','2026-03-08 21:26:28','','زکوٰۃ کیلکولیٹر','','publish','closed','closed','','%d8%b2%da%a9%d9%88%d9%b0%db%83-%da%a9%db%8c%d9%84%da%a9%d9%88%d9%84%db%8c%d9%b9%d8%b1','','','2026-03-08 21:27:35','2026-03-08 21:27:35','',0,'http://raastenraah.local/?page_id=120',0,'page','',0);
INSERT INTO `wp_posts` VALUES (121,1,'2026-03-08 21:26:28','2026-03-08 21:26:28','','زکوٰۃ کیلکولیٹر','','inherit','closed','closed','','120-revision-v1','','','2026-03-08 21:26:28','2026-03-08 21:26:28','',120,'http://raastenraah.local/?p=121',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (122,1,'2026-03-08 21:27:15','2026-03-08 21:27:15','','زکوٰۃ کیلکولیٹر','','inherit','closed','closed','','120-autosave-v1','','','2026-03-08 21:27:15','2026-03-08 21:27:15','',120,'http://raastenraah.local/?p=122',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (123,1,'2026-03-08 21:28:34','2026-03-08 21:28:34','<!-- wp:html -->\n<table class=\"ramadan-table\">\n    <thead>\n        <tr>\n            <th>روزہ #</th>\n            <th>تاریخ</th>\n            <th>سحری</th>\n            <th>افطاری</th>\n        </tr>\n    </thead>\n    <tbody>\n        <tr>\n            <td>1</td>\n            <td>1 رمضان</td>\n            <td>05:12 AM</td>\n            <td>06:42 PM</td>\n        </tr>\n        <tr>\n            <td>2</td>\n            <td>2 رمضان</td>\n            <td>05:11 AM</td>\n            <td>06:43 PM</td>\n        </tr>\n        </tbody>\n</table>\n<!-- /wp:html -->','رمضان المبارک','','publish','closed','closed','','%d8%b1%d9%85%d8%b6%d8%a7%d9%86-%d8%a7%d9%84%d9%85%d8%a8%d8%a7%d8%b1%da%a9','','','2026-03-08 21:28:59','2026-03-08 21:28:59','',0,'http://raastenraah.local/?page_id=123',0,'page','',0);
INSERT INTO `wp_posts` VALUES (124,1,'2026-03-08 21:28:34','2026-03-08 21:28:34','','رمضان المبارک','','inherit','closed','closed','','123-revision-v1','','','2026-03-08 21:28:34','2026-03-08 21:28:34','',123,'http://raastenraah.local/?p=124',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (125,1,'2026-03-08 21:28:44','2026-03-08 21:28:44','<!-- wp:html /-->','رمضان المبارک','','inherit','closed','closed','','123-autosave-v1','','','2026-03-08 21:28:44','2026-03-08 21:28:44','',123,'http://raastenraah.local/?p=125',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (126,1,'2026-03-08 21:28:59','2026-03-08 21:28:59','<!-- wp:html -->\n<table class=\"ramadan-table\">\n    <thead>\n        <tr>\n            <th>روزہ #</th>\n            <th>تاریخ</th>\n            <th>سحری</th>\n            <th>افطاری</th>\n        </tr>\n    </thead>\n    <tbody>\n        <tr>\n            <td>1</td>\n            <td>1 رمضان</td>\n            <td>05:12 AM</td>\n            <td>06:42 PM</td>\n        </tr>\n        <tr>\n            <td>2</td>\n            <td>2 رمضان</td>\n            <td>05:11 AM</td>\n            <td>06:43 PM</td>\n        </tr>\n        </tbody>\n</table>\n<!-- /wp:html -->','رمضان المبارک','','inherit','closed','closed','','123-revision-v1','','','2026-03-08 21:28:59','2026-03-08 21:28:59','',123,'http://raastenraah.local/?p=126',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (127,1,'2026-03-08 21:34:39','2026-03-08 21:34:39','','رابطہ کریں','','publish','closed','closed','','%d8%b1%d8%a7%d8%a8%d8%b7%db%81-%da%a9%d8%b1%db%8c%da%ba','','','2026-03-08 21:34:39','2026-03-08 21:34:39','',0,'http://raastenraah.local/?page_id=127',0,'page','',0);
INSERT INTO `wp_posts` VALUES (128,1,'2026-03-08 21:34:39','2026-03-08 21:34:39','','رابطہ کریں','','inherit','closed','closed','','127-revision-v1','','','2026-03-08 21:34:39','2026-03-08 21:34:39','',127,'http://raastenraah.local/?p=128',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (130,1,'2026-03-08 21:36:51','2026-03-08 21:36:51','','تصویری گیلری','','publish','closed','closed','','%d8%aa%d8%b5%d9%88%db%8c%d8%b1%db%8c-%da%af%db%8c%d9%84%d8%b1%db%8c','','','2026-03-08 21:36:51','2026-03-08 21:36:51','',0,'http://raastenraah.local/?page_id=130',0,'page','',0);
INSERT INTO `wp_posts` VALUES (131,1,'2026-03-08 21:36:51','2026-03-08 21:36:51','','تصویری گیلری','','inherit','closed','closed','','130-revision-v1','','','2026-03-08 21:36:51','2026-03-08 21:36:51','',130,'http://raastenraah.local/?p=131',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (132,1,'2026-03-08 21:39:19','0000-00-00 00:00:00',' ','','','draft','closed','closed','','','','','2026-03-08 21:39:19','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=132',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (133,1,'2026-03-08 21:40:13','2026-03-08 21:39:58',' ','','','publish','closed','closed','','133','','','2026-03-08 21:40:13','2026-03-08 21:40:13','',0,'http://raastenraah.local/?p=133',2,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (134,1,'2026-06-29 15:19:41','0000-00-00 00:00:00','','Auto Draft','','auto-draft','open','open','','','','','2026-06-29 15:19:41','0000-00-00 00:00:00','',0,'http://raastenraah.local/?p=134',0,'post','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint unsigned NOT NULL DEFAULT '0',
  `term_taxonomy_id` bigint unsigned NOT NULL DEFAULT '0',
  `term_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_relationships`
--

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES (1,1,0);
INSERT INTO `wp_term_relationships` VALUES (12,2,0);
INSERT INTO `wp_term_relationships` VALUES (79,9,0);
INSERT INTO `wp_term_relationships` VALUES (80,9,0);
INSERT INTO `wp_term_relationships` VALUES (81,9,0);
INSERT INTO `wp_term_relationships` VALUES (82,9,0);
INSERT INTO `wp_term_relationships` VALUES (83,9,0);
INSERT INTO `wp_term_relationships` VALUES (84,9,0);
INSERT INTO `wp_term_relationships` VALUES (85,10,0);
INSERT INTO `wp_term_relationships` VALUES (86,10,0);
INSERT INTO `wp_term_relationships` VALUES (87,10,0);
INSERT INTO `wp_term_relationships` VALUES (88,10,0);
INSERT INTO `wp_term_relationships` VALUES (89,11,0);
INSERT INTO `wp_term_relationships` VALUES (90,11,0);
INSERT INTO `wp_term_relationships` VALUES (133,2,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint unsigned NOT NULL DEFAULT '0',
  `taxonomy` varchar(32) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `description` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `parent` bigint unsigned NOT NULL DEFAULT '0',
  `count` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_taxonomy`
--

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES (1,1,'category','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (2,2,'nav_menu','',0,2);
INSERT INTO `wp_term_taxonomy` VALUES (9,9,'nav_menu','',0,6);
INSERT INTO `wp_term_taxonomy` VALUES (10,10,'nav_menu','',0,4);
INSERT INTO `wp_term_taxonomy` VALUES (11,11,'nav_menu','',0,2);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_termmeta`
--

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `term_group` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_terms`
--

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES (1,'Uncategorized','uncategorized',0);
INSERT INTO `wp_terms` VALUES (2,'primary','primary',0);
INSERT INTO `wp_terms` VALUES (9,'Islamic Teachings Group','islamic-teachings-group',0);
INSERT INTO `wp_terms` VALUES (10,'Culture &amp; Society Group','culture-society-group',0);
INSERT INTO `wp_terms` VALUES (11,'Media Gallery Group','media-gallery-group',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_usermeta`
--

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES (1,1,'nickname','admin');
INSERT INTO `wp_usermeta` VALUES (2,1,'first_name','');
INSERT INTO `wp_usermeta` VALUES (3,1,'last_name','');
INSERT INTO `wp_usermeta` VALUES (4,1,'description','');
INSERT INTO `wp_usermeta` VALUES (5,1,'rich_editing','true');
INSERT INTO `wp_usermeta` VALUES (6,1,'syntax_highlighting','true');
INSERT INTO `wp_usermeta` VALUES (7,1,'comment_shortcuts','false');
INSERT INTO `wp_usermeta` VALUES (8,1,'admin_color','fresh');
INSERT INTO `wp_usermeta` VALUES (9,1,'use_ssl','0');
INSERT INTO `wp_usermeta` VALUES (10,1,'show_admin_bar_front','true');
INSERT INTO `wp_usermeta` VALUES (11,1,'locale','');
INSERT INTO `wp_usermeta` VALUES (12,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}');
INSERT INTO `wp_usermeta` VALUES (13,1,'wp_user_level','10');
INSERT INTO `wp_usermeta` VALUES (14,1,'dismissed_wp_pointers','');
INSERT INTO `wp_usermeta` VALUES (15,1,'show_welcome_panel','1');
INSERT INTO `wp_usermeta` VALUES (16,1,'session_tokens','a:1:{s:64:\"b91e5bca13190f757179dbcb5e4c07a605490b7b04dbe2a052889725f92a1515\";a:4:{s:10:\"expiration\";i:1782919176;s:2:\"ip\";s:9:\"127.0.0.1\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36\";s:5:\"login\";i:1782746376;}}');
INSERT INTO `wp_usermeta` VALUES (17,1,'wp_dashboard_quick_press_last_post_id','134');
INSERT INTO `wp_usermeta` VALUES (18,1,'wp_persisted_preferences','a:3:{s:4:\"core\";a:1:{s:26:\"isComplementaryAreaVisible\";b:1;}s:9:\"_modified\";s:24:\"2026-03-07T14:55:05.678Z\";s:14:\"core/edit-post\";a:1:{s:12:\"welcomeGuide\";b:0;}}');
INSERT INTO `wp_usermeta` VALUES (19,1,'managenav-menuscolumnshidden','a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}');
INSERT INTO `wp_usermeta` VALUES (20,1,'metaboxhidden_nav-menus','a:1:{i:0;s:12:\"add-post_tag\";}');
INSERT INTO `wp_usermeta` VALUES (21,1,'nav_menu_recently_edited','2');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_pass` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_nicename` varchar(50) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_url` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_status` int NOT NULL DEFAULT '0',
  `display_name` varchar(250) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_users`
--

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES (1,'admin','$wp$2y$10$OOYcj1dVy9kTg.mvacvRye22j7ltuy6.n1mLGaFRMA/XUCZqB5k8.','admin','dev-email@wpengine.local','http://raastenraah.local','2026-03-06 19:03:41','',0,'admin');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-29 23:47:14
