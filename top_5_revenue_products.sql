/*
Business Problem:
The management team needs to identify the top 5 products that generate the highest total revenue 
to focus upcoming marketing campaigns and ensure adequate stock levels.

Logic:
1. Joined 'order details' with 'products' to get the product names and prices.
2. Calculated revenue by multiplying quantity sold by the unit price.
3. Grouped the results by product name and aggregated the revenue using SUM().
4. Rounded the final revenue to 2 decimal places for financial reporting.
*/

SELECT 
  p.product_name, 
  ROUND(SUM(od.quantity * od.unit_price), 2) AS revenue
FROM 
  `smooth-era-413900.ecommerce_basics.order details` AS od
JOIN 
  `smooth-era-413900.ecommerce_basics.products` AS p 
  ON p.product_id = od.product_id
GROUP BY 
  p.product_name
ORDER BY 
  revenue DESC
LIMIT 5;
