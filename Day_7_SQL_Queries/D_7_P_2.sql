-- Dat_7_P_2. Show services where average patient satisfaction is below 75.

SELECT service, round(avg(satisfaction),2) AS Avg_Patient_Satisfaction 
FROM patients
GROUP BY service
HAVING avg(satisfaction)<75 ;