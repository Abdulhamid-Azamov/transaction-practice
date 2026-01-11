-- \i C:/Users/user/Desktop/6-month/4-lesson/homework/practice.sql

CREATE DATABASE accounts;

\c accounts;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    balance NUMERIC(10,2),
    created_at TIMESTAMP
);


INSERT INTO users (name, balance) VALUES ('Abdulhamid', 2000),('Lazizbek', 4000);


-- TRANCITION
-- COMMIT HOLATIDA
BEGIN;

UPDATE users SET balance = balance - 1000 WHERE id = 1;
 
UPDATE users SET balance = balance + 1000 WHERE id = 2;

COMMIT;

-- Shunchaki tekshirish uchun
SELECT * FROM users;


-- ROLLBACK holatida
BEGIN;

UPDATE users SET balance = balance - 2000 WHERE id = 1;
 
UPDATE users SET balance = balance + 2000 WHERE id = 2;

-- TRANCITION tekshirish agar hato bo'lsa rollback qilib qaytarib olish uchun
SELECT * FROM users;

ROLLBACK;


-- SAVEPOINTS

CREATE TABLE orders (id SERIAL PRIMARY KEY, name VARCHAR(50));

BEGIN;

INSERT INTO orders(name) VALUES ('Phone')
SAVEPOINT firstsp;

-- Xato
INSERT INTO orders(name) VALUES ('Phone')

-- save pointga qaytarib yuboradi
ROLLBACK TO firstsp;

COMMIT;

-- FUNCTION

INSERT INTO orders (name, price) VALUES
('Laptop', 850.00),
('Smartphone', 420.50),
('Headphones', 75.99),
('Keyboard', 49.90),
('Mouse', 25.00),
('Monitor', 199.99),
('Power Bank', 32.75);


CREATE FUNCTION discount(price NUMERIC)
RETURNS NUMERIC
IMMUTABLE
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN price * 0.9;
END;
$$;

SELECT discount(1000);

-- Shart berib ishlatish
-- WHEN bilan
SELECT CASE WHEN id = 3 THEN discount(price) ELSE price END FROM orders;

-- WHERE bilan
SELECT discount(price)
FROM orders
WHERE id = 3;


-- PROCEDURE

CREATE PROCEDURE add_user(
    username VARCHAR(50),
    age INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO users(name, age)
    VALUES (username, age);
END;
$$;
 

-- Ishlatish uchun
CALL add_user('Lazizxon', 19)


-- TRIGGER 
CREATE OR REPLACE FUNCTION set_created_at_and_balance()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.created_at := NOW();
    IF NEW.balance IS NULL THEN
        NEW.balance := 0;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER before_user_insert
BEFORE INSERT ON users
FOR EACH ROW
EXECUTE FUNCTION set_created_at_and_balance();


INSERT INTO users (name, age, balance) VALUES
('Ali', 20, 500.00),
('Vali', 22, 300.50),
('Hasan', 25, 0),
('Husan', 24, 100.75),
('Aziza', 21, 250.00),
('Malika', 23, 400.00),
('Sardor', 26, 150.20),
('Jasmina', 19, 50.00),
('Bekzod', 27, 0),
('Dilshod', 28, 600.00);



INSERT INTO users (name, age) VALUES ('Shahnoza', 22);
