use hw_1;



INSERT INTO shops (shop_street, shop_revenue) VALUES -- basic insetions, idk what to add
("Dracha 6", 884238),
("Sichovih Strilciv 19", 32932),
("Mykoly Shpaka 3", 19000),
("Pryrichna 5", 70000),
("Glybochinksa 10", 80000)
;

INSERT INTO categories (category_name) VALUES
("Food"),
("Clothing"),
("Cosmetics"),
("Electronics"),
("Furniture")
;


INSERT INTO products (product_name, product_price, quantity, shop_id, category_id) VALUES 
("Tomatoes", 10, 100, 1, 1),
("Cucumbers", 7, 50, 1, 1),
("Cheese", 30, 40, 2, 1),
("T-shirt", 100, 10, 3, 2),
("Lipstick", 50, 30, 3, 3),
("Iphone 17", 150, 17, 5, 4),
("Sofa", 200, 2, 4, 5),
("Burgers", 20, 70, 1, 1),
("Coca Cola", 12, 200, 3, 1),
("Chair", 120, 10, 4, 5)
;

INSERT INTO orders (product_id, amount) VALUES
(1, 3),
(2, 10),
(5, 1),
(10, 1),
(2, 7),
(3, 3),
(9, 1),
(6, 1),
(7, 1)
;

INSERT INTO customers (customer_name, order_id) VALUES
("John", 1),
("Mary", 2),
("Mykola", 3),
("Anastasia", 4),
("Andrii", 5),
("Lilia", 6),
("Dan", 7),
("Illia", 8),
("Andrii", 9)
;

