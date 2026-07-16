Select COUNT(*) AS TotalRows
FROM Global_Superstore2
SELECT Top 10 *
FROM Global_Superstore2;
SELECT *
FROM Global_Superstore2;
SELECT Order_ID,
Customer_Name,
Country,
Sales
FROM Global_Superstore2;
SELECT *
FROM Global_Superstore2
WHERE Sales > 1000;
SELECT *
FROM Global_Superstore2
WHERE Country = 'United States';
SELECT *
FROM Global_Superstore2
WHERE Category = 'Furniture';
SELECT Order_ID,
       Customer_Name,
       Sales
FROM Global_SuperStore2
WHERE Sales > 500;
SELECT
    Order_ID,
    Customer_Name,
    Category,
    Sales,
    Profit
FROM Global_SuperStore2
WHERE Profit < 0;
SELECT Top 10
Order_ID,
Customer_Name,
Sales
FROM Global_Superstore2
ORDER BY Sales DESC;
SELECT 
Order_ID,
Order_Date,
Customer_Name,
Sales
FROM Global_Superstore2
ORDER BY Order_Date DESC;
SELECT Customer_Name
FROM Global_SuperStore2
WHERE Customer_Name LIKE 'A%';
SELECT COUNT(*) AS Total_Orders
FROM Global_SuperStore2;
SELECT SUM(Sales) AS TotalSales
FROM Global_SuperStore2;
SELECT AVG(Sales) AS AverageSalesPerOrder
FROM Global_SuperStore2;
SELECT MAX(Sales) AS HighestSales
FROM Global_SuperStore2;
SELECT MIN(Profit) AS LowestProfit
FROM Global_SuperStore2;
SELECT
    Category,
    SUM(Sales) AS TotalSales
FROM Global_SuperStore2
GROUP BY Category;
SELECT Category,
       SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Category;
SELECT Country,
       SUM(Sales) AS TotalSales
FROM Global_SuperStore2
GROUP BY Country
ORDER BY TotalSales DESC;
SELECT
    Country,
    SUM(Sales) AS TotalSales
FROM Global_SuperStore2
GROUP BY Country
HAVING SUM(Sales) > 50000;
SELECT
    Category,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Category
HAVING SUM(Profit) > 100000
ORDER BY TotalProfit DESC;
SELECT TOP 5
    Customer_Name,
    SUM(Sales) AS TotalSales
FROM Global_SuperStore2
GROUP BY Customer_Name
ORDER BY TotalSales DESC;
SELECT Region,
       SUM(Sales) AS TotalSales
FROM Global_SuperStore2
GROUP BY Region
ORDER BY TotalSales DESC;
SELECT TOP 5
    Product_Name,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Product_Name
ORDER BY TotalProfit DESC;
SELECT
    Segment,
    COUNT(*) AS TotalCustomers
FROM Global_SuperStore2
GROUP BY Segment;
SELECT
    Country,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Country
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC;
SELECT Category,
SUM(Sales) AS TotalSales,
SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Category
ORDER BY TotalSales DESC;
SELECT
    YEAR(Order_Date) AS Year,
    SUM(Sales) AS TotalSales
FROM Global_SuperStore2
GROUP BY YEAR(Order_Date)
ORDER BY Year ASC;
SELECT
    YEAR(Order_Date) AS Year,
    DATENAME(MONTH, Order_Date) AS MonthName,
    SUM(Sales) AS TotalSales
FROM Global_SuperStore2
GROUP BY
    YEAR(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY TotalSales DESC;
SELECT TOP 3
    YEAR(Order_Date) AS Year,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY YEAR(Order_Date)
ORDER BY TotalProfit DESC;
SELECT
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    COUNT(*) AS TotalOrders,
    AVG(Sales) AS AverageOrderValue,
    COUNT(DISTINCT Customer_ID) AS TotalCustomers
FROM Global_SuperStore2;
SELECT
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    (SUM(Profit) / SUM(Sales)) * 100 AS ProfitMargin
FROM Global_SuperStore2;
SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    (SUM(Profit) / SUM(Sales)) * 100 AS ProfitMargin
FROM Global_SuperStore2
GROUP BY Category
ORDER BY TotalSales DESC;
SELECT
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    (SUM(Profit) / SUM(Sales)) * 100 AS ProfitMargin
FROM Global_SuperStore2
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC;
SELECT TOP 10
    Customer_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Customer_Name
ORDER BY TotalSales DESC;
SELECT
    Customer_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Customer_Name
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC;
SELECT
    ROUND(Discount, 2) AS Discount,
    COUNT(*) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    AVG(Profit) AS AverageProfit
FROM Global_SuperStore2
GROUP BY ROUND(Discount, 2)
ORDER BY Discount;
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Global_SuperStore2';
SELECT TOP 10
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY TotalSales DESC;
SELECT
    Ship_Mode,
    COUNT(*) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Ship_Mode
ORDER BY TotalSales DESC;
SELECT Region,
SUM(Sales) AS TotalSales,
SUM(Profit) AS TotalProfit,
(SUM(Profit) / SUM(Sales)) * 100 AS ProfitMargin
FROM Global_SuperStore2
GROUP BY Region
ORDER BY ProfitMargin DESC;
SELECT
    Category,
    COUNT(Order_ID) AS TotalOrders,
    SUM(Sales) AS TotalSales,
    SUM(Sales) / COUNT(Order_ID) AS AverageOrderValue
FROM Global_SuperStore2
GROUP BY Category
ORDER BY AverageOrderValue DESC;
SELECT
    Segment,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    (SUM(Profit) / SUM(Sales)) * 100 AS ProfitMargin
FROM Global_SuperStore2
GROUP BY Segment
ORDER BY ProfitMargin DESC;
SELECT
     Product_Name,
     ROUND(SUM(Sales), 2) AS TotalSales,
     Row_Number() OVER (ORDER BY SUM(Sales) DESC) AS SalesRank
FROM Global_SuperStore2
GROUP BY Product_Name;
WITH RankedProducts AS
(
    SELECT
        Category,
        Product_Name,
        ROUND(SUM(Sales), 2) AS TotalSales,
        ROW_NUMBER() OVER (
            PARTITION BY Category
            ORDER BY SUM(Sales) DESC
        ) AS ProductRank
    FROM Global_SuperStore2
    GROUP BY Category, Product_Name
)
SELECT
    Category,
    Product_Name,
    TotalSales
FROM RankedProducts
WHERE ProductRank = 1;
WITH MonthlySales AS
(
    SELECT
        YEAR(Order_Date) AS SalesYear,
        MONTH(Order_Date) AS SalesMonth,
        SUM(Sales) AS TotalSales
    FROM Global_SuperStore2
    GROUP BY
        YEAR(Order_Date),
        MONTH(Order_Date)
)

SELECT
    SalesYear,
    SalesMonth,
    ROUND(TotalSales,2) AS TotalSales,
    ROUND(
        LAG(TotalSales) OVER(
            ORDER BY SalesYear, SalesMonth
        ),
        2
    ) AS PreviousMonthSales
FROM MonthlySales;
WITH MonthlySales AS
(
    SELECT
        YEAR(Order_Date) AS SalesYear,
        MONTH(Order_Date) AS SalesMonth,
        SUM(Sales) AS TotalSales
    FROM Global_SuperStore2
    GROUP BY YEAR(Order_Date), MONTH(Order_Date)
)
SELECT
    SalesYear,
    SalesMonth,
    ROUND(TotalSales,2) AS TotalSales,
    ROUND(
        LAG(TotalSales)
        OVER(ORDER BY SalesYear, SalesMonth),
        2
    ) AS PreviousMonthSales,
    ROUND(
        (
            (TotalSales -
            LAG(TotalSales)
            OVER(ORDER BY SalesYear, SalesMonth))
            *100.0
        )
        /
        LAG(TotalSales)
        OVER(ORDER BY SalesYear, SalesMonth),
        2
    ) AS GrowthPercentage
FROM MonthlySales;
SELECT
    Product_Name,
    SUM(Sales) AS TotalSales,
    RANK() OVER(ORDER BY SUM(Sales) DESC) AS ProductRank
FROM Global_SuperStore2
GROUP BY Product_Name;
WITH ProductSales AS
(
    SELECT
        Product_Name,
        SUM(Sales) AS TotalSales
    FROM Global_SuperStore2
    GROUP BY Product_Name
),

ParetoAnalysis AS
(
    SELECT
        Product_Name,
        ROUND(TotalSales,2) AS TotalSales,

        SUM(TotalSales) OVER
        (
            ORDER BY TotalSales DESC
        ) AS RunningSales,

        SUM(TotalSales) OVER () AS GrandTotalSales
    FROM ProductSales
)

SELECT
    Product_Name,
    TotalSales,
    RunningSales,
    ROUND((RunningSales * 100.0) / GrandTotalSales,2) AS CumulativePercentage
FROM ParetoAnalysis
ORDER BY TotalSales DESC;
SELECT
    Customer_Name,
    ROUND(SUM(Sales),2) AS TotalSales,
    NTILE(4) OVER
    (
        ORDER BY SUM(Sales) DESC
    ) AS CustomerQuartile
FROM Global_SuperStore2
GROUP BY Customer_Name;
SELECT
    Order_Date,
    ROUND(SUM(Sales),2) AS DailySales,
    ROUND(
        SUM(SUM(Sales))
        OVER(ORDER BY Order_Date),
        2
    ) AS RunningTotalSales
FROM Global_SuperStore2
GROUP BY Order_Date
ORDER BY Order_Date;
SELECT *
FROM
(
    SELECT
        Category,
        YEAR(Order_Date) AS SalesYear,
        Sales
    FROM Global_SuperStore2
) AS SourceTable

PIVOT
(
    SUM(Sales)
    FOR SalesYear IN ([2012],[2013],[2014],[2015])
) AS PivotTable
ORDER BY Category;
SELECT TOP 5
    Customer_Name,
    ROUND(SUM(Profit),2) AS TotalProfit
FROM Global_SuperStore2
GROUP BY Customer_Name
ORDER BY TotalProfit DESC;
SELECT TOP 5
    Product_Name,
    ROUND(SUM(Profit),2) AS TotalLoss
FROM Global_SuperStore2
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY TotalLoss ASC;