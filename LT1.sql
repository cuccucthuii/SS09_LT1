create table Orders (
    order_id serial primary key,
    customer_id INT,
    order_date date,
    total_amount float
);

INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
    (1, '2025-01-10', 150.50),
    (2, '2025-02-05', 320.00),
    (1, '2025-02-20', 89.99),
    (3, '2025-03-01', 450.75),
    (4, '2025-03-15', 120.00);


create index idx_orders_customer_id ON orders(customer_id);

explain analyse select * from Orders where customer_id = 1;