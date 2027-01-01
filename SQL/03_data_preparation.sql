
/*
=========================================================
AdventureWorks Sales Performance Analysis
03 - Data Preparation
=========================================================

Purpose:
Select the required columns from the source database
tables for further transformation and analysis in Power BI.

Each source table is extracted separately.
Further transformations are performed in Power Query.
*/


-- 1. Sales.SalesOrderHeader

SELECT
    SalesOrderID,
    OrderDate,
    CustomerID,
    SalesPersonID,
    TerritoryID,
    SubTotal,
    OnlineOrderFlag
FROM Sales.SalesOrderHeader;


-- 2. Production.Product

SELECT
    ProductID,
    Name,
    ProductNumber,
    MakeFlag,
    FinishedGoodsFlag,
    Color,
    Size,
    StandardCost,
    ListPrice,
    ProductSubcategoryID
FROM Production.Product;


-- 3. Sales.Customer

SELECT
    CustomerID,
    PersonID,
    StoreID,
    TerritoryID
FROM Sales.Customer;


-- 4. Sales.SalesTerritory

SELECT
    TerritoryID,
    Name,
    CountryRegionCode,
    [Group]
FROM Sales.SalesTerritory;


-- 5. Sales.SalesPerson

SELECT
    BusinessEntityID,
    TerritoryID,
    SalesQuota,
    Bonus,
    CommissionPct,
    SalesYTD,
    SalesLastYear
FROM Sales.SalesPerson;


-- 6. Sales.SpecialOffer

SELECT
    SpecialOfferID,
    Description,
    DiscountPct,
    Type,
    Category,
    StartDate,
    EndDate,
    MinQty,
    MaxQty
FROM Sales.SpecialOffer;


-- 7. Sales.SpecialOfferProduct

SELECT
    SpecialOfferID,
    ProductID
FROM Sales.SpecialOfferProduct;


-- 8. Production.ProductSubcategory

SELECT
    ProductSubcategoryID,
    Name,
    ProductCategoryID
FROM Production.ProductSubcategory;


-- 9. Production.ProductCategory

SELECT
    ProductCategoryID,
    Name
FROM Production.ProductCategory;


-- 10. Person.Person

SELECT
    BusinessEntityID,
    FirstName,
    MiddleName,
    LastName
FROM Person.Person;


-- 11. Sales.Store

SELECT
    BusinessEntityID,
    Name,
    SalesPersonID
FROM Sales.Store;


-- 12. Sales.SalesOrderDetail

SELECT
    SalesOrderID,
    SalesOrderDetailID,
    OrderQty,
    ProductID,
    SpecialOfferID,
    UnitPrice,
    UnitPriceDiscount,
    LineTotal
FROM Sales.SalesOrderDetail;

