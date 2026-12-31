SHOW VARIABLES LIKE 'secure_file_priv';


-- Orphan checks: all of these should return 0
SELECT COUNT(*) AS orphan_orderdate FROM FactSales f LEFT JOIN DimDate d      ON f.OrderDateKey = d.DateKey      WHERE d.DateKey IS NULL;
SELECT COUNT(*) AS orphan_shipdate  FROM FactSales f LEFT JOIN DimDate d      ON f.ShipDateKey  = d.DateKey      WHERE d.DateKey IS NULL;
SELECT COUNT(*) AS orphan_product   FROM FactSales f LEFT JOIN DimProduct p   ON f.ProductKey   = p.ProductKey   WHERE p.ProductKey IS NULL;
SELECT COUNT(*) AS orphan_customer  FROM FactSales f LEFT JOIN DimCustomer c  ON f.CustomerKey  = c.CustomerKey  WHERE c.CustomerKey IS NULL;
SELECT COUNT(*) AS orphan_employee  FROM FactSales f LEFT JOIN DimEmployee e  ON f.EmployeeKey  = e.EmployeeKey  WHERE e.EmployeeKey IS NULL;
SELECT COUNT(*) AS orphan_geo       FROM FactSales f LEFT JOIN DimGeography g ON f.GeographyKey = g.GeographyKey WHERE g.GeographyKey IS NULL;

-- =====================================================================
-- STEP 4: ADD FOREIGN KEYS (only after everything is loaded)
-- =====================================================================
ALTER TABLE DimCustomer
    ADD CONSTRAINT fk_customer_geo FOREIGN KEY (GeographyKey) REFERENCES DimGeography(GeographyKey);

ALTER TABLE DimEmployee
    ADD CONSTRAINT fk_employee_geo FOREIGN KEY (GeographyKey) REFERENCES DimGeography(GeographyKey);

ALTER TABLE FactSales
    ADD CONSTRAINT fk_fact_orderdate FOREIGN KEY (OrderDateKey) REFERENCES DimDate(DateKey),
    ADD CONSTRAINT fk_fact_shipdate  FOREIGN KEY (ShipDateKey)  REFERENCES DimDate(DateKey),
    ADD CONSTRAINT fk_fact_product   FOREIGN KEY (ProductKey)   REFERENCES DimProduct(ProductKey),
    ADD CONSTRAINT fk_fact_customer  FOREIGN KEY (CustomerKey)  REFERENCES DimCustomer(CustomerKey),
    ADD CONSTRAINT fk_fact_employee  FOREIGN KEY (EmployeeKey)  REFERENCES DimEmployee(EmployeeKey),
    ADD CONSTRAINT fk_fact_geo       FOREIGN KEY (GeographyKey) REFERENCES DimGeography(GeographyKey);

show tables
