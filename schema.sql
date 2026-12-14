/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-12.3.4-MariaDB, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: ryoridb
-- ------------------------------------------------------
-- Server version	12.3.4-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `recipe_ingredients`
--

DROP TABLE IF EXISTS `recipe_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipe_ingredients` (
  `item_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `recipe_id` int(10) unsigned NOT NULL,
  `sort_order` smallint(5) unsigned NOT NULL DEFAULT 1,
  `ingredient_name` varchar(160) NOT NULL,
  `metric_qty` decimal(10,3) NOT NULL,
  `metric_display` varchar(16) NOT NULL,
  `unit_id` tinyint(3) unsigned DEFAULT NULL,
  `prep_note` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  KEY `fk_ri_recipe` (`recipe_id`),
  KEY `fk_ri_unit` (`unit_id`),
  CONSTRAINT `fk_ri_recipe` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ri_unit` FOREIGN KEY (`unit_id`) REFERENCES `units` (`unit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recipe_steps`
--

DROP TABLE IF EXISTS `recipe_steps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipe_steps` (
  `step_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `recipe_id` int(10) unsigned NOT NULL,
  `step_number` smallint(5) unsigned NOT NULL,
  `instruction` text NOT NULL,
  PRIMARY KEY (`step_id`),
  UNIQUE KEY `uq_recipe_step` (`recipe_id`,`step_number`),
  CONSTRAINT `fk_rs_recipe` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`recipe_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recipes`
--

DROP TABLE IF EXISTS `recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes` (
  `recipe_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `base_servings` decimal(6,2) NOT NULL DEFAULT 1.00,
  `prep_minutes` smallint(5) unsigned DEFAULT NULL,
  `cook_minutes` smallint(5) unsigned DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`recipe_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `units`
--

DROP TABLE IF EXISTS `units`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `units` (
  `unit_id` tinyint(3) unsigned NOT NULL AUTO_INCREMENT,
  `metric_code` varchar(16) NOT NULL,
  `us_code` varchar(16) NOT NULL,
  `to_us_factor` decimal(12,6) NOT NULL,
  `round_increment` decimal(6,3) NOT NULL DEFAULT 0.250,
  PRIMARY KEY (`unit_id`),
  UNIQUE KEY `metric_code` (`metric_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary table structure for view `v_recipe_ingredients_base`
--

DROP TABLE IF EXISTS `v_recipe_ingredients_base`;
/*!50001 DROP VIEW IF EXISTS `v_recipe_ingredients_base`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_recipe_ingredients_base` AS SELECT
 NULL AS `item_id`,
 NULL AS `recipe_id`,
 NULL AS `recipe_title`,
 NULL AS `base_servings`,
 NULL AS `sort_order`,
 NULL AS `ingredient_name`,
 NULL AS `metric_qty`,
 NULL AS `metric_per_serving`,
 NULL AS `metric_display`,
 NULL AS `metric_code`,
 NULL AS `us_code`,
 NULL AS `to_us_factor`,
 NULL AS `round_increment`,
 NULL AS `prep_note` */;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_recipe_ingredients_base`
--

/*!50001 DROP VIEW IF EXISTS `v_recipe_ingredients_base`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY INVOKER */
/*!50001 VIEW `v_recipe_ingredients_base` AS select `ri`.`item_id` AS `item_id`,`ri`.`recipe_id` AS `recipe_id`,`r`.`title` AS `recipe_title`,`r`.`base_servings` AS `base_servings`,`ri`.`sort_order` AS `sort_order`,`ri`.`ingredient_name` AS `ingredient_name`,`ri`.`metric_qty` AS `metric_qty`,`ri`.`metric_qty` / `r`.`base_servings` AS `metric_per_serving`,`ri`.`metric_display` AS `metric_display`,`u`.`metric_code` AS `metric_code`,`u`.`us_code` AS `us_code`,`u`.`to_us_factor` AS `to_us_factor`,`u`.`round_increment` AS `round_increment`,`ri`.`prep_note` AS `prep_note` from ((`recipe_ingredients` `ri` join `recipes` `r` on(`r`.`recipe_id` = `ri`.`recipe_id`)) left join `units` `u` on(`u`.`unit_id` = `ri`.`unit_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed
