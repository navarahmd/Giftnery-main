-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 05, 2025 at 02:30 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `giftnery`
--

-- --------------------------------------------------------

--
-- Table structure for table `wp_commentmeta`
--

CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `comment_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_comments`
--

CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) UNSIGNED NOT NULL,
  `comment_post_ID` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_comments`
--

INSERT INTO `wp_comments` (`comment_ID`, `comment_post_ID`, `comment_author`, `comment_author_email`, `comment_author_url`, `comment_author_IP`, `comment_date`, `comment_date_gmt`, `comment_content`, `comment_karma`, `comment_approved`, `comment_agent`, `comment_type`, `comment_parent`, `user_id`) VALUES
(1, 1, 'A WordPress Commenter', 'wapuu@wordpress.example', 'https://wordpress.org/', '', '2025-06-29 11:19:22', '2025-06-29 11:19:22', 'Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://gravatar.com/\">Gravatar</a>.', 0, '1', '', 'comment', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_links`
--

CREATE TABLE `wp_links` (
  `link_id` bigint(20) UNSIGNED NOT NULL,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_options`
--

CREATE TABLE `wp_options` (
  `option_id` bigint(20) UNSIGNED NOT NULL,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_options`
--

INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(1, 'cron', 'a:12:{i:1754398162;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1754399962;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1754399963;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1754435974;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1754439562;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1754479163;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1754479174;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1754479178;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1754825954;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1754911163;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1754997377;a:1:{s:27:\"acf_update_site_health_data\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}', 'on'),
(2, 'siteurl', 'http://localhost/wordpress', 'on'),
(3, 'home', 'http://localhost/wordpress', 'on'),
(4, 'blogname', 'Giftnery', 'on'),
(5, 'blogdescription', '', 'on'),
(6, 'users_can_register', '0', 'on'),
(7, 'admin_email', 'test@gmail.com', 'on'),
(8, 'start_of_week', '1', 'on'),
(9, 'use_balanceTags', '0', 'on'),
(10, 'use_smilies', '1', 'on'),
(11, 'require_name_email', '1', 'on'),
(12, 'comments_notify', '1', 'on'),
(13, 'posts_per_rss', '10', 'on'),
(14, 'rss_use_excerpt', '0', 'on'),
(15, 'mailserver_url', 'mail.example.com', 'on'),
(16, 'mailserver_login', 'login@example.com', 'on'),
(17, 'mailserver_pass', '', 'on'),
(18, 'mailserver_port', '110', 'on'),
(19, 'default_category', '1', 'on'),
(20, 'default_comment_status', 'open', 'on'),
(21, 'default_ping_status', 'open', 'on'),
(22, 'default_pingback_flag', '1', 'on'),
(23, 'posts_per_page', '10', 'on'),
(24, 'date_format', 'F j, Y', 'on'),
(25, 'time_format', 'g:i a', 'on'),
(26, 'links_updated_date_format', 'F j, Y g:i a', 'on'),
(27, 'comment_moderation', '0', 'on'),
(28, 'moderation_notify', '1', 'on'),
(29, 'permalink_structure', '/%postname%/', 'on'),
(30, 'rewrite_rules', 'a:132:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:10:\"product/?$\";s:27:\"index.php?post_type=product\";s:40:\"product/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:35:\"product/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=product&feed=$matches[1]\";s:27:\"product/page/([0-9]{1,})/?$\";s:45:\"index.php?post_type=product&paged=$matches[1]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:33:\"slide/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:43:\"slide/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:63:\"slide/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"slide/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"slide/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:39:\"slide/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:22:\"slide/([^/]+)/embed/?$\";s:38:\"index.php?slide=$matches[1]&embed=true\";s:26:\"slide/([^/]+)/trackback/?$\";s:32:\"index.php?slide=$matches[1]&tb=1\";s:34:\"slide/([^/]+)/page/?([0-9]{1,})/?$\";s:45:\"index.php?slide=$matches[1]&paged=$matches[2]\";s:41:\"slide/([^/]+)/comment-page-([0-9]{1,})/?$\";s:45:\"index.php?slide=$matches[1]&cpage=$matches[2]\";s:30:\"slide/([^/]+)(?:/([0-9]+))?/?$\";s:44:\"index.php?slide=$matches[1]&page=$matches[2]\";s:22:\"slide/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:32:\"slide/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:52:\"slide/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"slide/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"slide/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:28:\"slide/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:35:\"product/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"product/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"product/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"product/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"product/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"product/([^/]+)/embed/?$\";s:40:\"index.php?product=$matches[1]&embed=true\";s:28:\"product/([^/]+)/trackback/?$\";s:34:\"index.php?product=$matches[1]&tb=1\";s:48:\"product/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:43:\"product/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?product=$matches[1]&feed=$matches[2]\";s:36:\"product/([^/]+)/page/?([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&paged=$matches[2]\";s:43:\"product/([^/]+)/comment-page-([0-9]{1,})/?$\";s:47:\"index.php?product=$matches[1]&cpage=$matches[2]\";s:32:\"product/([^/]+)(?:/([0-9]+))?/?$\";s:46:\"index.php?product=$matches[1]&page=$matches[2]\";s:24:\"product/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"product/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"product/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"product/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"product/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:38:\"index.php?&page_id=7&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}', 'on'),
(31, 'hack_file', '0', 'on'),
(32, 'blog_charset', 'UTF-8', 'on'),
(33, 'moderation_keys', '', 'off'),
(34, 'active_plugins', 'a:2:{i:0;s:30:\"advanced-custom-fields/acf.php\";i:1;s:33:\"classic-editor/classic-editor.php\";}', 'on'),
(35, 'category_base', '', 'on'),
(36, 'ping_sites', 'https://rpc.pingomatic.com/', 'on'),
(37, 'comment_max_links', '2', 'on'),
(38, 'gmt_offset', '0', 'on'),
(39, 'default_email_category', '1', 'on'),
(40, 'recently_edited', 'a:2:{i:0;s:62:\"C:\\xampp\\htdocs\\wordpress/wp-content/themes/giftnery/style.css\";i:2;s:0:\"\";}', 'off'),
(41, 'template', 'giftnery', 'on'),
(42, 'stylesheet', 'giftnery', 'on'),
(43, 'comment_registration', '0', 'on'),
(44, 'html_type', 'text/html', 'on'),
(45, 'use_trackback', '0', 'on'),
(46, 'default_role', 'subscriber', 'on'),
(47, 'db_version', '60421', 'on'),
(48, 'uploads_use_yearmonth_folders', '1', 'on'),
(49, 'upload_path', '', 'on'),
(50, 'blog_public', '1', 'on'),
(51, 'default_link_category', '2', 'on'),
(52, 'show_on_front', 'page', 'on'),
(53, 'tag_base', '', 'on'),
(54, 'show_avatars', '1', 'on'),
(55, 'avatar_rating', 'G', 'on'),
(56, 'upload_url_path', '', 'on'),
(57, 'thumbnail_size_w', '150', 'on'),
(58, 'thumbnail_size_h', '150', 'on'),
(59, 'thumbnail_crop', '1', 'on'),
(60, 'medium_size_w', '300', 'on'),
(61, 'medium_size_h', '300', 'on'),
(62, 'avatar_default', 'mystery', 'on'),
(63, 'large_size_w', '1024', 'on'),
(64, 'large_size_h', '1024', 'on'),
(65, 'image_default_link_type', 'none', 'on'),
(66, 'image_default_size', '', 'on'),
(67, 'image_default_align', '', 'on'),
(68, 'close_comments_for_old_posts', '0', 'on'),
(69, 'close_comments_days_old', '14', 'on'),
(70, 'thread_comments', '1', 'on'),
(71, 'thread_comments_depth', '5', 'on'),
(72, 'page_comments', '0', 'on'),
(73, 'comments_per_page', '50', 'on'),
(74, 'default_comments_page', 'newest', 'on'),
(75, 'comment_order', 'asc', 'on'),
(76, 'sticky_posts', 'a:0:{}', 'on'),
(77, 'widget_categories', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(78, 'widget_text', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(79, 'widget_rss', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(80, 'uninstall_plugins', 'a:0:{}', 'off'),
(81, 'timezone_string', '', 'on'),
(82, 'page_for_posts', '0', 'on'),
(83, 'page_on_front', '7', 'on'),
(84, 'default_post_format', '0', 'on'),
(85, 'link_manager_enabled', '0', 'on'),
(86, 'finished_splitting_shared_terms', '1', 'on'),
(87, 'site_icon', '0', 'on'),
(88, 'medium_large_size_w', '768', 'on'),
(89, 'medium_large_size_h', '0', 'on'),
(90, 'wp_page_for_privacy_policy', '3', 'on'),
(91, 'show_comments_cookies_opt_in', '1', 'on'),
(92, 'admin_email_lifespan', '1766747962', 'on'),
(93, 'disallowed_keys', '', 'off'),
(94, 'comment_previously_approved', '1', 'on'),
(95, 'auto_plugin_theme_update_emails', 'a:0:{}', 'off'),
(96, 'auto_update_core_dev', 'enabled', 'on'),
(97, 'auto_update_core_minor', 'enabled', 'on'),
(98, 'auto_update_core_major', 'enabled', 'on'),
(99, 'wp_force_deactivated_plugins', 'a:0:{}', 'on'),
(100, 'wp_attachment_pages_enabled', '0', 'on'),
(101, 'initial_db_version', '58975', 'on'),
(102, 'wp_user_roles', 'a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}', 'on'),
(103, 'fresh_site', '0', 'off'),
(104, 'user_count', '1', 'off'),
(105, 'widget_block', 'a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}', 'auto'),
(106, 'sidebars_widgets', 'a:3:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:9:\"sidebar-1\";a:0:{}s:13:\"array_version\";i:3;}', 'auto'),
(107, 'widget_pages', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(108, 'widget_calendar', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(109, 'widget_archives', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(110, 'widget_media_audio', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(111, 'widget_media_image', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(112, 'widget_media_gallery', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(113, 'widget_media_video', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(114, 'widget_meta', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(115, 'widget_search', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(116, 'widget_recent-posts', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(117, 'widget_recent-comments', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(118, 'widget_tag_cloud', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(119, 'widget_nav_menu', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(120, 'widget_custom_html', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(121, '_transient_wp_core_block_css_files', 'a:2:{s:7:\"version\";s:5:\"6.8.1\";s:5:\"files\";a:536:{i:0;s:23:\"archives/editor-rtl.css\";i:1;s:27:\"archives/editor-rtl.min.css\";i:2;s:19:\"archives/editor.css\";i:3;s:23:\"archives/editor.min.css\";i:4;s:22:\"archives/style-rtl.css\";i:5;s:26:\"archives/style-rtl.min.css\";i:6;s:18:\"archives/style.css\";i:7;s:22:\"archives/style.min.css\";i:8;s:20:\"audio/editor-rtl.css\";i:9;s:24:\"audio/editor-rtl.min.css\";i:10;s:16:\"audio/editor.css\";i:11;s:20:\"audio/editor.min.css\";i:12;s:19:\"audio/style-rtl.css\";i:13;s:23:\"audio/style-rtl.min.css\";i:14;s:15:\"audio/style.css\";i:15;s:19:\"audio/style.min.css\";i:16;s:19:\"audio/theme-rtl.css\";i:17;s:23:\"audio/theme-rtl.min.css\";i:18;s:15:\"audio/theme.css\";i:19;s:19:\"audio/theme.min.css\";i:20;s:21:\"avatar/editor-rtl.css\";i:21;s:25:\"avatar/editor-rtl.min.css\";i:22;s:17:\"avatar/editor.css\";i:23;s:21:\"avatar/editor.min.css\";i:24;s:20:\"avatar/style-rtl.css\";i:25;s:24:\"avatar/style-rtl.min.css\";i:26;s:16:\"avatar/style.css\";i:27;s:20:\"avatar/style.min.css\";i:28;s:21:\"button/editor-rtl.css\";i:29;s:25:\"button/editor-rtl.min.css\";i:30;s:17:\"button/editor.css\";i:31;s:21:\"button/editor.min.css\";i:32;s:20:\"button/style-rtl.css\";i:33;s:24:\"button/style-rtl.min.css\";i:34;s:16:\"button/style.css\";i:35;s:20:\"button/style.min.css\";i:36;s:22:\"buttons/editor-rtl.css\";i:37;s:26:\"buttons/editor-rtl.min.css\";i:38;s:18:\"buttons/editor.css\";i:39;s:22:\"buttons/editor.min.css\";i:40;s:21:\"buttons/style-rtl.css\";i:41;s:25:\"buttons/style-rtl.min.css\";i:42;s:17:\"buttons/style.css\";i:43;s:21:\"buttons/style.min.css\";i:44;s:22:\"calendar/style-rtl.css\";i:45;s:26:\"calendar/style-rtl.min.css\";i:46;s:18:\"calendar/style.css\";i:47;s:22:\"calendar/style.min.css\";i:48;s:25:\"categories/editor-rtl.css\";i:49;s:29:\"categories/editor-rtl.min.css\";i:50;s:21:\"categories/editor.css\";i:51;s:25:\"categories/editor.min.css\";i:52;s:24:\"categories/style-rtl.css\";i:53;s:28:\"categories/style-rtl.min.css\";i:54;s:20:\"categories/style.css\";i:55;s:24:\"categories/style.min.css\";i:56;s:19:\"code/editor-rtl.css\";i:57;s:23:\"code/editor-rtl.min.css\";i:58;s:15:\"code/editor.css\";i:59;s:19:\"code/editor.min.css\";i:60;s:18:\"code/style-rtl.css\";i:61;s:22:\"code/style-rtl.min.css\";i:62;s:14:\"code/style.css\";i:63;s:18:\"code/style.min.css\";i:64;s:18:\"code/theme-rtl.css\";i:65;s:22:\"code/theme-rtl.min.css\";i:66;s:14:\"code/theme.css\";i:67;s:18:\"code/theme.min.css\";i:68;s:22:\"columns/editor-rtl.css\";i:69;s:26:\"columns/editor-rtl.min.css\";i:70;s:18:\"columns/editor.css\";i:71;s:22:\"columns/editor.min.css\";i:72;s:21:\"columns/style-rtl.css\";i:73;s:25:\"columns/style-rtl.min.css\";i:74;s:17:\"columns/style.css\";i:75;s:21:\"columns/style.min.css\";i:76;s:33:\"comment-author-name/style-rtl.css\";i:77;s:37:\"comment-author-name/style-rtl.min.css\";i:78;s:29:\"comment-author-name/style.css\";i:79;s:33:\"comment-author-name/style.min.css\";i:80;s:29:\"comment-content/style-rtl.css\";i:81;s:33:\"comment-content/style-rtl.min.css\";i:82;s:25:\"comment-content/style.css\";i:83;s:29:\"comment-content/style.min.css\";i:84;s:26:\"comment-date/style-rtl.css\";i:85;s:30:\"comment-date/style-rtl.min.css\";i:86;s:22:\"comment-date/style.css\";i:87;s:26:\"comment-date/style.min.css\";i:88;s:31:\"comment-edit-link/style-rtl.css\";i:89;s:35:\"comment-edit-link/style-rtl.min.css\";i:90;s:27:\"comment-edit-link/style.css\";i:91;s:31:\"comment-edit-link/style.min.css\";i:92;s:32:\"comment-reply-link/style-rtl.css\";i:93;s:36:\"comment-reply-link/style-rtl.min.css\";i:94;s:28:\"comment-reply-link/style.css\";i:95;s:32:\"comment-reply-link/style.min.css\";i:96;s:30:\"comment-template/style-rtl.css\";i:97;s:34:\"comment-template/style-rtl.min.css\";i:98;s:26:\"comment-template/style.css\";i:99;s:30:\"comment-template/style.min.css\";i:100;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:101;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:102;s:38:\"comments-pagination-numbers/editor.css\";i:103;s:42:\"comments-pagination-numbers/editor.min.css\";i:104;s:34:\"comments-pagination/editor-rtl.css\";i:105;s:38:\"comments-pagination/editor-rtl.min.css\";i:106;s:30:\"comments-pagination/editor.css\";i:107;s:34:\"comments-pagination/editor.min.css\";i:108;s:33:\"comments-pagination/style-rtl.css\";i:109;s:37:\"comments-pagination/style-rtl.min.css\";i:110;s:29:\"comments-pagination/style.css\";i:111;s:33:\"comments-pagination/style.min.css\";i:112;s:29:\"comments-title/editor-rtl.css\";i:113;s:33:\"comments-title/editor-rtl.min.css\";i:114;s:25:\"comments-title/editor.css\";i:115;s:29:\"comments-title/editor.min.css\";i:116;s:23:\"comments/editor-rtl.css\";i:117;s:27:\"comments/editor-rtl.min.css\";i:118;s:19:\"comments/editor.css\";i:119;s:23:\"comments/editor.min.css\";i:120;s:22:\"comments/style-rtl.css\";i:121;s:26:\"comments/style-rtl.min.css\";i:122;s:18:\"comments/style.css\";i:123;s:22:\"comments/style.min.css\";i:124;s:20:\"cover/editor-rtl.css\";i:125;s:24:\"cover/editor-rtl.min.css\";i:126;s:16:\"cover/editor.css\";i:127;s:20:\"cover/editor.min.css\";i:128;s:19:\"cover/style-rtl.css\";i:129;s:23:\"cover/style-rtl.min.css\";i:130;s:15:\"cover/style.css\";i:131;s:19:\"cover/style.min.css\";i:132;s:22:\"details/editor-rtl.css\";i:133;s:26:\"details/editor-rtl.min.css\";i:134;s:18:\"details/editor.css\";i:135;s:22:\"details/editor.min.css\";i:136;s:21:\"details/style-rtl.css\";i:137;s:25:\"details/style-rtl.min.css\";i:138;s:17:\"details/style.css\";i:139;s:21:\"details/style.min.css\";i:140;s:20:\"embed/editor-rtl.css\";i:141;s:24:\"embed/editor-rtl.min.css\";i:142;s:16:\"embed/editor.css\";i:143;s:20:\"embed/editor.min.css\";i:144;s:19:\"embed/style-rtl.css\";i:145;s:23:\"embed/style-rtl.min.css\";i:146;s:15:\"embed/style.css\";i:147;s:19:\"embed/style.min.css\";i:148;s:19:\"embed/theme-rtl.css\";i:149;s:23:\"embed/theme-rtl.min.css\";i:150;s:15:\"embed/theme.css\";i:151;s:19:\"embed/theme.min.css\";i:152;s:19:\"file/editor-rtl.css\";i:153;s:23:\"file/editor-rtl.min.css\";i:154;s:15:\"file/editor.css\";i:155;s:19:\"file/editor.min.css\";i:156;s:18:\"file/style-rtl.css\";i:157;s:22:\"file/style-rtl.min.css\";i:158;s:14:\"file/style.css\";i:159;s:18:\"file/style.min.css\";i:160;s:23:\"footnotes/style-rtl.css\";i:161;s:27:\"footnotes/style-rtl.min.css\";i:162;s:19:\"footnotes/style.css\";i:163;s:23:\"footnotes/style.min.css\";i:164;s:23:\"freeform/editor-rtl.css\";i:165;s:27:\"freeform/editor-rtl.min.css\";i:166;s:19:\"freeform/editor.css\";i:167;s:23:\"freeform/editor.min.css\";i:168;s:22:\"gallery/editor-rtl.css\";i:169;s:26:\"gallery/editor-rtl.min.css\";i:170;s:18:\"gallery/editor.css\";i:171;s:22:\"gallery/editor.min.css\";i:172;s:21:\"gallery/style-rtl.css\";i:173;s:25:\"gallery/style-rtl.min.css\";i:174;s:17:\"gallery/style.css\";i:175;s:21:\"gallery/style.min.css\";i:176;s:21:\"gallery/theme-rtl.css\";i:177;s:25:\"gallery/theme-rtl.min.css\";i:178;s:17:\"gallery/theme.css\";i:179;s:21:\"gallery/theme.min.css\";i:180;s:20:\"group/editor-rtl.css\";i:181;s:24:\"group/editor-rtl.min.css\";i:182;s:16:\"group/editor.css\";i:183;s:20:\"group/editor.min.css\";i:184;s:19:\"group/style-rtl.css\";i:185;s:23:\"group/style-rtl.min.css\";i:186;s:15:\"group/style.css\";i:187;s:19:\"group/style.min.css\";i:188;s:19:\"group/theme-rtl.css\";i:189;s:23:\"group/theme-rtl.min.css\";i:190;s:15:\"group/theme.css\";i:191;s:19:\"group/theme.min.css\";i:192;s:21:\"heading/style-rtl.css\";i:193;s:25:\"heading/style-rtl.min.css\";i:194;s:17:\"heading/style.css\";i:195;s:21:\"heading/style.min.css\";i:196;s:19:\"html/editor-rtl.css\";i:197;s:23:\"html/editor-rtl.min.css\";i:198;s:15:\"html/editor.css\";i:199;s:19:\"html/editor.min.css\";i:200;s:20:\"image/editor-rtl.css\";i:201;s:24:\"image/editor-rtl.min.css\";i:202;s:16:\"image/editor.css\";i:203;s:20:\"image/editor.min.css\";i:204;s:19:\"image/style-rtl.css\";i:205;s:23:\"image/style-rtl.min.css\";i:206;s:15:\"image/style.css\";i:207;s:19:\"image/style.min.css\";i:208;s:19:\"image/theme-rtl.css\";i:209;s:23:\"image/theme-rtl.min.css\";i:210;s:15:\"image/theme.css\";i:211;s:19:\"image/theme.min.css\";i:212;s:29:\"latest-comments/style-rtl.css\";i:213;s:33:\"latest-comments/style-rtl.min.css\";i:214;s:25:\"latest-comments/style.css\";i:215;s:29:\"latest-comments/style.min.css\";i:216;s:27:\"latest-posts/editor-rtl.css\";i:217;s:31:\"latest-posts/editor-rtl.min.css\";i:218;s:23:\"latest-posts/editor.css\";i:219;s:27:\"latest-posts/editor.min.css\";i:220;s:26:\"latest-posts/style-rtl.css\";i:221;s:30:\"latest-posts/style-rtl.min.css\";i:222;s:22:\"latest-posts/style.css\";i:223;s:26:\"latest-posts/style.min.css\";i:224;s:18:\"list/style-rtl.css\";i:225;s:22:\"list/style-rtl.min.css\";i:226;s:14:\"list/style.css\";i:227;s:18:\"list/style.min.css\";i:228;s:22:\"loginout/style-rtl.css\";i:229;s:26:\"loginout/style-rtl.min.css\";i:230;s:18:\"loginout/style.css\";i:231;s:22:\"loginout/style.min.css\";i:232;s:25:\"media-text/editor-rtl.css\";i:233;s:29:\"media-text/editor-rtl.min.css\";i:234;s:21:\"media-text/editor.css\";i:235;s:25:\"media-text/editor.min.css\";i:236;s:24:\"media-text/style-rtl.css\";i:237;s:28:\"media-text/style-rtl.min.css\";i:238;s:20:\"media-text/style.css\";i:239;s:24:\"media-text/style.min.css\";i:240;s:19:\"more/editor-rtl.css\";i:241;s:23:\"more/editor-rtl.min.css\";i:242;s:15:\"more/editor.css\";i:243;s:19:\"more/editor.min.css\";i:244;s:30:\"navigation-link/editor-rtl.css\";i:245;s:34:\"navigation-link/editor-rtl.min.css\";i:246;s:26:\"navigation-link/editor.css\";i:247;s:30:\"navigation-link/editor.min.css\";i:248;s:29:\"navigation-link/style-rtl.css\";i:249;s:33:\"navigation-link/style-rtl.min.css\";i:250;s:25:\"navigation-link/style.css\";i:251;s:29:\"navigation-link/style.min.css\";i:252;s:33:\"navigation-submenu/editor-rtl.css\";i:253;s:37:\"navigation-submenu/editor-rtl.min.css\";i:254;s:29:\"navigation-submenu/editor.css\";i:255;s:33:\"navigation-submenu/editor.min.css\";i:256;s:25:\"navigation/editor-rtl.css\";i:257;s:29:\"navigation/editor-rtl.min.css\";i:258;s:21:\"navigation/editor.css\";i:259;s:25:\"navigation/editor.min.css\";i:260;s:24:\"navigation/style-rtl.css\";i:261;s:28:\"navigation/style-rtl.min.css\";i:262;s:20:\"navigation/style.css\";i:263;s:24:\"navigation/style.min.css\";i:264;s:23:\"nextpage/editor-rtl.css\";i:265;s:27:\"nextpage/editor-rtl.min.css\";i:266;s:19:\"nextpage/editor.css\";i:267;s:23:\"nextpage/editor.min.css\";i:268;s:24:\"page-list/editor-rtl.css\";i:269;s:28:\"page-list/editor-rtl.min.css\";i:270;s:20:\"page-list/editor.css\";i:271;s:24:\"page-list/editor.min.css\";i:272;s:23:\"page-list/style-rtl.css\";i:273;s:27:\"page-list/style-rtl.min.css\";i:274;s:19:\"page-list/style.css\";i:275;s:23:\"page-list/style.min.css\";i:276;s:24:\"paragraph/editor-rtl.css\";i:277;s:28:\"paragraph/editor-rtl.min.css\";i:278;s:20:\"paragraph/editor.css\";i:279;s:24:\"paragraph/editor.min.css\";i:280;s:23:\"paragraph/style-rtl.css\";i:281;s:27:\"paragraph/style-rtl.min.css\";i:282;s:19:\"paragraph/style.css\";i:283;s:23:\"paragraph/style.min.css\";i:284;s:35:\"post-author-biography/style-rtl.css\";i:285;s:39:\"post-author-biography/style-rtl.min.css\";i:286;s:31:\"post-author-biography/style.css\";i:287;s:35:\"post-author-biography/style.min.css\";i:288;s:30:\"post-author-name/style-rtl.css\";i:289;s:34:\"post-author-name/style-rtl.min.css\";i:290;s:26:\"post-author-name/style.css\";i:291;s:30:\"post-author-name/style.min.css\";i:292;s:26:\"post-author/editor-rtl.css\";i:293;s:30:\"post-author/editor-rtl.min.css\";i:294;s:22:\"post-author/editor.css\";i:295;s:26:\"post-author/editor.min.css\";i:296;s:25:\"post-author/style-rtl.css\";i:297;s:29:\"post-author/style-rtl.min.css\";i:298;s:21:\"post-author/style.css\";i:299;s:25:\"post-author/style.min.css\";i:300;s:33:\"post-comments-form/editor-rtl.css\";i:301;s:37:\"post-comments-form/editor-rtl.min.css\";i:302;s:29:\"post-comments-form/editor.css\";i:303;s:33:\"post-comments-form/editor.min.css\";i:304;s:32:\"post-comments-form/style-rtl.css\";i:305;s:36:\"post-comments-form/style-rtl.min.css\";i:306;s:28:\"post-comments-form/style.css\";i:307;s:32:\"post-comments-form/style.min.css\";i:308;s:26:\"post-content/style-rtl.css\";i:309;s:30:\"post-content/style-rtl.min.css\";i:310;s:22:\"post-content/style.css\";i:311;s:26:\"post-content/style.min.css\";i:312;s:23:\"post-date/style-rtl.css\";i:313;s:27:\"post-date/style-rtl.min.css\";i:314;s:19:\"post-date/style.css\";i:315;s:23:\"post-date/style.min.css\";i:316;s:27:\"post-excerpt/editor-rtl.css\";i:317;s:31:\"post-excerpt/editor-rtl.min.css\";i:318;s:23:\"post-excerpt/editor.css\";i:319;s:27:\"post-excerpt/editor.min.css\";i:320;s:26:\"post-excerpt/style-rtl.css\";i:321;s:30:\"post-excerpt/style-rtl.min.css\";i:322;s:22:\"post-excerpt/style.css\";i:323;s:26:\"post-excerpt/style.min.css\";i:324;s:34:\"post-featured-image/editor-rtl.css\";i:325;s:38:\"post-featured-image/editor-rtl.min.css\";i:326;s:30:\"post-featured-image/editor.css\";i:327;s:34:\"post-featured-image/editor.min.css\";i:328;s:33:\"post-featured-image/style-rtl.css\";i:329;s:37:\"post-featured-image/style-rtl.min.css\";i:330;s:29:\"post-featured-image/style.css\";i:331;s:33:\"post-featured-image/style.min.css\";i:332;s:34:\"post-navigation-link/style-rtl.css\";i:333;s:38:\"post-navigation-link/style-rtl.min.css\";i:334;s:30:\"post-navigation-link/style.css\";i:335;s:34:\"post-navigation-link/style.min.css\";i:336;s:27:\"post-template/style-rtl.css\";i:337;s:31:\"post-template/style-rtl.min.css\";i:338;s:23:\"post-template/style.css\";i:339;s:27:\"post-template/style.min.css\";i:340;s:24:\"post-terms/style-rtl.css\";i:341;s:28:\"post-terms/style-rtl.min.css\";i:342;s:20:\"post-terms/style.css\";i:343;s:24:\"post-terms/style.min.css\";i:344;s:24:\"post-title/style-rtl.css\";i:345;s:28:\"post-title/style-rtl.min.css\";i:346;s:20:\"post-title/style.css\";i:347;s:24:\"post-title/style.min.css\";i:348;s:26:\"preformatted/style-rtl.css\";i:349;s:30:\"preformatted/style-rtl.min.css\";i:350;s:22:\"preformatted/style.css\";i:351;s:26:\"preformatted/style.min.css\";i:352;s:24:\"pullquote/editor-rtl.css\";i:353;s:28:\"pullquote/editor-rtl.min.css\";i:354;s:20:\"pullquote/editor.css\";i:355;s:24:\"pullquote/editor.min.css\";i:356;s:23:\"pullquote/style-rtl.css\";i:357;s:27:\"pullquote/style-rtl.min.css\";i:358;s:19:\"pullquote/style.css\";i:359;s:23:\"pullquote/style.min.css\";i:360;s:23:\"pullquote/theme-rtl.css\";i:361;s:27:\"pullquote/theme-rtl.min.css\";i:362;s:19:\"pullquote/theme.css\";i:363;s:23:\"pullquote/theme.min.css\";i:364;s:39:\"query-pagination-numbers/editor-rtl.css\";i:365;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:366;s:35:\"query-pagination-numbers/editor.css\";i:367;s:39:\"query-pagination-numbers/editor.min.css\";i:368;s:31:\"query-pagination/editor-rtl.css\";i:369;s:35:\"query-pagination/editor-rtl.min.css\";i:370;s:27:\"query-pagination/editor.css\";i:371;s:31:\"query-pagination/editor.min.css\";i:372;s:30:\"query-pagination/style-rtl.css\";i:373;s:34:\"query-pagination/style-rtl.min.css\";i:374;s:26:\"query-pagination/style.css\";i:375;s:30:\"query-pagination/style.min.css\";i:376;s:25:\"query-title/style-rtl.css\";i:377;s:29:\"query-title/style-rtl.min.css\";i:378;s:21:\"query-title/style.css\";i:379;s:25:\"query-title/style.min.css\";i:380;s:25:\"query-total/style-rtl.css\";i:381;s:29:\"query-total/style-rtl.min.css\";i:382;s:21:\"query-total/style.css\";i:383;s:25:\"query-total/style.min.css\";i:384;s:20:\"query/editor-rtl.css\";i:385;s:24:\"query/editor-rtl.min.css\";i:386;s:16:\"query/editor.css\";i:387;s:20:\"query/editor.min.css\";i:388;s:19:\"quote/style-rtl.css\";i:389;s:23:\"quote/style-rtl.min.css\";i:390;s:15:\"quote/style.css\";i:391;s:19:\"quote/style.min.css\";i:392;s:19:\"quote/theme-rtl.css\";i:393;s:23:\"quote/theme-rtl.min.css\";i:394;s:15:\"quote/theme.css\";i:395;s:19:\"quote/theme.min.css\";i:396;s:23:\"read-more/style-rtl.css\";i:397;s:27:\"read-more/style-rtl.min.css\";i:398;s:19:\"read-more/style.css\";i:399;s:23:\"read-more/style.min.css\";i:400;s:18:\"rss/editor-rtl.css\";i:401;s:22:\"rss/editor-rtl.min.css\";i:402;s:14:\"rss/editor.css\";i:403;s:18:\"rss/editor.min.css\";i:404;s:17:\"rss/style-rtl.css\";i:405;s:21:\"rss/style-rtl.min.css\";i:406;s:13:\"rss/style.css\";i:407;s:17:\"rss/style.min.css\";i:408;s:21:\"search/editor-rtl.css\";i:409;s:25:\"search/editor-rtl.min.css\";i:410;s:17:\"search/editor.css\";i:411;s:21:\"search/editor.min.css\";i:412;s:20:\"search/style-rtl.css\";i:413;s:24:\"search/style-rtl.min.css\";i:414;s:16:\"search/style.css\";i:415;s:20:\"search/style.min.css\";i:416;s:20:\"search/theme-rtl.css\";i:417;s:24:\"search/theme-rtl.min.css\";i:418;s:16:\"search/theme.css\";i:419;s:20:\"search/theme.min.css\";i:420;s:24:\"separator/editor-rtl.css\";i:421;s:28:\"separator/editor-rtl.min.css\";i:422;s:20:\"separator/editor.css\";i:423;s:24:\"separator/editor.min.css\";i:424;s:23:\"separator/style-rtl.css\";i:425;s:27:\"separator/style-rtl.min.css\";i:426;s:19:\"separator/style.css\";i:427;s:23:\"separator/style.min.css\";i:428;s:23:\"separator/theme-rtl.css\";i:429;s:27:\"separator/theme-rtl.min.css\";i:430;s:19:\"separator/theme.css\";i:431;s:23:\"separator/theme.min.css\";i:432;s:24:\"shortcode/editor-rtl.css\";i:433;s:28:\"shortcode/editor-rtl.min.css\";i:434;s:20:\"shortcode/editor.css\";i:435;s:24:\"shortcode/editor.min.css\";i:436;s:24:\"site-logo/editor-rtl.css\";i:437;s:28:\"site-logo/editor-rtl.min.css\";i:438;s:20:\"site-logo/editor.css\";i:439;s:24:\"site-logo/editor.min.css\";i:440;s:23:\"site-logo/style-rtl.css\";i:441;s:27:\"site-logo/style-rtl.min.css\";i:442;s:19:\"site-logo/style.css\";i:443;s:23:\"site-logo/style.min.css\";i:444;s:27:\"site-tagline/editor-rtl.css\";i:445;s:31:\"site-tagline/editor-rtl.min.css\";i:446;s:23:\"site-tagline/editor.css\";i:447;s:27:\"site-tagline/editor.min.css\";i:448;s:26:\"site-tagline/style-rtl.css\";i:449;s:30:\"site-tagline/style-rtl.min.css\";i:450;s:22:\"site-tagline/style.css\";i:451;s:26:\"site-tagline/style.min.css\";i:452;s:25:\"site-title/editor-rtl.css\";i:453;s:29:\"site-title/editor-rtl.min.css\";i:454;s:21:\"site-title/editor.css\";i:455;s:25:\"site-title/editor.min.css\";i:456;s:24:\"site-title/style-rtl.css\";i:457;s:28:\"site-title/style-rtl.min.css\";i:458;s:20:\"site-title/style.css\";i:459;s:24:\"site-title/style.min.css\";i:460;s:26:\"social-link/editor-rtl.css\";i:461;s:30:\"social-link/editor-rtl.min.css\";i:462;s:22:\"social-link/editor.css\";i:463;s:26:\"social-link/editor.min.css\";i:464;s:27:\"social-links/editor-rtl.css\";i:465;s:31:\"social-links/editor-rtl.min.css\";i:466;s:23:\"social-links/editor.css\";i:467;s:27:\"social-links/editor.min.css\";i:468;s:26:\"social-links/style-rtl.css\";i:469;s:30:\"social-links/style-rtl.min.css\";i:470;s:22:\"social-links/style.css\";i:471;s:26:\"social-links/style.min.css\";i:472;s:21:\"spacer/editor-rtl.css\";i:473;s:25:\"spacer/editor-rtl.min.css\";i:474;s:17:\"spacer/editor.css\";i:475;s:21:\"spacer/editor.min.css\";i:476;s:20:\"spacer/style-rtl.css\";i:477;s:24:\"spacer/style-rtl.min.css\";i:478;s:16:\"spacer/style.css\";i:479;s:20:\"spacer/style.min.css\";i:480;s:20:\"table/editor-rtl.css\";i:481;s:24:\"table/editor-rtl.min.css\";i:482;s:16:\"table/editor.css\";i:483;s:20:\"table/editor.min.css\";i:484;s:19:\"table/style-rtl.css\";i:485;s:23:\"table/style-rtl.min.css\";i:486;s:15:\"table/style.css\";i:487;s:19:\"table/style.min.css\";i:488;s:19:\"table/theme-rtl.css\";i:489;s:23:\"table/theme-rtl.min.css\";i:490;s:15:\"table/theme.css\";i:491;s:19:\"table/theme.min.css\";i:492;s:24:\"tag-cloud/editor-rtl.css\";i:493;s:28:\"tag-cloud/editor-rtl.min.css\";i:494;s:20:\"tag-cloud/editor.css\";i:495;s:24:\"tag-cloud/editor.min.css\";i:496;s:23:\"tag-cloud/style-rtl.css\";i:497;s:27:\"tag-cloud/style-rtl.min.css\";i:498;s:19:\"tag-cloud/style.css\";i:499;s:23:\"tag-cloud/style.min.css\";i:500;s:28:\"template-part/editor-rtl.css\";i:501;s:32:\"template-part/editor-rtl.min.css\";i:502;s:24:\"template-part/editor.css\";i:503;s:28:\"template-part/editor.min.css\";i:504;s:27:\"template-part/theme-rtl.css\";i:505;s:31:\"template-part/theme-rtl.min.css\";i:506;s:23:\"template-part/theme.css\";i:507;s:27:\"template-part/theme.min.css\";i:508;s:30:\"term-description/style-rtl.css\";i:509;s:34:\"term-description/style-rtl.min.css\";i:510;s:26:\"term-description/style.css\";i:511;s:30:\"term-description/style.min.css\";i:512;s:27:\"text-columns/editor-rtl.css\";i:513;s:31:\"text-columns/editor-rtl.min.css\";i:514;s:23:\"text-columns/editor.css\";i:515;s:27:\"text-columns/editor.min.css\";i:516;s:26:\"text-columns/style-rtl.css\";i:517;s:30:\"text-columns/style-rtl.min.css\";i:518;s:22:\"text-columns/style.css\";i:519;s:26:\"text-columns/style.min.css\";i:520;s:19:\"verse/style-rtl.css\";i:521;s:23:\"verse/style-rtl.min.css\";i:522;s:15:\"verse/style.css\";i:523;s:19:\"verse/style.min.css\";i:524;s:20:\"video/editor-rtl.css\";i:525;s:24:\"video/editor-rtl.min.css\";i:526;s:16:\"video/editor.css\";i:527;s:20:\"video/editor.min.css\";i:528;s:19:\"video/style-rtl.css\";i:529;s:23:\"video/style-rtl.min.css\";i:530;s:15:\"video/style.css\";i:531;s:19:\"video/style.min.css\";i:532;s:19:\"video/theme-rtl.css\";i:533;s:23:\"video/theme-rtl.min.css\";i:534;s:15:\"video/theme.css\";i:535;s:19:\"video/theme.min.css\";}}', 'on'),
(125, 'recovery_keys', 'a:0:{}', 'off'),
(126, 'theme_mods_twentytwentyfive', 'a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1751196005;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}', 'off'),
(127, '_transient_wp_styles_for_blocks', 'a:2:{s:4:\"hash\";s:32:\"8c7d46a72d7d4591fc1dd9485bedb304\";s:6:\"blocks\";a:5:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:12:\"core/columns\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}', 'on'),
(151, 'current_theme', 'Giftnery', 'auto'),
(152, 'theme_mods_twentytwentyfour', 'a:5:{i:0;b:0;s:19:\"wp_classic_sidebars\";a:0:{}s:18:\"nav_menu_locations\";a:0:{}s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1751197168;s:4:\"data\";a:1:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}}}}', 'off'),
(153, 'theme_switched', '', 'auto'),
(158, 'finished_updating_comment_type', '1', 'auto'),
(163, '_site_transient_update_themes', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1754396778;s:7:\"checked\";a:5:{s:4:\"demo\";s:5:\"1.0.0\";s:8:\"giftnery\";s:0:\"\";s:16:\"twentytwentyfive\";s:3:\"1.2\";s:16:\"twentytwentyfour\";s:3:\"1.3\";s:17:\"twentytwentythree\";s:3:\"1.6\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:3:{s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.2\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.2.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}s:16:\"twentytwentyfour\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfour\";s:11:\"new_version\";s:3:\"1.3\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfour/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfour.1.3.zip\";s:8:\"requires\";s:3:\"6.4\";s:12:\"requires_php\";s:3:\"7.0\";}s:17:\"twentytwentythree\";a:6:{s:5:\"theme\";s:17:\"twentytwentythree\";s:11:\"new_version\";s:3:\"1.6\";s:3:\"url\";s:47:\"https://wordpress.org/themes/twentytwentythree/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/theme/twentytwentythree.1.6.zip\";s:8:\"requires\";s:3:\"6.1\";s:12:\"requires_php\";s:3:\"5.6\";}}s:12:\"translations\";a:0:{}}', 'off'),
(165, 'theme_mods_giftnery', 'a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:1:{s:6:\"menu-1\";i:2;}s:18:\"custom_css_post_id\";i:-1;}', 'on'),
(168, 'category_children', 'a:0:{}', 'auto'),
(187, '_site_transient_wp_plugin_dependencies_plugin_data', 'a:0:{}', 'off'),
(188, 'recently_activated', 'a:0:{}', 'off'),
(201, 'nav_menu_options', 'a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}', 'off'),
(246, '_transient_health-check-site-status-result', '{\"good\":14,\"recommended\":7,\"critical\":2}', 'on'),
(255, 'acf_first_activated_version', '6.4.2', 'on');
INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(256, 'acf_site_health', '{\"version\":\"6.4.3\",\"plugin_type\":\"Free\",\"update_source\":\"wordpress.org\",\"wp_version\":\"6.8.2\",\"mysql_version\":\"10.4.32-MariaDB\",\"is_multisite\":false,\"active_theme\":{\"name\":\"\",\"version\":\"\",\"theme_uri\":\"\",\"stylesheet\":false},\"active_plugins\":{\"advanced-custom-fields\\/acf.php\":{\"name\":\"Advanced Custom Fields\",\"version\":\"6.4.3\",\"plugin_uri\":\"https:\\/\\/www.advancedcustomfields.com\"},\"classic-editor\\/classic-editor.php\":{\"name\":\"Classic Editor\",\"version\":\"1.6.7\",\"plugin_uri\":\"https:\\/\\/wordpress.org\\/plugins\\/classic-editor\\/\"}},\"ui_field_groups\":\"6\",\"php_field_groups\":\"0\",\"json_field_groups\":\"0\",\"rest_field_groups\":\"0\",\"all_location_rules\":[\"page_template==about.php\",\"page_template==index.php\",\"page_template==services.php\",\"page==12\",\"page==14\",\"page==18\",\"page==16\",\"post_type==slide\",\"page==111\",\"post_type==product\",\"page==7\"],\"number_of_fields_by_type\":{\"text\":16,\"page_link\":2,\"image\":2,\"textarea\":1},\"number_of_third_party_fields_by_type\":[],\"post_types_enabled\":true,\"ui_post_types\":\"5\",\"json_post_types\":\"0\",\"ui_taxonomies\":\"3\",\"json_taxonomies\":\"0\",\"rest_api_format\":\"light\",\"admin_ui_enabled\":true,\"field_type-modal_enabled\":true,\"field_settings_tabs_enabled\":false,\"shortcode_enabled\":false,\"registered_acf_forms\":\"0\",\"json_save_paths\":1,\"json_load_paths\":1,\"event_first_activated\":1751368577,\"event_first_created_field_group\":1751368698,\"last_updated\":1754396798}', 'off'),
(258, 'acf_version', '6.4.3', 'auto'),
(459, 'db_upgraded', '', 'on'),
(460, '_site_transient_update_core', 'O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:6:\"latest\";s:8:\"download\";s:59:\"https://downloads.wordpress.org/release/wordpress-6.8.2.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:59:\"https://downloads.wordpress.org/release/wordpress-6.8.2.zip\";s:10:\"no_content\";s:70:\"https://downloads.wordpress.org/release/wordpress-6.8.2-no-content.zip\";s:11:\"new_bundled\";s:71:\"https://downloads.wordpress.org/release/wordpress-6.8.2-new-bundled.zip\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"6.8.2\";s:7:\"version\";s:5:\"6.8.2\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1754396779;s:15:\"version_checked\";s:5:\"6.8.2\";s:12:\"translations\";a:0:{}}', 'off'),
(462, 'auto_core_update_notified', 'a:4:{s:4:\"type\";s:7:\"success\";s:5:\"email\";s:14:\"test@gmail.com\";s:7:\"version\";s:5:\"6.8.2\";s:9:\"timestamp\";i:1753528807;}', 'off'),
(470, 'can_compress_scripts', '1', 'on'),
(481, '_site_transient_update_plugins', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1754396777;s:8:\"response\";a:0:{}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:4:{s:30:\"advanced-custom-fields/acf.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:36:\"w.org/plugins/advanced-custom-fields\";s:4:\"slug\";s:22:\"advanced-custom-fields\";s:6:\"plugin\";s:30:\"advanced-custom-fields/acf.php\";s:11:\"new_version\";s:5:\"6.4.3\";s:3:\"url\";s:53:\"https://wordpress.org/plugins/advanced-custom-fields/\";s:7:\"package\";s:71:\"https://downloads.wordpress.org/plugin/advanced-custom-fields.6.4.3.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3207824\";s:3:\"svg\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3207824\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:78:\"https://ps.w.org/advanced-custom-fields/assets/banner-1544x500.jpg?rev=3207824\";s:2:\"1x\";s:77:\"https://ps.w.org/advanced-custom-fields/assets/banner-772x250.jpg?rev=3207824\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.0\";}s:19:\"akismet/akismet.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:21:\"w.org/plugins/akismet\";s:4:\"slug\";s:7:\"akismet\";s:6:\"plugin\";s:19:\"akismet/akismet.php\";s:11:\"new_version\";s:3:\"5.5\";s:3:\"url\";s:38:\"https://wordpress.org/plugins/akismet/\";s:7:\"package\";s:54:\"https://downloads.wordpress.org/plugin/akismet.5.5.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:60:\"https://ps.w.org/akismet/assets/icon-256x256.png?rev=2818463\";s:2:\"1x\";s:60:\"https://ps.w.org/akismet/assets/icon-128x128.png?rev=2818463\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:63:\"https://ps.w.org/akismet/assets/banner-1544x500.png?rev=2900731\";s:2:\"1x\";s:62:\"https://ps.w.org/akismet/assets/banner-772x250.png?rev=2900731\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.8\";}s:33:\"classic-editor/classic-editor.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:28:\"w.org/plugins/classic-editor\";s:4:\"slug\";s:14:\"classic-editor\";s:6:\"plugin\";s:33:\"classic-editor/classic-editor.php\";s:11:\"new_version\";s:5:\"1.6.7\";s:3:\"url\";s:45:\"https://wordpress.org/plugins/classic-editor/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/plugin/classic-editor.1.6.7.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:67:\"https://ps.w.org/classic-editor/assets/icon-256x256.png?rev=1998671\";s:2:\"1x\";s:67:\"https://ps.w.org/classic-editor/assets/icon-128x128.png?rev=1998671\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:70:\"https://ps.w.org/classic-editor/assets/banner-1544x500.png?rev=1998671\";s:2:\"1x\";s:69:\"https://ps.w.org/classic-editor/assets/banner-772x250.png?rev=1998676\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.9\";}s:9:\"hello.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:25:\"w.org/plugins/hello-dolly\";s:4:\"slug\";s:11:\"hello-dolly\";s:6:\"plugin\";s:9:\"hello.php\";s:11:\"new_version\";s:5:\"1.7.2\";s:3:\"url\";s:42:\"https://wordpress.org/plugins/hello-dolly/\";s:7:\"package\";s:60:\"https://downloads.wordpress.org/plugin/hello-dolly.1.7.3.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-256x256.jpg?rev=2052855\";s:2:\"1x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-128x128.jpg?rev=2052855\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:67:\"https://ps.w.org/hello-dolly/assets/banner-1544x500.jpg?rev=2645582\";s:2:\"1x\";s:66:\"https://ps.w.org/hello-dolly/assets/banner-772x250.jpg?rev=2052855\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.6\";}}s:7:\"checked\";a:4:{s:30:\"advanced-custom-fields/acf.php\";s:5:\"6.4.3\";s:19:\"akismet/akismet.php\";s:3:\"5.5\";s:33:\"classic-editor/classic-editor.php\";s:5:\"1.6.7\";s:9:\"hello.php\";s:5:\"1.7.2\";}}', 'off'),
(484, 'theme_mods_demo', 'a:1:{s:18:\"custom_css_post_id\";i:-1;}', 'auto'),
(495, '_site_transient_timeout_wp_theme_files_patterns-283ff466e99b8cc70e39f62a9101a3e1', '1754398574', 'off'),
(496, '_site_transient_wp_theme_files_patterns-283ff466e99b8cc70e39f62a9101a3e1', 'a:2:{s:7:\"version\";s:0:\"\";s:8:\"patterns\";a:0:{}}', 'off'),
(498, '_site_transient_timeout_theme_roots', '1754398577', 'off'),
(499, '_site_transient_theme_roots', 'a:5:{s:4:\"demo\";s:7:\"/themes\";s:8:\"giftnery\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";}', 'off'),
(501, '_site_transient_timeout_php_check_da775d00ae55849f14f81cf79fc50d46', '1755001587', 'off'),
(502, '_site_transient_php_check_da775d00ae55849f14f81cf79fc50d46', 'a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:6:\"7.2.24\";s:12:\"is_supported\";b:0;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}', 'off');

-- --------------------------------------------------------

--
-- Table structure for table `wp_postmeta`
--

CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_postmeta`
--

INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(6, 7, '_edit_lock', '1751993016:1'),
(13, 11, '_menu_item_type', 'post_type'),
(14, 11, '_menu_item_menu_item_parent', '0'),
(15, 11, '_menu_item_object_id', '7'),
(16, 11, '_menu_item_object', 'page'),
(17, 11, '_menu_item_target', ''),
(18, 11, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(19, 11, '_menu_item_xfn', ''),
(20, 11, '_menu_item_url', ''),
(22, 12, '_edit_last', '1'),
(23, 12, '_edit_lock', '1751993394:1'),
(24, 14, '_edit_last', '1'),
(25, 14, '_edit_lock', '1751975218:1'),
(26, 16, '_edit_last', '1'),
(27, 16, '_edit_lock', '1751993220:1'),
(28, 18, '_edit_last', '1'),
(29, 18, '_edit_lock', '1751731659:1'),
(30, 7, '_edit_last', '1'),
(31, 21, '_menu_item_type', 'post_type'),
(32, 21, '_menu_item_menu_item_parent', '0'),
(33, 21, '_menu_item_object_id', '18'),
(34, 21, '_menu_item_object', 'page'),
(35, 21, '_menu_item_target', ''),
(36, 21, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(37, 21, '_menu_item_xfn', ''),
(38, 21, '_menu_item_url', ''),
(40, 22, '_menu_item_type', 'post_type'),
(41, 22, '_menu_item_menu_item_parent', '0'),
(42, 22, '_menu_item_object_id', '16'),
(43, 22, '_menu_item_object', 'page'),
(44, 22, '_menu_item_target', ''),
(45, 22, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(46, 22, '_menu_item_xfn', ''),
(47, 22, '_menu_item_url', ''),
(49, 23, '_menu_item_type', 'post_type'),
(50, 23, '_menu_item_menu_item_parent', '0'),
(51, 23, '_menu_item_object_id', '14'),
(52, 23, '_menu_item_object', 'page'),
(53, 23, '_menu_item_target', ''),
(54, 23, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(55, 23, '_menu_item_xfn', ''),
(56, 23, '_menu_item_url', ''),
(58, 24, '_menu_item_type', 'post_type'),
(59, 24, '_menu_item_menu_item_parent', '0'),
(60, 24, '_menu_item_object_id', '12'),
(61, 24, '_menu_item_object', 'page'),
(62, 24, '_menu_item_target', ''),
(63, 24, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(64, 24, '_menu_item_xfn', ''),
(65, 24, '_menu_item_url', ''),
(69, 12, '_wp_page_template', 'about.php'),
(70, 7, '_wp_page_template', 'index.php'),
(73, 7, 'section_subheading', 'Browse Our Items'),
(74, 7, '_section_subheading', 'field_6863c39da9f05'),
(75, 7, 'section_heading', 'The Ultimate Gift Desitination'),
(76, 7, '_section_heading', 'field_6863c3dfa9f06'),
(77, 7, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(78, 7, '_section_paragraph', 'field_6863c3eea9f07'),
(79, 33, 'section_subheading', 'Browse Our Items'),
(80, 33, '_section_subheading', 'field_6863c39da9f05'),
(81, 33, 'section_heading', 'The Ultimate Gift Desitination'),
(82, 33, '_section_heading', 'field_6863c3dfa9f06'),
(83, 33, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(84, 33, '_section_paragraph', 'field_6863c3eea9f07'),
(85, 34, 'section_subheading', 'Browse Our Items'),
(86, 34, '_section_subheading', 'field_6863c39da9f05'),
(87, 34, 'section_heading', 'The Ultimate Gift '),
(88, 34, '_section_heading', 'field_6863c3dfa9f06'),
(89, 34, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(90, 34, '_section_paragraph', 'field_6863c3eea9f07'),
(91, 35, 'section_subheading', 'Browse Our Items'),
(92, 35, '_section_subheading', 'field_6863c39da9f05'),
(93, 35, 'section_heading', 'The Ultimate Gift Desitination'),
(94, 35, '_section_heading', 'field_6863c3dfa9f06'),
(95, 35, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(96, 35, '_section_paragraph', 'field_6863c3eea9f07'),
(104, 39, '_wp_attached_file', '2025/07/banner-1.webp'),
(105, 39, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:800;s:4:\"file\";s:21:\"2025/07/banner-1.webp\";s:8:\"filesize\";i:51430;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(106, 39, '_wp_attachment_image_alt', 'Giftnery'),
(110, 42, '_wp_attached_file', '2025/07/bg-banner-2.webp'),
(111, 42, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:800;s:4:\"file\";s:24:\"2025/07/bg-banner-2.webp\";s:8:\"filesize\";i:101904;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(131, 45, '_edit_last', '1'),
(132, 45, '_edit_lock', '1751732624:1'),
(133, 49, '_edit_last', '1'),
(134, 49, 'section_subheading', 'Browse Our Items'),
(135, 49, '_section_subheading', 'field_6863d1a2b91db'),
(136, 49, 'button_text', 'Discover now'),
(137, 49, '_button_text', 'field_6863d1a9b91dc'),
(138, 49, 'button_link', '14'),
(139, 49, '_button_link', 'field_6863d1c9b91dd'),
(140, 49, '_edit_lock', '1751381971:1'),
(141, 49, '_thumbnail_id', '39'),
(151, 49, 'section_header', 'hiji'),
(152, 49, '_section_header', 'field_6863e99514d9f'),
(156, 49, 'header_text', 'The Ultimate Gift Desitination'),
(157, 49, '_header_text', 'field_6863e99514d9f'),
(158, 49, 'background_image', '39'),
(159, 49, '_background_image', 'field_6863ec3efeb56'),
(160, 53, '_edit_last', '1'),
(161, 53, 'section_subheading', 'Browse Our Items 2'),
(162, 53, '_section_subheading', 'field_6863d1a2b91db'),
(163, 53, 'header_text', 'The Ultimate Gift Desitination 2'),
(164, 53, '_header_text', 'field_6863e99514d9f'),
(165, 53, 'button_text', 'Shop now'),
(166, 53, '_button_text', 'field_6863d1a9b91dc'),
(167, 53, 'button_link', '14'),
(168, 53, '_button_link', 'field_6863d1c9b91dd'),
(169, 53, 'background_image', ''),
(170, 53, '_background_image', 'field_6863ec3efeb56'),
(171, 53, '_edit_lock', '1751380916:1'),
(172, 53, '_thumbnail_id', '42'),
(173, 49, 'contents_para', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(174, 49, '_contents_para', 'field_6863f04cddf36'),
(175, 53, 'contents_para', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(176, 53, '_contents_para', 'field_6863f04cddf36'),
(177, 55, '_edit_last', '1'),
(178, 55, '_edit_lock', '1751381100:1'),
(179, 55, 'section_subheading', 'Browse Our Items 3'),
(180, 55, '_section_subheading', 'field_6863d1a2b91db'),
(181, 55, 'header_text', 'Header Three'),
(182, 55, '_header_text', 'field_6863e99514d9f'),
(183, 55, 'contents_para', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(184, 55, '_contents_para', 'field_6863f04cddf36'),
(185, 55, 'button_text', 'Order now'),
(186, 55, '_button_text', 'field_6863d1a9b91dc'),
(187, 55, 'button_link', '14'),
(188, 55, '_button_link', 'field_6863d1c9b91dd'),
(189, 56, '_wp_attached_file', '2025/07/bg-offer.webp'),
(190, 56, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:960;s:6:\"height\";i:800;s:4:\"file\";s:21:\"2025/07/bg-offer.webp\";s:8:\"filesize\";i:9602;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(191, 55, '_thumbnail_id', '56'),
(192, 57, '_edit_last', '1'),
(193, 57, '_edit_lock', '1751991561:1'),
(194, 7, 'layout_image', '64'),
(195, 7, '_layout_image', 'field_686d456c5eb2c'),
(196, 7, 'about_header', 'Lorem ipsum dolor sit'),
(197, 7, '_about_header', 'field_686d44a49478c'),
(198, 7, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(199, 7, '_ab_sub_header', 'field_6863f8a2ef34c'),
(200, 7, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(201, 7, '_about_contents', 'field_686d44d79478e'),
(202, 7, 'ab_button_link', '12'),
(203, 7, '_ab_button_link', 'field_686d44f19478f'),
(204, 63, 'section_subheading', 'Browse Our Items'),
(205, 63, '_section_subheading', 'field_6863c39da9f05'),
(206, 63, 'section_heading', 'The Ultimate Gift Desitination'),
(207, 63, '_section_heading', 'field_6863c3dfa9f06'),
(208, 63, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(209, 63, '_section_paragraph', 'field_6863c3eea9f07'),
(210, 63, 'layout_image', ''),
(211, 63, '_layout_image', 'field_6863f869e0610'),
(212, 63, 'about_header', 'Lorem ipsum dolor sit'),
(213, 63, '_about_header', 'field_6863f8c1ef34d'),
(214, 63, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(215, 63, '_ab_sub_header', 'field_6863f8a2ef34c'),
(216, 63, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(217, 63, '_about_contents', 'field_6863f8eaef34e'),
(218, 63, 'ab_button_link', '12'),
(219, 63, '_ab_button_link', 'field_6863f904ef34f'),
(220, 64, '_wp_attached_file', '2025/07/img-cup.webp'),
(221, 64, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:480;s:6:\"height\";i:480;s:4:\"file\";s:20:\"2025/07/img-cup.webp\";s:8:\"filesize\";i:30338;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(222, 65, 'section_subheading', 'Browse Our Items'),
(223, 65, '_section_subheading', 'field_6863c39da9f05'),
(224, 65, 'section_heading', 'The Ultimate Gift Desitination'),
(225, 65, '_section_heading', 'field_6863c3dfa9f06'),
(226, 65, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(227, 65, '_section_paragraph', 'field_6863c3eea9f07'),
(228, 65, 'layout_image', '64'),
(229, 65, '_layout_image', 'field_6863f869e0610'),
(230, 65, 'about_header', 'Lorem ipsum dolor sit'),
(231, 65, '_about_header', 'field_6863f8c1ef34d'),
(232, 65, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(233, 65, '_ab_sub_header', 'field_6863f8a2ef34c'),
(234, 65, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(235, 65, '_about_contents', 'field_6863f8eaef34e'),
(236, 65, 'ab_button_link', '12'),
(237, 65, '_ab_button_link', 'field_6863f904ef34f'),
(238, 66, 'section_subheading', 'Browse Our Items'),
(239, 66, '_section_subheading', 'field_6863c39da9f05'),
(240, 66, 'section_heading', 'The Ultimate Gift Desitination'),
(241, 66, '_section_heading', 'field_6863c3dfa9f06'),
(242, 66, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(243, 66, '_section_paragraph', 'field_6863c3eea9f07'),
(244, 66, 'layout_image', '56'),
(245, 66, '_layout_image', 'field_6863f869e0610'),
(246, 66, 'about_header', 'Lorem ipsum dolor sit'),
(247, 66, '_about_header', 'field_6863f8c1ef34d'),
(248, 66, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(249, 66, '_ab_sub_header', 'field_6863f8a2ef34c'),
(250, 66, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(251, 66, '_about_contents', 'field_6863f8eaef34e'),
(252, 66, 'ab_button_link', '12'),
(253, 66, '_ab_button_link', 'field_6863f904ef34f'),
(254, 67, 'section_subheading', 'Browse Our Items'),
(255, 67, '_section_subheading', 'field_6863c39da9f05'),
(256, 67, 'section_heading', 'The Ultimate Gift Desitination'),
(257, 67, '_section_heading', 'field_6863c3dfa9f06'),
(258, 67, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(259, 67, '_section_paragraph', 'field_6863c3eea9f07'),
(260, 67, 'layout_image', '64'),
(261, 67, '_layout_image', 'field_6863f869e0610'),
(262, 67, 'about_header', 'Lorem ipsum dolor sit'),
(263, 67, '_about_header', 'field_6863f8c1ef34d'),
(264, 67, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(265, 67, '_ab_sub_header', 'field_6863f8a2ef34c'),
(266, 67, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(267, 67, '_about_contents', 'field_6863f8eaef34e'),
(268, 67, 'ab_button_link', '12'),
(269, 67, '_ab_button_link', 'field_6863f904ef34f'),
(270, 68, 'section_subheading', 'Browse Our Items'),
(271, 68, '_section_subheading', 'field_6863c39da9f05'),
(272, 68, 'section_heading', 'The Ultimate Gift Desitination'),
(273, 68, '_section_heading', 'field_6863c3dfa9f06'),
(274, 68, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(275, 68, '_section_paragraph', 'field_6863c3eea9f07'),
(276, 68, 'layout_image', '64'),
(277, 68, '_layout_image', 'field_6863f869e0610'),
(278, 68, 'about_header', 'Lorem ipsum dolor sit'),
(279, 68, '_about_header', 'field_6863f8c1ef34d'),
(280, 68, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(281, 68, '_ab_sub_header', 'field_6863f8a2ef34c'),
(282, 68, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(283, 68, '_about_contents', 'field_6863f8eaef34e'),
(284, 68, 'ab_button_link', '12'),
(285, 68, '_ab_button_link', 'field_6863f904ef34f'),
(286, 70, '_edit_last', '1'),
(287, 70, '_edit_lock', '1751732608:1'),
(288, 7, 'product_sub_header', 'Best Gift'),
(289, 7, '_product_sub_header', 'field_686650e90aaf3'),
(290, 7, 'product_header', 'Shop Our Product'),
(291, 7, '_product_header', 'field_6866510b0aaf4'),
(292, 76, 'section_subheading', 'Browse Our Items'),
(293, 76, '_section_subheading', 'field_6863c39da9f05'),
(294, 76, 'section_heading', 'The Ultimate Gift Desitination'),
(295, 76, '_section_heading', 'field_6863c3dfa9f06'),
(296, 76, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(297, 76, '_section_paragraph', 'field_6863c3eea9f07'),
(298, 76, 'layout_image', '64'),
(299, 76, '_layout_image', 'field_6863f869e0610'),
(300, 76, 'about_header', 'Lorem ipsum dolor sit'),
(301, 76, '_about_header', 'field_6863f8c1ef34d'),
(302, 76, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(303, 76, '_ab_sub_header', 'field_6863f8a2ef34c'),
(304, 76, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(305, 76, '_about_contents', 'field_6863f8eaef34e'),
(306, 76, 'ab_button_link', '12'),
(307, 76, '_ab_button_link', 'field_6863f904ef34f'),
(308, 76, 'product_sub_header', ''),
(309, 76, '_product_sub_header', 'field_68650b305fb8c'),
(310, 76, 'product_header', 'Shop Our Product'),
(311, 76, '_product_header', 'field_68650b225fb8b'),
(312, 77, 'section_subheading', 'Browse Our Items'),
(313, 77, '_section_subheading', 'field_6863c39da9f05'),
(314, 77, 'section_heading', 'The Ultimate Gift Desitination'),
(315, 77, '_section_heading', 'field_6863c3dfa9f06'),
(316, 77, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(317, 77, '_section_paragraph', 'field_6863c3eea9f07'),
(318, 77, 'layout_image', '64'),
(319, 77, '_layout_image', 'field_6863f869e0610'),
(320, 77, 'about_header', 'Lorem ipsum dolor sit'),
(321, 77, '_about_header', 'field_6863f8c1ef34d'),
(322, 77, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(323, 77, '_ab_sub_header', 'field_6863f8a2ef34c'),
(324, 77, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(325, 77, '_about_contents', 'field_6863f8eaef34e'),
(326, 77, 'ab_button_link', '12'),
(327, 77, '_ab_button_link', 'field_6863f904ef34f'),
(328, 77, 'product_sub_header', 'Best Gift'),
(329, 77, '_product_sub_header', 'field_68650b305fb8c'),
(330, 77, 'product_header', 'Shop Our Product'),
(331, 77, '_product_header', 'field_68650b225fb8b'),
(332, 78, 'section_subheading', 'Browse Our Items'),
(333, 78, '_section_subheading', 'field_6863c39da9f05'),
(334, 78, 'section_heading', 'The Ultimate Gift Desitination'),
(335, 78, '_section_heading', 'field_6863c3dfa9f06'),
(336, 78, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(337, 78, '_section_paragraph', 'field_6863c3eea9f07'),
(338, 78, 'layout_image', '64'),
(339, 78, '_layout_image', 'field_6863f869e0610'),
(340, 78, 'about_header', 'Lorem ipsum dolor sit'),
(341, 78, '_about_header', 'field_6863f8c1ef34d'),
(342, 78, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(343, 78, '_ab_sub_header', 'field_6863f8a2ef34c'),
(344, 78, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(345, 78, '_about_contents', 'field_6863f8eaef34e'),
(346, 78, 'ab_button_link', '12'),
(347, 78, '_ab_button_link', 'field_6863f904ef34f'),
(348, 78, 'product_sub_header', 'Best Gift'),
(349, 78, '_product_sub_header', 'field_68650b305fb8c'),
(350, 78, 'product_header', 'Shop Our Productt'),
(351, 78, '_product_header', 'field_68650b225fb8b'),
(352, 79, 'section_subheading', 'Browse Our Items'),
(353, 79, '_section_subheading', 'field_6863c39da9f05'),
(354, 79, 'section_heading', 'The Ultimate Gift Desitination'),
(355, 79, '_section_heading', 'field_6863c3dfa9f06'),
(356, 79, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(357, 79, '_section_paragraph', 'field_6863c3eea9f07'),
(358, 79, 'layout_image', '64'),
(359, 79, '_layout_image', 'field_6863f869e0610'),
(360, 79, 'about_header', 'Lorem ipsum dolor sit'),
(361, 79, '_about_header', 'field_6863f8c1ef34d'),
(362, 79, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(363, 79, '_ab_sub_header', 'field_6863f8a2ef34c'),
(364, 79, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(365, 79, '_about_contents', 'field_6863f8eaef34e'),
(366, 79, 'ab_button_link', '12'),
(367, 79, '_ab_button_link', 'field_6863f904ef34f'),
(368, 79, 'product_sub_header', 'Best Gift'),
(369, 79, '_product_sub_header', 'field_68650b305fb8c'),
(370, 79, 'product_header', 'Shop Our Product'),
(371, 79, '_product_header', 'field_68650b225fb8b'),
(372, 80, '_edit_last', '1'),
(373, 80, 'product_image', '64'),
(374, 80, '_product_image', 'field_68650a30a07d8'),
(375, 80, 'product_name', 'Lorem Ipsum'),
(376, 80, '_product_name', 'field_68650a5ea07d9'),
(377, 80, 'product_price', '23'),
(378, 80, '_product_price', 'field_68650a88a07da'),
(379, 80, '_edit_lock', '1751536472:1'),
(380, 81, '_edit_last', '1'),
(381, 81, '_edit_lock', '1751455692:1'),
(382, 82, '_wp_attached_file', '2025/07/img-product.webp'),
(383, 82, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1000;s:6:\"height\";i:1114;s:4:\"file\";s:24:\"2025/07/img-product.webp\";s:8:\"filesize\";i:107830;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(384, 81, 'product_image', '82'),
(385, 81, '_product_image', 'field_68650a30a07d8'),
(386, 81, 'product_name', 'Lorem Ipsum'),
(387, 81, '_product_name', 'field_68650a5ea07d9'),
(388, 81, 'product_price', '22'),
(389, 81, '_product_price', 'field_68650a88a07da'),
(390, 83, '_edit_last', '1'),
(391, 83, '_edit_lock', '1751455789:1'),
(392, 83, 'product_image', '82'),
(393, 83, '_product_image', 'field_68650a30a07d8'),
(394, 83, 'product_name', 'Lorem Ipsum'),
(395, 83, '_product_name', 'field_68650a5ea07d9'),
(396, 83, 'product_price', '21'),
(397, 83, '_product_price', 'field_68650a88a07da'),
(398, 84, 'section_subheading', 'Browse Our Items'),
(399, 84, '_section_subheading', 'field_6863c39da9f05'),
(400, 84, 'section_heading', 'The Ultimate Gift Desitination'),
(401, 84, '_section_heading', 'field_6863c3dfa9f06'),
(402, 84, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(403, 84, '_section_paragraph', 'field_6863c3eea9f07'),
(404, 84, 'layout_image', '64'),
(405, 84, '_layout_image', 'field_6863f869e0610'),
(406, 84, 'about_header', 'Lorem ipsum dolor sit'),
(407, 84, '_about_header', 'field_6863f8c1ef34d'),
(408, 84, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(409, 84, '_ab_sub_header', 'field_6863f8a2ef34c'),
(410, 84, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(411, 84, '_about_contents', 'field_6863f8eaef34e'),
(412, 84, 'ab_button_link', '12'),
(413, 84, '_ab_button_link', 'field_6863f904ef34f'),
(414, 84, 'product_sub_header', 'Best Gift'),
(415, 84, '_product_sub_header', 'field_68650b305fb8c'),
(416, 84, 'product_header', 'Shop Our Product'),
(417, 84, '_product_header', 'field_68650b225fb8b'),
(418, 7, 'offers_header', 'Special Offers'),
(419, 7, '_offers_header', 'field_68694fa885001'),
(420, 7, 'offer_sub_head', 'Only for this month'),
(421, 7, '_offer_sub_head', 'field_68694fc285002'),
(422, 7, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(423, 7, '_offers_text', 'field_68694fe285003'),
(424, 88, 'section_subheading', 'Browse Our Items'),
(425, 88, '_section_subheading', 'field_6863c39da9f05'),
(426, 88, 'section_heading', 'The Ultimate Gift Desitination'),
(427, 88, '_section_heading', 'field_6863c3dfa9f06'),
(428, 88, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(429, 88, '_section_paragraph', 'field_6863c3eea9f07'),
(430, 88, 'layout_image', '64'),
(431, 88, '_layout_image', 'field_6863f869e0610'),
(432, 88, 'about_header', 'Lorem ipsum dolor sit'),
(433, 88, '_about_header', 'field_6863f8c1ef34d'),
(434, 88, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(435, 88, '_ab_sub_header', 'field_6863f8a2ef34c'),
(436, 88, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(437, 88, '_about_contents', 'field_6863f8eaef34e'),
(438, 88, 'ab_button_link', '12'),
(439, 88, '_ab_button_link', 'field_6863f904ef34f'),
(440, 88, 'product_sub_header', 'Best Gift'),
(441, 88, '_product_sub_header', 'field_68650b305fb8c'),
(442, 88, 'product_header', 'Shop Our Product'),
(443, 88, '_product_header', 'field_68650b225fb8b'),
(444, 88, 'offers_header', 'Special Offer'),
(445, 88, '_offers_header', 'field_68664586d3cc6'),
(446, 88, 'offer_sub_head', 'Only for this mont'),
(447, 88, '_offer_sub_head', 'field_6866459dd3cc7'),
(448, 88, 'offers_text', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(449, 88, '_offers_text', 'field_686645c0d3cc8'),
(450, 89, 'section_subheading', 'Browse Our Items'),
(451, 89, '_section_subheading', 'field_6863c39da9f05'),
(452, 89, 'section_heading', 'The Ultimate Gift Desitination'),
(453, 89, '_section_heading', 'field_6863c3dfa9f06'),
(454, 89, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(455, 89, '_section_paragraph', 'field_6863c3eea9f07'),
(456, 89, 'layout_image', '64'),
(457, 89, '_layout_image', 'field_6863f869e0610'),
(458, 89, 'about_header', 'Lorem ipsum dolor sit'),
(459, 89, '_about_header', 'field_6863f8c1ef34d'),
(460, 89, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(461, 89, '_ab_sub_header', 'field_6863f8a2ef34c'),
(462, 89, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(463, 89, '_about_contents', 'field_6863f8eaef34e'),
(464, 89, 'ab_button_link', '12'),
(465, 89, '_ab_button_link', 'field_6863f904ef34f'),
(466, 89, 'product_sub_header', 'Best Gift'),
(467, 89, '_product_sub_header', 'field_68650b305fb8c'),
(468, 89, 'product_header', 'Shop Our Product'),
(469, 89, '_product_header', 'field_68650b225fb8b'),
(470, 89, 'offers_header', 'Special Offers'),
(471, 89, '_offers_header', 'field_68664586d3cc6'),
(472, 89, 'offer_sub_head', 'Only for this month'),
(473, 89, '_offer_sub_head', 'field_6866459dd3cc7'),
(474, 89, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(475, 89, '_offers_text', 'field_686645c0d3cc8'),
(476, 7, 'offer_perc', '70'),
(477, 7, '_offer_perc', 'field_68694fee85004'),
(478, 91, 'section_subheading', 'Browse Our Items'),
(479, 91, '_section_subheading', 'field_6863c39da9f05'),
(480, 91, 'section_heading', 'The Ultimate Gift Desitination'),
(481, 91, '_section_heading', 'field_6863c3dfa9f06'),
(482, 91, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(483, 91, '_section_paragraph', 'field_6863c3eea9f07'),
(484, 91, 'layout_image', '64'),
(485, 91, '_layout_image', 'field_6863f869e0610'),
(486, 91, 'about_header', 'Lorem ipsum dolor sit'),
(487, 91, '_about_header', 'field_6863f8c1ef34d'),
(488, 91, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(489, 91, '_ab_sub_header', 'field_6863f8a2ef34c'),
(490, 91, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(491, 91, '_about_contents', 'field_6863f8eaef34e'),
(492, 91, 'ab_button_link', '12'),
(493, 91, '_ab_button_link', 'field_6863f904ef34f'),
(494, 91, 'product_sub_header', 'Best Gift'),
(495, 91, '_product_sub_header', 'field_68650b305fb8c'),
(496, 91, 'product_header', 'Shop Our Product'),
(497, 91, '_product_header', 'field_68650b225fb8b'),
(498, 91, 'offers_header', 'Special Offers'),
(499, 91, '_offers_header', 'field_68664586d3cc6'),
(500, 91, 'offer_sub_head', 'Only for this month'),
(501, 91, '_offer_sub_head', 'field_6866459dd3cc7'),
(502, 91, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(503, 91, '_offers_text', 'field_686645c0d3cc8'),
(504, 91, 'offer_perc', '65'),
(505, 91, '_offer_perc', 'field_68664c4654e89'),
(506, 14, '_wp_page_template', 'products.php'),
(507, 92, '_edit_last', '1'),
(508, 92, '_edit_lock', '1751732597:1'),
(509, 14, 'product_sub_header', 'Best Gift'),
(510, 14, '_product_sub_header', 'field_686650e90aaf3'),
(511, 14, 'product_header', 'Shop Our Product'),
(512, 14, '_product_header', 'field_6866510b0aaf4'),
(513, 95, '_edit_last', '1'),
(514, 95, '_edit_lock', '1751728558:1'),
(515, 12, 'banner_header', 'About Us'),
(516, 12, '_banner_header', 'field_6869355070ff3'),
(517, 12, 'page_name', 'About Us'),
(518, 12, '_page_name', 'field_6869359070ff5'),
(519, 12, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(520, 12, '_banner_content', 'field_6869356870ff4'),
(521, 99, 'product_sub_header', 'Best Gift'),
(522, 99, '_product_sub_header', 'field_686650e90aaf3'),
(523, 99, 'product_header', 'Shop Our Productt'),
(524, 99, '_product_header', 'field_6866510b0aaf4'),
(525, 100, 'product_sub_header', 'Best Gift'),
(526, 100, '_product_sub_header', 'field_686650e90aaf3'),
(527, 100, 'product_header', 'Shop Our Product'),
(528, 100, '_product_header', 'field_6866510b0aaf4'),
(529, 14, 'banner_header', 'Products'),
(530, 14, '_banner_header', 'field_6869355070ff3'),
(531, 14, 'banner_content', 'Loremm Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(532, 14, '_banner_content', 'field_6869356870ff4'),
(533, 101, 'product_sub_header', 'Best Gift'),
(534, 101, '_product_sub_header', 'field_686650e90aaf3'),
(535, 101, 'product_header', 'Shop Our Product'),
(536, 101, '_product_header', 'field_6866510b0aaf4'),
(537, 101, 'banner_header', 'Products'),
(538, 101, '_banner_header', 'field_6869355070ff3'),
(539, 101, 'banner_content', 'Loremm Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(540, 101, '_banner_content', 'field_6869356870ff4'),
(541, 18, '_wp_page_template', 'contact.php'),
(542, 16, '_wp_page_template', 'services.php'),
(543, 18, 'banner_header', 'Contact Us'),
(544, 18, '_banner_header', 'field_6869355070ff3'),
(545, 18, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(546, 18, '_banner_content', 'field_6869356870ff4'),
(547, 102, 'banner_header', 'Contact Us'),
(548, 102, '_banner_header', 'field_6869355070ff3'),
(549, 102, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(550, 102, '_banner_content', 'field_6869356870ff4'),
(551, 103, '_edit_last', '1'),
(552, 103, '_edit_lock', '1751975696:1'),
(553, 12, 'offers_header', 'Special Offers'),
(554, 12, '_offers_header', 'field_68694fa885001'),
(555, 12, 'offer_sub_head', 'Only for this month'),
(556, 12, '_offer_sub_head', 'field_68694fc285002'),
(557, 12, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(558, 12, '_offers_text', 'field_68694fe285003'),
(559, 12, 'offer_percentage', '65'),
(560, 12, '_offer_percentage', 'field_68694fee85004'),
(561, 108, 'banner_header', 'About Us'),
(562, 108, '_banner_header', 'field_6869355070ff3'),
(563, 108, 'page_name', 'About Us'),
(564, 108, '_page_name', 'field_6869359070ff5'),
(565, 108, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(566, 108, '_banner_content', 'field_6869356870ff4'),
(567, 108, 'offers_header', 'Special Offers'),
(568, 108, '_offers_header', 'field_68694fa885001'),
(569, 108, 'offer_sub_head', 'Only for this month'),
(570, 108, '_offer_sub_head', 'field_68694fc285002'),
(571, 108, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(572, 108, '_offers_text', 'field_68694fe285003'),
(573, 108, 'offer_percentage', '65'),
(574, 108, '_offer_percentage', 'field_68694fee85004'),
(575, 12, 'offer_perc', '70'),
(576, 12, '_offer_perc', 'field_68694fee85004'),
(577, 109, 'section_subheading', 'Browse Our Items'),
(578, 109, '_section_subheading', 'field_6863c39da9f05'),
(579, 109, 'section_heading', 'The Ultimate Gift Desitination'),
(580, 109, '_section_heading', 'field_6863c3dfa9f06'),
(581, 109, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(582, 109, '_section_paragraph', 'field_6863c3eea9f07'),
(583, 109, 'layout_image', '64'),
(584, 109, '_layout_image', 'field_6863f869e0610'),
(585, 109, 'about_header', 'Lorem ipsum dolor sit'),
(586, 109, '_about_header', 'field_6863f8c1ef34d'),
(587, 109, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(588, 109, '_ab_sub_header', 'field_6863f8a2ef34c'),
(589, 109, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(590, 109, '_about_contents', 'field_6863f8eaef34e'),
(591, 109, 'ab_button_link', '12'),
(592, 109, '_ab_button_link', 'field_6863f904ef34f'),
(593, 109, 'product_sub_header', 'Best Gift'),
(594, 109, '_product_sub_header', 'field_686650e90aaf3'),
(595, 109, 'product_header', 'Shop Our Product'),
(596, 109, '_product_header', 'field_6866510b0aaf4'),
(597, 109, 'offers_header', 'Special Offers'),
(598, 109, '_offers_header', 'field_68694fa885001'),
(599, 109, 'offer_sub_head', 'Only for this month'),
(600, 109, '_offer_sub_head', 'field_68694fc285002'),
(601, 109, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(602, 109, '_offers_text', 'field_68694fe285003'),
(603, 109, 'offer_perc', '70'),
(604, 109, '_offer_perc', 'field_68694fee85004'),
(605, 111, '_edit_last', '1'),
(606, 111, '_edit_lock', '1751980915:1'),
(607, 111, '_wp_page_template', 'default'),
(608, 111, 'offers_header', 'Special Offers'),
(609, 111, '_offers_header', 'field_68694fa885001'),
(610, 111, 'offer_sub_head', 'Only for this month'),
(611, 111, '_offer_sub_head', 'field_68694fc285002'),
(612, 111, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(613, 111, '_offers_text', 'field_68694fe285003'),
(614, 111, 'offer_perc', '60'),
(615, 111, '_offer_perc', 'field_68694fee85004'),
(616, 112, 'offers_header', 'Special Offers'),
(617, 112, '_offers_header', 'field_68694fa885001'),
(618, 112, 'offer_sub_head', 'Only for this month'),
(619, 112, '_offer_sub_head', 'field_68694fc285002'),
(620, 112, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(621, 112, '_offers_text', 'field_68694fe285003'),
(622, 112, 'offer_perc', '60'),
(623, 112, '_offer_perc', 'field_68694fee85004'),
(624, 113, 'offers_header', 'Special Offersss'),
(625, 113, '_offers_header', 'field_68694fa885001'),
(626, 113, 'offer_sub_head', 'Only for this month'),
(627, 113, '_offer_sub_head', 'field_68694fc285002'),
(628, 113, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(629, 113, '_offers_text', 'field_68694fe285003'),
(630, 113, 'offer_perc', '60'),
(631, 113, '_offer_perc', 'field_68694fee85004'),
(632, 114, 'offers_header', 'Special Offers'),
(633, 114, '_offers_header', 'field_68694fa885001'),
(634, 114, 'offer_sub_head', 'Only for this month'),
(635, 114, '_offer_sub_head', 'field_68694fc285002'),
(636, 114, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(637, 114, '_offers_text', 'field_68694fe285003'),
(638, 114, 'offer_perc', '60'),
(639, 114, '_offer_perc', 'field_68694fee85004'),
(640, 115, 'offers_header', 'Special Offers'),
(641, 115, '_offers_header', 'field_68694fa885001'),
(642, 115, 'offer_sub_head', 'Only for this mont'),
(643, 115, '_offer_sub_head', 'field_68694fc285002'),
(644, 115, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(645, 115, '_offers_text', 'field_68694fe285003'),
(646, 115, 'offer_perc', '60'),
(647, 115, '_offer_perc', 'field_68694fee85004'),
(648, 116, 'offers_header', 'Special Offers'),
(649, 116, '_offers_header', 'field_68694fa885001'),
(650, 116, 'offer_sub_head', 'Only for this month'),
(651, 116, '_offer_sub_head', 'field_68694fc285002'),
(652, 116, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(653, 116, '_offers_text', 'field_68694fe285003'),
(654, 116, 'offer_perc', '60'),
(655, 116, '_offer_perc', 'field_68694fee85004'),
(656, 117, '_edit_last', '1'),
(657, 117, '_edit_lock', '1751993038:1'),
(658, 57, '_wp_trash_meta_status', 'publish'),
(659, 57, '_wp_trash_meta_time', '1751991710'),
(660, 57, '_wp_desired_post_slug', 'group_6863f8697cdbb'),
(661, 7, 'about_sub_header', 'Lorem ipsum dolor sittt'),
(662, 7, '_about_sub_header', 'field_686d44c19478d'),
(663, 123, 'section_subheading', 'Browse Our Items'),
(664, 123, '_section_subheading', 'field_6863c39da9f05'),
(665, 123, 'section_heading', 'The Ultimate Gift Desitination'),
(666, 123, '_section_heading', 'field_6863c3dfa9f06'),
(667, 123, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(668, 123, '_section_paragraph', 'field_6863c3eea9f07'),
(669, 123, 'layout_image', '64'),
(670, 123, '_layout_image', 'field_686d456c5eb2c'),
(671, 123, 'about_header', 'Lorem ipsum dolor sit'),
(672, 123, '_about_header', 'field_686d44a49478c'),
(673, 123, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(674, 123, '_ab_sub_header', 'field_6863f8a2ef34c'),
(675, 123, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(676, 123, '_about_contents', 'field_686d44d79478e'),
(677, 123, 'ab_button_link', '12'),
(678, 123, '_ab_button_link', 'field_686d44f19478f'),
(679, 123, 'product_sub_header', 'Best Gift'),
(680, 123, '_product_sub_header', 'field_686650e90aaf3'),
(681, 123, 'product_header', 'Shop Our Product'),
(682, 123, '_product_header', 'field_6866510b0aaf4'),
(683, 123, 'offers_header', 'Special Offers'),
(684, 123, '_offers_header', 'field_68694fa885001'),
(685, 123, 'offer_sub_head', 'Only for this month'),
(686, 123, '_offer_sub_head', 'field_68694fc285002'),
(687, 123, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(688, 123, '_offers_text', 'field_68694fe285003'),
(689, 123, 'offer_perc', '70'),
(690, 123, '_offer_perc', 'field_68694fee85004'),
(691, 123, 'about_sub_header', 'Lorem ipsum dolor sittt'),
(692, 123, '_about_sub_header', 'field_686d44c19478d'),
(693, 12, 'about_header', 'Lorem ipsum dolor sit'),
(694, 12, '_about_header', 'field_686d44a49478c'),
(695, 12, 'about_sub_header', 'Lorem ipsum dolor sit'),
(696, 12, '_about_sub_header', 'field_686d44c19478d'),
(697, 12, 'about_contents', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(698, 12, '_about_contents', 'field_686d44d79478e'),
(699, 12, 'ab_button_link', '14'),
(700, 12, '_ab_button_link', 'field_686d44f19478f'),
(701, 12, 'layout_image', '130'),
(702, 12, '_layout_image', 'field_686d456c5eb2c'),
(703, 124, 'banner_header', 'About Us'),
(704, 124, '_banner_header', 'field_6869355070ff3'),
(705, 124, 'page_name', 'About Us'),
(706, 124, '_page_name', 'field_6869359070ff5'),
(707, 124, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(708, 124, '_banner_content', 'field_6869356870ff4'),
(709, 124, 'offers_header', 'Special Offers'),
(710, 124, '_offers_header', 'field_68694fa885001'),
(711, 124, 'offer_sub_head', 'Only for this month'),
(712, 124, '_offer_sub_head', 'field_68694fc285002'),
(713, 124, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(714, 124, '_offers_text', 'field_68694fe285003'),
(715, 124, 'offer_percentage', '65'),
(716, 124, '_offer_percentage', 'field_68694fee85004'),
(717, 124, 'offer_perc', '70'),
(718, 124, '_offer_perc', 'field_68694fee85004'),
(719, 124, 'about_header', 'Lorem ipsum dolor sit'),
(720, 124, '_about_header', 'field_686d44a49478c'),
(721, 124, 'about_sub_header', 'Lorem ipsum dolor sit'),
(722, 124, '_about_sub_header', 'field_686d44c19478d'),
(723, 124, 'about_contents', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(724, 124, '_about_contents', 'field_686d44d79478e'),
(725, 124, 'ab_button_link', '14'),
(726, 124, '_ab_button_link', 'field_686d44f19478f'),
(727, 124, 'layout_image', ''),
(728, 124, '_layout_image', 'field_686d456c5eb2c'),
(729, 125, 'section_subheading', 'Browse Our Items'),
(730, 125, '_section_subheading', 'field_6863c39da9f05'),
(731, 125, 'section_heading', 'The Ultimate Gift Desitination'),
(732, 125, '_section_heading', 'field_6863c3dfa9f06'),
(733, 125, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(734, 125, '_section_paragraph', 'field_6863c3eea9f07'),
(735, 125, 'layout_image', '64'),
(736, 125, '_layout_image', 'field_686d456c5eb2c'),
(737, 125, 'about_header', 'Lorem ipsum dolor sitttt'),
(738, 125, '_about_header', 'field_686d44a49478c'),
(739, 125, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(740, 125, '_ab_sub_header', 'field_6863f8a2ef34c'),
(741, 125, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(742, 125, '_about_contents', 'field_686d44d79478e'),
(743, 125, 'ab_button_link', '12'),
(744, 125, '_ab_button_link', 'field_686d44f19478f'),
(745, 125, 'product_sub_header', 'Best Gift'),
(746, 125, '_product_sub_header', 'field_686650e90aaf3'),
(747, 125, 'product_header', 'Shop Our Product'),
(748, 125, '_product_header', 'field_6866510b0aaf4'),
(749, 125, 'offers_header', 'Special Offers'),
(750, 125, '_offers_header', 'field_68694fa885001'),
(751, 125, 'offer_sub_head', 'Only for this month'),
(752, 125, '_offer_sub_head', 'field_68694fc285002'),
(753, 125, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(754, 125, '_offers_text', 'field_68694fe285003'),
(755, 125, 'offer_perc', '70'),
(756, 125, '_offer_perc', 'field_68694fee85004'),
(757, 125, 'about_sub_header', 'Lorem ipsum dolor sittt'),
(758, 125, '_about_sub_header', 'field_686d44c19478d'),
(759, 126, 'section_subheading', 'Browse Our Items'),
(760, 126, '_section_subheading', 'field_6863c39da9f05'),
(761, 126, 'section_heading', 'The Ultimate Gift Desitination'),
(762, 126, '_section_heading', 'field_6863c3dfa9f06'),
(763, 126, 'section_paragraph', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur sed neque urna. Vivamus ornare massa eu rutrum tristique. Suspendisse potenti. Cras id purus leo. Vestibulum eget tellus porta,'),
(764, 126, '_section_paragraph', 'field_6863c3eea9f07'),
(765, 126, 'layout_image', '64'),
(766, 126, '_layout_image', 'field_686d456c5eb2c'),
(767, 126, 'about_header', 'Lorem ipsum dolor sit'),
(768, 126, '_about_header', 'field_686d44a49478c'),
(769, 126, 'ab_sub_header', 'Lorem ipsum dolor sit'),
(770, 126, '_ab_sub_header', 'field_6863f8a2ef34c'),
(771, 126, 'about_contents', 'ears of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(772, 126, '_about_contents', 'field_686d44d79478e'),
(773, 126, 'ab_button_link', '12'),
(774, 126, '_ab_button_link', 'field_686d44f19478f'),
(775, 126, 'product_sub_header', 'Best Gift'),
(776, 126, '_product_sub_header', 'field_686650e90aaf3'),
(777, 126, 'product_header', 'Shop Our Product'),
(778, 126, '_product_header', 'field_6866510b0aaf4'),
(779, 126, 'offers_header', 'Special Offers'),
(780, 126, '_offers_header', 'field_68694fa885001'),
(781, 126, 'offer_sub_head', 'Only for this month'),
(782, 126, '_offer_sub_head', 'field_68694fc285002'),
(783, 126, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(784, 126, '_offers_text', 'field_68694fe285003'),
(785, 126, 'offer_perc', '70'),
(786, 126, '_offer_perc', 'field_68694fee85004'),
(787, 126, 'about_sub_header', 'Lorem ipsum dolor sittt'),
(788, 126, '_about_sub_header', 'field_686d44c19478d'),
(789, 127, '_wp_attached_file', '2025/07/img-mug.jpg'),
(790, 127, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:350;s:6:\"height\";i:464;s:4:\"file\";s:19:\"2025/07/img-mug.jpg\";s:8:\"filesize\";i:12685;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(791, 16, 'about_header', 'Our Services'),
(792, 16, '_about_header', 'field_686d44a49478c'),
(793, 16, 'about_sub_header', 'Lorem ipsum dolor sit'),
(794, 16, '_about_sub_header', 'field_686d44c19478d'),
(795, 16, 'about_contents', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(796, 16, '_about_contents', 'field_686d44d79478e'),
(797, 16, 'ab_button_link', '14'),
(798, 16, '_ab_button_link', 'field_686d44f19478f'),
(799, 16, 'layout_image', '127'),
(800, 16, '_layout_image', 'field_686d456c5eb2c'),
(801, 16, 'banner_header', 'Services'),
(802, 16, '_banner_header', 'field_6869355070ff3'),
(803, 16, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(804, 16, '_banner_content', 'field_6869356870ff4'),
(805, 128, 'about_header', 'Our Services'),
(806, 128, '_about_header', 'field_686d44a49478c'),
(807, 128, 'about_sub_header', 'Lorem ipsum dolor sit'),
(808, 128, '_about_sub_header', 'field_686d44c19478d'),
(809, 128, 'about_contents', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(810, 128, '_about_contents', 'field_686d44d79478e'),
(811, 128, 'ab_button_link', '14'),
(812, 128, '_ab_button_link', 'field_686d44f19478f'),
(813, 128, 'layout_image', '127'),
(814, 128, '_layout_image', 'field_686d456c5eb2c'),
(815, 128, 'banner_header', 'About Us'),
(816, 128, '_banner_header', 'field_6869355070ff3'),
(817, 128, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(818, 128, '_banner_content', 'field_6869356870ff4'),
(819, 129, 'about_header', 'Our Services'),
(820, 129, '_about_header', 'field_686d44a49478c'),
(821, 129, 'about_sub_header', 'Lorem ipsum dolor sit'),
(822, 129, '_about_sub_header', 'field_686d44c19478d');
INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(823, 129, 'about_contents', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(824, 129, '_about_contents', 'field_686d44d79478e'),
(825, 129, 'ab_button_link', '14'),
(826, 129, '_ab_button_link', 'field_686d44f19478f'),
(827, 129, 'layout_image', '127'),
(828, 129, '_layout_image', 'field_686d456c5eb2c'),
(829, 129, 'banner_header', 'Services'),
(830, 129, '_banner_header', 'field_6869355070ff3'),
(831, 129, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(832, 129, '_banner_content', 'field_6869356870ff4'),
(833, 130, '_wp_attached_file', '2025/07/img-cupwood.jpg'),
(834, 130, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:350;s:6:\"height\";i:464;s:4:\"file\";s:23:\"2025/07/img-cupwood.jpg\";s:8:\"filesize\";i:18477;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(835, 131, 'banner_header', 'About Us'),
(836, 131, '_banner_header', 'field_6869355070ff3'),
(837, 131, 'page_name', 'About Us'),
(838, 131, '_page_name', 'field_6869359070ff5'),
(839, 131, 'banner_content', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.'),
(840, 131, '_banner_content', 'field_6869356870ff4'),
(841, 131, 'offers_header', 'Special Offers'),
(842, 131, '_offers_header', 'field_68694fa885001'),
(843, 131, 'offer_sub_head', 'Only for this month'),
(844, 131, '_offer_sub_head', 'field_68694fc285002'),
(845, 131, 'offers_text', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(846, 131, '_offers_text', 'field_68694fe285003'),
(847, 131, 'offer_percentage', '65'),
(848, 131, '_offer_percentage', 'field_68694fee85004'),
(849, 131, 'offer_perc', '70'),
(850, 131, '_offer_perc', 'field_68694fee85004'),
(851, 131, 'about_header', 'Lorem ipsum dolor sit'),
(852, 131, '_about_header', 'field_686d44a49478c'),
(853, 131, 'about_sub_header', 'Lorem ipsum dolor sit'),
(854, 131, '_about_sub_header', 'field_686d44c19478d'),
(855, 131, 'about_contents', 'Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.'),
(856, 131, '_about_contents', 'field_686d44d79478e'),
(857, 131, 'ab_button_link', '14'),
(858, 131, '_ab_button_link', 'field_686d44f19478f'),
(859, 131, 'layout_image', '130'),
(860, 131, '_layout_image', 'field_686d456c5eb2c');

-- --------------------------------------------------------

--
-- Table structure for table `wp_posts`
--

CREATE TABLE `wp_posts` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `post_author` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_posts`
--

INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(1, 1, '2025-06-29 11:19:22', '2025-06-29 11:19:22', '<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->', 'Hello world!', '', 'publish', 'open', 'open', '', 'hello-world', '', '', '2025-06-29 11:19:22', '2025-06-29 11:19:22', '', 0, 'http://localhost/wordpress/?p=1', 0, 'post', '', 1),
(4, 0, '2025-06-29 11:19:23', '2025-06-29 11:19:23', '<!-- wp:page-list /-->', 'Navigation', '', 'publish', 'closed', 'closed', '', 'navigation', '', '', '2025-06-29 11:19:23', '2025-06-29 11:19:23', '', 0, 'http://localhost/wordpress/2025/06/29/navigation/', 0, 'wp_navigation', '', 0),
(7, 1, '2025-06-29 12:35:06', '2025-06-29 12:35:06', '', 'Home', '', 'publish', 'closed', 'closed', '', 'home', '', '', '2025-07-08 16:26:19', '2025-07-08 16:26:19', '', 0, 'http://localhost/wordpress/?page_id=7', 0, 'page', '', 0),
(8, 1, '2025-06-29 12:35:06', '2025-06-29 12:35:06', '', 'HomePage', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-06-29 12:35:06', '2025-06-29 12:35:06', '', 7, 'http://localhost/wordpress/?p=8', 0, 'revision', '', 0),
(11, 1, '2025-06-29 15:11:38', '2025-06-29 14:26:26', ' ', '', '', 'publish', 'closed', 'closed', '', '11', '', '', '2025-06-29 15:11:38', '2025-06-29 15:11:38', '', 0, 'http://localhost/wordpress/?p=11', 1, 'nav_menu_item', '', 0),
(12, 1, '2025-06-29 14:27:45', '2025-06-29 14:27:45', '', 'About', '', 'publish', 'closed', 'closed', '', 'about', '', '', '2025-07-08 16:49:54', '2025-07-08 16:49:54', '', 0, 'http://localhost/wordpress/?page_id=12', 0, 'page', '', 0),
(13, 1, '2025-06-29 14:27:45', '2025-06-29 14:27:45', '', 'About', '', 'inherit', 'closed', 'closed', '', '12-revision-v1', '', '', '2025-06-29 14:27:45', '2025-06-29 14:27:45', '', 12, 'http://localhost/wordpress/?p=13', 0, 'revision', '', 0),
(14, 1, '2025-06-29 14:28:00', '2025-06-29 14:28:00', '', 'Products', '', 'publish', 'closed', 'closed', '', 'products', '', '', '2025-07-05 15:12:18', '2025-07-05 15:12:18', '', 0, 'http://localhost/wordpress/?page_id=14', 0, 'page', '', 0),
(15, 1, '2025-06-29 14:28:00', '2025-06-29 14:28:00', '', 'Products', '', 'inherit', 'closed', 'closed', '', '14-revision-v1', '', '', '2025-06-29 14:28:00', '2025-06-29 14:28:00', '', 14, 'http://localhost/wordpress/?p=15', 0, 'revision', '', 0),
(16, 1, '2025-06-29 14:28:19', '2025-06-29 14:28:19', '', 'Services', '', 'publish', 'closed', 'closed', '', 'services', '', '', '2025-07-08 16:47:45', '2025-07-08 16:47:45', '', 0, 'http://localhost/wordpress/?page_id=16', 0, 'page', '', 0),
(17, 1, '2025-06-29 14:28:19', '2025-06-29 14:28:19', '', 'Services', '', 'inherit', 'closed', 'closed', '', '16-revision-v1', '', '', '2025-06-29 14:28:19', '2025-06-29 14:28:19', '', 16, 'http://localhost/wordpress/?p=17', 0, 'revision', '', 0),
(18, 1, '2025-06-29 14:28:36', '2025-06-29 14:28:36', 'dscdscsx', 'Contact', '', 'publish', 'closed', 'closed', '', 'contact', '', '', '2025-07-05 15:19:22', '2025-07-05 15:19:22', '', 0, 'http://localhost/wordpress/?page_id=18', 0, 'page', '', 0),
(19, 1, '2025-06-29 14:28:36', '2025-06-29 14:28:36', '', 'Contact', '', 'inherit', 'closed', 'closed', '', '18-revision-v1', '', '', '2025-06-29 14:28:36', '2025-06-29 14:28:36', '', 18, 'http://localhost/wordpress/?p=19', 0, 'revision', '', 0),
(20, 1, '2025-06-29 14:28:52', '2025-06-29 14:28:52', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-06-29 14:28:52', '2025-06-29 14:28:52', '', 7, 'http://localhost/wordpress/?p=20', 0, 'revision', '', 0),
(21, 1, '2025-06-29 15:11:38', '2025-06-29 14:29:16', ' ', '', '', 'publish', 'closed', 'closed', '', '21', '', '', '2025-06-29 15:11:38', '2025-06-29 15:11:38', '', 0, 'http://localhost/wordpress/?p=21', 5, 'nav_menu_item', '', 0),
(22, 1, '2025-06-29 15:11:38', '2025-06-29 14:29:16', ' ', '', '', 'publish', 'closed', 'closed', '', '22', '', '', '2025-06-29 15:11:38', '2025-06-29 15:11:38', '', 0, 'http://localhost/wordpress/?p=22', 3, 'nav_menu_item', '', 0),
(23, 1, '2025-06-29 15:11:38', '2025-06-29 14:29:16', ' ', '', '', 'publish', 'closed', 'closed', '', '23', '', '', '2025-06-29 15:11:38', '2025-06-29 15:11:38', '', 0, 'http://localhost/wordpress/?p=23', 4, 'nav_menu_item', '', 0),
(24, 1, '2025-06-29 15:11:38', '2025-06-29 14:29:16', ' ', '', '', 'publish', 'closed', 'closed', '', '24', '', '', '2025-06-29 15:11:38', '2025-06-29 15:11:38', '', 0, 'http://localhost/wordpress/?p=24', 2, 'nav_menu_item', '', 0),
(27, 1, '2025-06-29 15:42:37', '2025-06-29 15:42:37', 'dscdscsx', 'Contact', '', 'inherit', 'closed', 'closed', '', '18-revision-v1', '', '', '2025-06-29 15:42:37', '2025-06-29 15:42:37', '', 18, 'http://localhost/wordpress/?p=27', 0, 'revision', '', 0),
(28, 1, '2025-07-01 11:08:48', '2025-07-01 11:08:48', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 11:08:48', '2025-07-01 11:08:48', '', 7, 'http://localhost/wordpress/?p=28', 0, 'revision', '', 0),
(33, 1, '2025-07-01 11:23:47', '2025-07-01 11:23:47', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 11:23:47', '2025-07-01 11:23:47', '', 7, 'http://localhost/wordpress/?p=33', 0, 'revision', '', 0),
(34, 1, '2025-07-01 11:25:14', '2025-07-01 11:25:14', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 11:25:14', '2025-07-01 11:25:14', '', 7, 'http://localhost/wordpress/?p=34', 0, 'revision', '', 0),
(35, 1, '2025-07-01 11:25:32', '2025-07-01 11:25:32', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 11:25:32', '2025-07-01 11:25:32', '', 7, 'http://localhost/wordpress/?p=35', 0, 'revision', '', 0),
(39, 1, '2025-07-01 11:41:25', '2025-07-01 11:41:25', '', 'banner-1', '', 'inherit', 'open', 'closed', '', 'banner-1', '', '', '2025-07-01 11:41:34', '2025-07-01 11:41:34', '', 0, 'http://localhost/wordpress/wp-content/uploads/2025/07/banner-1.webp', 0, 'attachment', 'image/webp', 0),
(42, 1, '2025-07-01 11:43:52', '2025-07-01 11:43:52', '', 'bg-banner-2', '', 'inherit', 'open', 'closed', '', 'bg-banner-2', '', '', '2025-07-01 11:43:52', '2025-07-01 11:43:52', '', 0, 'http://localhost/wordpress/wp-content/uploads/2025/07/bg-banner-2.webp', 0, 'attachment', 'image/webp', 0),
(45, 1, '2025-07-01 12:17:24', '2025-07-01 12:17:24', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:9:\"post_type\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:5:\"slide\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Banner Slider', 'banner-slider', 'publish', 'closed', 'closed', '', 'group_6863d1a1ef5e3', '', '', '2025-07-05 16:26:05', '2025-07-05 16:26:05', '', 0, 'http://localhost/wordpress/?post_type=acf-field-group&#038;p=45', 0, 'acf-field-group', '', 0),
(46, 1, '2025-07-01 12:17:24', '2025-07-01 12:17:24', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Sub Header', 'section_subheading', 'publish', 'closed', 'closed', '', 'field_6863d1a2b91db', '', '', '2025-07-01 14:07:11', '2025-07-01 14:07:11', '', 45, 'http://localhost/wordpress/?post_type=acf-field&#038;p=46', 0, 'acf-field', '', 0),
(47, 1, '2025-07-01 12:17:24', '2025-07-01 12:17:24', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Button Label', 'button_text', 'publish', 'closed', 'closed', '', 'field_6863d1a9b91dc', '', '', '2025-07-01 14:28:06', '2025-07-01 14:28:06', '', 45, 'http://localhost/wordpress/?post_type=acf-field&#038;p=47', 3, 'acf-field', '', 0),
(48, 1, '2025-07-01 12:17:24', '2025-07-01 12:17:24', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:9:\"page_link\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:9:\"post_type\";a:2:{i:0;s:4:\"page\";i:1;s:4:\"post\";}s:11:\"post_status\";s:0:\"\";s:8:\"taxonomy\";s:0:\"\";s:14:\"allow_archives\";i:1;s:8:\"multiple\";i:0;s:10:\"allow_null\";i:0;s:17:\"allow_in_bindings\";i:0;}', 'Button Link', 'button_link', 'publish', 'closed', 'closed', '', 'field_6863d1c9b91dd', '', '', '2025-07-01 14:51:13', '2025-07-01 14:51:13', '', 45, 'http://localhost/wordpress/?post_type=acf-field&#038;p=48', 4, 'acf-field', '', 0),
(49, 1, '2025-07-01 12:18:02', '2025-07-01 12:18:02', '', 'Slider 1', '', 'publish', 'closed', 'closed', '', '49', '', '', '2025-07-01 14:54:14', '2025-07-01 14:54:14', '', 0, 'http://localhost/wordpress/?post_type=slide&#038;p=49', 0, 'slide', '', 0),
(51, 1, '2025-07-01 13:59:22', '2025-07-01 13:59:22', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Header Text', 'header_text', 'publish', 'closed', 'closed', '', 'field_6863e99514d9f', '', '', '2025-07-01 14:07:11', '2025-07-01 14:07:11', '', 45, 'http://localhost/wordpress/?post_type=acf-field&#038;p=51', 1, 'acf-field', '', 0),
(53, 1, '2025-07-01 14:24:29', '2025-07-01 14:24:29', '', 'Slider 2', '', 'publish', 'closed', 'closed', '', '53', '', '', '2025-07-01 14:44:17', '2025-07-01 14:44:17', '', 0, 'http://localhost/wordpress/?post_type=slide&#038;p=53', 0, 'slide', '', 0),
(54, 1, '2025-07-01 14:27:59', '2025-07-01 14:27:59', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Contents', 'contents_para', 'publish', 'closed', 'closed', '', 'field_6863f04cddf36', '', '', '2025-07-01 14:30:02', '2025-07-01 14:30:02', '', 45, 'http://localhost/wordpress/?post_type=acf-field&#038;p=54', 2, 'acf-field', '', 0),
(55, 1, '2025-07-01 14:32:53', '2025-07-01 14:32:53', '', 'Slider 3', '', 'publish', 'closed', 'closed', '', 'slider-3', '', '', '2025-07-01 14:45:14', '2025-07-01 14:45:14', '', 0, 'http://localhost/wordpress/?post_type=slide&#038;p=55', 0, 'slide', '', 0),
(56, 1, '2025-07-01 14:33:04', '2025-07-01 14:33:04', '', 'bg-offer', '', 'inherit', 'open', 'closed', '', 'bg-offer', '', '', '2025-07-01 14:33:04', '2025-07-01 14:33:04', '', 55, 'http://localhost/wordpress/wp-content/uploads/2025/07/bg-offer.webp', 0, 'attachment', 'image/webp', 0),
(57, 1, '2025-07-01 15:02:25', '2025-07-01 15:02:25', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:9:\"index.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Home Page', 'home-page', 'trash', 'closed', 'closed', '', 'group_6863f8697cdbb__trashed', '', '', '2025-07-08 16:21:50', '2025-07-08 16:21:50', '', 0, 'http://localhost/wordpress/?post_type=acf-field-group&#038;p=57', 0, 'acf-field-group', '', 0),
(63, 1, '2025-07-01 15:07:04', '2025-07-01 15:07:04', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 15:07:04', '2025-07-01 15:07:04', '', 7, 'http://localhost/wordpress/?p=63', 0, 'revision', '', 0),
(64, 1, '2025-07-01 15:07:18', '2025-07-01 15:07:18', '', 'img-cup', '', 'inherit', 'open', 'closed', '', 'img-cup', '', '', '2025-07-01 15:07:18', '2025-07-01 15:07:18', '', 7, 'http://localhost/wordpress/wp-content/uploads/2025/07/img-cup.webp', 0, 'attachment', 'image/webp', 0),
(65, 1, '2025-07-01 15:07:25', '2025-07-01 15:07:25', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 15:07:25', '2025-07-01 15:07:25', '', 7, 'http://localhost/wordpress/?p=65', 0, 'revision', '', 0),
(66, 1, '2025-07-01 15:13:17', '2025-07-01 15:13:17', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 15:13:17', '2025-07-01 15:13:17', '', 7, 'http://localhost/wordpress/?p=66', 0, 'revision', '', 0),
(67, 1, '2025-07-01 15:16:06', '2025-07-01 15:16:06', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 15:16:06', '2025-07-01 15:16:06', '', 7, 'http://localhost/wordpress/?p=67', 0, 'revision', '', 0),
(68, 1, '2025-07-01 15:16:39', '2025-07-01 15:16:39', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-01 15:16:39', '2025-07-01 15:16:39', '', 7, 'http://localhost/wordpress/?p=68', 0, 'revision', '', 0),
(70, 1, '2025-07-02 10:31:52', '2025-07-02 10:31:52', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:9:\"post_type\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:7:\"product\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Product', 'product', 'publish', 'closed', 'closed', '', 'group_68650a2f46718', '', '', '2025-07-02 11:29:26', '2025-07-02 11:29:26', '', 0, 'http://localhost/wordpress/?post_type=acf-field-group&#038;p=70', 0, 'acf-field-group', '', 0),
(71, 1, '2025-07-02 10:31:52', '2025-07-02 10:31:52', 'a:17:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"image\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"return_format\";s:5:\"array\";s:7:\"library\";s:3:\"all\";s:9:\"min_width\";s:0:\"\";s:10:\"min_height\";s:0:\"\";s:8:\"min_size\";s:0:\"\";s:9:\"max_width\";s:0:\"\";s:10:\"max_height\";s:0:\"\";s:8:\"max_size\";s:0:\"\";s:10:\"mime_types\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:12:\"preview_size\";s:6:\"medium\";}', 'Product Image', 'product_image', 'publish', 'closed', 'closed', '', 'field_68650a30a07d8', '', '', '2025-07-02 11:29:26', '2025-07-02 11:29:26', '', 70, 'http://localhost/wordpress/?post_type=acf-field&#038;p=71', 0, 'acf-field', '', 0),
(72, 1, '2025-07-02 10:31:52', '2025-07-02 10:31:52', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Product Name', 'product_name', 'publish', 'closed', 'closed', '', 'field_68650a5ea07d9', '', '', '2025-07-02 10:56:10', '2025-07-02 10:56:10', '', 70, 'http://localhost/wordpress/?post_type=acf-field&#038;p=72', 1, 'acf-field', '', 0),
(73, 1, '2025-07-02 10:31:52', '2025-07-02 10:31:52', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Product Price', 'product_price', 'publish', 'closed', 'closed', '', 'field_68650a88a07da', '', '', '2025-07-02 10:56:10', '2025-07-02 10:56:10', '', 70, 'http://localhost/wordpress/?post_type=acf-field&#038;p=73', 2, 'acf-field', '', 0),
(76, 1, '2025-07-02 10:39:09', '2025-07-02 10:39:09', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-02 10:39:09', '2025-07-02 10:39:09', '', 7, 'http://localhost/wordpress/?p=76', 0, 'revision', '', 0),
(77, 1, '2025-07-02 10:43:03', '2025-07-02 10:43:03', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-02 10:43:03', '2025-07-02 10:43:03', '', 7, 'http://localhost/wordpress/?p=77', 0, 'revision', '', 0),
(78, 1, '2025-07-02 10:44:32', '2025-07-02 10:44:32', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-02 10:44:32', '2025-07-02 10:44:32', '', 7, 'http://localhost/wordpress/?p=78', 0, 'revision', '', 0),
(79, 1, '2025-07-02 10:44:51', '2025-07-02 10:44:51', 'lorem', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-02 10:44:51', '2025-07-02 10:44:51', '', 7, 'http://localhost/wordpress/?p=79', 0, 'revision', '', 0),
(80, 1, '2025-07-02 10:56:40', '2025-07-02 10:56:40', '', 'Product 1', '', 'publish', 'closed', 'closed', '', '80', '', '', '2025-07-02 11:30:47', '2025-07-02 11:30:47', '', 0, 'http://localhost/wordpress/?post_type=product&#038;p=80', 0, 'product', '', 0),
(81, 1, '2025-07-02 11:30:12', '2025-07-02 11:30:12', '', 'Product 2', '', 'publish', 'closed', 'closed', '', 'product-2', '', '', '2025-07-02 11:30:12', '2025-07-02 11:30:12', '', 0, 'http://localhost/wordpress/?post_type=product&#038;p=81', 0, 'product', '', 0),
(82, 1, '2025-07-02 11:30:05', '2025-07-02 11:30:05', '', 'img-product', '', 'inherit', 'open', 'closed', '', 'img-product', '', '', '2025-07-02 11:30:05', '2025-07-02 11:30:05', '', 81, 'http://localhost/wordpress/wp-content/uploads/2025/07/img-product.webp', 0, 'attachment', 'image/webp', 0),
(83, 1, '2025-07-02 11:31:18', '2025-07-02 11:31:18', '', 'product 3', '', 'publish', 'closed', 'closed', '', 'product-3', '', '', '2025-07-02 11:31:18', '2025-07-02 11:31:18', '', 0, 'http://localhost/wordpress/?post_type=product&#038;p=83', 0, 'product', '', 0),
(84, 1, '2025-07-02 11:36:26', '2025-07-02 11:36:26', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-02 11:36:26', '2025-07-02 11:36:26', '', 7, 'http://localhost/wordpress/?p=84', 0, 'revision', '', 0),
(88, 1, '2025-07-03 09:10:11', '2025-07-03 09:10:11', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-03 09:10:11', '2025-07-03 09:10:11', '', 7, 'http://localhost/wordpress/?p=88', 0, 'revision', '', 0),
(89, 1, '2025-07-03 09:10:38', '2025-07-03 09:10:38', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-03 09:10:38', '2025-07-03 09:10:38', '', 7, 'http://localhost/wordpress/?p=89', 0, 'revision', '', 0),
(91, 1, '2025-07-03 09:25:58', '2025-07-03 09:25:58', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-03 09:25:58', '2025-07-03 09:25:58', '', 7, 'http://localhost/wordpress/?p=91', 0, 'revision', '', 0),
(92, 1, '2025-07-03 09:46:00', '2025-07-03 09:46:00', 'a:8:{s:8:\"location\";a:2:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:4:\"page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:1:\"7\";}}i:1;a:1:{i:0;a:3:{s:5:\"param\";s:4:\"page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:2:\"14\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Product Section', 'product-section', 'publish', 'closed', 'closed', '', 'group_686650e8e7f98', '', '', '2025-07-05 16:25:39', '2025-07-05 16:25:39', '', 0, 'http://localhost/wordpress/?post_type=acf-field-group&#038;p=92', 0, 'acf-field-group', '', 0),
(93, 1, '2025-07-03 09:46:00', '2025-07-03 09:46:00', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:9:\"Best Gift\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Product Sub Header', 'product_sub_header', 'publish', 'closed', 'closed', '', 'field_686650e90aaf3', '', '', '2025-07-03 09:46:00', '2025-07-03 09:46:00', '', 92, 'http://localhost/wordpress/?post_type=acf-field&p=93', 0, 'acf-field', '', 0),
(94, 1, '2025-07-03 09:46:00', '2025-07-03 09:46:00', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:16:\"Shop Our Product\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Product Header', 'product_header', 'publish', 'closed', 'closed', '', 'field_6866510b0aaf4', '', '', '2025-07-03 09:46:00', '2025-07-03 09:46:00', '', 92, 'http://localhost/wordpress/?post_type=acf-field&p=94', 1, 'acf-field', '', 0),
(95, 1, '2025-07-05 14:25:16', '2025-07-05 14:25:16', 'a:8:{s:8:\"location\";a:4:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:4:\"page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:2:\"12\";}}i:1;a:1:{i:0;a:3:{s:5:\"param\";s:4:\"page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:2:\"14\";}}i:2;a:1:{i:0;a:3:{s:5:\"param\";s:4:\"page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:2:\"18\";}}i:3;a:1:{i:0;a:3:{s:5:\"param\";s:4:\"page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:2:\"16\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Banner Section', 'banner-section', 'publish', 'closed', 'closed', '', 'group_6869354ed038f', '', '', '2025-07-05 15:18:17', '2025-07-05 15:18:17', '', 0, 'http://localhost/wordpress/?post_type=acf-field-group&#038;p=95', 0, 'acf-field-group', '', 0),
(96, 1, '2025-07-05 14:25:16', '2025-07-05 14:25:16', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:8:\"About Us\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Banner Header', 'banner_header', 'publish', 'closed', 'closed', '', 'field_6869355070ff3', '', '', '2025-07-05 14:25:16', '2025-07-05 14:25:16', '', 95, 'http://localhost/wordpress/?post_type=acf-field&p=96', 0, 'acf-field', '', 0),
(98, 1, '2025-07-05 14:25:16', '2025-07-05 14:25:16', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:164:\"Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text.Lorem Ipsum is simply dummy text.\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Banner Content', 'banner_content', 'publish', 'closed', 'closed', '', 'field_6869356870ff4', '', '', '2025-07-05 14:49:43', '2025-07-05 14:49:43', '', 95, 'http://localhost/wordpress/?post_type=acf-field&#038;p=98', 1, 'acf-field', '', 0),
(99, 1, '2025-07-05 14:51:37', '2025-07-05 14:51:37', '', 'Products', '', 'inherit', 'closed', 'closed', '', '14-revision-v1', '', '', '2025-07-05 14:51:37', '2025-07-05 14:51:37', '', 14, 'http://localhost/wordpress/?p=99', 0, 'revision', '', 0),
(100, 1, '2025-07-05 14:51:49', '2025-07-05 14:51:49', '', 'Products', '', 'inherit', 'closed', 'closed', '', '14-revision-v1', '', '', '2025-07-05 14:51:49', '2025-07-05 14:51:49', '', 14, 'http://localhost/wordpress/?p=100', 0, 'revision', '', 0),
(101, 1, '2025-07-05 15:12:18', '2025-07-05 15:12:18', '', 'Products', '', 'inherit', 'closed', 'closed', '', '14-revision-v1', '', '', '2025-07-05 15:12:18', '2025-07-05 15:12:18', '', 14, 'http://localhost/wordpress/?p=101', 0, 'revision', '', 0),
(102, 1, '2025-07-05 15:19:22', '2025-07-05 15:19:22', 'dscdscsx', 'Contact', '', 'inherit', 'closed', 'closed', '', '18-revision-v1', '', '', '2025-07-05 15:19:22', '2025-07-05 15:19:22', '', 18, 'http://localhost/wordpress/?p=102', 0, 'revision', '', 0),
(103, 1, '2025-07-05 16:17:05', '2025-07-05 16:17:05', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:4:\"page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:3:\"111\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Offer Section', 'offer-section', 'publish', 'closed', 'closed', '', 'group_68694fa8ad948', '', '', '2025-07-08 11:57:07', '2025-07-08 11:57:07', '', 0, 'http://localhost/wordpress/?post_type=acf-field-group&#038;p=103', 0, 'acf-field-group', '', 0),
(104, 1, '2025-07-05 16:17:05', '2025-07-05 16:17:05', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:14:\"Special Offers\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Offers Header', 'offers_header', 'publish', 'closed', 'closed', '', 'field_68694fa885001', '', '', '2025-07-08 10:02:01', '2025-07-08 10:02:01', '', 103, 'http://localhost/wordpress/?post_type=acf-field&#038;p=104', 0, 'acf-field', '', 0),
(105, 1, '2025-07-05 16:17:05', '2025-07-05 16:17:05', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:19:\"Only for this month\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Offer Sub Head', 'offer_sub_head', 'publish', 'closed', 'closed', '', 'field_68694fc285002', '', '', '2025-07-05 16:17:05', '2025-07-05 16:17:05', '', 103, 'http://localhost/wordpress/?post_type=acf-field&p=105', 1, 'acf-field', '', 0),
(106, 1, '2025-07-05 16:17:05', '2025-07-05 16:17:05', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:162:\"Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Offers Text', 'offers_text', 'publish', 'closed', 'closed', '', 'field_68694fe285003', '', '', '2025-07-05 16:17:05', '2025-07-05 16:17:05', '', 103, 'http://localhost/wordpress/?post_type=acf-field&p=106', 2, 'acf-field', '', 0),
(107, 1, '2025-07-05 16:17:05', '2025-07-05 16:17:05', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";i:60;s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Offer Percentage', 'offer_perc', 'publish', 'closed', 'closed', '', 'field_68694fee85004', '', '', '2025-07-05 16:42:04', '2025-07-05 16:42:04', '', 103, 'http://localhost/wordpress/?post_type=acf-field&#038;p=107', 3, 'acf-field', '', 0),
(108, 1, '2025-07-05 16:28:03', '2025-07-05 16:28:03', '', 'About', '', 'inherit', 'closed', 'closed', '', '12-revision-v1', '', '', '2025-07-05 16:28:03', '2025-07-05 16:28:03', '', 12, 'http://localhost/wordpress/?p=108', 0, 'revision', '', 0),
(109, 1, '2025-07-05 16:32:20', '2025-07-05 16:32:20', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-05 16:32:20', '2025-07-05 16:32:20', '', 7, 'http://localhost/wordpress/?p=109', 0, 'revision', '', 0),
(111, 1, '2025-07-08 11:48:59', '2025-07-08 11:48:59', '', 'Offer Section', '', 'publish', 'closed', 'closed', '', 'offer-section', '', '', '2025-07-08 13:23:31', '2025-07-08 13:23:31', '', 0, 'http://localhost/wordpress/?page_id=111', 0, 'page', '', 0),
(112, 1, '2025-07-08 11:48:59', '2025-07-08 11:48:59', '', 'Offer Section', '', 'inherit', 'closed', 'closed', '', '111-revision-v1', '', '', '2025-07-08 11:48:59', '2025-07-08 11:48:59', '', 111, 'http://localhost/wordpress/?p=112', 0, 'revision', '', 0),
(113, 1, '2025-07-08 11:49:55', '2025-07-08 11:49:55', '', 'Offer Section', '', 'inherit', 'closed', 'closed', '', '111-revision-v1', '', '', '2025-07-08 11:49:55', '2025-07-08 11:49:55', '', 111, 'http://localhost/wordpress/?p=113', 0, 'revision', '', 0),
(114, 1, '2025-07-08 11:58:22', '2025-07-08 11:58:22', '', 'Offer Section', '', 'inherit', 'closed', 'closed', '', '111-revision-v1', '', '', '2025-07-08 11:58:22', '2025-07-08 11:58:22', '', 111, 'http://localhost/wordpress/?p=114', 0, 'revision', '', 0),
(115, 1, '2025-07-08 13:23:19', '2025-07-08 13:23:19', '', 'Offer Section', '', 'inherit', 'closed', 'closed', '', '111-revision-v1', '', '', '2025-07-08 13:23:19', '2025-07-08 13:23:19', '', 111, 'http://localhost/wordpress/?p=115', 0, 'revision', '', 0),
(116, 1, '2025-07-08 13:23:31', '2025-07-08 13:23:31', '', 'Offer Section', '', 'inherit', 'closed', 'closed', '', '111-revision-v1', '', '', '2025-07-08 13:23:31', '2025-07-08 13:23:31', '', 111, 'http://localhost/wordpress/?p=116', 0, 'revision', '', 0),
(117, 1, '2025-07-08 16:20:25', '2025-07-08 16:20:25', 'a:8:{s:8:\"location\";a:3:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:9:\"about.php\";}}i:1;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:9:\"index.php\";}}i:2;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:12:\"services.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'About Section', 'about-section', 'publish', 'closed', 'closed', '', 'group_686d44a3f3210', '', '', '2025-07-08 16:46:14', '2025-07-08 16:46:14', '', 0, 'http://localhost/wordpress/?post_type=acf-field-group&#038;p=117', 0, 'acf-field-group', '', 0),
(118, 1, '2025-07-08 16:20:25', '2025-07-08 16:20:25', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:21:\"Lorem ipsum dolor sit\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'About Header', 'about_header', 'publish', 'closed', 'closed', '', 'field_686d44a49478c', '', '', '2025-07-08 16:20:25', '2025-07-08 16:20:25', '', 117, 'http://localhost/wordpress/?post_type=acf-field&p=118', 0, 'acf-field', '', 0),
(119, 1, '2025-07-08 16:20:25', '2025-07-08 16:20:25', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:21:\"Lorem ipsum dolor sit\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'About Sub Header', 'about_sub_header', 'publish', 'closed', 'closed', '', 'field_686d44c19478d', '', '', '2025-07-08 16:20:25', '2025-07-08 16:20:25', '', 117, 'http://localhost/wordpress/?post_type=acf-field&p=119', 1, 'acf-field', '', 0),
(120, 1, '2025-07-08 16:20:25', '2025-07-08 16:20:25', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:162:\"Years of experience brought about by our skilled craftsmen could ensure that every piece produced is a work of art. Our focus is always the best quality possible.\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'About Contents', 'about_contents', 'publish', 'closed', 'closed', '', 'field_686d44d79478e', '', '', '2025-07-08 16:20:25', '2025-07-08 16:20:25', '', 117, 'http://localhost/wordpress/?post_type=acf-field&p=120', 2, 'acf-field', '', 0),
(121, 1, '2025-07-08 16:20:25', '2025-07-08 16:20:25', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:9:\"page_link\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:9:\"post_type\";a:1:{i:0;s:4:\"page\";}s:11:\"post_status\";a:1:{i:0;s:7:\"publish\";}s:8:\"taxonomy\";s:0:\"\";s:14:\"allow_archives\";i:1;s:8:\"multiple\";i:0;s:10:\"allow_null\";i:0;s:17:\"allow_in_bindings\";i:0;}', 'Button Link', 'ab_button_link', 'publish', 'closed', 'closed', '', 'field_686d44f19478f', '', '', '2025-07-08 16:20:25', '2025-07-08 16:20:25', '', 117, 'http://localhost/wordpress/?post_type=acf-field&p=121', 3, 'acf-field', '', 0),
(122, 1, '2025-07-08 16:21:18', '2025-07-08 16:21:18', 'a:17:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"image\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"return_format\";s:3:\"url\";s:7:\"library\";s:3:\"all\";s:9:\"min_width\";s:0:\"\";s:10:\"min_height\";s:0:\"\";s:8:\"min_size\";s:0:\"\";s:9:\"max_width\";s:0:\"\";s:10:\"max_height\";s:0:\"\";s:8:\"max_size\";s:0:\"\";s:10:\"mime_types\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:12:\"preview_size\";s:6:\"medium\";}', 'Layout Image', 'layout_image', 'publish', 'closed', 'closed', '', 'field_686d456c5eb2c', '', '', '2025-07-08 16:21:18', '2025-07-08 16:21:18', '', 117, 'http://localhost/wordpress/?post_type=acf-field&p=122', 4, 'acf-field', '', 0),
(123, 1, '2025-07-08 16:22:23', '2025-07-08 16:22:23', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-08 16:22:23', '2025-07-08 16:22:23', '', 7, 'http://localhost/wordpress/?p=123', 0, 'revision', '', 0),
(124, 1, '2025-07-08 16:25:35', '2025-07-08 16:25:35', '', 'About', '', 'inherit', 'closed', 'closed', '', '12-revision-v1', '', '', '2025-07-08 16:25:35', '2025-07-08 16:25:35', '', 12, 'http://localhost/wordpress/?p=124', 0, 'revision', '', 0),
(125, 1, '2025-07-08 16:25:55', '2025-07-08 16:25:55', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-08 16:25:55', '2025-07-08 16:25:55', '', 7, 'http://localhost/wordpress/?p=125', 0, 'revision', '', 0),
(126, 1, '2025-07-08 16:26:19', '2025-07-08 16:26:19', '', 'Home', '', 'inherit', 'closed', 'closed', '', '7-revision-v1', '', '', '2025-07-08 16:26:19', '2025-07-08 16:26:19', '', 7, 'http://localhost/wordpress/?p=126', 0, 'revision', '', 0),
(127, 1, '2025-07-08 16:47:10', '2025-07-08 16:47:10', '', 'img-mug', '', 'inherit', 'open', 'closed', '', 'img-mug', '', '', '2025-07-08 16:47:10', '2025-07-08 16:47:10', '', 16, 'http://localhost/wordpress/wp-content/uploads/2025/07/img-mug.jpg', 0, 'attachment', 'image/jpeg', 0),
(128, 1, '2025-07-08 16:47:17', '2025-07-08 16:47:17', '', 'Services', '', 'inherit', 'closed', 'closed', '', '16-revision-v1', '', '', '2025-07-08 16:47:17', '2025-07-08 16:47:17', '', 16, 'http://localhost/wordpress/?p=128', 0, 'revision', '', 0),
(129, 1, '2025-07-08 16:47:45', '2025-07-08 16:47:45', '', 'Services', '', 'inherit', 'closed', 'closed', '', '16-revision-v1', '', '', '2025-07-08 16:47:45', '2025-07-08 16:47:45', '', 16, 'http://localhost/wordpress/?p=129', 0, 'revision', '', 0),
(130, 1, '2025-07-08 16:49:45', '2025-07-08 16:49:45', '', 'img-cupwood', '', 'inherit', 'open', 'closed', '', 'img-cupwood', '', '', '2025-07-08 16:49:45', '2025-07-08 16:49:45', '', 12, 'http://localhost/wordpress/wp-content/uploads/2025/07/img-cupwood.jpg', 0, 'attachment', 'image/jpeg', 0),
(131, 1, '2025-07-08 16:49:54', '2025-07-08 16:49:54', '', 'About', '', 'inherit', 'closed', 'closed', '', '12-revision-v1', '', '', '2025-07-08 16:49:54', '2025-07-08 16:49:54', '', 12, 'http://localhost/wordpress/?p=131', 0, 'revision', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_termmeta`
--

CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_terms`
--

CREATE TABLE `wp_terms` (
  `term_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_terms`
--

INSERT INTO `wp_terms` (`term_id`, `name`, `slug`, `term_group`) VALUES
(1, 'Uncategorized', 'uncategorized', 0),
(2, 'Main Menu', 'main-menu', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_relationships`
--

CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_relationships`
--

INSERT INTO `wp_term_relationships` (`object_id`, `term_taxonomy_id`, `term_order`) VALUES
(1, 1, 0),
(11, 2, 0),
(21, 2, 0),
(22, 2, 0),
(23, 2, 0),
(24, 2, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_taxonomy`
--

CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_taxonomy`
--

INSERT INTO `wp_term_taxonomy` (`term_taxonomy_id`, `term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES
(1, 1, 'category', '', 0, 1),
(2, 2, 'nav_menu', '', 0, 5);

-- --------------------------------------------------------

--
-- Table structure for table `wp_usermeta`
--

CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_usermeta`
--

INSERT INTO `wp_usermeta` (`umeta_id`, `user_id`, `meta_key`, `meta_value`) VALUES
(1, 1, 'nickname', 'root'),
(2, 1, 'first_name', ''),
(3, 1, 'last_name', ''),
(4, 1, 'description', ''),
(5, 1, 'rich_editing', 'true'),
(6, 1, 'syntax_highlighting', 'true'),
(7, 1, 'comment_shortcuts', 'false'),
(8, 1, 'admin_color', 'fresh'),
(9, 1, 'use_ssl', '0'),
(10, 1, 'show_admin_bar_front', 'true'),
(11, 1, 'locale', ''),
(12, 1, 'wp_capabilities', 'a:1:{s:13:\"administrator\";b:1;}'),
(13, 1, 'wp_user_level', '10'),
(14, 1, 'dismissed_wp_pointers', 'theme_editor_notice'),
(15, 1, 'show_welcome_panel', '1'),
(16, 1, 'session_tokens', 'a:1:{s:64:\"428cd7a7f10b8a54e36b6703c3347391439691f366ed316cea0aa18c7da6e7b2\";a:4:{s:10:\"expiration\";i:1753701572;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36\";s:5:\"login\";i:1753528772;}}'),
(17, 1, 'wp_dashboard_quick_press_last_post_id', '132'),
(18, 1, 'wp_persisted_preferences', 'a:3:{s:4:\"core\";a:1:{s:26:\"isComplementaryAreaVisible\";b:1;}s:14:\"core/edit-post\";a:1:{s:12:\"welcomeGuide\";b:0;}s:9:\"_modified\";s:24:\"2025-06-29T11:39:48.821Z\";}'),
(19, 1, 'managenav-menuscolumnshidden', 'a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}'),
(20, 1, 'metaboxhidden_nav-menus', 'a:1:{i:0;s:12:\"add-post_tag\";}'),
(21, 1, 'nav_menu_recently_edited', '2'),
(22, 1, 'manageedit-pagecolumnshidden', 'a:0:{}'),
(23, 1, 'edit_page_per_page', '20'),
(24, 1, 'wp_user-settings', 'posts_list_mode=list&mfold=o&editor=tinymce&libraryContent=browse'),
(25, 1, 'wp_user-settings-time', '1751370095'),
(26, 1, 'meta-box-order_page', 'a:3:{s:4:\"side\";s:36:\"pageparentdiv,postimagediv,submitdiv\";s:6:\"normal\";s:57:\"postcustom,commentstatusdiv,commentsdiv,slugdiv,authordiv\";s:8:\"advanced\";s:0:\"\";}'),
(27, 1, 'screen_layout_page', '2'),
(28, 1, 'closedpostboxes_page', 'a:0:{}'),
(29, 1, 'metaboxhidden_page', 'a:5:{i:0;s:10:\"postcustom\";i:1;s:16:\"commentstatusdiv\";i:2;s:11:\"commentsdiv\";i:3;s:7:\"slugdiv\";i:4;s:9:\"authordiv\";}'),
(30, 1, 'closedpostboxes_acf-field-group', 'a:0:{}'),
(31, 1, 'metaboxhidden_acf-field-group', 'a:1:{i:0;s:7:\"slugdiv\";}'),
(32, 1, 'closedpostboxes_slide', 'a:0:{}'),
(33, 1, 'metaboxhidden_slide', 'a:1:{i:0;s:7:\"slugdiv\";}'),
(34, 1, 'meta-box-order_slide', 'a:4:{s:15:\"acf_after_title\";s:0:\"\";s:4:\"side\";s:22:\"submitdiv,postimagediv\";s:6:\"normal\";s:7:\"slugdiv\";s:8:\"advanced\";s:0:\"\";}'),
(35, 1, 'screen_layout_slide', '2'),
(36, 1, 'manageedit-productcolumnshidden', 'a:0:{}');

-- --------------------------------------------------------

--
-- Table structure for table `wp_users`
--

CREATE TABLE `wp_users` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_users`
--

INSERT INTO `wp_users` (`ID`, `user_login`, `user_pass`, `user_nicename`, `user_email`, `user_url`, `user_registered`, `user_activation_key`, `user_status`, `display_name`) VALUES
(1, 'root', '$wp$2y$10$3oeunmjziOHeixMa9TRp3.ALEsXoQzXLXSivA7MhuA8fj./fxSIge', 'root', 'test@gmail.com', 'http://localhost/wordpress', '2025-06-29 11:19:22', '', 0, 'root');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `comment_id` (`comment_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_comments`
--
ALTER TABLE `wp_comments`
  ADD PRIMARY KEY (`comment_ID`),
  ADD KEY `comment_post_ID` (`comment_post_ID`),
  ADD KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  ADD KEY `comment_date_gmt` (`comment_date_gmt`),
  ADD KEY `comment_parent` (`comment_parent`),
  ADD KEY `comment_author_email` (`comment_author_email`(10));

--
-- Indexes for table `wp_links`
--
ALTER TABLE `wp_links`
  ADD PRIMARY KEY (`link_id`),
  ADD KEY `link_visible` (`link_visible`);

--
-- Indexes for table `wp_options`
--
ALTER TABLE `wp_options`
  ADD PRIMARY KEY (`option_id`),
  ADD UNIQUE KEY `option_name` (`option_name`),
  ADD KEY `autoload` (`autoload`);

--
-- Indexes for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_posts`
--
ALTER TABLE `wp_posts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `post_name` (`post_name`(191)),
  ADD KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  ADD KEY `post_parent` (`post_parent`),
  ADD KEY `post_author` (`post_author`);

--
-- Indexes for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `term_id` (`term_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_terms`
--
ALTER TABLE `wp_terms`
  ADD PRIMARY KEY (`term_id`),
  ADD KEY `slug` (`slug`(191)),
  ADD KEY `name` (`name`(191));

--
-- Indexes for table `wp_term_relationships`
--
ALTER TABLE `wp_term_relationships`
  ADD PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  ADD KEY `term_taxonomy_id` (`term_taxonomy_id`);

--
-- Indexes for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  ADD PRIMARY KEY (`term_taxonomy_id`),
  ADD UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  ADD KEY `taxonomy` (`taxonomy`);

--
-- Indexes for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  ADD PRIMARY KEY (`umeta_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_users`
--
ALTER TABLE `wp_users`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `user_login_key` (`user_login`),
  ADD KEY `user_nicename` (`user_nicename`),
  ADD KEY `user_email` (`user_email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_comments`
--
ALTER TABLE `wp_comments`
  MODIFY `comment_ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wp_links`
--
ALTER TABLE `wp_links`
  MODIFY `link_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_options`
--
ALTER TABLE `wp_options`
  MODIFY `option_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=503;

--
-- AUTO_INCREMENT for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=861;

--
-- AUTO_INCREMENT for table `wp_posts`
--
ALTER TABLE `wp_posts`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=133;

--
-- AUTO_INCREMENT for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_terms`
--
ALTER TABLE `wp_terms`
  MODIFY `term_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  MODIFY `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  MODIFY `umeta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `wp_users`
--
ALTER TABLE `wp_users`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
