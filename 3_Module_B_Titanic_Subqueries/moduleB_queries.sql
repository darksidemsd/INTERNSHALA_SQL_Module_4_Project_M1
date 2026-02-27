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