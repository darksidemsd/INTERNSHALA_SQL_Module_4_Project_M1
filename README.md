Advanced SQL Analytics & Relational Data Modeling
Module 4 – Enterprise-Level SQL Implementation

Author: Sumit Dey Sarkar
Database: MySQL 8.0
Project Type: Advanced Relational Query Optimization & Analytical SQL Engineering

📌 Project Overview

This project demonstrates advanced SQL capabilities using structured relational datasets to perform:

Multi-table relational joins

Set-based operations

Nested and correlated subqueries

Analytical window functions

Partition-based ranking & sequential analysis

The implementation is fully executed using MySQL 8.0, leveraging its optimized query engine and window function support.

The project is divided into three analytical domains:

Music Database – Relational Join Optimization

Titanic Dataset – Subquery-Based Analytical Filtering

Titanic Dataset – Advanced Window Function Analytics

🏗 Database Architecture
Database Name
module4_project
Tables Designed
1️⃣ track
Column	Type	Description
TrackId	INT (PK)	Unique track identifier
Name	VARCHAR	Track name
AlbumId	INT	Album reference
MediaTypeId	INT	Media classification
GenreId	INT	Foreign key to genre
Composer	VARCHAR	Composer details
Milliseconds	INT	Track duration
Bytes	INT	File size
UnitPrice	DECIMAL	Pricing
2️⃣ genre
Column	Type
GenreId	INT (PK)
Name	VARCHAR
3️⃣ titanic
Column	Type
PassengerId	INT (PK)
Survived	INT
Pclass	INT
Name	VARCHAR
Sex	VARCHAR
Age	DECIMAL
SibSp	INT
Parch	INT
Ticket	VARCHAR
Fare	DECIMAL
Cabin	VARCHAR
Embarked	VARCHAR

Relational mapping between track and genre is established via GenreId.

🔎 Case A – Music Database Optimization
Concepts Implemented

INNER JOIN

LEFT JOIN

RIGHT JOIN

CROSS JOIN

UNION

UNION ALL

GROUP BY with aggregation

NULL filtering

Cartesian product exploration

Analytical Objectives

✔ Identify valid track-genre relationships
✔ Detect orphan records
✔ Count tracks per genre (including zero-track genres)
✔ Perform conditional set combinations
✔ Explore full pairing matrices

Key Optimization Insight

Aggregation via indexed primary keys

Efficient join filtering

Use of set operators to control duplication semantics

Zero-loss relational integrity validation

📊 Case B – Titanic Subquery Analytics
Subquery Techniques Used

Scalar subqueries

Correlated subqueries

Aggregation within subqueries

Nested filtering logic

Dynamic comparison operations

Analytical Problems Solved

Passengers paying above-average fare

Class-level fare comparison

Town-based demographic analysis

Survival rate segmentation

Top N fare ranking via ORDER BY + LIMIT

Class-based conditional analytics

Technical Depth

Nested SELECT used inside WHERE clause

Dynamic class-level aggregation comparison

Subqueries reducing need for temporary tables

Execution plan optimized under MySQL 8.0 engine

🧠 Case C – Window Function Engineering
Window Functions Implemented
Function	Purpose
LEAD()	Forward row comparison
LAG()	Backward row comparison
RANK()	Ranked ordering with gaps
DENSE_RANK()	Continuous ranking
ROW_NUMBER()	Sequential numbering
Partitioning Strategy
PARTITION BY Pclass
PARTITION BY Embarked
Ordering Strategy
ORDER BY Fare DESC
ORDER BY Age DESC
ORDER BY PassengerId
Advanced Insights

Row-level granularity preserved

Eliminated need for self-joins

Comparative analytics without collapsing dataset

Class-wise ranking and segmentation modeling

Sequential demographic tracking

📈 Performance & Optimization Considerations

Primary Key indexing for fast lookups

Reduced redundant joins via window functions

Efficient GROUP BY execution

MySQL 8.0 optimized execution planner

Declarative analytics without procedural overhead

📂 Project Structure
SQL_Module_4_Project/
│
├── 1_Database_Setup/
├── 2_Module_A_Music_Joins/
├── 3_Module_B_Titanic_Subqueries/
├── 4_Module_C_Titanic_WindowFunctions/
├── datasets/
├── query_outputs.txt
├── Project_Report_Module_4.sql_data_analytics.txt
└── README.md
📊 Business & Analytical Insights
Music Dataset

Genre distribution gaps

Premium track identification

Long-duration track segmentation

Genre-track relational completeness audit

Titanic Dataset

Fare-based economic stratification

Survival rate modeling by class

Demographic ranking analytics

Town-based population concentration

Sequential passenger behavior analysis

🎯 Skills Demonstrated

Advanced SQL Engineering

Relational Database Design

Analytical Query Optimization

Window Function Modeling

Data Segmentation & Ranking

Enterprise-Level SQL Structuring

Production-Ready Documentation

✅ Project Status

✔ Database designed
✔ Queries validated
✔ Outputs exported as CSV
✔ Structured documentation complete
✔ Submission-ready
✔ Portfolio-ready

🚀 Technical Stack

MySQL 8.0

MySQL Workbench

Structured CSV datasets

Relational Database Architecture

📌 Author

Sumit Dey Sarkar
Advanced SQL & Data Analytics Practitioner
