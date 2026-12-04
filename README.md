ShopDB -- MySQL Practice Project
A beginner-friendly MySQL project for practising database creation,
table relationships, CRUD operations, filtering, sorting, aggregate
functions, joins, and subqueries.
Project Overview
The database is named ShopDB and contains four tables:
1. Customers -- stores customer information.
2. Orders -- stores orders placed by customers.
3. Products -- stores product information and stock.
4. OrderDetails -- stores the products and quantities included in
   each order.
Database Relationship
- One customer can place multiple orders.
- Each order belongs to one customer.
- One order can contain multiple order-detail records.
- Each order-detail record refers to one product.
OrderDetails connects Orders and Products through foreign keys.
Tables and Columns
1. Customers
  Column         Data type           Description
  CustomerID   INT PRIMARY KEY   Unique customer ID
Name         VARCHAR(50)       Customer name
Email        VARCHAR(100)      Customer email
Address      VARCHAR(100)      Customer address
2. Orders
  Column          Data type           Description
  OrderID       INT PRIMARY KEY   Unique order ID
CustomerID    INT               References Customers.CustomerID
OrderDate     DATE              Date of the order
TotalAmount   DECIMAL(10,2)     Total order amount
3. Products
  Column          Data type           Description
  ProductID     INT PRIMARY KEY   Unique product ID
ProductName   VARCHAR(100)      Product name
Price         DECIMAL(10,2)     Product price
Stock         INT               Available stock quantity
4. OrderDetails
  Column            Data type           Description
  OrderDetailID   INT PRIMARY KEY   Unique order-detail ID
OrderID         INT               References Orders.OrderID
ProductID       INT               References Products.ProductID
Quantity        INT               Quantity ordered
SubTotal        DECIMAL(10,2)     Subtotal for the detail row
SQL Concepts Practised
Database and table operations
- CREATE DATABASE
- USE
- CREATE TABLE
- Primary keys and foreign keys
CRUD operations
- INSERT -- add customer, order, product, and order-detail records.
- SELECT -- retrieve records.
- UPDATE -- change customer addresses, order amounts, and product
  prices.
- DELETE -- delete selected customers, orders, and products.
Filtering and sorting
- WHERE
- BETWEEN
- ORDER BY
- DESC
Aggregate functions
- SUM() -- calculate total revenue and stock.
- COUNT() -- count order-detail records for a product.
- MAX() -- find the highest value.
- MIN() -- find the lowest value.
- AVG() -- calculate the average order amount.
Relationships and advanced queries
- INNER JOIN
- GROUP BY
- LIMIT
- Subqueries
Important Queries Included
- Retrieve customers whose name is Alice.
- Retrieve orders for a specific customer.
- Retrieve orders from the last 30 days.
- Find the highest, lowest, and average order amounts.
- Retrieve products priced between 500 and 2,000.
- Find the most expensive and cheapest products.
- Calculate total revenue from OrderDetails.
- Retrieve the top three products by total quantity ordered.
- Count how many order-detail records contain a specific product.
How to Run
1. Open MySQL Workbench or another MySQL client.
2. Open a new SQL query tab.
3. Run the script in order, starting with database creation.
4. Execute the SELECT queries to inspect the results.
CREATE DATABASE ShopDB;
USE ShopDB;
Run the table creation statements before inserting records. Create the
parent tables (Customers, Orders, and Products) before creating
OrderDetails, because OrderDetails contains foreign keys referencing
Orders and Products.
Important Execution Notes
1. Foreign key error 1452
A foreign key value must already exist in the referenced parent table.

For example: - OrderDetails.OrderID must exist in Orders.OrderID. -
OrderDetails.ProductID must exist in Products.ProductID.

The supplied script deletes products where Stock = 0 before inserting
into OrderDetails. In the sample data, this deletes ProductID = 4
(Headphones), but a later OrderDetails row references
ProductID = 4.

To avoid error 1452: either do not delete that product before
inserting the order details, or change its stock to a positive value
before the delete query. For example:
UPDATE Products
SET Stock = 10
WHERE ProductID = 4;
Then execute the OrderDetails insert.
2. Safe Update error 1175
If MySQL Workbench blocks an update or delete because Safe Update Mode
is enabled, prefer using a primary-key column in the WHERE condition.

For practice, Safe Update Mode can also be disabled for the current
connection:
SET SQL_SAFE_UPDATES = 0;
Re-enable it afterwards:
SET SQL_SAFE_UPDATES = 1;
In the supplied script, this setting appears after the
DELETE FROM Products WHERE Stock = 0 statement. If that delete
triggers error 1175, run the setting before the delete statement.
3. Duplicate entry error 1062
Primary key values must be unique. If the script has already been
executed, running the same INSERT statements again can cause error
1062.

Check existing rows before inserting again:
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;
Use unused primary key values, or reset the practice database only if
you are happy to remove its existing data.
4. Order deletion
The script attempts to delete OrderID = 110, but the five initially
inserted orders have IDs from 101 to 105. The delete statement will
therefore not delete a row unless order 110 exists.
Sample Data Summary
The script initially inserts:
- 5 customers
- 5 orders
- 5 products
- 5 order-detail records
It then updates and deletes selected records as part of the exercises.
Learning Outcome
After completing this project, a learner should be able to create
related MySQL tables, use primary and foreign keys, perform CRUD
operations, filter and sort records, apply aggregate functions, and
write basic joins and subqueries.
Project: ShopDB -- MySQL Practice
Database: MySQL
Level: Beginner
