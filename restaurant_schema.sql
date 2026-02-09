/* Query 1 */
/* Display the order ID, customer ID, customer name, payment ID, payment amount, payment method, payment status, and payment time for the order O-1001. */

SELECT p.OrderID, p.CustomerID, ps.FirstName || ' ' || ps.LastName AS CustomerName, p.PaymentID, p.Amount, p.PaymentMethod, p.PaymentStatus, p.PaymentTime
FROM Payment p, Person ps, Customer c
WHERE p.CustomerID = c.CustomerID
AND c.P_ID = ps.P_ID
AND OrderID = 'O-1001';


/* Query 2 */
/* Display the order status for order O-1002. */

SELECT 'Your order with the order id ' || OrderID || ' is ' || LOWER(OrderStatus) || '.' AS "Order Status"
FROM FoodOrder
WHERE OrderID = 'O-1002';


/* Stored procedure 1 */
/* A procedure for making a payment. */

CREATE OR REPLACE PROCEDURE MakePayment(
	v_PaymentID IN VARCHAR2,
	v_OrderID IN VARCHAR2,
	v_PaymentMethod IN VARCHAR2,
	v_PaymentStatus IN VARCHAR2,
	v_TransactionID IN VARCHAR2
)
IS
	v_TransactionTime Transaction.TransactionTime%TYPE;
	v_CustomerID FoodOrder.CustomerID%TYPE;
	v_Amount Payment.Amount%TYPE;
	v_PaymentTime Payment.PaymentTime%TYPE;
	v_Paid NUMBER;
	v_Status Payment.PaymentStatus%TYPE;
BEGIN
	-- CHECK IF THERE IS ANY PAYMENT RECORD FOR THE PAYMENT ID
	SELECT COUNT(*)
	INTO v_Paid
	FROM Payment
	WHERE PaymentID = v_PaymentID;

	-- GET THE TRANSACTION AND PAYMENT TIME
	v_TransactionTime := SYSTIMESTAMP;
	v_PaymentTime := v_TransactionTime + INTERVAL '5' SECOND;
	
	-- NO EXISTING PAYMENT RECORD
	IF v_Paid = 0 THEN
		SELECT CustomerID, TotalPrice
		INTO v_CustomerID, v_Amount
		FROM FoodOrder
		WHERE OrderID = v_OrderID;

		-- INSERT PAYMENT DETAILS 
		INSERT INTO Payment VALUES (v_PaymentID, v_OrderID, v_CustomerID, v_Amount, v_PaymentMethod, v_PaymentStatus, v_PaymentTime);
		INSERT INTO Transaction VALUES (v_TransactionID, v_PaymentID, v_OrderID, v_TransactionTime);

	-- THERE IS EXISTING PAYMENT RECORD
	ELSE
		SELECT PaymentStatus
		INTO v_Status
		FROM Payment
		WHERE PaymentID = v_PaymentID;

		-- CHECK THE ORDER STATUS
		IF v_Status = 'Cancelled' THEN
			
			-- UPDATE THE PAYMENT AND TRANSACTION DETAILS
			UPDATE Payment
			SET PaymentMethod = v_PaymentMethod, PaymentStatus = v_PaymentStatus, PaymentTime = v_PaymentTime
			WHERE PaymentID = v_PaymentID;

			UPDATE Transaction
			SET TransactionTime = v_TransactionTime
			WHERE TransactionID = v_TransactionID;
		ELSE
			-- DISPLAY MESSAGE IF THE PAYMENT IS MADE OR STILL PROCESSING
			DBMS_OUTPUT.PUT_LINE('Payment for order ' || v_OrderID || ' is made or still processing.');
		END IF;
	END IF;
END;
/


/* Stored procedure 2 */
/* A procedure for updating order, delivery, and pickup status. */

CREATE OR REPLACE PROCEDURE UpdateStatus(
	v_OrderID IN VARCHAR2,
	v_Status IN VARCHAR2,
	v_StatusType IN VARCHAR2
)
IS
BEGIN
	-- CHECK THE STATUS TYPE
	IF v_StatusType IN ('Order', 'Delivery', 'Pickup') THEN
		IF v_StatusType = 'Order' THEN
			UPDATE FoodOrder
			SET OrderStatus = v_Status
			WHERE OrderID = v_OrderID;
		
		ELSIF v_StatusType = 'Delivery' THEN
			UPDATE DeliveryOrder
			SET DeliveryStatus = v_Status
			WHERE OrderID = v_OrderID;
		
		ELSIF v_StatusType = 'Pickup' THEN
			UPDATE SelfPickupOrder
			SET PickupStatus = v_Status
			WHERE OrderID = v_OrderID;
		END IF;
	ELSE
		DBMS_OUTPUT.PUT_LINE('The status type is invalid.');
	END IF;

END;
/


/* Function 1 */
/* A function to generate and display receipt for a specific payment. */

CREATE OR REPLACE FUNCTION GenerateReceipt(
	v_PaymentID IN VARCHAR2
)
RETURN VARCHAR2
IS
	v_receipt VARCHAR2(4000);
	v_BranchID Branch.BranchID%TYPE;
	v_BranchName Branch.BranchName%TYPE;
	v_CustomerID Customer.CustomerID%TYPE;
	v_CustomerName VARCHAR2(101);
	v_OrderID FoodOrder.OrderID%TYPE;
	v_SlotID CollectionSlot.SlotID%TYPE;
	v_OrderMethod FoodOrder.OrderMethod%TYPE;
	v_OrderTime FoodOrder.OrderTime%TYPE;
	v_KioskID KioskOrder.KioskID%TYPE;
	v_TableNo KioskOrder.TableNo%TYPE;
	v_CollectMethod SelfPickupOrder.CollectMethod%TYPE;
	v_CounterNo CounterOrder.CounterNo%TYPE;
	v_Quantity FoodOrder.Quantity%TYPE;
	v_MenuItemID MenuItem.MenuItemID%TYPE;
	v_ItemName MenuItem.ItemName%TYPE;
	v_ItemPrice MenuItem.Price%TYPE;
	v_OrderQuantity OrderMenu.Quantity%TYPE;
	v_DeliveryPrice DeliveryOrder.DeliveryPrice%TYPE;
	v_DeliveryAddress DeliveryOrder.DeliveryAddress%TYPE;
	v_TotalPrice FoodOrder.TotalPrice%TYPE;
	v_count NUMBER := 1;

BEGIN
	-- GET RECEIPT INFORMATION
	SELECT b.BranchID, b.BranchName, c.CustomerID, o.OrderID, o.SlotID, o.OrderMethod, o.OrderTime, o.Quantity, o.TotalPrice
	INTO v_BranchID, v_BranchName, v_CustomerID, v_OrderID, v_SlotID, v_OrderMethod, v_OrderTime, v_Quantity, v_TotalPrice
	FROM Branch b, Customer c, FoodOrder o, Payment p
	WHERE b.BranchID = o.BranchID 
	AND c.CustomerID = o.CustomerID 
	AND p.OrderID = o.OrderID
	AND p.PaymentID = v_PaymentID;

	-- GET THE CUSTOMER NAME
	SELECT ps.FirstName || ' ' || ps.LastName
	INTO v_CustomerName
	FROM Customer c, Person ps
	WHERE c.P_ID = ps.P_ID
	AND c.CustomerID = v_CustomerID;

	-- RECORD THE INFORMATION
	v_receipt := 
		RPAD('Branch ID: ' || v_BranchID, 30) || 
		RPAD('Branch Name: ' || v_BranchName, 50) || chr(10) ||
		RPAD('Customer ID: ' || v_CustomerID, 30) || 
		RPAD('Customer Name: ' || v_CustomerName, 50) || chr(10) ||
		RPAD('Order ID: ' || v_OrderID, 30) ||
		RPAD('Slot ID: ' || v_SlotID, 50) || chr(10) || chr(10) ||
		RPAD('Order Method: ' || v_OrderMethod, 30) ||
		RPAD('Order Time: ' || v_OrderTime, 50) || chr(10);

	IF v_OrderMethod = 'Kiosk' THEN
		SELECT KioskID, TableNo
		INTO v_KioskID, v_TableNo
		FROM KioskOrder
		WHERE OrderID = v_OrderID;

		v_receipt := v_receipt ||
			RPAD('Kiosk ID: ' || v_KioskID, 30) ||
			RPAD('Table No.: ' || v_TableNo, 50) || chr(10);

	ELSIF v_OrderMethod = 'Self-pickup' THEN
		SELECT CollectMethod
		INTO v_CollectMethod
		FROM SelfPickupOrder
		WHERE OrderID = v_OrderID;

		v_receipt := v_receipt ||
			RPAD('Collect Method: ' || v_CollectMethod, 30) || chr(10);

	ELSIF v_OrderMethod = 'Counter' THEN
		SELECT CounterNo, TableNo
		INTO v_CounterNo, v_TableNo
		FROM CounterOrder
		WHERE OrderID = v_OrderID;

		v_receipt := v_receipt ||
			RPAD('Counter No.: ' || v_CounterNo, 30) ||
			RPAD('Table No.: ' || v_TableNo, 50) || chr(10);

	ELSIF v_OrderMethod = 'Delivery' THEN
		SELECT DeliveryAddress, DeliveryPrice
		INTO v_DeliveryAddress, v_DeliveryPrice
		FROM DeliveryOrder
		WHERE OrderID = v_OrderID;

		v_receipt := v_receipt ||
			RPAD('Delivery Address: ' || v_DeliveryAddress, 50) ||
			RPAD('Delivery Price: ' || v_DeliveryPrice, 30) || chr(10);
	END IF;

	FOR rec IN (
		SELECT om.MenuItemID, mi.ItemName, mi.Price, om.Quantity
		FROM OrderMenu om
		JOIN MenuItem mi ON om.MenuItemID = mi.MenuItemID
		WHERE om.OrderID = v_OrderID
	) LOOP
		v_receipt := v_receipt ||
			'No: ' || v_count || chr(10) ||
			'ID: ' || rec.MenuItemID || chr(10) ||
			'Name: ' || rec.ItemName || chr(10) ||
			'Qty: ' || rec.Quantity || chr(10) ||
			'Price: ' || rec.Price || chr(10) ||
			'Total: ' || rec.Quantity * rec.Price || chr(10) ||
			chr(10);

		v_count := v_count + 1;
	END LOOP;


	v_receipt := v_receipt ||
			'Total Quantity: ' || v_Quantity || chr(10) ||
			'Total Price: RM' || TO_CHAR(v_TotalPrice) || chr(10);

	RETURN v_receipt;
END;
/

/* Function 2 */
/* A function for displaying the status for different order method. */

CREATE OR REPLACE FUNCTION DisplayStatus(
	v_OrderID IN VARCHAR2
)
RETURN VARCHAR2
IS
	v_OrderMethod FoodOrder.OrderMethod%TYPE;
	v_OrderStatus FoodOrder.OrderStatus%TYPE;
	v_Status VARCHAR(20);
	v_string VARCHAR2(200);
BEGIN
	-- GET THE ORDER METHOD AND ORDER STATUS OF THE ORDER ID
	SELECT OrderMethod, OrderStatus
	INTO v_OrderMethod, v_OrderStatus
	FROM FoodOrder
	WHERE OrderID = v_OrderID;

	v_string := 'Order ID: ' || v_OrderID || chr(10) || 'Order Status: ' || v_OrderStatus;
	-- DISPLAY THE PICKUP STATUS FOR SELFPICKUP ORDER AND DELIVERY STATUS FOR DELIVERY ORDER
	IF v_OrderMethod = 'Self-pickup' THEN
		SELECT PickupStatus
		INTO v_Status
		FROM SelfPickupOrder
		WHERE OrderID = v_OrderID;

		v_string := v_string || chr(10) || 'Pickup Status: ' || v_Status;

	ELSIF v_OrderMethod = 'Delivery' THEN
		SELECT DeliveryStatus
		INTO v_Status
		FROM DeliveryOrder
		WHERE OrderID = v_OrderID;

		v_string := v_string || chr(10) || 'Delivery Status: ' || v_Status;

	END IF;

	RETURN v_string;
END;
/