-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: nba
-- ------------------------------------------------------
-- Server version	8.0.37

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `game`
--

DROP TABLE IF EXISTS `game`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `game` (
  `gameID` int NOT NULL,
  `man_of_the_match` varchar(100) DEFAULT NULL,
  `end_score` varchar(20) DEFAULT NULL,
  `home_team` varchar(50) DEFAULT NULL,
  `away_team` varchar(50) DEFAULT NULL,
  `most_points_player` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`gameID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `game`
--

LOCK TABLES `game` WRITE;
/*!40000 ALTER TABLE `game` DISABLE KEYS */;
INSERT INTO `game` VALUES (100,'LeBron James','102-98','Los Angeles Lakers','Golden State Warriors','LeBron James'),(101,'Stephen Curry','112-108','Golden State Warriors','Los Angeles Lakers','Stephen Curry'),(102,'Giannis Antetokounmpo','110-105','Milwaukee Bucks','Chicago Bulls','Giannis Antetokounmpo'),(103,'Kevin Durant','120-115','Brooklyn Nets','New York Knicks','Kevin Durant'),(104,'Jimmy Butler','95-89','Miami Heat','Boston Celtics','Jimmy Butler'),(105,'Kawhi Leonard','98-94','Los Angeles Clippers','Phoenix Suns','Kawhi Leonard'),(106,'Nikola Jokić','105-101','Denver Nuggets','Utah Jazz','Nikola Jokić'),(107,'Joel Embiid','110-103','Philadelphia 76ers','Toronto Raptors','Joel Embiid'),(108,'Luka Dončić','115-112','Dallas Mavericks','San Antonio Spurs','Luka Dončić'),(109,'Zion Williamson','120-118','New Orleans Pelicans','Houston Rockets','Zion Williamson');
/*!40000 ALTER TABLE `game` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `main_coach`
--

DROP TABLE IF EXISTS `main_coach`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `main_coach` (
  `coachID` int NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  `years_experience` int DEFAULT NULL,
  `tName` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`coachID`),
  KEY `tName` (`tName`),
  CONSTRAINT `main_coach_ibfk_1` FOREIGN KEY (`tName`) REFERENCES `team` (`tName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `main_coach`
--

LOCK TABLES `main_coach` WRITE;
/*!40000 ALTER TABLE `main_coach` DISABLE KEYS */;
INSERT INTO `main_coach` VALUES (1,'Gregg','Popovich','American',26,'San Antonio Spurs'),(2,'Steve','Kerr','American',7,'Golden State Warriors'),(3,'Erik','Spoelstra','American',13,'Miami Heat'),(4,'Doc','Rivers','American',22,'Philadelphia 76ers'),(5,'Mike','Budenholzer','American',9,'Milwaukee Bucks'),(6,'Nick','Nurse','Canadian',3,'Toronto Raptors'),(7,'Frank','Vogel','American',10,'Los Angeles Lakers'),(8,'Monty','Williams','American',6,'Phoenix Suns'),(9,'Rick','Carlisle','American',19,'Indiana Pacers'),(10,'Tom','Thibodeau','American',10,'New York Knicks');
/*!40000 ALTER TABLE `main_coach` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `played_by`
--

DROP TABLE IF EXISTS `played_by`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `played_by` (
  `playerID` int DEFAULT NULL,
  `gameID` int DEFAULT NULL,
  KEY `playerID` (`playerID`),
  KEY `gameID` (`gameID`),
  CONSTRAINT `played_by_ibfk_1` FOREIGN KEY (`playerID`) REFERENCES `player` (`playerID`),
  CONSTRAINT `played_by_ibfk_2` FOREIGN KEY (`gameID`) REFERENCES `game` (`gameID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `played_by`
--

LOCK TABLES `played_by` WRITE;
/*!40000 ALTER TABLE `played_by` DISABLE KEYS */;
INSERT INTO `played_by` VALUES (1,100),(2,101),(4,102),(3,103),(7,104),(8,105),(9,106),(6,107),(10,108),(1,109);
/*!40000 ALTER TABLE `played_by` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player`
--

DROP TABLE IF EXISTS `player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player` (
  `playerID` int NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `yearDraft` date DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `position` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  `tName` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`playerID`),
  KEY `tName` (`tName`),
  CONSTRAINT `player_ibfk_1` FOREIGN KEY (`tName`) REFERENCES `team` (`tName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player`
--

LOCK TABLES `player` WRITE;
/*!40000 ALTER TABLE `player` DISABLE KEYS */;
INSERT INTO `player` VALUES (1,'LeBron','James','2003-06-26',37436858.00,'Small Forward','1984-12-30','USA','Los Angeles Lakers'),(2,'Stephen','Curry','2009-06-25',45780966.00,'Point Guard','1988-03-14','USA','Golden State Warriors'),(3,'Kevin','Durant','2007-06-28',40108950.00,'Small Forward','1988-09-29','USA','Brooklyn Nets'),(4,'Giannis','Antetokounmpo','2013-06-27',39344970.00,'Power Forward','1994-12-06','Greece','Milwaukee Bucks'),(5,'James','Harden','2009-06-25',44310849.00,'Shooting Guard','1989-08-26','USA','Philadelphia 76ers'),(6,'Luka','Doncic','2018-06-21',10417200.00,'Point Guard','1999-02-28','Slovenia','Dallas Mavericks'),(7,'Kawhi','Leonard','2011-06-23',36360300.00,'Small Forward','1991-06-29','USA','Los Angeles Clippers'),(8,'Nikola','Jokic','2014-06-26',30510500.00,'Center','1995-02-19','Serbia','Denver Nuggets'),(9,'Joel','Embiid','2014-06-26',33075850.00,'Center','1994-03-16','Cameroon','Philadelphia 76ers'),(10,'Zion','Williamson','2019-06-20',10729110.00,'Power Forward','2000-07-06','USA','New Orleans Pelicans');
/*!40000 ALTER TABLE `player` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_statistics`
--

DROP TABLE IF EXISTS `player_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_statistics` (
  `statID` int NOT NULL,
  `points` int DEFAULT NULL,
  `assists` int DEFAULT NULL,
  `steals` int DEFAULT NULL,
  `rebounds` int DEFAULT NULL,
  `blocks` int DEFAULT NULL,
  `total_minutes_played` int DEFAULT NULL,
  `playerID` int DEFAULT NULL,
  PRIMARY KEY (`statID`),
  KEY `playerID` (`playerID`),
  CONSTRAINT `player_statistics_ibfk_1` FOREIGN KEY (`playerID`) REFERENCES `player` (`playerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_statistics`
--

LOCK TABLES `player_statistics` WRITE;
/*!40000 ALTER TABLE `player_statistics` DISABLE KEYS */;
INSERT INTO `player_statistics` VALUES (1,27532,6927,2072,7391,965,52311,1),(2,20564,5027,1336,3561,194,29982,2),(3,24428,3925,989,6274,931,36241,3),(4,12643,2851,779,5721,754,19618,4),(5,22475,5416,1342,4891,481,31605,5),(6,7034,2237,438,2256,154,9245,6),(7,10878,2073,1147,3519,394,21801,7),(8,9745,3162,625,4894,327,13665,8),(9,8503,1530,433,3687,727,11920,9),(10,2412,293,131,792,85,2124,10);
/*!40000 ALTER TABLE `player_statistics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plays`
--

DROP TABLE IF EXISTS `plays`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plays` (
  `tName` varchar(50) DEFAULT NULL,
  `gameID` int DEFAULT NULL,
  KEY `tName` (`tName`),
  KEY `gameID` (`gameID`),
  CONSTRAINT `plays_ibfk_1` FOREIGN KEY (`tName`) REFERENCES `team` (`tName`),
  CONSTRAINT `plays_ibfk_2` FOREIGN KEY (`gameID`) REFERENCES `game` (`gameID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plays`
--

LOCK TABLES `plays` WRITE;
/*!40000 ALTER TABLE `plays` DISABLE KEYS */;
INSERT INTO `plays` VALUES ('Los Angeles Lakers',100),('Golden State Warriors',100),('Golden State Warriors',101),('Los Angeles Lakers',101),('Milwaukee Bucks',102),('Chicago Bulls',102),('Brooklyn Nets',103),('New York Knicks',103),('Miami Heat',104),('Boston Celtics',104),('Los Angeles Clippers',105),('Phoenix Suns',105),('Denver Nuggets',106),('Utah Jazz',106),('Philadelphia 76ers',107),('Toronto Raptors',107),('Dallas Mavericks',108),('San Antonio Spurs',108),('New Orleans Pelicans',109),('Houston Rockets',109);
/*!40000 ALTER TABLE `plays` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `referee`
--

DROP TABLE IF EXISTS `referee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `referee` (
  `refereeID` int NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `num_of_games` int DEFAULT NULL,
  `years_of_experience` int DEFAULT NULL,
  PRIMARY KEY (`refereeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referee`
--

LOCK TABLES `referee` WRITE;
/*!40000 ALTER TABLE `referee` DISABLE KEYS */;
INSERT INTO `referee` VALUES (1,'James','Capers',1500,25),(2,'Tony','Brothers',1700,30),(3,'Marc','Davis',1200,20),(4,'Scott','Foster',1600,28),(5,'Ken','Mauer',1900,33),(6,'Eric','Lewis',1100,22),(7,'Zach','Zarba',1300,18),(8,'Ed','Malloy',1400,20),(9,'Tom','Washington',1800,29),(10,'Sean','Wright',900,15);
/*!40000 ALTER TABLE `referee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refereed_by`
--

DROP TABLE IF EXISTS `refereed_by`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refereed_by` (
  `gameID` int DEFAULT NULL,
  `refereeID` int DEFAULT NULL,
  KEY `gameID` (`gameID`),
  KEY `refereeID` (`refereeID`),
  CONSTRAINT `refereed_by_ibfk_1` FOREIGN KEY (`gameID`) REFERENCES `game` (`gameID`),
  CONSTRAINT `refereed_by_ibfk_2` FOREIGN KEY (`refereeID`) REFERENCES `referee` (`refereeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refereed_by`
--

LOCK TABLES `refereed_by` WRITE;
/*!40000 ALTER TABLE `refereed_by` DISABLE KEYS */;
INSERT INTO `refereed_by` VALUES (100,1),(100,2),(100,4),(101,5),(101,6),(101,8),(102,3),(102,7),(102,10),(103,2),(103,4),(103,9),(104,1),(104,3),(104,6),(105,5),(105,7),(105,10),(106,2),(106,4),(106,8),(107,3),(107,6),(107,9),(108,1),(108,5),(108,7),(109,2),(109,8),(109,10);
/*!40000 ALTER TABLE `refereed_by` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team`
--

DROP TABLE IF EXISTS `team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team` (
  `tName` varchar(50) NOT NULL,
  `arena` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `number_of_championships` int DEFAULT NULL,
  PRIMARY KEY (`tName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team`
--

LOCK TABLES `team` WRITE;
/*!40000 ALTER TABLE `team` DISABLE KEYS */;
INSERT INTO `team` VALUES ('Atlanta Hawks','State Farm Arena','Atlanta','Georgia',1),('Boston Celtics','TD Garden','Boston','Massachusetts',17),('Brooklyn Nets','Barclays Center','Brooklyn','New York',0),('Charlotte Hornets','Spectrum Center','Charlotte','North Carolina',0),('Chicago Bulls','United Center','Chicago','Illinois',6),('Cleveland Cavaliers','Rocket Mortgage FieldHouse','Cleveland','Ohio',1),('Dallas Mavericks','American Airlines Center','Dallas','Texas',1),('Denver Nuggets','Ball Arena','Denver','Colorado',1),('Detroit Pistons','Little Caesars Arena','Detroit','Michigan',3),('Golden State Warriors','Chase Center','San Francisco','California',7),('Houston Rockets','Toyota Center','Houston','Texas',2),('Indiana Pacers','Gainbridge Fieldhouse','Indianapolis','Indiana',0),('Los Angeles Clippers','Crypto.com Arena','Los Angeles','California',0),('Los Angeles Lakers','Crypto.com Arena','Los Angeles','California',17),('Memphis Grizzlies','FedExForum','Memphis','Tennessee',0),('Miami Heat','Kaseya Center','Miami','Florida',3),('Milwaukee Bucks','Fiserv Forum','Milwaukee','Wisconsin',2),('Minnesota Timberwolves','Target Center','Minneapolis','Minnesota',0),('New Orleans Pelicans','Smoothie King Center','New Orleans','Louisiana',0),('New York Knicks','Madison Square Garden','New York','New York',2),('Oklahoma City Thunder','Paycom Center','Oklahoma City','Oklahoma',1),('Orlando Magic','Amway Center','Orlando','Florida',0),('Philadelphia 76ers','Wells Fargo Center','Philadelphia','Pennsylvania',3),('Phoenix Suns','Footprint Center','Phoenix','Arizona',0),('Portland Trail Blazers','Moda Center','Portland','Oregon',1),('Sacramento Kings','Golden 1 Center','Sacramento','California',1),('San Antonio Spurs','AT&T Center','San Antonio','Texas',5),('Toronto Raptors','Scotiabank Arena','Toronto','Ontario',1),('Utah Jazz','Vivint Arena','Salt Lake City','Utah',0),('Washington Wizards','Capital One Arena','Washington','District of Columbia',1);
/*!40000 ALTER TABLE `team` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-05-26 17:39:09
