
USE sales_dashboard;

CREATE OR REPLACE VIEW vw_Product_Performance AS

SELECT
    p.ProductKey,
    p.ProductName,
    p.Category,
    p.SubCategory,
    p.Color,
    p.Size,

    p.StandardCost,
    p.ListPrice,

    d.Year,
    d.Month,
    d.MonthName,

    COUNT(f.SalesKey) AS Total_Transactions,

    COUNT(DISTINCT f.CustomerKey)
        AS Unique_Customers,

    SUM(f.Quantity) AS Total_Quantity_Sold,

    ROUND(SUM(f.SalesAmount), 2)
        AS Total_Revenue,

    ROUND(SUM(f.TotalCost), 2)
        AS Total_Cost,

    ROUND(SUM(f.Profit), 2)
        AS Total_Profit,

    ROUND(AVG(f.Discount) * 100, 2)
        AS Average_Discount_Percentage,

    ROUND(AVG(f.UnitPrice), 2)
        AS Average_Selling_Price,

    ROUND(
        SUM(f.Profit) /
        NULLIF(SUM(f.SalesAmount), 0) * 100,
        2
    ) AS Profit_Margin

FROM FactSales f

JOIN DimProduct p
    ON f.ProductKey = p.ProductKey

JOIN DimDate d
    ON f.OrderDateKey = d.DateKey

GROUP BY
    p.ProductKey,
    p.ProductName,
    p.Category,
    p.SubCategory,
    p.Color,
    p.Size,
    p.StandardCost,
    p.ListPrice,
    d.Year,
    d.Month,
    d.MonthName;
    
    
  SELECT
    ProductName,
    SUM(Total_Revenue) AS Revenue
FROM vw_Product_Performance
GROUP BY ProductName
ORDER BY Revenue DESC
LIMIT 10;  
    
    
    
    
    
    
    SELECT *
FROM vw_Product_Performance
LIMIT 10;
