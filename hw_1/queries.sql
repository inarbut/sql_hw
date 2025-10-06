SELECT * FROM customers c
LEFT JOIN orders o ON c.order_id = o.order_id
LEFT JOIN products p ON o.product_id = p.product_id
LEFT JOIN categories ct ON p.category_id = ct.category_id
LEFT JOIN shops s ON p.shop_id = s.shop_id;


WITH exp_prods AS (
SELECT product_name AS expensive_products FROM products WHERE product_price > 30
) 
SELECT * FROM exp_prods;


SELECT product_name AS higher_than_avg_prods FROM products WHERE product_price > (SELECT AVG(product_price) FROM products);


SELECT s.shop_street, COUNT(p.product_id) AS prod_amount FROM shops s
LEFT JOIN products p on p.shop_id = s.shop_id
GROUP BY s.shop_street
HAVING prod_amount > 2;


SELECT product_name, product_price, quantity FROM products
ORDER BY quantity DESC
LIMIT 3;


SELECT product_name AS all_that_can_be_sold_in_this_store FROM products
UNION 
SELECT category_name FROM categories