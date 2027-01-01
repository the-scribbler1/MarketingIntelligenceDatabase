USE MarketingIntelligence;

ALTER TABLE `Audience Measurements`
  ADD COLUMN `Reference Year` SMALLINT UNSIGNED NOT NULL AFTER `Metric ID`,
  ADD CONSTRAINT `Check Reference Year` CHECK (`Reference Year` BETWEEN 1990 AND 2100);

ALTER TABLE `Media Channels`
  ADD COLUMN `Can Be Recommended` BOOLEAN NOT NULL DEFAULT TRUE AFTER `Description`;

INSERT INTO `Media Channels` (`Channel Name`, `Channel Group`, `Description`, `Can Be Recommended`) VALUES
  ('Internet in general', 'Digital', 'General personal internet use, used as base evidence for digital channels and never recommended by itself', FALSE);