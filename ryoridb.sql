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
) ENGINE=InnoDB AUTO_INCREMENT=343 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipe_ingredients`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `recipe_ingredients` WRITE;
/*!40000 ALTER TABLE `recipe_ingredients` DISABLE KEYS */;
INSERT INTO `recipe_ingredients` VALUES
(1,1,1,'Napa cabbage',300.000,'g',1,'finely minced, salted, and squeezed dry'),
(2,1,2,'Ground pork',250.000,'g',1,'80/20 lean-to-fat ratio'),
(3,1,3,'Garlic chives (nira)',40.000,'g',1,'finely chopped'),
(4,1,4,'Fresh ginger',2.500,'cm',5,'peeled and finely grated'),
(5,1,5,'Garlic',2.000,'cloves',NULL,'minced'),
(6,1,6,'Soy sauce',15.000,'mL',4,NULL),
(7,1,7,'Toasted sesame oil',10.000,'mL',3,NULL),
(8,1,8,'Shaoxing wine or sake',15.000,'mL',4,NULL),
(9,1,9,'Kosher salt',1.522,'g',3,'for drawing water from cabbage'),
(10,1,10,'Gyoza wrappers',32.000,'wrappers',NULL,'round, ~9 cm diameter'),
(11,1,11,'Water (for steaming)',120.000,'mL',2,'added after searing bottoms'),
(47,2,1,'Boneless beef chuck',1814.369,'g',1,'diced'),
(48,2,2,'Salt pork',453.592,'g',1,NULL),
(49,2,3,'Kosher salt',1.500,'g',3,NULL),
(50,2,4,'Ground black pepper',1.125,'g',3,NULL),
(51,2,5,'Unsalted butter',28.376,'g',4,NULL),
(52,2,6,'Unflavored powder gelatin',15.499,'g',3,NULL),
(53,2,7,'Beef broth',946.353,'mL',2,NULL),
(54,2,8,'onions',2.000,'',NULL,'Cut into eighths'),
(55,2,9,'carrots',4.000,'',NULL,'peeled and roughly chopped'),
(56,2,10,'celery',2.000,'',NULL,'Roughly chopped'),
(57,2,11,'Tomato paste',16.375,'g',4,NULL),
(58,2,12,'All purpose flour',39.999,'g',2,NULL),
(59,2,13,'Bay leaves',2.000,'',NULL,NULL),
(60,2,14,'Black peppercorns',1.200,'g',3,NULL),
(61,2,15,'parsley',10.000,'sprigs',NULL,'fresh'),
(62,2,16,'thyme',6.000,'sprigs',NULL,'fresh'),
(63,2,17,'rosemary',2.000,'sprigs',NULL,'fresh'),
(64,2,18,'Burgundy wine',750.000,'mL',NULL,NULL),
(65,2,19,'water',354.882,'mL',2,'boiling, optional'),
(66,3,1,'Hair of dog',709.765,'mL',2,NULL),
(67,3,2,'Eye of newt',15141.647,'mL',2,NULL),
(68,4,1,'nerds',141.748,'g',1,NULL),
(69,4,2,'Jucie of an orange',3785.412,'mL',2,NULL),
(70,4,3,'Polonium',2000.000,'g',1,NULL),
(71,4,4,'Francium',10000.000,'g',1,NULL),
(72,4,5,'Left wing of bat',5.000,'',NULL,'Pickled for 3000 years'),
(73,4,6,'Right wing of robin',10.000,'',NULL,NULL),
(153,6,1,'Roast beef',907.185,'g',1,NULL),
(154,6,2,'Salt',6.000,'g',3,NULL),
(155,6,3,'Pepper',1.479,'g',3,NULL),
(156,6,4,'Parsley',1.000,'g',3,'optional (TS)'),
(157,6,5,'Garlic powder',3.100,'g',3,NULL),
(158,6,6,'Worcestershire sauce',4.929,'mL',3,'Add more if you want to (TS)'),
(159,6,7,'Onion',1.000,'',NULL,'Sliced (or as much you want (TS))'),
(160,6,8,'Potato',4.000,'',NULL,'Whole or cut in half'),
(161,6,9,'Carrot',2.000,'',NULL,'Cut into chunks (or use baby carrots equiv. (TS))'),
(162,5,1,'Elbow macaroni',419.991,'g',2,'Uncooked'),
(163,5,2,'Mayonnaise',236.588,'mL',2,NULL),
(164,5,3,'White sugar',133.392,'g',2,NULL),
(165,5,4,'Distilled white vinegar',59.147,'mL',2,NULL),
(166,5,5,'Yellow mustard',36.967,'mL',4,'Prepared'),
(167,5,6,'Salt',8.999,'g',3,NULL),
(168,5,7,'Ground black pepper',1.125,'g',3,NULL),
(169,5,8,'Onion',1.000,'',NULL,'Large, chopped'),
(170,5,9,'Celery',2.000,'',NULL,'Stalks, chopped'),
(171,5,10,'Green bell pepper',1.000,'',NULL,'Seeded and chopped'),
(172,5,11,'Carrot',35.488,'g',2,'Grated'),
(173,5,12,'Pimento peppers',17.744,'g',4,'Chopped, optional (TS)'),
(186,7,1,'Ground beef',453.592,'g',1,'93% lean or higher'),
(187,7,2,'Taco seasoning mix',1.000,'packet',NULL,NULL),
(188,7,3,'Onion',1.000,'',NULL,'Small, diced (small?  Whatever lol (TS))'),
(189,7,4,'Garlic',2.000,'cloves',NULL,'Minced (optional (TS))'),
(190,7,5,'Red bell pepper',1.000,'',NULL,'Chopped'),
(191,7,6,'Tomatoes with green chilies',283.495,'g',1,'10 ounce can undrained'),
(192,7,7,'Salsa',236.588,'mL',2,NULL),
(193,7,8,'Beef broth',236.588,'mL',2,NULL),
(194,7,9,'Heavy cream',118.294,'mL',2,NULL),
(195,7,10,'Pasta shells',226.796,'g',1,'Medium'),
(196,7,11,'Sharp cheddar cheese',112.995,'g',1,'Shredded (ask Shredder if he can help shred the cheese (TS))'),
(197,7,12,'Monterey jack cheese',56.497,'g',1,'Shredded'),
(204,8,1,'All-purpose flour',179.996,'g',2,NULL),
(205,8,2,'Milk',473.176,'mL',2,NULL),
(206,8,3,'Eggs',2.000,'',NULL,NULL),
(207,8,4,'Butter',42.564,'g',4,'melted'),
(208,8,5,'White sugar',12.499,'g',4,NULL),
(209,8,6,'Vanilla extract',1.000,'',NULL,'Dash'),
(231,10,1,'Brown sugar',26.625,'g',4,NULL),
(232,10,2,'Extra virgin olive oil',59.147,'mL',2,NULL),
(233,10,3,'Soy sauce',59.147,'mL',2,'Add more to taste (TS)'),
(234,10,4,'Worcestershire sauce',29.574,'mL',4,'Add more to taste (TS)'),
(235,10,5,'Cloves garlic',3.000,'',NULL,'minced (skip if you want to (TS)'),
(236,10,6,'Pork chops',4.000,'',NULL,'The recipe calls for bone-in but you don\'t have to (TS)'),
(237,11,1,'Olive oil',14.787,'mL',4,NULL),
(238,11,2,'onion',236.588,'mL',2,'Diced, add whole onion if you want (TS)'),
(239,11,3,'Green bell pepper',1.000,'',NULL,'diced'),
(240,11,4,'Ground beef',2.000,'ibs',NULL,NULL),
(241,11,5,'garlic',14.787,'mL',3,'Minced (Not required (TS))'),
(242,11,6,'Tomato sauce',850.486,'g',1,'2 x 15oz cans'),
(243,11,7,'Petite diced tomatoes',850.486,'g',1,'2 x 15oz cans'),
(244,11,8,'Beef broth',709.765,'mL',2,NULL),
(245,11,9,'Worcestershire sauce',44.360,'mL',4,NULL),
(246,11,10,'Seasoned salt',12.000,'g',3,NULL),
(247,11,11,'Italian seasoning',29.574,'mL',4,NULL),
(248,11,12,'Bay leaves',3.000,'',NULL,NULL),
(249,11,13,'Macaroni noodles',209.996,'g',2,'Uncooked'),
(250,11,14,'Chedder cheese',112.995,'g',2,'Shredded (Ask Shredder for help with the shredding of the cheese (TS))'),
(251,9,1,'Ground beef',907.185,'g',1,NULL),
(252,9,2,'Cauliflower rice',283.495,'g',1,'frozen'),
(253,9,3,'Tomatoes',793.787,'g',1,'diced'),
(254,9,4,'carrot',1.000,'',NULL,'Medium, chopped'),
(255,9,5,'Tomato paste',49.125,'g',4,NULL),
(256,9,6,'Bay leaf',1.000,'',NULL,NULL),
(257,9,7,'thyme',1.400,'g',3,'Dried'),
(258,9,8,'Ground black pepper',1.125,'g',3,NULL),
(259,9,9,'cabbage',1.000,'',NULL,'Head, small, chopped'),
(260,9,10,'Yellow onion',0.500,'',NULL,'Diced ( would probably put the whole onion in, more the merrier (TS))'),
(261,9,11,'Chicken broth',1419.529,'mL',2,NULL),
(262,9,12,'garlic',4.000,'',NULL,'Cloves, minced (I probably won\'t add this to the recipe (TS))'),
(263,9,13,'parsley',3.000,'g',4,'dried'),
(264,9,14,'Smoked paprika',2.300,'g',3,'(Add more to taste (TS))'),
(265,9,15,'salt',6.000,'g',3,NULL),
(282,14,1,'Ground beef',907.185,'g',1,NULL),
(283,14,2,'Onion',0.500,'',NULL,'White, freshly diced (Might as well use the whole onion while you are at it, are you really going to save the rest of the onion? (TS))'),
(284,14,3,'Taco seasoning',29.574,'mL',4,'It calls for 2 tbps or half a packet (Again, are you really going to save a half a packet of taco seasoning for later? And another thing, this supposed to be ENCHILADAS not TACOS, so use enchilada seasoning (TS))'),
(285,14,4,'Red enchilada sauce',566.990,'g',1,'2 cans x 10 oz'),
(286,14,5,'Corn tortillas',15.000,'',NULL,NULL),
(287,14,6,'Chedder cheese',226.796,'g',1,'Shredded (Might as well have the resident sous-chef, Shredder to shred the cheese for you (TS))'),
(302,15,1,'Olive oil',14.787,'mL',4,NULL),
(303,15,2,'Onion',1.000,'',NULL,'White'),
(304,15,3,'Garlic',3.000,'',NULL,'Cloves (I\'m not adding the garlic (TS))'),
(305,15,4,'Ground beef',453.592,'g',1,NULL),
(306,15,5,'Beef broth',709.765,'mL',2,NULL),
(307,15,6,'Tomatoes',411.068,'g',1,'1 14.5 oz of diced tomatoes'),
(308,15,7,'Tomato sauce',822.136,'g',1,'1 x 29 oz can'),
(309,15,8,'Brown sugar',26.625,'g',4,NULL),
(310,15,9,'Worcestershire sauce',14.787,'mL',4,'(Add more to taste (TS))'),
(311,15,10,'basil',1.200,'g',3,'dried'),
(312,15,11,'oregano',1.200,'g',3,'dried'),
(313,15,12,'thyme',1.400,'g',3,'dried'),
(314,15,13,'bay leaves',2.000,'',NULL,'(Michael Bay strikes again ! (TS))'),
(315,15,14,'Elbow marcaroni',473.176,'mL',2,NULL),
(323,16,1,'Ground beef',453.592,'g',1,NULL),
(324,16,2,'Onion',0.500,'',NULL,'Half a white onion AGAIN. Are these recipe bloggers running an underground black market for leftover half-onions? Use the whole thing. (TS)'),
(325,16,3,'Taco seasoning',44.360,'mL',4,'Calls for 3 tbsp of taco seasoning—literally the SECOND enchilada recipe trying to pass off taco seasoning as enchilada seasoning. Use enchilada seasoning. (TS)'),
(326,16,4,'Water',59.147,'mL',2,NULL),
(327,16,5,'Corn tortillas',10.000,'',NULL,NULL),
(328,16,6,'Enchilada sauce',473.176,'mL',2,'Oh wow !  We\'re not using amount of cans as a  measurement.  Color me shocked.  (TS)'),
(329,16,7,'Cheddar cheese',338.984,'g',2,'No Shredder jokes this recipe, he\'s resharping his blades on his uniform.  (TS)'),
(332,17,1,'All-butter puff pastry',375.000,'g',NULL,'1 sheet (320–400 g range), kept chilled until assembly'),
(333,17,2,'Ground pork',500.000,'g',NULL,'Higher-fat mince, kept cold'),
(334,17,3,'Streaky bacon',100.000,'g',NULL,'Finely diced or minced'),
(335,17,4,'White onion',1.000,'',NULL,'Small onion, finely grated or minced (cooled if sweated)'),
(336,17,5,'Panko breadcrumbs',40.000,'g',NULL,'Or fine breadcrumbs (approx. 1/2 cup)'),
(337,17,6,'Sage',1.000,'g',3,'Fresh, finely chopped'),
(338,17,7,'Ground mace',2.464,'mL',3,'Or ground nutmeg'),
(339,17,8,'Salt',6.000,'g',3,'Fine salt'),
(340,17,9,'Black pepper',1.125,'g',3,'Freshly ground'),
(341,17,10,'Worcestershire sauce',4.929,'mL',3,NULL),
(342,17,11,'Large egg',1.000,'',NULL,'Beaten; about half mixed into filling for binding, remainder for egg wash');
/*!40000 ALTER TABLE `recipe_ingredients` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
) ENGINE=InnoDB AUTO_INCREMENT=210 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipe_steps`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `recipe_steps` WRITE;
/*!40000 ALTER TABLE `recipe_steps` DISABLE KEYS */;
INSERT INTO `recipe_steps` VALUES
(1,1,1,'Toss minced Napa cabbage with kosher salt in a bowl, let rest 10 minutes, then wring tightly in a clean towel until dry.'),
(2,1,2,'Knead ground pork with soy sauce, sesame oil, sake, grated ginger, and minced garlic until tacky, then fold in the squeezed cabbage and garlic chives.'),
(3,1,3,'Place ~12–15 g of filling in the center of each wrapper, moisten the top rim with water, and pleat into crescent dumplings.'),
(4,1,4,'Sear flat-side down in an oiled skillet over medium-high heat for 2 minutes until golden brown.'),
(5,1,5,'Pour 120 mL water into the pan, cover immediately with a tight lid, and steam for 5 minutes until water evaporates and wrappers turn translucent.'),
(6,1,6,'Uncover and cook 1 more minute so the bottoms re-crisp before serving.'),
(41,2,1,'Trim any excess fat from the beef chuck, reserve the trimmings for later use. Chop the beef into 2 inch chunks and slice the salt pork into 1 inch strips.'),
(42,2,2,'Sprinkle the beef with salt and pepper. Allow the beef to sit at room temperature for 30 minutes.'),
(43,2,3,'Place the beef scraps, salt pork, and butter into a roasting pan. Roast for 20 minutes at 500°F, or until the fat is rendered and the meat has browned.'),
(44,2,4,'Meanwhile, sprinkle the gelatin over the beef broth and allow to sit for about 6 minutes until the gelatin has completely hydrated.'),
(45,2,5,'Once browned, remove the beef scraps and salt pork from the roasting pan. Transfer the roasting pan with the rendered fat to the stovetop.'),
(46,2,6,'Add the onions, carrots, and celery to the roasting pan and saute over medium-high heat until the vegetables are lightly browned.'),
(47,2,7,'Add the tomato paste to the roasted pan and stir to combine. Cook for 3 minutes.'),
(48,2,8,'Sprinkle the flour over the vegetables and residual fat. Mix everything together until a homogenous paste develops coating the vegetables.'),
(49,2,9,'Slowly add the gelatin/broth mixture to the pan, stirring constantly.'),
(50,2,10,'Add the bay leaves, peppercorns, parsley, thyme, and rosemary.'),
(51,2,11,'Add the wine and stir until homogenous.'),
(52,2,12,'Neatly place the chunks of beef in an even layer on top of the vegetables. Make sure the beef isn’t entirely submerged in the braising liquid.'),
(53,2,13,'Return the roasting pan to the oven and cook at 325°F for 3 hours. After 90 minutes, flip the pieces of beef and add water if the beef becomes less than half-way submerged.'),
(54,2,14,'Once the beef is tender, remove the roasting pan from the oven. Reserve the pieces of beef in a separate bowl and strain the remaining sauce.'),
(55,2,15,'Refrigerate the beef and sauce for at least 1 hour.'),
(56,2,16,'Once chilled, remove the solidified layer of fat from the sauce and cut the beef chunks into smaller cubes, about 1/2 inch in size.'),
(57,2,17,'Over medium-high heat, reduce the sauce until it becomes a thick, gravy-like consistency, about 20 minutes. Allow to cool to room temperature.'),
(58,2,18,'Spread the beef into an even layer on the freeze-dryer trays. Pour the sauce onto a separate tray.'),
(59,2,19,'Freeze dry the beef and sauce for 24 hours.'),
(60,2,20,'Once completely dry, remove the beef and sauce from the freeze-dryer.'),
(61,2,21,'Break up the sauce into manageable chunks and grind in a food processor until it becomes a fine powder.'),
(62,2,22,'Toss the beef cubes in the sauce powder and serve in your bowl of choice.'),
(63,2,23,'Optional: rehydrate your Babish Bachelor Chow by pouring hot water over top. Allow to sit for 5 minutes before consuming.'),
(64,3,1,'Take hair of dog and throw it in the trash'),
(65,3,2,'Repeat last step with eye of newt'),
(66,3,3,'Open up your Door Dash app and order REAL FOOD FOR THE LOVE OF GOD'),
(67,4,1,'Take everything but the Polonium and Francium and the rest out'),
(68,4,2,'Evacuate your house immediately'),
(69,4,3,'Call authorities and tell them you have 2 kg of Polonium and 10 kg of Francium and are going to use them as dirty bombs if they don\'t get that cute barista you see every morning at the coffee shack, to call you'),
(70,4,4,'Get help, seriously, if you are following these steps, you clearly need help'),
(98,6,1,'Place the sliced onion into the bottom of the crock pot.'),
(99,6,2,'Sprinkle the roast with the seasoning and then place on top of the onions. (I add the seasoning once the roast is in the crock pot on top of the onions (TS))'),
(100,6,3,'Add the potatoes and vegetables to the crock pot.'),
(101,6,4,'Set the crock pot to low and cook 8-10 hours or on high 4-5 hours, or until done.'),
(102,6,5,'Once the roast and vegetables are done, remove the roast and set it aside to rest. (roast will fall apart naturally (TS))'),
(103,6,6,'Remove the vegetables from the crock pot and place them on a serving platter.'),
(104,6,7,'Slice or shred the roast and serve with the potatoes and vegetables. (seriously, you don\'t need to slice or shred, the roast does it by itself (TS))'),
(105,6,8,'Enjoy!'),
(106,5,1,'Gather all ingredients'),
(107,5,2,'Bring a large pot of lightly-salted water to a boil.  Cook macaroni pasta in the boiling water, stirring occasionally, until tender yet firm to the bite, about 8 minutes.  Rinse under cold water and drain.'),
(108,5,3,'Mix mayonnaise, sugar, vinegar, mustard, salt, pepper, and macaroni pasta together in a large bowl.'),
(109,5,4,'Stir in celery, onion, green pepper, carrot, and pimentos.'),
(110,5,5,'Refrigerate salad for at least 4 hours before serving, but preferably overnight.'),
(117,7,1,'Brown the beef over medium-high heat in a large pot or Dutch oven.  Break it into smaller chunks, and drain any excess fat.'),
(118,7,2,'Add the diced onion and pepper.  Cook for about 5 minutes until softened.  Then, add taco seasoning and garlic and cook for another minute.'),
(119,7,3,'Pour in the diced tomatoes with chilies, salsa, beef broth, and heavy cream.  Stir the mixture well and bring it to a boil.'),
(120,7,4,'Add the uncooked pasta shells and stir to submerge them in the liquid.  Reduce the heat to a simmer.  Then, cover and cook for another 12 to 15 minutes, stirring occasionally.'),
(121,7,5,'Remove the pot from heat and stir in the shredded cheeses until melted.  Season with salt and pepper to taste.'),
(122,7,6,'Serve the pasta hot, garnished with any desired toppings.  Enjoy!'),
(126,8,1,'In a large mixing bowl, add 1.5 cups of all-purpose flour.  Gradually stir in 1 cup of milk and 2 eggs, mixing until the ingredients are well combined.  Melt 3 tablespoons of butter and add it to the mixture, along with 1 tablespoon of white sugar, and a dash of vanilla extract.  Stir the ingredients together until the batter is smooth and free of lumps.  Finally, add the second cup of milk to the mixture and gently blend until just incorporated, being careful not to overmix.'),
(127,8,2,'Place a cast iron crepe pan on the stove and set the heat to medium.  Allow it to preheat for about 5 minutes.  Lightly coat the surface of the pan with cooking spray to prevent the batter from sticking.'),
(128,8,3,'With the heated and greased pan ready, pour a thin, even layer of crepe batter onto the pan using a ladle or measuring cup.  Immediately tilt the pan in a circular motion to spread the batter evenly over the surface.  Allow the crepe to look for approximately 30 to 60 seconds, or until the edges begin to lift and the bottom has small golden-brown spots.  Using a spatula, carefully flip the crepe and cook for another 30 seconds.  Remove the crepe from the pan, and repeat the process with the remaining batter, ensuring to reapply cooking spray between batches.'),
(141,10,1,'Whisk all ingredients, except pork chops, together in a small bowl.'),
(142,10,2,'Place pork chops into a resealable food bag, followed by the marinade and squeeze as much air out of bag as possible before sealing it. Marinate for at least 2 hours or overnight.'),
(143,10,3,'Place pork chops on preheated grill or in grill pan.'),
(144,10,4,'Grill for 4-5 minutes on each side or until a thermometer inserted in the middle of the meat reaches 145 degrees Fahrenheit. Remove pork chops and allow to rest for at least 3 minutes before eating to allow the juices to redistribute.'),
(145,11,1,'Start by browning the ground beef along with the onion and bell pepper. Drain any fat and then toss in garlic until fragrant.'),
(146,11,2,'Pour in tomato sauce and diced tomatoes along with beef broth and Worcestershire sauce for some added depth of flavor.'),
(147,11,3,'Add in the seasonings as well as dried macaroni noodles and let simmer until the noodles are cooked through.'),
(148,11,4,'Finally stir in the cheddar cheese and dig in!'),
(149,9,1,'Heat a large skillet to medium and add in the ground beef and half the salt.'),
(150,9,2,'Cook until the ground beef has been browned, then pour into the insert in your slow cooker.'),
(151,9,3,'Add the onions and garlic.'),
(152,9,4,'Sprinkle the smoked paprika, dried thyme, parsley, pepper, and remaining salt.'),
(153,9,5,'Next, add in the diced tomatoes, tomato paste, and carrots.'),
(154,9,6,'Add in the cabbage, Bay leaf, and chicken broth.'),
(155,9,7,'Mix until well combined and cook on high for 3 1/2 hours (6-1/2 hours on low), adding in the frozen cauliflower during the last 1/2 hour.'),
(156,9,8,'Remove and discard the bay leaf, add in some (optional) fresh parsley and serve.'),
(171,14,1,'Preheat the oven to 350 degrees F. (I don\'t know what 350 degrees F is in real measurements (TS))'),
(172,14,2,'Brown the ground beef with the diced onion and stir in the taco seasoning with salt and pepper. Brown in a large skillet over medium heat. Cook until the beef is browned and the onions are soft (approximately 5-6 minutes).'),
(173,14,3,'Add Enchilada Sauce – Pour approximately ⅓ of a cup of the enchilada sauce in the bottom of a 9X13 baking dish. Then layer the tortillas on top of the enchilada sauce.  It’s ok to tear them in half so that they line the bottom of the pan.'),
(174,14,4,'Then top with approximately half of the beef mixture, approximately ¾ cup of red enchilada sauce and ½ cup of the shredded cheese. Repeat these layers a 2nd time in the casserole pan.'),
(175,14,5,'Then top with more corn tortillas, the remaining enchilada sauce and the remaining shredded cheese.'),
(176,14,6,'Cover the pan with foil and bake for 20 to 30 minutes.  Uncover the pan and bake for an additional 5-10 minutes. Until cheese is melted.'),
(177,14,7,'Let the casserole sit at room temperature for 5-10 minutes to sit.  Top with the fresh cilantro. Then cut, serve and enjoy with a side of beans and rice for a complete meal.'),
(183,15,1,'In a large pot, heat oil over medium heat. Add onion and cook until soft and translucent, about 5 minutes. Add garlic and cook 1 minute more.'),
(184,15,2,'Add ground beef and season with salt and pepper. Cook until no longer pink. Drain off excess fat, if needed.'),
(185,15,3,'Stir in beef broth, diced tomatoes, tomato sauce, sugar, Worcestershire sauce, basil, oregano, thyme, and bay leaves.'),
(186,15,4,'Bring to a boil, reduce to a simmer and let cook 10 minutes. Stir in macaroni and continue simmering until pasta is tender, about 10 minutes more.'),
(187,15,5,'Adjust seasoning as needed and enjoy!'),
(194,16,1,'Preheat oven to 375°F.'),
(195,16,2,'In a large skillet over medium heat, brown the ground beef and onions until beef is no longer pink. Drain any excess fat and season beef with taco seasoning. Add 1/4 cup water and simmer until water has reduced completely. Remove from heat and set aside.'),
(196,16,3,'Spread 1/2 cup of enchilada sauce in the bottom of a 9x13-inch baking dish.'),
(197,16,4,'Place some of the ground beef and some of the cheddar in a straight line in the center of each tortilla and roll tightly.'),
(198,16,5,'Place enchiladas seam side down in the baking dish. Pour enchilada sauce over the top, making sure that tortillas are completely covered. Sprinkle remaining cheese over the top.'),
(199,16,6,'Bake until sauce is bubbly and cheese has melted, about 20 minutes. Serve with sour cream and cilantro and enjoy!'),
(205,17,1,'Finely dice the streaky bacon and onion, then cook over medium-low heat until the bacon renders and the onion softens without browning. Transfer to a bowl and let cool completely.'),
(206,17,2,'Add the ground pork, cooled bacon and onion, sage, mace/nutmeg, Worcestershire sauce, breadcrumbs, salt, pepper, and half of the beaten egg to the bowl. Mix just until combined—overworking makes the filling dense.'),
(207,17,3,'Unroll the puff pastry onto a lightly floured surface and cut lengthwise into two long rectangles. Shape the pork filling into two even logs down the center of each strip, brush one long edge with beaten egg, fold the pastry over, and crimp the seam shut with a fork.'),
(208,17,4,'Place the two long logs seam-side down on a parchment-lined baking tray, cut each into 4 rolls, score two diagonal vents on top of each piece, and brush generously with the remaining egg wash. Chill in the fridge for 20 minutes while preheating the oven to 200°C (400°F).'),
(209,17,5,'Bake on the middle rack for 25–30 minutes until the puff pastry has risen into crisp, golden layers and the pork filling is cooked through (internal temperature 74°C / 165°F). Rest for 5 minutes before eating—the molten pork fat inside is lethal straight out of the oven.');
/*!40000 ALTER TABLE `recipe_steps` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `recipes` WRITE;
/*!40000 ALTER TABLE `recipes` DISABLE KEYS */;
INSERT INTO `recipes` VALUES
(1,'Pan-Fried Pork & Cabbage Gyoza (焼き餃子)',4.00,35,15,'Yields ~32 gyoza (8 per serving). Salt cabbage first to draw out moisture so wrappers stay crisp.','2026-11-27 02:21:50'),
(2,'Bachelor Chow (Futurama)',6.00,20,40,'From \"inspired\" by Futurama so kiss my shiny metal ass','2026-11-27 05:11:09'),
(3,'Chick chick (ひよこひよこ)',4.00,120,5,NULL,'2026-11-27 06:41:32'),
(4,'Chicken mango (チキン・マンゴー)',4.00,120,5,'Made by a person from Pakistan now living in Glasgow, Scotland, UK, and he claims this is authentic food from India','2026-11-27 07:39:17'),
(5,'Classic Macaroni Salad',10.00,20,10,NULL,'2026-11-30 21:47:31'),
(6,'Easy Crock Pot Roast Beef',4.00,NULL,NULL,NULL,'2026-12-05 06:02:42'),
(7,'Taco Pasta',4.00,5,25,'Sounds interesting - yummy','2026-12-05 17:38:28'),
(8,'Crepes',4.00,NULL,NULL,'Don\'t know how many servings it make or prep time and I\'m sure it\'s a few minutes per crepe for cooking.  Plus the \"title\" of this recipe is \"Melt in Your Mouth Crepes\" but I think that\'s sort of pointless to add the title.','2026-12-08 07:59:01'),
(9,'Slow Cooker Cabbage Roll Soup',8.00,10,220,NULL,'2026-12-09 00:08:48'),
(10,'Pork Chop Marinade',4.00,10,NULL,NULL,'2026-12-09 00:19:56'),
(11,'Easy Goulash Recipe',10.00,5,30,NULL,'2026-12-09 00:33:15'),
(14,'Ground Beef Enchilada Casserole',8.00,10,35,NULL,'2026-12-09 23:46:52'),
(15,'Beef Macaroni Soup',6.00,10,20,NULL,'2026-12-10 00:05:21'),
(16,'Ground Beef Enchiladas',6.00,10,20,NULL,'2026-12-10 00:57:57'),
(17,'British tearoom-style sausage roll',8.00,NULL,30,NULL,'2026-12-10 14:05:16');
/*!40000 ALTER TABLE `recipes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `units`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `units` WRITE;
/*!40000 ALTER TABLE `units` DISABLE KEYS */;
INSERT INTO `units` VALUES
(1,'g_weight','oz',0.035274,0.250),
(2,'ml_liquid','cup',0.004227,0.250),
(3,'ml_small','tsp',0.202884,0.250),
(4,'ml_med','tbsp',0.067628,0.500),
(5,'cm_length','in',0.393701,0.250);
/*!40000 ALTER TABLE `units` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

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
