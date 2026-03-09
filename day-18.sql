-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

With ranked_scores AS 
  (
  SELECT *, 
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date) AS First_Day,
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date DESC) AS Last_Day
  FROM daily_quiz_scores
  )

SELECT subject, quiz_date, score
FROM ranked_scores
WHERE First_Day = 1 OR Last_Day = 1
ORDER BY subject, quiz_date
;
