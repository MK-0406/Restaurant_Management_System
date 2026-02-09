# Restaurant Management System (Oracle SQL)

A relational database schema and sample data for a restaurant management system, implemented for Oracle Database using SQL and PL/SQL. It models customers, staff, branches, menu items, orders, payments, and operational workflows, and provides stored procedures/functions for common actions.

## Overview
- Models core domains: Person, Customer, Employee, Position, Branch, Counter, Kiosk, MenuItem, Inventory, FoodOrder and related order-channel tables.
- Captures order lifecycle across Kiosk, Counter, Self-pickup, and Delivery.
- Includes payment and transaction tracking with timestamps.
- Provides PL/SQL routines to make payments, update statuses, and generate formatted receipts.
- Ships with realistic seed data for quick exploration and demos.

## Prerequisites
- Oracle Database 12c or newer (VARCHAR2, TIMESTAMP, PL/SQL used; tested with 19c).
- A SQL client for Oracle (SQL*Plus or Oracle SQL Developer).
- An Oracle schema/user you can safely use. The seed script starts with DROP TABLE statements and will remove existing tables with the same names in the current schema.

## Files
- [restaurant_seed.sql](restaurant_seed.sql): Creates all tables, constraints, and inserts sample data.
- [restaurant_schema.sql](restaurant_schema.sql): Adds sample queries and defines PL/SQL procedures/functions.

## Quickstart
1. Connect to Oracle and enable server output (for DBMS_OUTPUT messages):
   
   ```sql
   SET SERVEROUTPUT ON
   ```
2. Run the seed script to create schema objects and sample data:
   
   ```sql
   @restaurant_seed.sql
   ```
3. Run the schema script to create routines and try sample queries:
   
   ```sql
   @restaurant_schema.sql
   ```

Example with SQL*Plus:

```bash
sqlplus username/password@service
SET SERVEROUTPUT ON
@restaurant_seed.sql
@restaurant_schema.sql
```

## Data Model
- Person and Customer: Customers derive from Person and track member points.
- Staff and Operations: Employee references Position, Branch, and Counter; CollectionSlot links staff and drivers for pickup/delivery windows.
- Menu and Inventory: MenuItem and Inventory by Branch and ingredient.
- Orders: FoodOrder is central and references Kiosk/Counter/CollectionSlot depending on channel.
- Channels: KioskOrder, CounterOrder, SelfPickupOrder, DeliveryOrder augment orders with channel-specific fields.
- Commerce: Payment and Transaction record payment details and timing.

## Stored Routines
- MakePayment(v_PaymentID, v_OrderID, v_PaymentMethod, v_PaymentStatus, v_TransactionID)
  - Inserts a new Payment and Transaction if none exists; otherwise updates a cancelled payment.
  - Emits a message if payment is already made or still processing.
- UpdateStatus(v_OrderID, v_Status, v_StatusType)
  - v_StatusType ∈ {'Order','Delivery','Pickup'}; updates the appropriate table.
- GenerateReceipt(v_PaymentID) RETURN VARCHAR2
  - Builds a formatted receipt string including branch, customer, order details, items, quantity, and totals.
- DisplayStatus(v_OrderID) RETURN VARCHAR2
  - Returns a summary string with order status and channel-specific status (pickup or delivery).

## Usage Examples
- Show payment details for order O-1001:
  
  ```sql
  SELECT p.OrderID, p.CustomerID, ps.FirstName || ' ' || ps.LastName AS CustomerName,
         p.PaymentID, p.Amount, p.PaymentMethod, p.PaymentStatus, p.PaymentTime
  FROM Payment p, Person ps, Customer c
  WHERE p.CustomerID = c.CustomerID
    AND c.P_ID = ps.P_ID
    AND p.OrderID = 'O-1001';
  ```

- Show order status for O-1002:
  
  ```sql
  SELECT 'Your order with the order id ' || OrderID || ' is ' || LOWER(OrderStatus) || '.' AS "Order Status"
  FROM FoodOrder
  WHERE OrderID = 'O-1002';
  ```

- Make or update a payment:
  
  ```sql
  EXEC MakePayment('Py8004', 'O-1004', 'Cash', 'Paid', 'T6014');
  ```

- Update statuses:
  
  ```sql
  EXEC UpdateStatus('O-1005', 'Delivered', 'Delivery');
  EXEC UpdateStatus('O-1002', 'Ready for Pickup', 'Pickup');
  EXEC UpdateStatus('O-1002', 'Completed', 'Order');
  ```

- Generate a receipt:
  
  ```sql
  SELECT GenerateReceipt('Py8001') AS receipt FROM dual;
  ```

- Display consolidated status:
  
  ```sql
  SELECT DisplayStatus('O-1005') AS status FROM dual;
  ```


