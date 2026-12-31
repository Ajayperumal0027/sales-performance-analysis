
SELECT Year,
       SUM(Total_Transactions) AS Txns,
       ROUND(SUM(Total_Revenue), 0) AS Revenue,
       ROUND(SUM(Total_Profit), 0) AS Profit,
       ROUND(SUM(Total_Profit) / SUM(Total_Revenue) * 100, 2) AS Margin
FROM vw_Executive_Sales
GROUP BY Year
ORDER BY Year;
SELECT Country,
       ROUND(SUM(Total_Revenue), 0) AS Revenue,
       ROUND(SUM(Total_Profit), 0) AS Profit,
       ROUND(SUM(Total_Profit) / SUM(Total_Revenue) * 100, 2) AS Margin
FROM vw_Executive_Sales
GROUP BY Country
ORDER BY Revenue DESC;
SELECT Channel, PaymentMethod,
       ROUND(SUM(Total_Revenue), 0) AS Revenue,
       ROUND(SUM(Total_Profit) / SUM(Total_Revenue) * 100, 2) AS Margin
FROM vw_Executive_Sales
GROUP BY Channel, PaymentMethod
ORDER BY Revenue DESC;
SELECT Category, SubCategory,
       ROUND(SUM(Total_Revenue), 0) AS Revenue,
       ROUND(SUM(Total_Profit) / SUM(Total_Revenue) * 100, 2) AS Margin,
       ROUND(AVG(Average_Discount_Percentage), 2) AS Avg_Discount
FROM vw_Product_Performance
GROUP BY Category, SubCategory
ORDER BY Revenue DESC;
SELECT Customer_Status, LoyaltyTier,
       COUNT(*) AS Customers,
       ROUND(SUM(Total_Revenue), 0) AS Revenue
FROM vw_Customer_Geography
GROUP BY Customer_Status, LoyaltyTier
ORDER BY Customers DESC;



SELECT SUM(Total_Revenue) AS Revenue, SUM(Total_Profit) AS Profit,
       SUM(Total_Quantity_Sold) AS Units
FROM vw_Product_Performance;










SELECT EmployeeName,
       ROUND(SUM(Total_Profit), 0) AS Profit,
       ROUND(SUM(Total_Profit) / SUM(Total_Revenue) * 100, 2) AS Margin
FROM vw_Executive_Sales
WHERE Year = 2024
GROUP BY EmployeeName
ORDER BY Profit DESC;