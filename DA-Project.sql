
CREATE TABLE IF NOT EXISTS customers (

    customer_id INT PRIMARY KEY,
    gender VARCHAR(10),
    age INT
);

 

CREATE TABLE IF NOT EXISTS sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    category VARCHAR(50),

    quantity INT,
    price_per_unit DECIMAL(10,2),
    cost DECIMAL(10,2),
    total_sale DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)

);

SELECT COUNT(*) FROM customers1;
SELECT * FROM customers;

