-- I dont really get whats the point of writing one big query, as then the data would be almost meaningless.
WITH exp_prods AS ( -- CTE
SELECT product_name AS expensive_products FROM products WHERE product_price > 30
) 
SELECT s.shop_street, COUNT(p.product_id) AS product_amount FROM customers c
LEFT JOIN orders o ON c.order_id = o.order_id
LEFT JOIN products p ON o.product_id = p.product_id
LEFT JOIN categories ct ON p.category_id = ct.category_id
LEFT JOIN shops s ON p.shop_id = s.shop_id -- joining everything;
WHERE p.product_price > (SELECT AVG(product_price) FROM products) -- subquery
GROUP BY s.shop_street
HAVING COUNT(p.product_id) > 1
ORDER BY product_amount DESC
LIMIT 3;





SELECT * FROM customers c
LEFT JOIN orders o ON c.order_id = o.order_id
LEFT JOIN products p ON o.product_id = p.product_id
LEFT JOIN categories ct ON p.category_id = ct.category_id
LEFT JOIN shops s ON p.shop_id = s.shop_id; -- joining everything


WITH exp_prods AS ( -- CTE
SELECT product_name AS expensive_products FROM products WHERE product_price > 30
) 
SELECT * FROM exp_prods;


SELECT product_name AS higher_than_avg_prods FROM products WHERE product_price > (SELECT AVG(product_price) FROM products); -- subquery and WHERE


SELECT s.shop_street, COUNT(p.product_id) AS prod_amount FROM shops s -- group by to see the count of items in each shop
LEFT JOIN products p on p.shop_id = s.shop_id
GROUP BY s.shop_street
HAVING prod_amount > 2; -- filter to show only where the product amount is higher than 2


SELECT product_name, product_price, quantity FROM products
ORDER BY quantity DESC
LIMIT 3; -- order by and limit


SELECT product_name AS all_that_can_be_sold_in_this_store FROM products
UNION -- using UNION to show multiple tables as one
SELECT category_name FROM categories