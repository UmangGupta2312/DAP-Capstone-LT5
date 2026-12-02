-- Q1. How many retail order lines were imported?
SELECT COUNT(*) AS total_order_lines
FROM retail_orders;

-- Q2. What do five retail order lines look like?
SELECT *
FROM retail_orders
LIMIT 5;

-- Q3. Which product categories are in the dataset?
SELECT DISTINCT CategoryName
FROM retail_orders
ORDER BY CategoryName;

-- Q4. Which Household Cleaning order lines were returned?
SELECT OrderID, ProductName, ReturnReason
FROM retail_orders
WHERE CategoryName = 'Household Cleaning'
  AND IsReturned = 1
LIMIT 10;

-- Q5. Which order lines had a discount between 10% and 20%?
SELECT OrderID, ProductName, DiscountRate
FROM retail_orders
WHERE DiscountRate BETWEEN 0.10 AND 0.20
LIMIT 10;

-- Q6. Which orders were placed by Premium or VIP customers?
SELECT DISTINCT OrderID, CustomerSegment
FROM retail_orders
WHERE CustomerSegment IN ('Premium', 'VIP')
LIMIT 10;

-- Q7. What were the total sales and product profit?
SELECT ROUND(SUM(TotalSales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM retail_orders;

-- Q8. Which product category recorded the highest sales?
SELECT CategoryName,
       ROUND(SUM(TotalSales), 2) AS category_sales
FROM retail_orders
GROUP BY CategoryName
ORDER BY category_sales DESC;

-- Q9. Which product category had the highest return rate?
SELECT CategoryName,
       ROUND(100.0 * SUM(IsReturned) / COUNT(*), 2) AS return_rate_pct
FROM retail_orders
GROUP BY CategoryName
ORDER BY return_rate_pct DESC;
