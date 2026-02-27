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