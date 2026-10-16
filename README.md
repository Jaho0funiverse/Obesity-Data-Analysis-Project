# Obesity Data Analysis Project

### Exploring BMI, Obesity Patterns, Age Groups & Gender

## 📌 Project Overview

This project analyzes BMI and obesity patterns across different age groups and genders using a health dataset of 108 individuals.

The goal was to clean and transform the raw data, analyze obesity patterns using SQL, and communicate key findings through Excel and Power BI dashboards.

---

## 🎯 Analytical Questions

- How is the population distributed across BMI categories?
- Which age groups have the highest average BMI?
- What percentage of individuals are classified as obese?
- How does obesity distribution differ between males and females?
- How does BMI vary across age groups and weight categories?

---

## 🗂️ Data Preparation

The original dataset contained the following fields:

- ID
- Age
- Gender
- Height
- Weight
- BMI
- Label

During the analysis, inconsistencies were identified in the original BMI values. BMI was therefore recalculated using Height and Weight:

**BMI = Weight / Height²**

Additional fields were then created to support the analysis:

- **Simplified_Label** – grouped Obese Class 1, Obese Class 2, and Obese Class 3 into a single **Obese** category.
- **Age_Group** – categorized individuals into **Children, Youth, Adult, and Older Adult** groups.

The transformed dataset was then used for SQL analysis and dashboard development.

---

## 🛠️ Tools & Techniques

| Tool | Purpose |
|---|---|
| **Excel** | Data cleaning, conditional logic, Pivot Tables, KPIs and dashboard development |
| **SQL / MySQL** | Data aggregation, grouping and obesity analysis |
| **Power Query** | Data transformation and preparation |
| **Power BI** | Interactive dashboards and data visualization |
| **DAX** | Calculated metrics and analysis |

---

## 💻 SQL Analysis

SQL was used to analyze obesity patterns after the data preparation stage.

The analysis included:

- Calculating obesity percentage by age group
- Examining obesity classifications by gender
- Comparing category distributions across groups

### Example Query

```sql
SELECT 
    Age_Group,
    ROUND(
        100 * SUM(
            CASE 
                WHEN Simplified_Label = 'Obese' THEN 1 
                ELSE 0 
            END
        ) / COUNT(*), 
        2
    ) AS Obesity_Percentage
FROM obesity_data
GROUP BY Age_Group;
```

This query calculates the percentage of individuals classified as obese within each age group.

---

## 📊 Executive Summary

The analysis covered **108 individuals** and found:

- **13 individuals (12.04%)** were classified as obese.
- The overall average BMI was **22.12**.
- **Underweight** was the largest BMI category at **37%**.
- **Normal Weight** accounted for **33%**.
- **Overweight** accounted for **18%**.
- **Obese** accounted for approximately **12%**.
- **Older Adults** had the highest average BMI at **26.4**, followed by **Adults at 24.0**.

### Power BI Dashboard

![Power BI Obesity Dashboard](powerbi/Obesity%20Power%20Bi%20Dashboard.PNG)

### Excel Dashboard

![Excel Obesity Dashboard](excel/obesity%20dashboard%20Excel.PNG)

---

## 🔎 Key Insights

### 1. BMI Distribution Is Spread Across Multiple Categories

Underweight was the largest category at **37%**, followed by Normal Weight at **33%**, while Overweight and Obese accounted for **18%** and **12%**, respectively. This shows that the dataset contains a broad distribution of BMI classifications rather than being concentrated around obesity alone, making it important to consider the full BMI distribution when assessing the population represented in the data.

### 2. Older Adults Recorded the Highest Average BMI

**Older Adults** had the highest average BMI at **26.4**, followed by **Adults at 24.0**, while the younger age groups recorded lower average BMI values. This pattern makes age an important dimension for understanding how BMI varies across the dataset and highlights the Adult and Older Adult groups for further analysis.

### 3. Obesity Was More Concentrated Among Older Age Groups

Of the **108 individuals analyzed, 13 (12.04%)** were classified as obese. The highest obesity percentages were observed among **Adults and Older Adults**, indicating that obesity was not evenly distributed across the age groups. This suggests that age-based segmentation can provide additional context when examining obesity patterns within the dataset.

### 4. Gender Reveals Additional Differences in BMI Distribution

The analysis shows differences in BMI-category distribution between **males and females**. Examining gender alongside age and BMI classification provides a more detailed view of how obesity and weight categories are distributed, rather than relying solely on the overall population figures.

---
## 💡 Recommendations

Based on the patterns observed in the dataset:

- **For Healthcare Professionals:** Give closer analytical attention to Adults and Older Adults, who recorded higher BMI and obesity percentages in the dataset. Further assessment could help identify individuals or groups that may benefit from appropriate health and lifestyle interventions.

- **For Public Health Professionals:** Use age and gender segmentation when designing health-awareness initiatives, rather than treating the population as a single group. The differences observed across these categories can help inform more targeted approaches.

- **For Health Researchers:** Expand the analysis by incorporating additional variables such as physical activity, dietary habits, and relevant health indicators. This would provide more context for understanding factors associated with BMI and obesity.

- **For Data Analysts & Decision-Makers:** Validate these patterns using a larger and more representative dataset before using the findings to support broader health or policy decisions, as this analysis covers only 108 individuals.

> **Note:** These recommendations are based on patterns observed within this dataset and should not be interpreted as medical advice or population-level conclusions.
---

## 🚀 Skills Demonstrated

**SQL | MySQL | Excel | Power BI | Power Query | DAX | Data Cleaning | Data Transformation | KPI Analysis | Data Visualization | Exploratory Data Analysis | Insight Communication**
