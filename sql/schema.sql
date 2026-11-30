CREATE TABLE customers (customer_id INT PRIMARY KEY, region VARCHAR(20) NOT NULL);
CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(50) NOT NULL, category VARCHAR(30) NOT NULL, unit_price DECIMAL(10,2) NOT NULL);
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE NOT NULL, status VARCHAR(20) NOT NULL, FOREIGN KEY(customer_id) REFERENCES customers(customer_id));
CREATE TABLE order_items (order_id INT NOT NULL, line_no INT NOT NULL, product_id INT NOT NULL, quantity INT NOT NULL, unit_price DECIMAL(10,2) NOT NULL, PRIMARY KEY(order_id,line_no), FOREIGN KEY(order_id) REFERENCES orders(order_id), FOREIGN KEY(product_id) REFERENCES products(product_id));
