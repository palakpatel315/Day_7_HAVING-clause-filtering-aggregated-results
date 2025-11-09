# 📘 21 Days SQL Challenge – Day 7  
### **Topic:** Filtering Aggregated Data with HAVING Clause  

---

## 🎯 **Objective**  
The goal for **Day 7** was to understand how to filter grouped data using the `HAVING` clause.  
While `WHERE` filters rows before grouping, `HAVING` filters results *after* aggregates are applied.  

---

## 🧠 **Key Learnings**
- Learned the difference between **WHERE** and **HAVING**:
  - `WHERE` filters **rows**
  - `HAVING` filters **groups**
- Understood that `HAVING` works with **aggregate functions** like `SUM`, `AVG`, and `COUNT`.  
- Practiced using **multiple conditions** with `AND` and `OR` inside `HAVING`.  
- Applied both **WHERE** and **HAVING** together for efficient queries.  
- Reinforced query execution order:  
  **FROM → WHERE → GROUP BY → HAVING → ORDER BY → LIMIT**

---

## 🧩 **Daily Challenge**
**Question:**  
Identify services that refused more than 100 patients in total and had an average patient satisfaction below 80. Show service name, total refused, and average satisfaction.

**Query Used:**
```sql
SELECT service, sum(patients_refused) AS Total_Refused, round(avg(patient_satisfaction),2) AS Avg_Satisfaction
FROM services_weekly
GROUP BY service
HAVING sum(patients_refused)>100 AND round(avg(patient_satisfaction),2)<80 ;
```

## 📸 **SQL Queries**

![Check_SQL Query File](https://github.com/palakpatel315/Day_7_HAVING-clause-filtering-aggregated-results/tree/main/Day_7_SQL_Queries)

---
Thank you [Indian Data Club](https://www.linkedin.com/company/indian-data-club/posts/?feedView=all) for starting this challenge and [DPDzero](https://www.linkedin.com/company/dpdzero/) the title sponsor of this challenge

---

## 👩‍💻 **About Me**
**Palak Patel**  
*Aspiring Data Analyst | Skilled in SQL, Power BI, Excel*  
📍 Passionate about turning data into insights and solving real-world business problems.  

🔗 [Connect with me on LinkedIn](https://www.linkedin.com/in/palak-patel-0711242a0/)

---
    SUM(patients_refused) > 100
    AND AVG(satisfaction) < 80;
