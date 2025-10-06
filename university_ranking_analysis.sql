-- Basic analysis
-- view sample of data
SELECT *
FROM university_rankings
LIMIT 10;

-- count total record (2200)
SELECT COUNT(*) AS total_universities
FROM university_rankings;

-- Total number of unique universities (1024)
SELECT COUNT(DISTINCT institution) AS total_universities
FROM university_rankings;

-- Total number of unique countries (59)
SELECT COUNT(DISTINCT country) AS total_countries
FROM university_rankings;

-- explore range of years (2012-2015)
SELECT MIN(year) AS start_year, MAX(year) AS end_year
FROM university_rankings;

-- how many universities each country has
SELECT country, COUNT(DISTINCT institution) AS universities_per_country
FROM university_rankings
GROUP BY country
ORDER BY universities_per_country DESC;


-- top 10 universities for 2015
SELECT institution, country, year, score
FROM university_rankings
WHERE "year" = 2015
ORDER BY score DESC
LIMIT 10;

-- countries with most universities in dataset
SELECT country, COUNT(*) AS total_universities
FROM university_rankings
GROUP BY country
ORDER BY total_universities DESC
LIMIT 10;

-- yearly highest score (Harvard)
SELECT year, institution, country, MAX(score) AS top_score
FROM university_rankings
GROUP BY year;

-- number of universities per year
SELECT year, COUNT(*) AS university_count
FROM university_rankings
GROUP BY year
ORDER BY year;


-- Which country has the most universities ranked in the world’s top 100 (USA)
SELECT country, COUNT (DISTINCT institution) AS top_100_universities
FROM university_rankings
WHERE world_rank <= 100
GROUP BY country
ORDER BY top_100_universities DESC;

-- Finds the 10 countries with the highest average scores
SELECT country, ROUND(AVG(score), 2) AS avg_country_score
FROM university_rankings
GROUP BY country
ORDER BY avg_country_score DESC
LIMIT 10;

-- find the max score, min, and average score for each country
SELECT 
  country,
  MAX(score) AS max_score,
  MIN(score) AS min_score,
  ROUND(AVG(score),2) AS avg_score
FROM university_rankings
GROUP BY country
ORDER BY max_score DESC;

-- CRUD
-- insert a new university
INSERT INTO university_rankings (
    world_rank, institution, country, year, score
)
VALUES (
    350, 'Duke Tech', 'USA', 2014, 60.5
);

-- check the added row for Duke Tech
SELECT * FROM university_rankings
WHERE institution = 'Duke Tech'


-- How many universities from Japan show up in the global top 200 in 2013
SELECT COUNT(*) AS japan_top200_2013
FROM university_rankings
WHERE country = 'Japan'
  AND world_rank <= 200
  AND year = 2013;

-- increase score for University of Oxford in 2014
UPDATE university_rankings
SET score = score + 1.2
WHERE institution = 'University of Oxford'
  AND year = 2014;

-- check the new score for Oxford
SELECT * FROM university_rankings
WHERE institution = 'University of Oxford'


-- remove universities with a score below 45 in 2015
DELETE FROM university_rankings
WHERE `year` = 2015 AND `score` < 45;




