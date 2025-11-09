-- Day_7_Challenge_Question: Identify services that refused more than 100 patients in total and 
-- had an average patient satisfaction below 80. Show service name, total refused, and average satisfaction.

SELECT service, sum(patients_refused) AS Total_Refused, round(avg(patient_satisfaction),2) AS Avg_Satisfaction
FROM services_weekly
GROUP BY service
HAVING sum(patients_refused)>100 AND round(avg(patient_satisfaction),2)<80 ;