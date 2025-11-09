-- Day_7_P_1. Find services that have admitted more than 500 patients in total.

SELECT service, sum(patients_admitted) AS Total_Admitted_Patients
FROM services_weekly
GROUP BY service
HAVING sum(patients_admitted)>500 ;