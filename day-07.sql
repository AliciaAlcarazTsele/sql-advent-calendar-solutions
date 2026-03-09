-- SQL Advent Calendar - Day 7
-- Title: Snowflake Types Count
-- Difficulty: easy
--
-- Question:
-- Frosty wants to know how many unique snowflake types were recorded on the December 24th, 2025 storm. Can you help him?
--
-- Frosty wants to know how many unique snowflake types were recorded on the December 24th, 2025 storm. Can you help him?
--

-- Table Schema:
-- Table: snowfall_log
--   flake_id: INT
--   flake_type: VARCHAR
--   fall_time: TIMESTAMP
--

-- My Solution:

WITH CTE AS
  (
  SELECT flake_type
  FROM snowfall_log
  WHERE DATE_TRUNC('day', fall_time) = DATE '2025-12-24'
  GROUP BY flake_type
  ORDER BY flake_type
  )

SELECT COUNT(*) AS Unique_Num_Snowflakes_Dec24th2025
FROM CTE
