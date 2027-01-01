/*
=========================================================
AdventureWorks Sales Performance Analysis
01 - Data Exploration
=========================================================

Purpose:
Initial exploration of the AdventureWorks database to
understand the structure and characteristics of the
sales data, customers, and products.
*/


-- 1. Total number of sales orders

SELECT COUNT(*) AS TotalOrders
FROM Sales.SalesOrderHeader;


-- 2. Date range of sales orders

SELECT
    MIN(OrderDate) AS EarliestOrderDate,
    MAX(OrderDate) AS LatestOrderDate
FROM Sales.SalesOrderHeader;


-- 3. Distribution of sales orders by status

SELECT
    Status,
    COUNT(*) AS NumberOfOrders
FROM Sales.SalesOrderHeader
GROUP BY Status
ORDER BY Status;


-- 4. Calculation of Revenue, COGS, and Gross Profit

SELECT
    SUM(SOD.LineTotal) AS Revenue,
    SUM(SOD.OrderQty * P.StandardCost) AS COGS,
    SUM(SOD.LineTotal)
        - SUM(SOD.OrderQty * P.StandardCost) AS GrossProfit
FROM Sales.SalesOrderDetail SOD
INNER JOIN Production.Product P
    ON P.ProductID = SOD.ProductID;


-- 5. Number of customers with PersonID

SELECT COUNT(PersonID) AS IndividualCustomers
FROM Sales.Customer;


-- 6. Number of customers with StoreID

SELECT COUNT(StoreID) AS StoreCustomers
FROM Sales.Customer;


-- 7. Customers with both PersonID and StoreID

SELECT COUNT(*) AS CustomersWithBothIDs
FROM Sales.Customer
WHERE PersonID IS NOT NULL
  AND StoreID IS NOT NULL;


-- 8. Customers without PersonID or StoreID

SELECT COUNT(*) AS CustomersWithoutIDs
FROM Sales.Customer
WHERE PersonID IS NULL
  AND StoreID IS NULL;


-- 9. Product subcategories and their corresponding categories

SELECT
    S.ProductSubcategoryID,
    S.Name AS Subcategory,
    C.ProductCategoryID,
    C.Name AS Category
FROM Production.ProductSubcategory S
INNER JOIN Production.ProductCategory C
    ON C.ProductCategoryID = S.ProductCategoryID
ORDER BY
    C.Name,
    S.Name;


-- 10. Number of distinct products sold

SELECT COUNT(DISTINCT ProductID) AS DistinctProductsSold
FROM Sales.SalesOrderDetail;


-- 11. Number of products that were never sold

SELECT COUNT(*) AS ProductsNeverSold
FROM Production.Product P
LEFT JOIN Sales.SalesOrderDetail SOD
    ON SOD.ProductID = P.ProductID
WHERE SOD.ProductID IS NULL;
