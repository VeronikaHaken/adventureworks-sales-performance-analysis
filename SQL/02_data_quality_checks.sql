
/*
=========================================================
AdventureWorks Sales Performance Analysis
02 - Data Quality Checks
=========================================================

Purpose:
Assess data quality, validate data consistency,
and identify potential referential integrity issues.
*/


-- 1. Check for missing StandardCost values

SELECT *
FROM Production.Product
WHERE StandardCost IS NULL;


-- 2. Reconcile SalesOrderHeader SubTotal with aggregated SalesOrderDetail LineTotal

SELECT
    SOH.SalesOrderID,
    SOH.SubTotal AS SubTotal,
    SUM(SOD.LineTotal) AS LineTotal,
    SOH.SubTotal - SUM(SOD.LineTotal) AS Difference
FROM Sales.SalesOrderHeader SOH
INNER JOIN Sales.SalesOrderDetail SOD
    ON SOD.SalesOrderID = SOH.SalesOrderID
GROUP BY
    SOH.SalesOrderID,
    SOH.SubTotal
HAVING ABS(SOH.SubTotal - SUM(SOD.LineTotal)) > 0.00005;


-- 3. Check referential integrity: identify ProductID values without a matching product

SELECT COUNT(*) AS InvalidProductReferences
FROM Sales.SalesOrderDetail SOD
LEFT JOIN Production.Product P
    ON P.ProductID = SOD.ProductID
WHERE P.ProductID IS NULL;


-- 4. Check for duplicate SalesOrderDetailID values

SELECT
    SalesOrderDetailID,
    COUNT(*) AS RecordCount
FROM Sales.SalesOrderDetail
GROUP BY SalesOrderDetailID
HAVING COUNT(*) > 1;


-- 5. Check for OrderQty values less than or equal to zero

SELECT
    SalesOrderID,
    OrderQty
FROM Sales.SalesOrderDetail
WHERE OrderQty <= 0;


-- 6. Check for UnitPrice values less than or equal to zero

SELECT UnitPrice
FROM Sales.SalesOrderDetail
WHERE UnitPrice <= 0;


-- 7. Check for LineTotal values less than or equal to zero

SELECT LineTotal
FROM Sales.SalesOrderDetail
WHERE LineTotal <= 0;


-- 8. Check for invalid discount values (below 0% or above 100%)

SELECT UnitPriceDiscount
FROM Sales.SalesOrderDetail
WHERE UnitPriceDiscount < 0
   OR UnitPriceDiscount > 1;


-- 9. Check for missing ShipDate values

SELECT COUNT(*) AS MissingShipDates
FROM Sales.SalesOrderHeader
WHERE ShipDate IS NULL;


-- 10. Check for missing CustomerID values

SELECT COUNT(*) AS MissingCustomerIDs
FROM Sales.SalesOrderHeader
WHERE CustomerID IS NULL;


-- 11. Check for missing TerritoryID values

SELECT COUNT(*) AS MissingTerritoryIDs
FROM Sales.SalesOrderHeader
WHERE TerritoryID IS NULL;


-- 12. Count products without an assigned subcategory

SELECT COUNT(*) AS ProductsWithoutSubcategory
FROM Production.Product
WHERE ProductSubcategoryID IS NULL;


-- 13. Calculate the total number and percentage of products without an assigned subcategory

SELECT
    COUNT(*) AS TotalProducts,
    COUNT(ProductSubcategoryID) AS ProductsWithSubcategory,
    COUNT(*) - COUNT(ProductSubcategoryID) AS ProductsWithoutSubcategory,
    ROUND(
        (COUNT(*) - COUNT(ProductSubcategoryID)) * 100.0 / COUNT(*),
        2
    ) AS PercentageWithoutSubcategory
FROM Production.Product;


-- 14. Classify products without subcategories by FinishedGoodsFlag

SELECT
    FinishedGoodsFlag,
    COUNT(*) AS ProductCount
FROM Production.Product
WHERE ProductSubcategoryID IS NULL
GROUP BY FinishedGoodsFlag;


-- 15. Check whether products without subcategories appear in sales orders

SELECT COUNT(*) AS SoldProductsWithoutSubcategory
FROM Sales.SalesOrderDetail SOD
INNER JOIN Production.Product P
    ON P.ProductID = SOD.ProductID
WHERE P.ProductSubcategoryID IS NULL;


-- 16. Check StandardCost values for sold finished goods

SELECT
    P.ProductID,
    P.StandardCost
FROM Production.Product P
INNER JOIN Sales.SalesOrderDetail SOD
    ON SOD.ProductID = P.ProductID
WHERE P.StandardCost <= 0
  AND P.FinishedGoodsFlag <> 0;


-- 17. Check ListPrice values for sold finished goods

SELECT
    P.ProductID,
    P.ListPrice
FROM Production.Product P
INNER JOIN Sales.SalesOrderDetail SOD
    ON SOD.ProductID = P.ProductID
WHERE P.ListPrice <= 0
  AND P.FinishedGoodsFlag <> 0;

