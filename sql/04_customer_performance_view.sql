
USE sales_dashboard;

CREATE OR REPLACE VIEW vw_Customer_Geography AS

SELECT
    c.CustomerKey,
    c.CustomerName,
    c.Gender,
    c.LoyaltyTier,
    c.SignupDate,

    g.Country,
    g.Region,
    g.City,

    COUNT(f.SalesKey) AS Total_Transactions,

    COUNT(DISTINCT f.OrderDateKey)
        AS Purchase_Days,

    COALESCE(SUM(f.Quantity), 0)
        AS Total_Quantity,

    ROUND(COALESCE(SUM(f.SalesAmount), 0), 2)
        AS Total_Revenue,

    ROUND(COALESCE(SUM(f.TotalCost), 0), 2)
        AS Total_Cost,

    ROUND(COALESCE(SUM(f.Profit), 0), 2)
        AS Total_Profit,

    ROUND(
        COALESCE(SUM(f.SalesAmount), 0) /
        NULLIF(COUNT(f.SalesKey), 0), 2
    ) AS Average_Sales_Per_Record,

    MAX(od.Date) AS Last_Purchase_Date,

    CASE
        WHEN COUNT(f.SalesKey) = 0
            THEN 'Never Purchased'

        WHEN MAX(od.Date) < DATE_SUB(
            (SELECT MAX(`Date`) FROM DimDate),
            INTERVAL 90 DAY
        )
            THEN 'Inactive Customer'

        ELSE 'Active Customer'
    END AS Customer_Status

FROM DimCustomer c

LEFT JOIN DimGeography g
    ON c.GeographyKey = g.GeographyKey

LEFT JOIN FactSales f
    ON c.CustomerKey = f.CustomerKey

LEFT JOIN DimDate od
    ON f.OrderDateKey = od.DateKey

GROUP BY
    c.CustomerKey,
    c.CustomerName,
    c.Gender,
    c.LoyaltyTier,
    c.SignupDate,
    g.Country,
    g.Region,
    g.City;vw_customer_geography
    
    
    
    
    
  SHOW FULL TABLES
WHERE Table_type = 'VIEW';  
    
    
    
    
    
    
    SELECT
    Country,
    Region,
    SUM(Total_Revenue) AS Revenue,
    SUM(Total_Profit) AS Profit
FROM vw_Customer_Geography
GROUP BY Country, Region
ORDER BY Revenue DESC;
