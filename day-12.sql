-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH Ranked_Messages AS(
  SELECT 
    user_name AS Name,  
    DATE_TRUNC('day', sent_at) AS Sent_Day,
    COUNT(message_id) AS Total_Messages,
    RANK() OVER (PARTITION BY DATE_TRUNC('day', sent_at) ORDER BY COUNT(message_id) DESC) AS Message_Day_Rank
  FROM npn_messages m
    JOIN npn_users u
    ON u.user_id = m.sender_id
  GROUP BY user_id, 1, 2
  ORDER BY 2, 3 DESC
  )

SELECT Name AS Name_of_First_Place_User, Sent_Day, Total_Messages
FROM Ranked_Messages
WHERE Message_Day_Rank = 1
ORDER BY sent_day;
