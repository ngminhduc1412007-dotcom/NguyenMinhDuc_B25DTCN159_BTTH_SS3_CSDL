CREATE DATABASE shop_manage;
USE shop_manage;

CREATE TABLE products (
    product_id CHAR(3) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    size VARCHAR(5),
    price DECIMAL(10,2) NOT NULL CHECK(price > 0)
);

INSERT INTO products (product_id, product_name, size, price)
VALUES ('P01', 'Ao so mi trang', 'L', 250000),
		('P02', 'Quan Jean xanh', 'M', 450000),
		('P03', 'Ao thun Basic', 'XL', 150000);
        
SET SQL_SAFE_UPDATES = 0;

UPDATE products
SET price = 400000
WHERE product_id = 'P02';

UPDATE products
SET price = price * 1.10;

DELETE FROM products
WHERE product_id = 'P03';

SELECT * FROM products;

SELECT product_name, size
FROM products;

SELECT * FROM products
WHERE price > 300000;