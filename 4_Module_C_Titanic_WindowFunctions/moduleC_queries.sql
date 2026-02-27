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