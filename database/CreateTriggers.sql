USE MarketingIntelligence;
DELIMITER //

CREATE TRIGGER `Check Mapping Fits` BEFORE INSERT ON `Age Group Mappings`
FOR EACH ROW
BEGIN
  DECLARE originalMin TINYINT UNSIGNED;
  DECLARE originalMax TINYINT UNSIGNED;
  DECLARE broadMin TINYINT UNSIGNED;
  DECLARE broadMax TINYINT UNSIGNED;
  SELECT `Minimum Age`, `Maximum Age` INTO originalMin, originalMax
    FROM `Age Groups` WHERE `Age Group ID` = NEW.`Original Age Group ID`;
  SELECT `Minimum Age`, `Maximum Age` INTO broadMin, broadMax
    FROM `Age Groups` WHERE `Age Group ID` = NEW.`Broad Age Group ID`;
  IF originalMin < broadMin
     OR (broadMax IS NOT NULL AND (originalMax IS NULL OR originalMax > broadMax)) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'The original age group does not fit inside the broad age group';
  END IF;
END//

CREATE TRIGGER `Check Percent On Insert` BEFORE INSERT ON `Audience Measurements`
FOR EACH ROW
BEGIN
  DECLARE metricUnit VARCHAR(15);
  SELECT `Unit` INTO metricUnit FROM `Metric Types` WHERE `Metric ID` = NEW.`Metric ID`;
  IF metricUnit = 'Percent' AND NEW.`Value` IS NOT NULL
     AND (NEW.`Value` < 0 OR NEW.`Value` > 100) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A percent value must be between 0 and 100';
  END IF;
END//

CREATE TRIGGER `Check Percent On Update` BEFORE UPDATE ON `Audience Measurements`
FOR EACH ROW
BEGIN
  DECLARE metricUnit VARCHAR(15);
  SELECT `Unit` INTO metricUnit FROM `Metric Types` WHERE `Metric ID` = NEW.`Metric ID`;
  IF metricUnit = 'Percent' AND NEW.`Value` IS NOT NULL
     AND (NEW.`Value` < 0 OR NEW.`Value` > 100) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A percent value must be between 0 and 100';
  END IF;
END//

DELIMITER ;