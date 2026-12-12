-- =============================================================
-- Policy & Premium Analysis - schema and sample data
-- Works in SQLite (sqliteonline.com) and MySQL.
-- =============================================================

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS policies;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id   INT PRIMARY KEY,
  customer_name VARCHAR(50),
  city          VARCHAR(30),
  age           INT
);

CREATE TABLE policies (
  policy_id   INT PRIMARY KEY,
  customer_id INT,
  product     VARCHAR(20),
  premium     INT,
  start_date  DATE,
  end_date    DATE,
  status      VARCHAR(10),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE payments (
  payment_id INT PRIMARY KEY,
  policy_id  INT,
  due_date   DATE,
  paid_date  DATE,
  amount     INT,
  FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

INSERT INTO customers VALUES
(1,'Aarav Mehta','Delhi',34),
(2,'Sneha Gupta','Noida',28),
(3,'Rahul Verma','Lucknow',45),
(4,'Pooja Singh','Jaipur',39),
(5,'Imran Khan','Delhi',52),
(6,'Neha Yadav','Patna',31),
(7,'Vikram Rao','Pune',41),
(8,'Kavita Joshi','Bhopal',26);

INSERT INTO policies VALUES
(101,1,'Health',12000,'2026-01-15','2027-01-14','Active'),
(102,1,'Motor',8500,'2026-03-01','2027-02-28','Active'),
(103,2,'Health',9500,'2026-02-10','2027-02-09','Active'),
(104,3,'Life',25000,'2026-01-20','2027-01-19','Active'),
(105,4,'Home',6000,'2025-12-05','2026-12-04','Lapsed'),
(106,5,'Health',15000,'2026-01-05','2027-01-04','Active'),
(107,5,'Life',30000,'2026-04-01','2027-03-31','Active'),
(108,6,'Motor',7000,'2026-01-25','2027-01-24','Active'),
(109,7,'Health',11000,'2025-11-15','2026-11-14','Lapsed'),
(110,8,'Motor',6500,'2026-06-10','2027-06-09','Active');

INSERT INTO payments VALUES
(1,101,'2026-01-15','2026-01-14',12000),
(2,102,'2026-03-01','2026-03-05',8500),
(3,103,'2026-02-10','2026-02-10',9500),
(4,104,'2026-01-20','2026-01-30',25000),
(5,105,'2025-12-05',NULL,6000),
(6,106,'2026-01-05','2026-01-03',15000),
(7,107,'2026-04-01','2026-04-12',30000),
(8,108,'2026-01-25','2026-01-25',7000),
(9,109,'2025-11-15',NULL,11000),
(10,110,'2026-06-10','2026-06-09',6500);
