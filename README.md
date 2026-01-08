# Obesity Data Analysis Project

This project analyzes obesity patterns across different age groups and genders using real-world health data. The goal is to explore the relationships between BMI, age, gender, and obesity categories, and to generate actionable insights through SQL, Excel, and Power BI dashboards. 
## Business / Analytical Problem

Obesity is a major public health concern worldwide, linked to chronic diseases such as diabetes, cardiovascular conditions, and more. Understanding obesity distribution by age and gender helps healthcare professionals and policymakers design targeted interventions and preventive strategies. This project addresses the analytical problem of identifying high-risk groups and patterns in obesity prevalence.
## Dataset Description

The dataset contains health information including age, gender, height, weight, BMI, and obesity categories. Key columns include:

- `ID` – Unique identifier for each individual  
- `Age` – Age of the individual  
- `Gender` – Male or Female  
- `Height` – Height in meters  
- `Weight` – Weight in kilograms  
- `BMI` – Body Mass Index  
- `Label` – Detailed obesity category (Underweight, Normal Weight, Overweight, Obese Class 1–3)  
- `Simplified_Label` – Simplified obesity classification (Underweight, Normal, Overweight, Obese)  
- `Age_Group` – Age grouping (Children, Youth, Adult, Older Adult)
## Tools & Technologies Used

- **MySQL** – For storing, querying, and analyzing the dataset with SQL  
- **Excel** – Data cleaning, preprocessing, and preliminary analysis  
- **Power BI** – Creating interactive dashboards and visualizations  
- **SQL Queries** – Performing aggregation, filtering, ranking, and percentage calculations  
- **DAX & Power Query** – For advanced calculations and data transformations in Power BI  
- **Git & GitHub** – Version control and portfolio hosting
## Data Cleaning & Preparation

- Removed duplicates and corrected inconsistent entries in Excel  
- Ensured BMI values were calculated correctly (`Weight / Height^2`)  
- Added `Age_Group` column to classify individuals into Children, Youth, Adult, and Older Adult  
- Created `Label` to group obesity categories into 6 major classes: Underweight, Normal, Overweight, Obese 1-3  
- Imported the cleaned dataset into MySQL for further analysis
## SQL Analysis

The analysis was performed in MySQL using queries designed to answer specific business questions.



In this project, I used **MySQL** to explore and analyze the obesity dataset. The goal was to uncover patterns in BMI across different age groups and genders, and to calculate the prevalence of obesity. Using SQL, I performed:

- Data aggregation and grouping  
- Percentage calculations to compare distributions  
- Conditional logic to classify high-risk individuals  

Below is a **key query** that demonstrates the analysis I performed:

### Obesity Percentage by Age Group

```sql
-- Calculates the proportion of obese individuals in each age group
SELECT Age_Group,
       ROUND(100 * SUM(CASE WHEN Simplified_Label = 'Obese' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Obesity_Percentage
FROM obesity_data
GROUP BY Age_Group; 
```

This query shows the percentage of obese individuals in each age group, highlighting which groups are most affected. For example, it clearly identifies adults or older adults as high-risk groups, providing actionable insights for health interventions.

By focusing on this query, I demonstrate the ability to combine aggregation, conditional calculations, and grouping in SQL to generate meaningful, real-world insights.

### Obesity Percentage by Gender

```sql
-- Calculates the percentage of individuals in each obesity category within each gender
SELECT Gender,
       Label,
       COUNT(*) AS Count,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY Gender), 2) AS Percentage
FROM obesity_data
GROUP BY Gender, Label;
```
This query calculates the proportion of individuals in each obesity category for males and females separately. It highlights differences in obesity distribution between genders — for example, you might find that males have a higher percentage of overweight individuals, while females might have a higher percentage of normal weight individuals.

This demonstrates the ability to use window functions, aggregation, and grouping in SQL to generate insightful, comparative analysis that can guide health interventions or further study.

## Excel & Power BI Analysis

In this project, I performed **end-to-end data analysis** using Excel, SQL, and Power BI, turning raw obesity data into actionable insights. Below is an overview of my work in **Excel and Power BI**.

### Excel Analysis

**What I did:**
- Cleaned and prepared the dataset: removed duplicates, standardized columns, and handled missing or inconsistent entries  
- Used **advanced formulas** (`IF`, `IFERROR`, `SUM`, `AVERAGE`, `Getpivot`, conditional logic, and so on) for calculations and error handling  
- Built **Pivot Tables** to summarize BMI across age groups and genders  
- Developed **6 KPIs**:
  1. Total People 
  2. Average BMI overall  
  3. Total overweight individuals  
  4. Total underweight individuals  
  5. Total normal weight individuals  
  6. Total obese individuals  
- Created a **dynamic dashboard** with charts, slicers, and conditional formatting for quick data exploration  
- Leveraged **Power Query and Power Pivot** to automate data cleaning and create calculated columns  
- Used **DAX** for advanced calculations and metrics  


# *Excel Dashboard:*  

![Excel Dashboard](excel/obesity%20dashboard%20Excel.PNG)

**Key Insights:**
- Adults and older adults are most affected by obesity  
- Gender differences in BMI and obesity distribution are visible  
- Interactive dashboards allow quick exploration of trends and high-risk groups  

---

### Power BI Dashboard

**What I did:**
- Connected Power BI directly to MySQL to analyze live data  
- Built interactive **KPIs and cards** for high-level insights: total individuals, obese individuals, average BMI  
- Designed **charts**:
  - Bar charts: obesity by gender  
  - Stacked column charts: obesity by age group and gender  
  - Pie charts: BMI category proportions  
- Implemented **cross-filtering and slicers** so selecting a category updates all visuals dynamically  
- Used **DAX** to create custom measures and calculated columns for precise insights  

# *Power BI Dashboard:*  

![Power BI Dashboard](powerbi/Obesity%20Power%20Bi%20Dashboard.PNG)

**Key Insights:**
- Highlights relationships between age, gender, and obesity clearly  
- Identifies high-risk groups for targeted interventions  
- Enables interactive exploration of the dataset in real time  

---

### Skills Highlighted

- **Excel:** Advanced formulas, Pivot Tables, conditional logic, KPIs  
- **Power Query:** Data cleaning and transformation automation  
- **Power Pivot & DAX:** Calculated columns and dynamic measures  
- **Power BI:** Interactive dashboards, charts, cross-filtering, real-time analysis  
- **SQL Integration:** Connecting Power BI to MySQL for live queries and data modeling  

This demonstrates my ability to **turn raw data into actionable insights**, using multiple tools, while combining **technical expertise with effective visualization and communication**.
