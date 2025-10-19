DROP DATABASE hw_1;
CREATE DATABASE hw_1;
use hw_1;

CREATE TABLE shops ( -- just creating basic tables
shop_id INT PRIMARY KEY AUTO_INCREMENT, -- id for each time, it is added automatically
shop_street VARCHAR(500), -- 500 characters max
shop_revenue INT 
);

CREATE TABLE categories (
category_id INT PRIMARY KEY AUTO_INCREMENT,
category_name VARCHAR(50)
);

CREATE TABLE products (
product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(100),
product_price DECIMAL(10, 2),
quantity INT,
shop_id INT,
category_id INT,
FOREIGN KEY (category_id) REFERENCES categories(category_id), -- makes the category id be the same as category_id from categories
FOREIGN KEY (shop_id) REFERENCES shops(shop_id)
);



CREATE TABLE orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
product_id INT,
amount INT,
foreign key (product_id) references products(product_id)
);

CREATE TABLE customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
customer_name VARCHAR(15),
FOREIGN KEY (order_id) REFERENCES orders(order_id)
);






