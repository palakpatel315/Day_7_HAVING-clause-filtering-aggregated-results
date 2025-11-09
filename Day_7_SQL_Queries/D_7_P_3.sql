-- Day_7_P_3. List weeks where total staff presence across all services was less than 50.

SELECT week, sum(present) AS Staff_Presence
 FROM staff_schedule
 GROUP BY week
 HAVING sum(present)<50 ;