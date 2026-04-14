CREATE TABLE CUSTOMERS (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);
CREATE TABLE ORDERS (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    
    customer_id INT NOT NULL,
    
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES CUSTOMERS(customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
