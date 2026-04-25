CREATE TABLE salesman(
s_id int,
s_name text,
s_city text,
s_com int
);
INSERT INTO salesman(s_id,s_name,s_city,s_com)
VALUES
(5001,'james','new-york',15),
(5002,'nail','paris',13),
(5003,'pit','london',11),
(5004,'alex','paris',14),
(5005,'paul','rome',13),
(5006,'adam','san-joes',12);
SELECT * FROM salesman;

CREATE TABLE customer(
cus_id int,
cus_name text,
s_city text,
cus_grade int,
s_id int
);
INSERT INTO customer(cus_id,cus_name,s_city,cus_grade,s_id)
VALUES
(3002,'nick','newyork',100,5001),
(3003,'brad','new-york',200,5002),
(3004,'braham','calafornia',200,5003),
(3005,'julian','london',300,5004),
(3006,'johnson','paris',300,5005);
SELECT * FROM customer;

CREATE TABLE orders(
order_no int,
p_amt int,
cus_id int,
s_id int
);
INSERT INTO orders(order_no,p_amt,cus_id,s_id)
VALUES
(7001,150,3002,5001),
(7002,270,3003,5002),
(7003,65,3004,5003),
(7004,110,3005,5004),
(7005,648,3006,5005);
SELECT * FROM orders;

SELECT customer.cus_name,salesman.s_name,salesman.s_city FROM customer
JOIN salesman ON customer.s_city=salesman.s_city;

SELECT orders.order_no,customer.cus_name FROM orders JOIN customer ON orders.cus_id=customer.cus_id;

SELECT * FROM customer JOIN orders ON customer.cus_id=orders.cus_id WHERE p_amt=270;

SELECT customer.cus_name AS 'customer', customer.cus_grade AS 'grade' 
FROM orders JOIN salesman ON orders.s_id=salesman.s_id
JOIN customer ON orders.cus_id=customer.cus_id WHERE cus_grade IS NOT NULL;
