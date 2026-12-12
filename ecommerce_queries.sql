-- 1. CREATE & INSERT (CRUD)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    City NVARCHAR(50),
    Amount DECIMAL(10, 2),
    Review NVARCHAR(100)
);

INSERT INTO Orders VALUES
(1, 'Hyderabad', 2400, 'Great quality'),
(2, 'Guntur',    1200, 'Item damaged'),
(3, 'Hyderabad', 3500, 'Excellent product'),
(4, 'Guntur',    1500, 'Good value');

-- UPDATE a row
UPDATE Orders SET Amount = 1250 WHERE OrderID = 2;


-- 2. PATTERN MATCHING (LIKE)
SELECT OrderID, Review,
       CASE 
           WHEN Review LIKE '%damaged%' THEN 'Negative'
           ELSE 'Positive'
       END AS Sentiment
FROM Orders;


-- 3. TEMP TABLE (Save filtered data temporarily)
SELECT City, Amount
INTO #HighValueOrders
FROM Orders
WHERE Amount > 1300;

SELECT * FROM #HighValueOrders;


-- 4. CTE & AGGREGATION (Total & Average per City)
WITH CitySales AS (
    SELECT 
        City,
        COUNT(OrderID) AS TotalOrders,
        SUM(Amount) AS TotalRevenue
    FROM Orders
    GROUP BY City
)
SELECT * 
FROM CitySales
ORDER BY TotalRevenue DESC;
