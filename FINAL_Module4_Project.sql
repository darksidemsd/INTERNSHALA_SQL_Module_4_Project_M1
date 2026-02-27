CREATE DATABASE module4_project;
USE module4_project;

CREATE TABLE track (
    TrackId INT PRIMARY KEY,
    Name VARCHAR(255),
    AlbumId INT,
    MediaTypeId INT,
    GenreId INT,
    Composer VARCHAR(255),
    Milliseconds INT,
    Bytes INT,
    UnitPrice DECIMAL(5,2)
);

CREATE TABLE genre (
    GenreId INT PRIMARY KEY,
    Name VARCHAR(120)
);

CREATE TABLE titanic (
    PassengerId INT PRIMARY KEY,
    Survived INT,
    Pclass INT,
    Name VARCHAR(255),
    Sex VARCHAR(20),
    Age DECIMAL(5,2),
    SibSp INT,
    Parch INT,
    Ticket VARCHAR(50),
    Fare DECIMAL(10,2),
    Cabin VARCHAR(50),
    Embarked VARCHAR(10)
);

SELECT COUNT(*) FROM track;
SELECT COUNT(*) FROM genre;
SELECT COUNT(*) FROM titanic;


SELECT t.Name AS TrackName, g.Name AS GenreName
FROM track t
INNER JOIN genre g
ON t.GenreId = g.GenreId;

SELECT t.Name, g.Name
FROM track t
LEFT JOIN genre g
ON t.GenreId = g.GenreId;

SELECT g.Name, t.Name
FROM track t
RIGHT JOIN genre g
ON t.GenreId = g.GenreId;

SELECT t.Name, g.Name
FROM track t
CROSS JOIN genre g;

SELECT Name FROM track
WHERE Milliseconds > 300000
UNION
SELECT Name FROM track
WHERE UnitPrice > 0.99;

SELECT Name FROM track
WHERE Milliseconds > 300000
UNION ALL
SELECT Name FROM track
WHERE UnitPrice > 0.99;

SELECT t.Name
FROM track t
JOIN genre g
ON t.GenreId = g.GenreId
WHERE g.Name = 'Rock';

SELECT g.Name, COUNT(t.TrackId) AS TrackCount
FROM genre g
LEFT JOIN track t
ON g.GenreId = t.GenreId
GROUP BY g.Name;

SELECT g.Name
FROM genre g
LEFT JOIN track t
ON g.GenreId = t.GenreId
WHERE t.TrackId IS NULL;

SELECT g.Name
FROM genre g
LEFT JOIN track t
ON g.GenreId = t.GenreId
WHERE t.TrackId IS NULL;


SELECT *
FROM titanic
WHERE Fare > (SELECT AVG(Fare) FROM titanic);

SELECT *
FROM titanic
WHERE Pclass = (
    SELECT Pclass
    FROM titanic
    WHERE first_name = 'Julia' 
);

SELECT *
FROM titanic
ORDER BY Fare DESC
LIMIT 10;

SELECT *
FROM titanic
WHERE Survived = 1
AND Age < (SELECT AVG(Age) FROM titanic);


SELECT Passenger_No, Pclass,
LEAD(Passenger_No) OVER (PARTITION BY Pclass ORDER BY Passenger_No) AS NextPassenger
FROM titanic;

SELECT Passenger_No, Pclass, Fare,
RANK() OVER (PARTITION BY Pclass ORDER BY Fare DESC) AS FareRank
FROM titanic;

SELECT Passenger_No, Pclass, Age,
DENSE_RANK() OVER (PARTITION BY Pclass ORDER BY Age DESC) AS AgeRank
FROM titanic;

SELECT Passenger_No, Embarked,
ROW_NUMBER() OVER (PARTITION BY Embarked ORDER BY Passenger_No) AS RowNum
FROM titanic;