# SQL-Sleep-Patterns
### **Sleep Health and Lifestyle Analysis Using SQL**

## **Project Overview**

This project was completed as my final project for my SQL course. The purpose of this project was to explore the relationships between sleep health, occupation, stress, physical activity, demographics, and overall health.

Using the Sleep Health and Lifestyle Dataset from Kaggle, I converted a CSV file into a SQLite database using Python, developed a relational database structure, cleaned the data, and conducted an exploratory data analysis using SQL.

My primary goal was to identify patterns among lifestyle habits, demographic characteristics, and sleep health while demonstrating my ability to independently develop, manage, and analyze a relational database.

## ***Tools and Technologies***

SQL

SQLite

Python

Pandas

SQLite3

DBeaver

Visual Studio Code

Kaggle

GitHub

## **Dataset Overview**

The Sleep Health and Lifestyle Dataset contains 374 individual records and 13 original variables related to sleep, health, lifestyle, and demographic characteristics.

### The original dataset includes:

Person ID

Gender

Age

Occupation

Sleep Duration

Quality of Sleep

Physical Activity Level

Stress Level

BMI Category

Blood Pressure

Heart Rate

Daily Steps

Sleep Disorder

## **Data Preparation and Database Creation**

### Converting a CSV File into a SQLite Database

The original dataset was downloaded from Kaggle as a CSV file. Before beginning my SQL analysis, I used Python to convert the CSV file into a SQLite database.

I used the Pandas library to read the CSV file and the SQLite3 library to create and connect to a new database. I then used the to_sql() function to transfer the original dataset into a SQL table called sleep_health_raw.

import pandas as pd
import sqlite3

#Read the CSV file
df = pd.read_csv(
    "Sleep_health_and_lifestyle_dataset.csv",
    keep_default_na=False
)

#Create and connect to a SQLite database
conn = sqlite3.connect("sleep_health.db")

#Convert the CSV data into a SQL table
df.to_sql(
    "sleep_health_raw",
    conn,
    if_exists="replace",
    index=False
)

#Save changes
conn.commit()

#Close the connection
conn.close()

This process allowed me to transform a flat CSV dataset into a database that could be accessed and analyzed using SQL in DBeaver. I also preserved text values such as None in the Sleep Disorder column to distinguish individuals without sleep disorders from missing values.

## **Relational Database Design**

Rather than conducting my entire analysis using one large table, I decided to restructure the original dataset into five interconnected tables.

I used CREATE TABLE statements to establish the structure of each table and INSERT INTO and SELECT statements to transfer the relevant data from my original table into the newly created tables.

Primary and foreign keys were established to create clear relationships between the tables and allow information to be retrieved through SQL joins.

## **Table Relationships**

Occupations and People: One-to-many relationship. Each occupation can be associated with multiple individuals.

People and Sleep: One-to-one relationship. Each individual can have one corresponding sleep record.

People and Lifestyle: One-to-one relationship. Each individual can have one corresponding lifestyle record.

People and Health: One-to-one relationship. Each individual can have one corresponding health record.

The People table serves as the central table within the relational database. The PersonID column connects individual demographic information to sleep, lifestyle, and health information, while OccupationID connects individuals to their occupations.

Creating multiple tables allowed me to reduce repeated occupation information, organize related variables into logical categories, and practice retrieving information from multiple tables using different types of SQL joins.

## **Data Cleaning**

During the data preparation process, I identified an inconsistency within the BMI Category column. Some individuals were categorized as Normal, while others were categorized as Normal Weight.

I standardized these values into one category to improve consistency and prevent the same BMI classification from being treated as two separate groups in future analyses.

UPDATE Health
SET BMICategory = 'Normal'
WHERE BMICategory = 'Normal Weight';

I also used DISTINCT when populating the Occupations table to prevent duplicate occupation names and established a UNIQUE constraint to maintain data integrity.

## **Research Questions**

The following research questions guided my exploratory data analysis:

Which occupations get the least sleep?

Which occupations have above-average stress levels?

Do individuals with sleep disorders have higher average heart rates?

How does sleep duration vary by age group?

Which occupations rank highest in sleep quality?

Which gender has the highest average stress level, and how does stress vary by gender and occupation?

What is the average amount of physical activity associated with different sleep quality scores?

## **SQL Skills Demonstrated**

Throughout this project, I applied a variety of SQL concepts and techniques, including:

Database and table creation

Relational database design

Primary and foreign keys

Data normalization and organization

Data cleaning using UPDATE statements

INSERT INTO statements

INNER JOIN

LEFT JOIN

RIGHT JOIN

Aggregate functions, including AVG and COUNT

GROUP BY

ORDER BY

HAVING

DISTINCT

CASE statements

Subqueries

Common Table Expressions (CTEs)

Window functions

RANK()

Table and column aliases

ROUND()

## **Data Analysis and Key Findings**

### 1. Occupational Differences in Sleep Duration

Research question: Which occupations get the least sleep?

I used LEFT JOIN statements to connect the Occupations, People, and Sleep tables. I calculated the average sleep duration for each occupation and sorted the results from lowest to highest.

Key finding: Sales representatives had the lowest average sleep duration at approximately 5.9 hours.

This finding was particularly interesting when compared with the occupational stress analysis, which also identified sales representatives as having high stress levels. The combination of shorter sleep duration and elevated stress suggests a potential relationship between occupational stress and sleep health.

### 2. Occupational Stress Levels

Research question: Which occupations have above-average stress levels?

I used INNER JOIN statements, aggregate functions, a subquery, and a HAVING clause to compare each occupation's average stress level with the overall average stress level across the dataset.

The following occupations had above-average stress levels:

Sales representatives

Scientists

Salespersons

Doctors

Software engineers

Nurses

Key finding: Several occupations across healthcare, sales, science, and technology experienced above-average stress levels.

These findings suggest that elevated stress is not limited to one particular industry. Further analysis would be necessary to determine whether factors such as workload, working hours, or occupational responsibilities contribute to these differences.

### 3. Sleep Disorders and Heart Rate

Research question: Do individuals with sleep disorders have higher average heart rates?

I created a Common Table Expression (CTE) and used a CASE statement to categorize individuals according to their sleep disorder status. I then joined the Sleep and Health tables to compare average heart rates.

Key finding: Individuals with sleep disorders had an average heart rate approximately two beats per minute higher than individuals without sleep disorders.

This finding suggests a potential association between sleep disorders and cardiovascular health. However, the difference was relatively small, and additional statistical analysis would be necessary to determine whether it is meaningful.

### 4. Sleep Duration Across Age Groups

Research question: How does sleep duration vary by age group?

I used a CASE statement to categorize individuals into age groups and joined the People and Sleep tables to calculate average sleep duration.

Age Group

Average Sleep Duration

Twenties

6.47 hours

Fifties

7.63 hours

Key finding: Individuals in their twenties had the lowest average sleep duration, while individuals in their fifties had the highest average sleep duration.

Individuals in their fifties averaged approximately 1.16 additional hours of sleep per night, equivalent to approximately 70 minutes.

This was one of the more unexpected findings of my analysis. It suggests that sleep duration may vary considerably across different stages of adulthood. However, differences in occupation, stress, lifestyle, and sample sizes may also contribute to this pattern.

### 5. Occupational Sleep Quality Rankings

Research question: Which occupations rank highest in sleep quality?

I used RIGHT JOIN statements to connect the Sleep, People, and Occupations tables. I then calculated the average sleep quality for each occupation and used the RANK() window function to rank occupations from highest to lowest.

Key finding: Engineers ranked highest in average sleep quality.

This finding demonstrates that sleep health can vary across occupations. It also provides an opportunity to investigate whether occupational differences in stress and lifestyle are associated with differences in sleep quality.

### 6. Gender, Occupation, and Stress

Research question: Which gender has the highest average stress level?

I joined the Lifestyle and People tables to calculate average stress levels by gender. I then expanded the analysis by incorporating the Occupations table to examine stress levels across both gender and occupation.

Gender

Average Stress Level (Rounded)

Male

6

Female

5

The occupational analysis identified the following highest rounded averages within each gender:

Gender

Occupation

Average Stress Level (Rounded)

Male

Sales Representative

8

Female

Scientist

7

Key finding: Males had a higher rounded average stress level than females within this dataset. However, stress levels also varied across occupations.

Examining gender and occupation together provided a more detailed understanding of stress than analyzing gender alone. These results should not be generalized to the broader population without accounting for differences in occupation distribution, group sample sizes, and other contributing factors.

### 7. Physical Activity and Sleep Quality

Research question: What is the average amount of physical activity associated with different sleep quality scores?

I joined the Lifestyle and Sleep tables to calculate average physical activity levels for each sleep quality score.

Sleep Quality Score

Average Physical Activity Level (Rounded)

4 — Lowest recorded quality

31

9 — Highest recorded quality

56

Key finding: Individuals with the highest recorded sleep quality had a substantially higher average physical activity level than individuals with the lowest recorded sleep quality.

The highest sleep quality group had approximately 81% more physical activity than the lowest sleep quality group, based on the rounded averages.

This finding suggests a positive association between physical activity and sleep quality when comparing the two extremes. However, it does not establish whether the relationship is consistent across every sleep quality score or whether physical activity directly causes improved sleep quality.

## **Overall Trends and Patterns**

After analyzing the results of my SQL queries, I identified several recurring patterns related to sleep health and lifestyle.

### Occupational Stress and Sleep Health

One of the most noticeable patterns was the relationship between occupation, stress, and sleep duration. Sales representatives had the lowest average sleep duration and were also among the occupations with the highest stress levels.

This suggests that occupational characteristics may be important factors when examining differences in sleep health.

### Physical Activity and Sleep Quality

Individuals with higher recorded sleep quality had greater average physical activity when comparing the highest and lowest sleep quality groups. This was one of the most substantial differences observed in the analysis and highlights the potential importance of lifestyle habits in sleep health.

### Demographic Differences

Sleep duration and stress levels varied across demographic groups. Older individuals in their fifties averaged more sleep than individuals in their twenties, while males had a higher rounded average stress level than females.

These findings demonstrate the importance of considering demographic characteristics alongside lifestyle and occupational factors.

### Sleep Disorders and Physical Health

Individuals with sleep disorders experienced slightly higher average heart rates. Although the difference was small, this finding suggests that sleep health may be associated with other aspects of physical health.

### Unexpected Findings

Several findings stood out during my analysis:

Individuals in their fifties averaged approximately 70 minutes more sleep than individuals in their twenties.

Sales representatives had both the lowest average sleep duration and elevated stress levels.

Engineers ranked highest in average sleep quality.

The difference in average physical activity between the highest and lowest sleep quality groups was approximately 81%.

Individuals with sleep disorders had only a small increase in average heart rate compared with individuals without sleep disorders.

These findings helped me recognize the importance of examining multiple variables together rather than evaluating sleep duration or sleep quality independently.

## **Limitations**

Although this project identified several interesting patterns, there are limitations that should be considered when interpreting the results.

The dataset contains only 374 individuals, limiting the ability to generalize findings to larger populations.

Occupations, genders, and age groups may have unequal sample sizes.

Some averages were rounded to whole numbers, which may conceal smaller differences between groups.

The dataset contains one observation per individual, preventing an analysis of changes over time.

Potential contributing factors, such as work schedules, diet, medications, and additional medical conditions, were not included in the analysis.

The analysis is descriptive and does not establish statistical significance or causation.

The original dataset's collection methods and whether the data is synthetic should be verified before applying the findings to real-world populations.

Future analyses could incorporate sample sizes for each comparison, statistical significance testing, correlation analysis, and multivariable analysis to better understand the relationships between these variables.

## **Future Research Opportunities**

Additional research questions that could expand this project include:

How does stress level relate to sleep duration and sleep quality?

Which BMI categories have the highest prevalence of sleep disorders?

How do insomnia and sleep apnea differ in their associations with heart rate, stress, and sleep duration?

Is there a relationship between daily steps and sleep quality?

How does blood pressure vary among individuals with and without sleep disorders?

Do occupational differences in sleep health remain after accounting for age and gender?

These questions could provide a more comprehensive understanding of the relationships between lifestyle behaviors, physical health, and sleep.

## **Conclusion**

This project allowed me to apply my SQL knowledge to an independent data analytics project, beginning with raw data preparation and progressing through database development, data cleaning, exploratory analysis, and interpretation.

By converting a Kaggle CSV file into a SQLite database using Python, I gained experience in data ingestion and database creation. I then developed five interconnected relational tables, established primary and foreign keys, standardized inconsistent data, and used SQL to investigate seven research questions.

The analysis identified several associations between sleep health, occupational stress, physical activity, age, gender, and cardiovascular health. In particular, occupational stress and physical activity emerged as interesting areas for further investigation.

Through this project, I strengthened my understanding of relational database design, SQL programming, data management, analytical problem-solving, and communicating data-driven insights. I also gained experience completing an end-to-end data analysis project, from transforming an original dataset into a relational database to interpreting and presenting meaningful findings.

## **Data Source**

Sleep Health and Lifestyle Dataset — Kaggle

The original dataset was obtained from Kaggle and used for educational and exploratory data analysis purposes.

### Author

Ellie Frodsham

SQL Final Project | Data Analytics Portfolio
