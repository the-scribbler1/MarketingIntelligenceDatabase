USE MarketingIntelligence;

INSERT INTO `Marketing Objectives` (`Objective Name`) VALUES
  ('Brand awareness'),
  ('Event attendance'),
  ('Website traffic'),
  ('Engagement and lead generation');

INSERT INTO `Geographic Areas` (`Area Name`, `Area Level`) VALUES
  ('Sault Ste. Marie', 'City'),
  ('Ontario', 'Province'),
  ('Canada', 'Country');

INSERT INTO `Media Channels` (`Channel Name`, `Channel Group`, `Description`) VALUES
  ('Social media', 'Digital', 'Social media in general, not any single platform'),
  ('Online news', 'Digital', 'News and information read or watched online'),
  ('Video streaming', 'Digital', 'Video streaming services'),
  ('Search and websites', 'Digital', 'Internet search and websites'),
  ('Television', 'Traditional', 'Television news and programming'),
  ('Radio', 'Traditional', 'Radio news and programming'),
  ('Newspapers', 'Traditional', 'Newspapers, print or online as reported by the source'),
  ('Magazines', 'Traditional', 'Magazines, print or online as reported by the source');

INSERT INTO `Metric Types` (`Metric Name`, `Definition`, `Unit`) VALUES
  ('Percent of the population', 'Share of all people in the age group and area who reported the behaviour', 'Percent'),
  ('Percent of internet users', 'Share of internet users in the age group and area who reported the behaviour', 'Percent'),
  ('Population count', 'Number of people counted in the area and age group', 'Count');

INSERT INTO `Age Groups` (`Group Label`, `Minimum Age`, `Maximum Age`, `Group Type`) VALUES
  ('15 to 34', 15, 34, 'Broad'),
  ('35 to 54', 35, 54, 'Broad'),
  ('55 plus', 55, NULL, 'Broad');

INSERT INTO `Data Gaps` (`Channel ID`, `Topic`, `Description`, `Effect On Recommendations`, `Recorded Date`) VALUES
  (NULL, 'Platform level statistics', 'Statistics Canada does not publish usage for individual platforms such as TikTok, Instagram, or Facebook.', 'Social media is recommended as a general channel only.', '2026-12-31'),
  (NULL, 'Outdoor advertising', 'No usable Statistics Canada data was found for billboards or outdoor advertising.', 'These channels are not offered as recommendations.', '2026-12-31'),
  (NULL, 'Local media habits', 'No media habit data exists for Sault Ste. Marie. Only Census population by age is local.', 'Evidence is shown at the Ontario or Canada level and labelled as such.', '2026-12-31'),
  (NULL, 'Canada level tables', 'Most online activity and media tables report Canada only.', 'Geography points are lower when evidence is not Ontario.', '2026-12-31'),
  ((SELECT `Channel ID` FROM `Media Channels` WHERE `Channel Name` = 'Social media'), 'Age of social media figures', 'The regular social media use by age figures are from 2018.', 'Recency points are reduced for these figures.', '2026-12-31');
  
  