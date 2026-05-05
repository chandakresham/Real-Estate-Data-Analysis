USE SQL_Project
GO
SELECT * FROM properties;

--- Data Analysis 

--- # Data Understanding #
---price → Property cost
---area_sqft → Used to calculate price efficiency
---sold_date → Used to measure demand
--- # Data Cleaning #
SELECT * FROM properties
WHERE price<=0 or area_sqft<=0;
---Remove invalid rows
DELETE FROM properties
WHERE price<=0 or area_sqft<=0;

SELECT * FROM properties
WHERE sold_date<listing_date;

--- Handle inconsistent sold dates
UPDATE properties
SET sold_date=NULL
WHERE sold_date<listing_date;

SELECT * FROM properties;


--- # Exploratory Data Analysis #

---1. Market Pricing Analysis (Average Price by City)
SELECT city, AVG(CAST(price AS BIGINT)) as avg_price FROM properties
GROUP BY city;


--- 2. Trend Analysis (Price trend by month)
SELECT 
    FORMAT(listing_date,'yyyy-MM') AS month,
    AVG(price) as avg_price
FROM properties
GROUP BY FORMAT(listing_date,'yyyy-MM')
ORDER BY month;


---3. Price Efficiency (Price per Square feet
SELECT
    locality,
    AVG(price *1.0 / area_sqft) AS price_per_sqft
FROM properties
GROUP BY locality;

---4. Top 5 Most Expensive Localities
SELECT TOP 5 locality, AVG(price) as avg_price
FROM properties
GROUP BY locality
ORDER BY avg_price DESC;

---5. Inventory Analysis (Unsold Properties - Demand Gap)
SELECT city,COUNT(*) as unsold FROM properties
WHERE sold_date IS NULL
GROUP BY city;

---6. Market Demand (Average Time to Sell)
SELECT
    AVG(DATEDIFF(DAY,listing_date,sold_date)) AS avg_days_to_sell
FROM properties
WHERE sold_date IS NOT NULL;

---7. Property Type Analysis 
SELECT property_type, AVG(CAST(price AS BIGINT)) AS avg_price, AVG(area_sqft) AS avg_area
FROM properties
GROUP BY property_type;

---8. Market Heat Index(Sales Count)
SELECT locality, COUNT(*) AS total_sales
FROM properties
WHERE sold_date IS NOT NULL
GROUP BY locality
ORDER BY total_Sales;

---8. Ranking Properties by Price
SELECT
    locality,
    AVG(price) AS avg_price,
    RANK() over (PARTITION BY locality ORDER BY AVG(price) DESC) AS rank_in_city
FROM properties
GROUP BY locality;

---9. Moving Average Price (Trend)
SELECT
    listing_date,
    AVG(price) OVER (ORDER BY listing_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg
FROM properties;