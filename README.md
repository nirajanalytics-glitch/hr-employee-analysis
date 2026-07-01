# HR Employee Analysis — SQL Project

A SQL-based data analysis project using MySQL to analyze HR employee data — covering attrition trends, salary distribution, performance ratings, and experience-based insights.

> **Note:** This project uses a synthetic/sample dataset created for portfolio demonstration purposes only.

## 📊 Overview

This project answers key HR business questions:
- What is the total employee count and gender distribution?
- Which departments have the highest attrition rate?
- How does salary vary across departments and experience levels?
- Which age groups are most likely to leave the company?
- What is the relationship between job satisfaction and performance?
- Which employees are at high attrition risk?

## 🛠️ Tools Used

- **MySQL** – Database creation, table design, and query execution
- **MySQL Workbench** – GUI for writing and running SQL queries
- **Excel/CSV** – Source data export and documentation

## 📁 Files in this Repo

| File | Description |
|---|---|
| `hr_analysis.sql` | Complete SQL file — database setup, table creation, and all 15 analysis queries |
| `data/hr_employees.csv` | Sample HR dataset used for analysis |
| `screenshots/hr-table-overview.png` | Full employee table overview |
| `screenshots/attrition-analysis.png` | Department wise attrition analysis result |
| `screenshots/salary-analysis.png` | Top 5 highest paid employees result |

## 🔑 SQL Queries Covered

| # | Query | Category |
|---|---|---|
| Q1 | Total Employee Count | Basic Analysis |
| Q2 | Department wise Employee Count | Basic Analysis |
| Q3 | Gender Distribution | Basic Analysis |
| Q4 | Highest, Lowest & Average Salary | Salary Analysis |
| Q5 | Department wise Salary Breakdown | Salary Analysis |
| Q6 | Top 5 Highest Paid Employees | Salary Analysis |
| Q7 | Total Attrition Count | Attrition Analysis |
| Q8 | Department wise Attrition Rate | Attrition Analysis |
| Q9 | Age Group wise Attrition | Attrition Analysis |
| Q10 | Performance Rating wise Count | Performance Analysis |
| Q11 | Best Performing Department | Performance Analysis |
| Q12 | Low Performance + High Attrition Risk | Performance Analysis |
| Q13 | Experience Level wise Salary | Experience Analysis |
| Q14 | Work Life Balance wise Attrition | Experience Analysis |
| Q15 | Job Satisfaction wise Performance | Experience Analysis |

## 📈 Key Insights

- **Highest Attrition** found in employees with low job satisfaction and poor work-life balance
- **Finance Department** has the highest average salary
- **Junior employees** (0-2 years experience) show highest attrition rate
- **Performance Rating** directly correlates with job satisfaction levels
- Employees aged **25-30** form the largest workforce segment

## 🚀 How to Use

1. Install **MySQL** and **MySQL Workbench**
2. Open `hr_analysis.sql` in MySQL Workbench
3. Run the full script using **Ctrl + Shift + Enter**
4. Or run queries one by one using **Ctrl + Enter**
5. Refer to `data/hr_employees.csv` for the source dataset

## 📌 About This Project

This is part of my ongoing Data Analytics portfolio, where I'm building hands-on projects in Power BI, SQL, and Excel to strengthen my data analysis skills.

Connect with me on [LinkedIn](https://www.linkedin.com/in/niraj-analytics) for more projects and analytics content.

## 📷 Query Results Preview

<p align="center">
  <img src="screenshots/hr-table-overview.PNG" alt="HR Table Overview" width="800"/>
</p>

<p align="center">
  <img src="screenshots/attrition-analysis.PNG" alt="Attrition Analysis" width="800"/>
</p>

<p align="center">
  <img src="screenshots/salary-analysis.PNG" alt="Salary Analysis" width="800"/>
</p>
