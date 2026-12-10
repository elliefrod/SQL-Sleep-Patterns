--This is For my Final Project
--I needed to turn my Kaggle CSV file into a DB database. I used this code in Python to do so:
--import pandas as pd
--import sqlite3

--# Read the CSV file
--df = pd.read_csv("Sleep_health_and_lifestyle_dataset.csv",
                 keep_default_na=False)

--# Create and connect to a SQLite database
--conn = sqlite3.connect("sleep_health.db")

--# Convert the CSV data into a SQL table
--df.to_sql(
    --"sleep_health_raw",
   -- conn,
    --if_exists="replace",
    --index=False
--)

--# Save changes
--conn.commit()
                 
                 
--I decided to make Multiple Tables with this Sleep Health and Lifestyle Dataset

--My tables will be Occupations, People, Sleep, Lifestyle, and Health


--Creating Table for Occupations
CREATE TABLE Occupations (
    OccupationID INTEGER PRIMARY KEY,
    OccupationName TEXT NOT NULL UNIQUE
);

--Inserting data into Occupations
INSERT INTO Occupations(OccupationName)
SELECT DISTINCT Occupation
FROM sleep_health_raw shr ;

SELECT *
FROM Occupations

--Creating Table for People
CREATE TABLE People (
    PersonID INTEGER PRIMARY KEY,
    Gender TEXT,
    Age INTEGER,
    OccupationID INTEGER,
    FOREIGN KEY (OccupationID)
        REFERENCES Occupations(OccupationID)
);

--Inserting data for People
INSERT INTO People
    (PersonID, Gender, Age, OccupationID)
SELECT
    r."Person ID",
    r.Gender,
    r.Age,
    o.OccupationID
FROM sleep_health_raw r
INNER JOIN Occupations o
    ON r.Occupation = o.OccupationName;

SELECT *
FROM people


--Creating Table for Sleep
CREATE TABLE Sleep (
    PersonID INTEGER PRIMARY KEY,
    SleepDuration REAL,
    QualityOfSleep INTEGER,
    SleepDisorder TEXT,
    FOREIGN KEY (PersonID)
        REFERENCES People(PersonID)
);

--Inserting data for Sleep
INSERT INTO Sleep
SELECT
    "Person ID",
    "Sleep Duration",
    "Quality of Sleep",
    "Sleep Disorder"
FROM sleep_health_raw;

SELECT *
FROM Sleep


--Creating Table for Lifestyle
CREATE TABLE Lifestyle (
    PersonID INTEGER PRIMARY KEY,
    PhysicalActivityLevel INTEGER,
    StressLevel INTEGER,
    DailySteps INTEGER,
    FOREIGN KEY (PersonID)
        REFERENCES People(PersonID)
);


--Inserting data
INSERT INTO Lifestyle
SELECT
    "Person ID",
    "Physical Activity Level",
    "Stress Level",
    "Daily Steps"
FROM sleep_health_raw;


SELECT *
FROM Lifestyle l 

--Creating Table for Health
CREATE TABLE Health (
    PersonID INTEGER PRIMARY KEY,
    BMICategory TEXT,
    BloodPressure TEXT,
    HeartRate INTEGER,
    FOREIGN KEY (PersonID)
        REFERENCES People(PersonID)
);

--Inserting data
INSERT INTO Health
SELECT
    "Person ID",
    "BMI Category",
    "Blood Pressure",
    "Heart Rate"
FROM sleep_health_raw;


SELECT *
FROM Health

-- looks like there is normal and normal weight so I need ot clean the BMI category

UPDATE Health
SET BMICategory = 'Normal'
WHERE BMICategory = 'Normal Weight';

--I believe all worked

--//WRITE SQL QUERIES//--

--My Research Questions:

--Which occupations get the least sleep?
--Which occupations have above-average stress levels?
--Do individuals with sleep disorders have higher average heart rates?
--How does sleep duration vary by age group?
--Which occupations rank highest in sleep quality?
--Which Gender has the highest stress level?
--What is the Average amount of physical activity per sleep quality?



--What is the Average amount of physical activity per sleep quality?
--What is the avg activity for the lowest quality of sleep and highest

SELECT 
	ROUND(AVG(l.PhysicalActivityLevel),0) AS avg_activity,
	s.QualityOfSleep,
	s.SleepDuration 
FROM Lifestyle l 
INNER JOIN Sleep s 
	ON l.PersonID = s.PersonID
GROUP BY s.QualityOfSleep
ORDER BY s.QualityOfSleep DESC;

--Those who had a 9 in quality of sleep had an avg activity level of 56
--Those who had a 4 in quality of sleep had a 31 in avg activity.


--Which Gender has the highest stress level?

SELECT 
	ROUND(AVG(l.StressLevel ),0) AS avg_stress_level,
	p.Gender  
FROM Lifestyle l 
INNER JOIN People p  
	ON l.PersonID = p.PersonID
GROUP BY p.Gender;

--Male has an avg stress level of 6 and Female is a 5

--Want to see it joined on occupation type as well

SELECT 
	ROUND(AVG(l.StressLevel ),0) AS avg_stress_level,
	p.Gender,
	o.OccupationName 
FROM Lifestyle l 
INNER JOIN People p  
	ON l.PersonID = p.PersonID
INNER JOIN Occupations o 
	ON p.OccupationID = o.OccupationID
GROUP BY o.OccupationName,
	p.Gender
ORDER BY avg_stress_level DESC;

--Highest stress level occupation for Males is a Sales Rep at 8 and Highest for Females is a 7 
--as a Scientist



--Which occupations get the least sleep?

SELECT
    o.OccupationName,
    ROUND(AVG(s.SleepDuration), 2) AS avg_sleep
FROM Occupations o
LEFT JOIN People p
    ON o.OccupationID = p.OccupationID
LEFT JOIN Sleep s
    ON p.PersonID = s.PersonID
GROUP BY o.OccupationName
ORDER BY avg_sleep ASC;

--Sales Reps get the least amount of avg sleep at 5.9 hours


--Which occupations rank highest in sleep quality?

SELECT
    o.OccupationName,
    ROUND(AVG(s.QualityOfSleep), 2) AS avg_quality,
    RANK() OVER (
        ORDER BY AVG(s.QualityOfSleep) DESC
    ) AS sleep_rank
FROM Sleep s
RIGHT JOIN People p
    ON s.PersonID = p.PersonID
RIGHT JOIN Occupations o
    ON p.OccupationID = o.OccupationID
GROUP BY o.OccupationName
ORDER BY sleep_rank;

--Engineers have the highest rankings in sleep quality.


--Which occupations have above-average stress levels?

SELECT
    o.OccupationName,
    ROUND(AVG(l.StressLevel), 2) AS avg_stress
FROM Lifestyle l
INNER JOIN People p
    ON l.PersonID = p.PersonID
INNER JOIN Occupations o
    ON p.OccupationID = o.OccupationID
GROUP BY o.OccupationName
HAVING AVG(l.StressLevel) > (
    SELECT AVG(StressLevel)
    FROM Lifestyle
)
ORDER BY avg_stress DESC;
	
--the occupations with above average stress levels are Sales reps, scientists, salespersons, doctors
--doctors, software engineer, and nurses.



--Do individuals with sleep disorders have higher average heart rates?

WITH disorder_groups AS (
    SELECT
        s.PersonID,
        h.HeartRate,
        CASE
            WHEN s.SleepDisorder = 'None' THEN 'No Sleep Disorder'
            WHEN s.SleepDisorder IS NULL THEN 'Unknown'
            ELSE 'Sleep Disorder'
        END AS disorder_status
    FROM Sleep s
    INNER JOIN Health h
        ON s.PersonID = h.PersonID
)
SELECT
    disorder_status,
    COUNT(*) AS total_individuals,
    ROUND(AVG(HeartRate), 2) AS avg_heart_rate
FROM disorder_groups
GROUP BY disorder_status
ORDER BY avg_heart_rate DESC;

--The average heart rate is two beats highers with those who have sleep disorders


--How does sleep duration vary by age group?
SELECT
    ROUND(AVG(s.SleepDuration), 2) AS avg_sleep,
    CASE
        WHEN p.Age < 30 THEN 'Twenties'
        WHEN p.Age >= 30 AND p.Age < 40 THEN 'Thirties'
        WHEN p.Age >= 40 AND p.Age < 50 THEN 'Forties'
        ELSE 'Fifties'
    END AS age_group
FROM Sleep s
INNER JOIN People p
    ON s.PersonID = p.PersonID
GROUP BY age_group;
-- The avg sleep of The twenties is the lowest at 6.47. The fifties has the highest sleep average
--of 7.63 hours. 


--//DATA ANALYSIS//--

--You can read my data analysis on my ReadMe file!!