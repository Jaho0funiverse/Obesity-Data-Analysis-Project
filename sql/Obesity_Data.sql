CREATE DATABASE IF NOT EXISTS ObesityDB;
USE ObesityDB;

select * from Obesity_data;

SELECT Label, COUNT(*) AS Count
FROM obesity_data
GROUP BY Label
ORDER BY Count DESC;

SELECT Gender, Label, COUNT(*) AS Count
FROM obesity_data
GROUP BY Gender, Label
ORDER BY Gender, Count DESC;

SELECT Age_Group, ROUND(AVG(BMI), 2) AS Avg_BMI
FROM obesity_data
GROUP BY Age_Group;

SELECT 
    Gender,
    Label,
    COUNT(*) AS Count,
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY Gender), 2) AS Percentage
FROM obesity_data
GROUP BY Gender, Label;



SELECT Age_Group, round(avg(BMI),2) AS Avg_BMI
FROM Obesity_Data
GROUP BY Age_Group
ORDER BY Avg_BMI DESC
LIMIT 3;

SELECT Age_Group, Gender, Simplified_Label, COUNT(*) AS Count
FROM Obesity_Data
GROUP BY Age_Group, Gender, Simplified_Label
ORDER BY Age_Group, Gender;
