--Calculate total sales, profit,quantity and profit
 SELECT sum(Sales) AS total_sales,
	    sum(profit) AS total_profit,
        sum(quantity) AS total_quantity,
        sum(discount) AS total_discount
FROM orders;
--Find total sales by each region
SELECT region, sum(sales) AS total_sales 
FROM orders 
GROUP BY region
ORDER BY total_sales DESC;
--Find total profit by each category
SELECT category, sum(profit) AS total_profit 
FROM orders
GROUP BY category
ORDER BY total_profit DESC;
--Identify top 5 sub_categories by sales
SELECT sub_category, sum(sales) AS total_sales
FROM orders
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 5;
--Find sub_categories with negative profit (loss-making)
SELECT sub_category, sum(profit) AS total_profit
FROM orders
GROUP BY sub_category
HAVING total_profit<0;