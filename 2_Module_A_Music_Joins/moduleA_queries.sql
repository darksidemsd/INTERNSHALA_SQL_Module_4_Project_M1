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