USE MarketingIntelligence;
START TRANSACTION;

INSERT INTO `Research Sources` (`Dataset Name`, `Table Number`, `Publication Date`, `Collection Start`, `Collection End`, `Geography Covered`, `Sample Size`, `Source URL`, `Methodology`, `Limitations`, `Reuse Information`, `Suitability`) VALUES
('Internet use by province and age group', '22-10-0135-01', '2023-07-20', '2018-01-01', '2022-01-01', 'Canada and the ten provinces', NULL,
 'https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=2210013501',
 'Canadian Internet Use Survey. The target population is all persons 15 years of age and older living in the ten provinces, excluding full time residents of institutions. The indicator is personal Internet use during the past three months from any location, excluding business and school related use. Values are percentages of Canadians.',
 'The survey was redesigned in 2018 and should not be compared with earlier surveys. Age groups are 15 to 24, 25 to 44, 45 to 64, and 65 and over. The table has no data below the province level and measures general Internet use, not any single channel, platform, or activity.',
 'Statistics Canada Open Licence. Source: Statistics Canada, Table 22-10-0135-01, Internet use by province and age group, released July 20, 2023.',
 'Suitable');
SET @SourceID = LAST_INSERT_ID();

INSERT INTO `Age Groups` (`Group Label`, `Minimum Age`, `Maximum Age`, `Group Type`) VALUES
  ('15 to 24 years', 15, 24, 'Source Original'),
  ('25 to 44 years', 25, 44, 'Source Original'),
  ('45 to 64 years', 45, 64, 'Source Original'),
  ('65 years and over', 65, NULL, 'Source Original'),
  ('Total, 15 years and over', 15, NULL, 'Source Original');

SET @Age1524 = (SELECT `Age Group ID` FROM `Age Groups` WHERE `Group Label` = '15 to 24 years' AND `Group Type` = 'Source Original');
SET @Age2544 = (SELECT `Age Group ID` FROM `Age Groups` WHERE `Group Label` = '25 to 44 years' AND `Group Type` = 'Source Original');
SET @Age4564 = (SELECT `Age Group ID` FROM `Age Groups` WHERE `Group Label` = '45 to 64 years' AND `Group Type` = 'Source Original');
SET @Age65 = (SELECT `Age Group ID` FROM `Age Groups` WHERE `Group Label` = '65 years and over' AND `Group Type` = 'Source Original');
SET @AgeTotal = (SELECT `Age Group ID` FROM `Age Groups` WHERE `Group Label` = 'Total, 15 years and over' AND `Group Type` = 'Source Original');
SET @BroadYoung = (SELECT `Age Group ID` FROM `Age Groups` WHERE `Group Label` = '15 to 34' AND `Group Type` = 'Broad');
SET @BroadOlder = (SELECT `Age Group ID` FROM `Age Groups` WHERE `Group Label` = '55 plus' AND `Group Type` = 'Broad');

INSERT INTO `Age Group Mappings` (`Original Age Group ID`, `Broad Age Group ID`, `Mapping Note`) VALUES
  (@Age1524, @BroadYoung, 'Ages 15 to 24 sit fully inside 15 to 34'),
  (@Age65, @BroadOlder, 'Ages 65 and over sit fully inside 55 plus');

SET @CanadaID = (SELECT `Area ID` FROM `Geographic Areas` WHERE `Area Name` = 'Canada' AND `Area Level` = 'Country');
SET @OntarioID = (SELECT `Area ID` FROM `Geographic Areas` WHERE `Area Name` = 'Ontario' AND `Area Level` = 'Province');
SET @ChannelID = (SELECT `Channel ID` FROM `Media Channels` WHERE `Channel Name` = 'Internet in general');
SET @MetricID = (SELECT `Metric ID` FROM `Metric Types` WHERE `Metric Name` = 'Percent of the population');

INSERT INTO `Audience Measurements` (`Source ID`, `Area ID`, `Age Group ID`, `Channel ID`, `Category ID`, `Metric ID`, `Reference Year`, `Value`, `Availability Status`) VALUES
  (@SourceID, @CanadaID, @AgeTotal, @ChannelID, NULL, @MetricID, 2018, 91.3, 'Measured'),
  (@SourceID, @CanadaID, @Age1524, @ChannelID, NULL, @MetricID, 2018, 98.6, 'Measured'),
  (@SourceID, @CanadaID, @Age2544, @ChannelID, NULL, @MetricID, 2018, 98.2, 'Measured'),
  (@SourceID, @CanadaID, @Age4564, @ChannelID, NULL, @MetricID, 2018, 93.9, 'Measured'),
  (@SourceID, @CanadaID, @Age65, @ChannelID, NULL, @MetricID, 2018, 71.2, 'Measured'),
  (@SourceID, @OntarioID, @AgeTotal, @ChannelID, NULL, @MetricID, 2018, 92.2, 'Measured'),
  (@SourceID, @OntarioID, @Age1524, @ChannelID, NULL, @MetricID, 2018, 97.9, 'Measured'),
  (@SourceID, @OntarioID, @Age2544, @ChannelID, NULL, @MetricID, 2018, 98.4, 'Measured'),
  (@SourceID, @OntarioID, @Age4564, @ChannelID, NULL, @MetricID, 2018, 95.2, 'Measured'),
  (@SourceID, @OntarioID, @Age65, @ChannelID, NULL, @MetricID, 2018, 72.8, 'Measured'),
  (@SourceID, @CanadaID, @AgeTotal, @ChannelID, NULL, @MetricID, 2020, 92.3, 'Measured'),
  (@SourceID, @CanadaID, @Age1524, @ChannelID, NULL, @MetricID, 2020, 98.0, 'Measured'),
  (@SourceID, @CanadaID, @Age2544, @ChannelID, NULL, @MetricID, 2020, 98.2, 'Measured'),
  (@SourceID, @CanadaID, @Age4564, @ChannelID, NULL, @MetricID, 2020, 94.2, 'Measured'),
  (@SourceID, @CanadaID, @Age65, @ChannelID, NULL, @MetricID, 2020, 76.3, 'Measured'),
  (@SourceID, @OntarioID, @AgeTotal, @ChannelID, NULL, @MetricID, 2020, 94.1, 'Measured'),
  (@SourceID, @OntarioID, @Age1524, @ChannelID, NULL, @MetricID, 2020, 98.8, 'Measured'),
  (@SourceID, @OntarioID, @Age2544, @ChannelID, NULL, @MetricID, 2020, 98.2, 'Measured'),
  (@SourceID, @OntarioID, @Age4564, @ChannelID, NULL, @MetricID, 2020, 96.1, 'Measured'),
  (@SourceID, @OntarioID, @Age65, @ChannelID, NULL, @MetricID, 2020, 81.0, 'Measured'),
  (@SourceID, @CanadaID, @AgeTotal, @ChannelID, NULL, @MetricID, 2022, 94.5, 'Measured'),
  (@SourceID, @CanadaID, @Age1524, @ChannelID, NULL, @MetricID, 2022, 99.2, 'Measured'),
  (@SourceID, @CanadaID, @Age2544, @ChannelID, NULL, @MetricID, 2022, 99.2, 'Measured'),
  (@SourceID, @CanadaID, @Age4564, @ChannelID, NULL, @MetricID, 2022, 96.4, 'Measured'),
  (@SourceID, @CanadaID, @Age65, @ChannelID, NULL, @MetricID, 2022, 82.6, 'Measured'),
  (@SourceID, @OntarioID, @AgeTotal, @ChannelID, NULL, @MetricID, 2022, 95.5, 'Measured'),
  (@SourceID, @OntarioID, @Age1524, @ChannelID, NULL, @MetricID, 2022, 98.7, 'Measured'),
  (@SourceID, @OntarioID, @Age2544, @ChannelID, NULL, @MetricID, 2022, 99.3, 'Measured'),
  (@SourceID, @OntarioID, @Age4564, @ChannelID, NULL, @MetricID, 2022, 97.3, 'Measured'),
  (@SourceID, @OntarioID, @Age65, @ChannelID, NULL, @MetricID, 2022, 85.4, 'Measured');

SET @RowsLoaded = ROW_COUNT();

INSERT INTO `Data Load Log` (`Source ID`, `Rows Loaded`, `Script Name`, `Notes`) VALUES
  (@SourceID, @RowsLoaded, 'LoadInternetUse.sql', 'Canada and Ontario rows only. Quality grades in the STATUS column are not stored yet.');

COMMIT;
