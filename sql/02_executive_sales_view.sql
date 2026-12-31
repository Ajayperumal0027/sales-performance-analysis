
CREATE OR REPLACE VIEW vw_Executive_Sales AS

SELECT
    d.Year,
    d.Quarter,
    d.Month,
    d.MonthName,
    g.Country,
    g.Region,
    e.EmployeeName,
    f.Channel,
    f.PaymentMethod,
    f.OrderPriority,

    COUNT(f.SalesKey) AS Total_Transactions,
    SUM(f.Quantity) AS Total_Quantity,
    SUM(f.SalesAmount) AS Total_Revenue,
    SUM(f.TotalCost) AS Total_Cost,
    SUM(f.Profit) AS Total_Profit,

    ROUND(
        SUM(f.Profit) /
        NULLIF(SUM(f.SalesAmount), 0) * 100, 2
    ) AS Profit_Margin,

    ROUND(AVG(f.Discount) * 100, 2)
        AS Average_Discount_Percentage

FROM FactSales f

JOIN DimDate d
    ON f.OrderDateKey = d.DateKey

JOIN DimGeography g
    ON f.GeographyKey = g.GeographyKey

JOIN DimEmployee e
    ON f.EmployeeKey = e.EmployeeKey

GROUP BY
    d.Year,
    d.Quarter,
    d.Month,
    d.MonthName,
    g.Country,
    g.Region,
    e.EmployeeName,
    f.Channel,
    f.PaymentMethod,
    f.OrderPriority;
