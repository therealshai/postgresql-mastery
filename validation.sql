CREATE TABLE IF NOT EXISTS products (
id SERIAL PRIMARY KEY, 
name VARCHAR(50),
department VARCHAR(50),
price INTEGER,
weight INTEGER
);

-- INSERT INTO products(name, department,price,weight)
-- VALUES ('shirt1','clothes',25,300),
-- ('toolbox','tools',2900,1000),
-- ('pen','stationary',25,10);

--SELECT * from products;

--NULL Constraint validation 

INSERT INTO products(name, department,weight)
VALUES ('BOX','stationary',300);


SELECT * from products;
-- price is NULL -> it is free to buy 

-- alter table
ALTER TABLE products 
ALTER COLUMN price SET NOT NULL;
--ERROR:  column "price" of relation "products" contains null values  

--fix data
-- option 1 
UPDATE products 
SET price = 9999
WHERE price = NULL;

SELECT * from products;


ALTER TABLE products 
ALTER COLUMN price SET NOT NULL;


INSERT INTO products(name, department,weight)
VALUES ('BOX2','stationary',300); -- gives error
--- ERROR:  null value in column "price" of relation "products" violates not-null constraint
-- Failing row contains (9, BOX2, stationary, null, 300). 
-- SQL state: 23502
-- Detail: Failing row contains (9, BOX2, stationary, null, 300).


-- default constraint 
ALTER TABLE products
ALTER COLUMN price
SET DEFAULT 9999;

INSERT INTO products(name, department,weight)
VALUES ('eraser','stationary',300);

SELECT * FROM products;

-- UNIQUE CONSTRAINT 
ALTER TABLE products 
ADD UNIQUE(name);
--ERROR:  could not create unique index "products_name_key"
-- Key (name)=(shirt1) is duplicated. 
-- SQL state: 23505
-- Detail: Key (name)=(shirt1) is duplicated.

-- get the duplicate names
SELECT p1.id , p1.name 
FROM products p1
WHERE (SELECT COUNT(*) from products p2 WHERE p1.name = p2.name) > 1;

-- rename or delete them 
UPDATE products
SET name = 'Red Shirt'
WHERE id = 2;

-- now apply the unique constraint 
ALTER TABLE products 
ADD UNIQUE(name);

-- drop a constraint
ALTER TABLE products
DROP CONSTRAINT products_name_key;

-- multi col uniqueness 
ALTER TABLE products
ADD UNIQUE(name, department);

INSERT INTO products(name, department,price,weight)
VALUES ('blue shirt','clothes',300, 200), ('blue shirt','sale',150,200); 

-- INSERT INTO products(name, department,price,weight)
-- VALUES ('blue shirt','clothes',300, 200);
-- ERROR:  duplicate key value violates unique constraint "products_name_department_key"
--Key (name, department)=(blue shirt, clothes) already exists. 

-- CHECK 
ALTER TABLE products
ADD CHECK(price>0); 

-- check over multiple columsn
-- create orders

CREATE TABLE IF NOT EXISTS orders(
id SERIAL PRIMARY KEY , 
name VARCHAR(50) NOT NULL,
created_at TIMESTAMP NOT NULL,
est_delivery TIMESTAMP NOT NULL,

CHECK (created_at < est_delivery));

INSERT INTO orders (name, created_at, est_delivery)
VALUES ('Red Shirt', '2026-DEC-5 1:00 AM ' :: timestamp, ' 2026-DEC-7 6:00 PM'::timestamp);

-- INSERT INTO orders (name, created_at, est_delivery)
-- VALUES ('Red Shirt', '2026-DEC-5 1:00 AM ' :: timestamp, ' 2026-DEC-4 6:00 PM'::timestamp); -- error

SELECT * FROM orders;