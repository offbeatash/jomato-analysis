CREATE PROCEDURE GetRestaurantsWithTableBooking
AS
BEGIN
    SELECT RestaurantName, RestaurantType, CuisinesType
    FROM Jomato
    WHERE TableBooking = 'Yes';
END;
GO

-- Task 2: Create a transaction and update the cuisine type ‘Cafe’ to ‘Cafeteria’. Check the result and rollback it.
BEGIN TRANSACTION;

    UPDATE Jomato
    SET CuisinesType = REPLACE(CuisinesType, 'Cafe', 'Cafeteria')
    WHERE CuisinesType LIKE '%Cafe%';

    SELECT TOP 10 RestaurantName, CuisinesType
    FROM Jomato
    WHERE CuisinesType LIKE '%Cafeteria%';

ROLLBACK TRANSACTION;
GO

-- Task 3: Generate a row number column and find the top 5 areas with the highest rating of restaurants.
WITH AreaRatings AS (
    SELECT 
        Area,
        MAX(Rating) as MaxRating,
        ROW_NUMBER() OVER (ORDER BY MAX(Rating) DESC) as RowNum
    FROM Jomato
    GROUP BY Area
)
SELECT Area, MaxRating
FROM AreaRatings
WHERE RowNum <= 5;
GO

-- Task 4: Use the while loop to display the 1 to 50.
DECLARE @i INT = 1;
WHILE @i <= 50
BEGIN
    PRINT @i;
    SET @i = @i + 1;
END;
GO

-- Task 5: Write a query to Create a Top rating view to store the generated top 5 highest rating of restaurants.
CREATE VIEW TopRatingView AS
SELECT TOP 5 RestaurantName, Rating, Area, CuisinesType
FROM Jomato
ORDER BY Rating DESC;
GO

-- Task 6: Create a trigger that give an message whenever a new record is inserted.
CREATE TRIGGER trg_AfterInsertJomato
ON Jomato
AFTER INSERT
AS
BEGIN
    PRINT 'A new record has been inserted into the Jomato table.';
END;
GO
