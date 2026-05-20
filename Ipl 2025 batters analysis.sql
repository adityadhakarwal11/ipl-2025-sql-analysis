-- query 1

use temp;

-- query 2 

DESCRIBE ipl2025batters;

-- query 3
select count(*)
as total_rows 
from ipl2025batters;

-- query 4

SELECT COUNT(*)                          
AS total_columns                         
FROM INFORMATION_SCHEMA.COLUMNS          
WHERE TABLE_NAME = 'ipl2025batters'    
AND TABLE_SCHEMA = 'temp';         


-- query 5
SELECT * FROM ipl2025batters 
LIMIT 10;

-- query 6, to check null values
SELECT
  COUNT(*) AS total_rows,
  SUM(CASE WHEN Player_Name IS NULL THEN 1 ELSE 0 END) AS null_names,
  SUM(CASE WHEN Team IS NULL THEN 1 ELSE 0 END) AS null_teams,
  SUM(CASE WHEN Runs IS NULL THEN 1 ELSE 0 END) AS null_runs,
  SUM(CASE WHEN AVG IS NULL THEN 1 ELSE 0 END) AS null_avg,
  SUM(CASE WHEN SR IS NULL THEN 1 ELSE 0 END) AS null_sr,
  SUM(CASE WHEN Matches IS NULL THEN 1 ELSE 0 END) AS null_matches
FROM ipl2025batters;


-- query 7, to get null values
SELECT Player_Name, Team, Runs, AVG
FROM ipl2025batters
WHERE AVG IS NULL;
      
-- query 8 
SELECT 
  count(*) AS total_players,
  ROUND(MIN(Runs), 2) AS min_runs,
  ROUND(MAX(Runs), 2) AS max_runs,
  ROUND(AVG(Runs), 2) AS avg_runs,
  ROUND(MIN(SR), 2) AS min_sr,
  ROUND(MAX(SR), 2) AS max_sr,
  ROUND(AVG(SR), 2) AS avg_sr,
  ROUND(MIN(AVG), 2) AS min_avg,
  ROUND(MAX(AVG), 2) AS max_avg,
  ROUND(AVG(AVG), 2) AS mean_avg,
  SUM(Runs) AS total_runs_all,
  SUM(Sixes) AS total_sixes_all,
  SUM(Fours) AS total_fours_all
FROM ipl2025batters;


-- query 9
SELECT
  CASE
    WHEN Runs >= 700 THEN '700+'
    WHEN Runs >= 600 THEN '600-699'
    WHEN Runs >= 500 THEN '500-599'
    WHEN Runs >= 400 THEN '400-499'
    WHEN Runs >= 300 THEN '300-399'
    WHEN Runs >= 200 THEN '200-299'
    WHEN Runs >= 100 THEN '100-199'
    ELSE 'Under 100'
  END AS runs_range,
  COUNT(*) AS num_players
FROM ipl2025batters
GROUP BY runs_range
ORDER BY MIN(Runs) DESC; 


-- query 10 
SELECT
  CASE
    WHEN SR >= 180 THEN '180+'
    WHEN SR >= 160 THEN '160-179'
    WHEN SR >= 140 THEN '140-159'
    WHEN SR >= 120 THEN '120-139'
    WHEN SR >= 100 THEN '100-119'
    ELSE 'Under 100'
  END AS sr_range,
  COUNT(*) AS num_players
FROM ipl2025batters
GROUP BY sr_range
ORDER BY MIN(SR) DESC;

describe ipl2025batters;

SELECT 
  CASE
    WHEN SR >= 180 THEN '180+'
    WHEN SR >= 160 THEN '160-179'
    WHEN SR >= 140 THEN '140-159'
    WHEN SR >= 120 THEN '120-139'
    WHEN SR >= 100 THEN '100-119'
    ELSE 'Under 100'
  END AS sr_range,
  COUNT(*) AS num_players
FROM ipl2025batters
GROUP BY sr_range
ORDER BY MIN(SR) DESC;

-- query 11
SELECT Player_Name, COUNT(*) AS count
FROM ipl2025batters
GROUP BY Player_Name
HAVING COUNT(*) > 1;

-- query 12 
SELECT Matches, COUNT(*) AS players
FROM ipl2025batters
GROUP BY Matches
ORDER BY Matches DESC;

-- query 13
SELECT
  CASE
    WHEN Matches >= 15 THEN '15+ matches'
    WHEN Matches >= 10 THEN '10-14 matches'
    WHEN Matches >= 5  THEN '5-9 matches'
    ELSE 'Under 5'
  END 
  
  AS matches_group,
  COUNT(*) AS players,
  ROUND(AVG(Runs), 2) AS avg_runs
FROM ipl2025batters
GROUP BY matches_group
ORDER BY avg_runs DESC;

-- query 14 
SELECT
  CASE
    WHEN SR > 150 THEN 'High SR 150 plus'
    ELSE 'Normal SR under 150'
  END 
  AS sr_group,
  COUNT(*) AS playersipl,
  ROUND(AVG(Runs), 2) AS avg_runs,
  ROUND(AVG(AVG), 2) AS avg_batting_avg
FROM ipl2025batters
GROUP BY sr_group;



-- query 15
SELECT
  Team,
  count(*) AS players,
  SUM(Runs) AS total_runs,
  ROUND(AVG(Runs), 2) AS avg_runs,
  MAX(Runs) AS top_score,
  MIN(Runs) AS lowest_score,
  SUM(`6s`) AS total_sixes,
  SUM(`4s`) AS total_fours,
  ROUND(AVG(SR), 2) AS avg_sr,
  ROUND(AVG(AVG), 2) AS avg_batting_avg
FROM ipl2025batters
GROUP BY Team
ORDER BY total_runs DESC;