# 🛒 Online Shopping Management System – DBMS Project

## 📌 Project Overview

This is a mini-project for a **Database Management System** that simulates the backend of an **online shopping platform**. It allows efficient management of customers, products, orders, payments, and deliveries using SQL-based operations.

---

## 📂 Contents

- `database.sql` – All SQL queries: database creation, table creation, inserts, and joins  
- `README.md` – Project documentation  
- `ER_Diagram.png` (optional) – Entity Relationship Diagram  
- `report.pdf` (optional) – Full formatted report for submission  

---

## 🎯 Objectives

- Design a relational schema for an online shopping system  
- Store and manage customers, products, orders, payments, and deliveries  
- Execute CRUD operations and useful queries for reporting  
- Normalize data for efficient storage  

---

## 🛠️ Technologies Used

- MySQL / MariaDB / SQLite (any RDBMS)  
- SQL (DDL, DML, Joins, Aggregates)  
- VS Code / MySQL Workbench / phpMyAdmin for testing  

---

## 🧱 Database Structure

### 1. `customer`
| Field        | Type         |
|--------------|--------------|
| customer_id  | VARCHAR(10)  |
| name         | VARCHAR(50)  |
| email        | VARCHAR(50)  |
| phone        | VARCHAR(15)  |
| address      | VARCHAR(100) |

### 2. `product`
| Field        | Type         |
|--------------|--------------|
| product_id   | VARCHAR(10)  |
| name         | VARCHAR(50)  |
| category     | VARCHAR(30)  |
| price        | INT          |
| stock        | INT          |

### 3. `orders`
| Field        | Type         |
|--------------|--------------|
| order_id     | VARCHAR(10)  |
| customer_id  | VARCHAR(10)  |
| order_date   | DATE         |
| total_amount | INT          |

### 4. `order_item`
| Field        | Type         |
|--------------|--------------|
| order_id     | VARCHAR(10)  |
| product_id   | VARCHAR(10)  |
| quantity     | INT          |
| price        | INT          |

### 5. `payment`
| Field        | Type         |
|--------------|--------------|
| payment_id   | VARCHAR(10)  |
| order_id     | VARCHAR(10)  |
| payment_date | DATE         |
| amount       | INT          |
| method       | VARCHAR(20)  |
| status       | VARCHAR(20)  |

### 6. `delivery`
| Field           | Type         |
|------------------|--------------|
| delivery_id      | VARCHAR(10)  |
| order_id         | VARCHAR(10)  |
| delivery_status  | VARCHAR(30)  |
| expected_date    | DATE         |

---

## 💡 Sample SQL Queries

```sql
-- All customers
SELECT * FROM customer;

-- All products in stock
SELECT * FROM product WHERE stock > 0;

-- Orders with customer names
SELECT o.order_id, c.name, o.order_date, o.total_amount
FROM orders o JOIN customer c ON o.customer_id = c.customer_id;

-- Products in order 'O001'
SELECT p.name, oi.quantity, oi.price
FROM order_item oi
JOIN product p ON oi.product_id = p.product_id
WHERE oi.order_id = 'O001';

-- Total revenue
SELECT SUM(amount) FROM payment WHERE status = 'Completed';
