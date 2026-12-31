CREATE DATABASE IF NOT EXISTS MarketingIntelligence CHARACTER SET utf8mb4;
USE MarketingIntelligence;

CREATE TABLE `Clients` (
  `Client ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Full Name` VARCHAR(100) NOT NULL,
  `Organization` VARCHAR(120) NULL,
  `Client Type` VARCHAR(20) NOT NULL,
  `Email` VARCHAR(150) NOT NULL,
  `Username` VARCHAR(50) NOT NULL,
  `Password Hash` VARCHAR(255) NOT NULL,
  `Created Date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Client ID`),
  UNIQUE KEY `Unique Email` (`Email`),
  UNIQUE KEY `Unique Username` (`Username`),
  CONSTRAINT `Check Client Type` CHECK (`Client Type` IN ('Individual', 'Business', 'Organization'))
) ENGINE=InnoDB;

CREATE TABLE `Marketing Objectives` (
  `Objective ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Objective Name` VARCHAR(60) NOT NULL,
  PRIMARY KEY (`Objective ID`),
  UNIQUE KEY `Unique Objective Name` (`Objective Name`)
) ENGINE=InnoDB;

CREATE TABLE `Age Groups` (
  `Age Group ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Group Label` VARCHAR(40) NOT NULL,
  `Minimum Age` TINYINT UNSIGNED NOT NULL,
  `Maximum Age` TINYINT UNSIGNED NULL,
  `Group Type` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`Age Group ID`),
  UNIQUE KEY `Unique Age Label` (`Group Label`, `Group Type`),
  UNIQUE KEY `Unique Age Range` (`Minimum Age`, `Maximum Age`, `Group Type`),
  CONSTRAINT `Check Group Type` CHECK (`Group Type` IN ('Source Original', 'Broad')),
  CONSTRAINT `Check Age Order` CHECK (`Maximum Age` IS NULL OR `Minimum Age` <= `Maximum Age`)
) ENGINE=InnoDB;

CREATE TABLE `Content Categories` (
  `Category ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Category Name` VARCHAR(100) NOT NULL,
  `Category Type` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`Category ID`),
  UNIQUE KEY `Unique Category` (`Category Name`, `Category Type`),
  CONSTRAINT `Check Category Type` CHECK (`Category Type` IN ('Online Activity', 'News Source'))
) ENGINE=InnoDB;

CREATE TABLE `Geographic Areas` (
  `Area ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Area Name` VARCHAR(80) NOT NULL,
  `Area Level` VARCHAR(10) NOT NULL,
  PRIMARY KEY (`Area ID`),
  UNIQUE KEY `Unique Area` (`Area Name`, `Area Level`),
  CONSTRAINT `Check Area Level` CHECK (`Area Level` IN ('City', 'Province', 'Country'))
) ENGINE=InnoDB;

CREATE TABLE `Media Channels` (
  `Channel ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Channel Name` VARCHAR(80) NOT NULL,
  `Channel Group` VARCHAR(12) NOT NULL,
  `Description` VARCHAR(250) NULL,
  PRIMARY KEY (`Channel ID`),
  UNIQUE KEY `Unique Channel Name` (`Channel Name`),
  CONSTRAINT `Check Channel Group` CHECK (`Channel Group` IN ('Digital', 'Traditional'))
) ENGINE=InnoDB;

CREATE TABLE `Metric Types` (
  `Metric ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Metric Name` VARCHAR(100) NOT NULL,
  `Definition` TEXT NOT NULL,
  `Unit` VARCHAR(15) NOT NULL,
  PRIMARY KEY (`Metric ID`),
  UNIQUE KEY `Unique Metric Name` (`Metric Name`),
  CONSTRAINT `Check Unit` CHECK (`Unit` IN ('Percent', 'Count', 'Hours', 'Number'))
) ENGINE=InnoDB;

CREATE TABLE `Research Sources` (
  `Source ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Dataset Name` VARCHAR(200) NOT NULL,
  `Table Number` VARCHAR(40) NOT NULL,
  `Publication Date` DATE NULL,
  `Collection Start` DATE NOT NULL,
  `Collection End` DATE NOT NULL,
  `Geography Covered` VARCHAR(120) NOT NULL,
  `Sample Size` INT UNSIGNED NULL,
  `Source URL` VARCHAR(300) NOT NULL,
  `Methodology` TEXT NULL,
  `Limitations` TEXT NULL,
  `Reuse Information` TEXT NULL,
  `Suitability` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`Source ID`),
  UNIQUE KEY `Unique Table Number` (`Table Number`),
  CONSTRAINT `Check Collection Dates` CHECK (`Collection Start` <= `Collection End`),
  CONSTRAINT `Check Suitability` CHECK (`Suitability` IN ('Suitable', 'Suitable with limits', 'Not suitable'))
) ENGINE=InnoDB;

CREATE TABLE `Research Projects` (
  `Project ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Client ID` INT UNSIGNED NOT NULL,
  `Objective ID` INT UNSIGNED NOT NULL,
  `Project Name` VARCHAR(120) NOT NULL,
  `Description` TEXT NOT NULL,
  `Notes` TEXT NULL,
  `Custom Minimum Age` TINYINT UNSIGNED NULL,
  `Custom Maximum Age` TINYINT UNSIGNED NULL,
  `Created Date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Last Updated` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`Project ID`),
  UNIQUE KEY `Unique Project Per Client` (`Client ID`, `Project Name`),
  CONSTRAINT `Project Belongs To Client` FOREIGN KEY (`Client ID`) REFERENCES `Clients` (`Client ID`),
  CONSTRAINT `Project Has Objective` FOREIGN KEY (`Objective ID`) REFERENCES `Marketing Objectives` (`Objective ID`),
  CONSTRAINT `Check Custom Age Range` CHECK (
    (`Custom Minimum Age` IS NULL AND `Custom Maximum Age` IS NULL)
    OR (`Custom Minimum Age` IS NOT NULL AND `Custom Maximum Age` IS NOT NULL
        AND `Custom Minimum Age` <= `Custom Maximum Age`))
) ENGINE=InnoDB;

CREATE TABLE `Project Age Groups` (
  `Project ID` INT UNSIGNED NOT NULL,
  `Age Group ID` INT UNSIGNED NOT NULL,
  `Match Type` VARCHAR(10) NOT NULL,
  `Overlap Years` TINYINT UNSIGNED NULL,
  PRIMARY KEY (`Project ID`, `Age Group ID`),
  CONSTRAINT `Project Age Group Has Project` FOREIGN KEY (`Project ID`) REFERENCES `Research Projects` (`Project ID`) ON DELETE CASCADE,
  CONSTRAINT `Project Age Group Has Age Group` FOREIGN KEY (`Age Group ID`) REFERENCES `Age Groups` (`Age Group ID`),
  CONSTRAINT `Check Match Type` CHECK (`Match Type` IN ('Exact', 'Partial'))
) ENGINE=InnoDB;

CREATE TABLE `Project Interests` (
  `Project ID` INT UNSIGNED NOT NULL,
  `Category ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`Project ID`, `Category ID`),
  CONSTRAINT `Project Interest Has Project` FOREIGN KEY (`Project ID`) REFERENCES `Research Projects` (`Project ID`) ON DELETE CASCADE,
  CONSTRAINT `Project Interest Has Category` FOREIGN KEY (`Category ID`) REFERENCES `Content Categories` (`Category ID`)
) ENGINE=InnoDB;

CREATE TABLE `Age Group Mappings` (
  `Original Age Group ID` INT UNSIGNED NOT NULL,
  `Broad Age Group ID` INT UNSIGNED NOT NULL,
  `Mapping Note` VARCHAR(200) NULL,
  PRIMARY KEY (`Original Age Group ID`, `Broad Age Group ID`),
  CONSTRAINT `Mapping Has Original Group` FOREIGN KEY (`Original Age Group ID`) REFERENCES `Age Groups` (`Age Group ID`),
  CONSTRAINT `Mapping Has Broad Group` FOREIGN KEY (`Broad Age Group ID`) REFERENCES `Age Groups` (`Age Group ID`),
  CONSTRAINT `Check Groups Differ` CHECK (`Original Age Group ID` <> `Broad Age Group ID`)
) ENGINE=InnoDB;

CREATE TABLE `Audience Measurements` (
  `Measurement ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Source ID` INT UNSIGNED NOT NULL,
  `Area ID` INT UNSIGNED NOT NULL,
  `Age Group ID` INT UNSIGNED NOT NULL,
  `Channel ID` INT UNSIGNED NULL,
  `Category ID` INT UNSIGNED NULL,
  `Metric ID` INT UNSIGNED NOT NULL,
  `Value` DECIMAL(12,2) NULL,
  `Availability Status` VARCHAR(15) NOT NULL DEFAULT 'Measured',
  PRIMARY KEY (`Measurement ID`),
  CONSTRAINT `Measurement Has Source` FOREIGN KEY (`Source ID`) REFERENCES `Research Sources` (`Source ID`),
  CONSTRAINT `Measurement Has Area` FOREIGN KEY (`Area ID`) REFERENCES `Geographic Areas` (`Area ID`),
  CONSTRAINT `Measurement Has Age Group` FOREIGN KEY (`Age Group ID`) REFERENCES `Age Groups` (`Age Group ID`),
  CONSTRAINT `Measurement Has Channel` FOREIGN KEY (`Channel ID`) REFERENCES `Media Channels` (`Channel ID`),
  CONSTRAINT `Measurement Has Category` FOREIGN KEY (`Category ID`) REFERENCES `Content Categories` (`Category ID`),
  CONSTRAINT `Measurement Has Metric` FOREIGN KEY (`Metric ID`) REFERENCES `Metric Types` (`Metric ID`),
  CONSTRAINT `Check Channel Or Category` CHECK (`Channel ID` IS NOT NULL OR `Category ID` IS NOT NULL),
  CONSTRAINT `Check Availability Status` CHECK (`Availability Status` IN ('Measured', 'Not available', 'Suppressed')),
  CONSTRAINT `Check Measured Has Value` CHECK (`Availability Status` <> 'Measured' OR `Value` IS NOT NULL)
) ENGINE=InnoDB;

CREATE TABLE `Population Counts` (
  `Area ID` INT UNSIGNED NOT NULL,
  `Age Group ID` INT UNSIGNED NOT NULL,
  `Source ID` INT UNSIGNED NOT NULL,
  `Population` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`Area ID`, `Age Group ID`, `Source ID`),
  CONSTRAINT `Population Has Area` FOREIGN KEY (`Area ID`) REFERENCES `Geographic Areas` (`Area ID`),
  CONSTRAINT `Population Has Age Group` FOREIGN KEY (`Age Group ID`) REFERENCES `Age Groups` (`Age Group ID`),
  CONSTRAINT `Population Has Source` FOREIGN KEY (`Source ID`) REFERENCES `Research Sources` (`Source ID`)
) ENGINE=InnoDB;

CREATE TABLE `Recommendations` (
  `Recommendation ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Project ID` INT UNSIGNED NOT NULL,
  `Channel ID` INT UNSIGNED NOT NULL,
  `Age Match Points` TINYINT UNSIGNED NOT NULL,
  `Interest Match Points` TINYINT UNSIGNED NOT NULL,
  `Geography Points` TINYINT UNSIGNED NOT NULL,
  `Recency Points` TINYINT UNSIGNED NOT NULL,
  `Total Points` SMALLINT UNSIGNED GENERATED ALWAYS AS
    (`Age Match Points` + `Interest Match Points` + `Geography Points` + `Recency Points`) STORED,
  `Rating Label` VARCHAR(10) GENERATED ALWAYS AS
    (CASE WHEN `Total Points` >= 70 THEN 'Strong' WHEN `Total Points` >= 40 THEN 'Moderate' ELSE 'Limited' END) STORED,
  `Explanation` TEXT NOT NULL,
  `Generated Date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Recommendation ID`),
  UNIQUE KEY `Unique Channel Per Project` (`Project ID`, `Channel ID`),
  CONSTRAINT `Recommendation Has Project` FOREIGN KEY (`Project ID`) REFERENCES `Research Projects` (`Project ID`) ON DELETE CASCADE,
  CONSTRAINT `Recommendation Has Channel` FOREIGN KEY (`Channel ID`) REFERENCES `Media Channels` (`Channel ID`),
  CONSTRAINT `Check Age Points` CHECK (`Age Match Points` <= 25),
  CONSTRAINT `Check Interest Points` CHECK (`Interest Match Points` <= 25),
  CONSTRAINT `Check Geography Points` CHECK (`Geography Points` <= 25),
  CONSTRAINT `Check Recency Points` CHECK (`Recency Points` <= 25)
) ENGINE=InnoDB;

CREATE TABLE `Recommendation Evidence` (
  `Recommendation ID` INT UNSIGNED NOT NULL,
  `Measurement ID` INT UNSIGNED NOT NULL,
  `Evidence Note` VARCHAR(300) NULL,
  PRIMARY KEY (`Recommendation ID`, `Measurement ID`),
  CONSTRAINT `Evidence Has Recommendation` FOREIGN KEY (`Recommendation ID`) REFERENCES `Recommendations` (`Recommendation ID`) ON DELETE CASCADE,
  CONSTRAINT `Evidence Has Measurement` FOREIGN KEY (`Measurement ID`) REFERENCES `Audience Measurements` (`Measurement ID`)
) ENGINE=InnoDB;

CREATE TABLE `Data Gaps` (
  `Gap ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Channel ID` INT UNSIGNED NULL,
  `Topic` VARCHAR(120) NOT NULL,
  `Description` TEXT NOT NULL,
  `Effect On Recommendations` TEXT NOT NULL,
  `Recorded Date` DATE NOT NULL,
  PRIMARY KEY (`Gap ID`),
  CONSTRAINT `Gap Affects Channel` FOREIGN KEY (`Channel ID`) REFERENCES `Media Channels` (`Channel ID`)
) ENGINE=InnoDB;

CREATE TABLE `Data Load Log` (
  `Load ID` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `Source ID` INT UNSIGNED NOT NULL,
  `Load Date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Rows Loaded` INT UNSIGNED NOT NULL,
  `Script Name` VARCHAR(120) NOT NULL,
  `Notes` TEXT NULL,
  PRIMARY KEY (`Load ID`),
  CONSTRAINT `Load Has Source` FOREIGN KEY (`Source ID`) REFERENCES `Research Sources` (`Source ID`)
) ENGINE=InnoDB;