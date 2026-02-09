SET DEFINE OFF;

DROP TABLE Person CASCADE CONSTRAINTS;
DROP TABLE Driver CASCADE CONSTRAINTS;
DROP TABLE Employee CASCADE CONSTRAINTS;
DROP TABLE Position CASCADE CONSTRAINTS;
DROP TABLE Customer CASCADE CONSTRAINTS;
DROP TABLE CollectionSlot CASCADE CONSTRAINTS;
DROP TABLE Branch CASCADE CONSTRAINTS;
DROP TABLE Counter CASCADE CONSTRAINTS;
DROP TABLE Payment CASCADE CONSTRAINTS;
DROP TABLE Transaction CASCADE CONSTRAINTS;
DROP TABLE Inventory CASCADE CONSTRAINTS;
DROP TABLE MenuItem CASCADE CONSTRAINTS;
DROP TABLE Cart CASCADE CONSTRAINTS;
DROP TABLE FoodOrder CASCADE CONSTRAINTS;
DROP TABLE SelfPickupOrder CASCADE CONSTRAINTS;
DROP TABLE KioskOrder CASCADE CONSTRAINTS;
DROP TABLE Kiosk CASCADE CONSTRAINTS;
DROP TABLE DeliveryOrder CASCADE CONSTRAINTS;
DROP TABLE CounterOrder CASCADE CONSTRAINTS;

--1 Create Person Table
CREATE TABLE Person(
	P_ID VARCHAR2(4),
	FirstName VARCHAR2(15),
	LastName VARCHAR2(15),
	Gender VARCHAR2(1),
	PhoneNumber VARCHAR2(15),
	Email VARCHAR2(30),
	Address VARCHAR2(250),
	P_Type VARCHAR2(20),
	CONSTRAINT pk_person_pID PRIMARY KEY (P_ID)
);
--Insert data
--Customer
INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P001', 'Amelia', 'Hilton', 'F', '+6012-3117894', 'amelia22@gmail.com', '50000, Cheras, Kuala Lumpur', 'Customer');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P002', 'Violet', 'Kruger', 'F', '+6014-9030371', 'violetkru@gmail.com', '52000, Bukit Lanjan, Kuala Lumpur', 'Customer');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P003', 'Karl', 'Howe', 'M', '+6016-5445183', 'howekarl@gmail.com', '60000, Taman Melawati, Kuala Lumpur', 'Customer');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P004', 'Leyla', 'Lambert', 'F', '+6016-3323734', 'ley_lam@gmail.com', '14400, George Town, Pulau Pinang', 'Customer');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P005', 'Ruth', 'Hartman', 'M', '+6012-3771653', 'ruth1227@gmail.com', '30010, Ipoh, Perak', 'Customer');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P006', 'Jocelyn', 'Arnold', 'F', '+6017-4969809', 'jocelynnn_ar@gmail.com', '15700, Kota Bharu, Kelantan', 'Customer');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P007', 'Bryan', 'Townsend', 'M', '+6014-1580397', 'bryanT@gmail.com', '02300, Kangar, Perlis','Customer');

--Driver
INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P008', 'Ricardo', 'Ferris', 'M', '+6019-9386349', 'ricardo@gmail.com', '53300, Wangsa Maju, Kuala Lumpur', 'Driver');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P009', 'Joan', 'Philips', 'M', '+6013-7161514', 'joanphi9@gmail.com', '53600, Pekeliling, Kuala Lumpur, ','Driver');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P010', 'Madeline', 'Lawson', 'F', '+6014-5115211', 'mad_law@gmail.com', '11900, Bayan Lepas, Pulau Pinang','Driver');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P011', 'Jaime', 'Wyatt', 'F', '+6016-1408541', 'jaimewyatt@gmail.com', '31000, Ipoh, Perak','Driver');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P012', 'Frank', 'Maynard', 'M', '+6019-2919380', 'frankmay@gmail.com', '75450, Ayer Keroh, Melaka', 'Driver');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P013', 'Ivan', 'Conway', 'M', '+6012-8561314', 'ivan-co@gmail.com', '67000, Butterworth, Pulau Pinang', 'Driver');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P014', 'Hilda', 'Hawley', 'F', '+6016-6810149', 'hildaleyy@gmail.com', '96000, Sibu, Sarawak', 'Driver');

--Employee
INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P015', 'Benny', 'Oleson', 'M', '+6012-1685871', 'bennyole@gmail.com', '70500, Seremban, Negeri Sembilan', 'Manager');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P016', 'Dawn', 'Lara', 'F', '+6012-3124017', 'laradawn@gmail.com', '98859, Kuching, Sarawak', 'Employee');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P017', 'Angelica', 'Norris', 'F', '+6016-6552643', 'angelica31@gmail.com', '91309, Kota Kinabalu, Sabah', 'Manager');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P018', 'Issac', 'Kent', 'M', '+6013-9363393', 'issac_kent@gmail.com', '50000, Cheras, Kuala Lumpur', 'Employee');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P019', 'Taylor', 'Delgado', 'F', '+6019-7962461', 'taylorgado@gmail.com', '25540, Kuantan, Pahang', 'Manager');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P020', 'Joel', 'Miller', 'M', '+6018-5943672', 'joel-mill7@gmail.com', '53000, Setapak, Kuala Lumpur', 'Employee');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P021', 'Bert', 'Berg', 'M', '+6017-4875801', 'bertberg@gmail.com', '50000, Cheras, Kuala Lumpur', 'Employee');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P022', 'Mandy', 'Burke', 'F', '+6013-8205870', 'mandyB@gmail.com', '98859, Kuching, Sarawak', 'Employee');

INSERT INTO Person (P_ID, FirstName, LastName, Gender, PhoneNumber, Email, Address, P_Type)
VALUES ('P023', 'Darrly', 'Berry', 'F', '+6014-4000599', 'darrlyBerry@gmail.com', '70500, Seremban, Negeri Sembilan', 'Employee');

--1.1 Create Customer Table
CREATE TABLE Customer(
	CustomerID VARCHAR2(8),
	P_ID VARCHAR2(5),
	MemberPoints NUMBER(6, 0) DEFAULT 0,
	CONSTRAINT pk_customer_cusID PRIMARY KEY (CustomerID),
	CONSTRAINT fk_customer_pID FOREIGN KEY (P_ID) REFERENCES Person(P_ID)
);
--Insert data
INSERT INTO Customer (CustomerID, P_ID, MemberPoints)
VALUES ('AYY12345', 'P001', 50);

INSERT INTO Customer (CustomerID, P_ID, MemberPoints)
VALUES ('AYY68400', 'P002', 0);

INSERT INTO Customer (CustomerID, P_ID, MemberPoints)
VALUES ('AYY99256', 'P003', 100);

INSERT INTO Customer (CustomerID, P_ID, MemberPoints)
VALUES ('AYY00178', 'P004', 263);

INSERT INTO Customer (CustomerID, P_ID, MemberPoints)
VALUES ('AYY56301', 'P005', 68);

INSERT INTO Customer (CustomerID, P_ID, MemberPoints)
VALUES ('AYY49006', 'P006', 110);

INSERT INTO Customer (CustomerID, P_ID, MemberPoints)
VALUES ('AYY66993', 'P007', 45);

--7 Create Branch Table
CREATE TABLE Branch(
	BranchID VARCHAR2(5),
	BranchName VARCHAR2(100),
	Address VARCHAR2(250),
	PhoneNumber VARCHAR2(20),
	OperatingHours VARCHAR2(50),
	CONSTRAINT pk_branch_bID PRIMARY KEY (BranchID)
);
--Insert data
INSERT INTO Branch (BranchID, BranchName, Address, PhoneNumber, OperatingHours)
VALUES ('Br001', 'ZestyBites Bangsar', '15 Jalan Telawi, Bangsar, KL', '+603-22334455', 'Mon-Sun: 10:00 AM - 10:00 PM');

INSERT INTO Branch (BranchID, BranchName, Address, PhoneNumber, OperatingHours)
VALUES ('Br002', 'ZestyBites Ipoh', '22 Jalan Raja Ekram, Ipoh', '+603-66778899', 'Mon-Sun: 10:00 AM - 10:00 PM');

INSERT INTO Branch (BranchID, BranchName, Address, PhoneNumber, OperatingHours)
VALUES ('Br003', 'ZestyBites Bukit Bintang', '50 Jalan Sultan Ismail, KL', '+603-01234567', 'Mon-Sun: 10:00 AM - 11:00 PM');

INSERT INTO Branch (BranchID, BranchName, Address, PhoneNumber, OperatingHours)
VALUES ('Br004', 'ZestyBites Kuching', '88 Jalan Tun Jugah, Kuching', '+603-56789000', 'Mon-Fri: 10:00 AM - 9:00 PM');

INSERT INTO Branch (BranchID, BranchName, Address, PhoneNumber, OperatingHours)
VALUES ('Br005', 'ZestyBites Muar', '30 Jalan Merdeka, Muar', '+603-87654321', 'Mon-Sun: 9:00 AM - 9:00 PM');

--4 Create Position Table
CREATE TABLE Position(
	PositionID VARCHAR2(7),
	PositionName VARCHAR2(30),
	Privilege VARCHAR2(150),
	CONSTRAINT pk_position_posiID PRIMARY KEY (PositionID)
);
--Insert data
INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-329', 'Cashier', 'Free one meal per day');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-534', 'Cleaner', 'Flexible working hours');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-825', 'Shift Leader', 'Make decisions on staff’s operational adjustments');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-261', 'Chef', 'Free one meal per day');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-104', 'Cashier', 'Free one meal per day');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-908', 'Front Counter Crew', 'Bonus during excellent service');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-754', 'Front Counter Crew', 'Bonus during excellent service');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-563', 'Chef', 'Free one meal per day');

INSERT INTO Position (PositionID, PositionName, Privilege)
VALUES ('Pos-907', 'Front Counter Crew', 'Bonus during excellent service');

--8 Create Counter Table
CREATE TABLE Counter(
	CounterNo VARCHAR2(4),
	Status VARCHAR2(15),
	CONSTRAINT pk_counter_countNo PRIMARY KEY (CounterNo)
);
--Insert data
INSERT INTO Counter (CounterNo, Status)
VALUES ('C-01', 'Open');

INSERT INTO Counter (CounterNo, Status)
VALUES ('C-02', 'Open');

INSERT INTO Counter (CounterNo, Status)
VALUES ('C-03', 'Closed');

INSERT INTO Counter (CounterNo, Status)
VALUES ('C-04', 'Open');

INSERT INTO Counter (CounterNo, Status)
VALUES ('C-05', 'Closed');

INSERT INTO Counter (CounterNo, Status)
VALUES ('C-06', 'Open');

INSERT INTO Counter (CounterNo, Status)
VALUES ('C-07', 'Closed');

INSERT INTO Counter (CounterNo, Status)
VALUES ('C-08', 'Open');

--1.2 Create Driver Table
CREATE TABLE Driver(
	DriverID VARCHAR2(8),
	P_ID VARCHAR2(4),
	DriverStatus VARCHAR2(1),
	Wages NUMBER(10, 2) CHECK (Wages >= 0),
	CONSTRAINT pk_driver_dID PRIMARY KEY (DriverID),
	CONSTRAINT fk_driver_dID FOREIGN KEY (P_ID) REFERENCES Person(P_ID)
);
--Insert data
INSERT INTO Driver (DriverID, P_ID, DriverStatus, Wages)
VALUES ('D3629', 'P008', 'A', 3000.00);

INSERT INTO Driver (DriverID, P_ID, DriverStatus, Wages)
VALUES ('D8911', 'P009', 'A', 2500.00);

INSERT INTO Driver (DriverID, P_ID, DriverStatus, Wages)
VALUES ('D9654', 'P010', 'L', 3000.00);

INSERT INTO Driver (DriverID, P_ID, DriverStatus, Wages)
VALUES ('D1064', 'P011', 'I', 3500.00);

INSERT INTO Driver (DriverID, P_ID, DriverStatus, Wages)
VALUES ('D6356', 'P012', 'A', 2000.00);

INSERT INTO Driver (DriverID, P_ID, DriverStatus, Wages)
VALUES ('D5353', 'P013', 'L', 3500.00);

INSERT INTO Driver (DriverID, P_ID, DriverStatus, Wages)
VALUES ('D2741', 'P014', 'A', 3000.00);

--3 Create Employee Table
CREATE TABLE Employee(
	ManagerID VARCHAR2(7),
	EmployeeID VARCHAR2(7),
	P_ID VARCHAR2(10),
	BranchID VARCHAR2(5),
	PositionID VARCHAR2(7),
	CounterNo VARCHAR2(4),
	ShiftTime TIMESTAMP NOT NULL,
	CONSTRAINT fk_employee_mID FOREIGN KEY (ManagerID) REFERENCES Employee(EmployeeID),
	CONSTRAINT pk_employee_empID PRIMARY KEY (EmployeeID),
	CONSTRAINT fk_employee_pID FOREIGN KEY (P_ID) REFERENCES Person(P_ID),
	CONSTRAINT fk_employee_bID FOREIGN KEY (BranchID) REFERENCES Branch(BranchID),
	CONSTRAINT fk_employee_posiID FOREIGN KEY (PositionID) REFERENCES Position(PositionID),
	CONSTRAINT fk_employee_cID FOREIGN KEY (CounterNo) REFERENCES Counter(CounterNo)
);

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES (NULL, 'M2718', 'P015', 'Br004', 'Pos-534', 'C-01', TO_TIMESTAMP('08:30:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES ('M2718', 'EMP3334', 'P016', 'Br002', 'Pos-329', 'C-02', TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES (NULL, 'M3170', 'P017', 'Br003', 'Pos-825', 'C-03', TO_TIMESTAMP('08:30:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES ('M3170', 'EMP7492', 'P018', 'Br005', 'Pos-104', 'C-04', TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES (NULL, 'M1650', 'P019', 'Br004', 'Pos-261', 'C-05', TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES ('M1650', 'EMP0100', 'P020', 'Br001', 'Pos-908', 'C-06', TO_TIMESTAMP('08:30:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES ('M2718', 'EMP3851', 'P021', 'Br001', 'Pos-754', 'C-07', TO_TIMESTAMP('08:30:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES ('M3170', 'EMP6546', 'P022', 'Br003', 'Pos-563', 'C-08', TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'));

INSERT INTO Employee (ManagerID, EmployeeID, P_ID, BranchID, PositionID, CounterNo, ShiftTime)
VALUES ('M2718', 'EMP0359', 'P023', 'Br003', 'Pos-907', 'C-05', TO_TIMESTAMP('18:00:00', 'HH24:MI:SS'));

--6 Create CollectionSlot Table
CREATE TABLE CollectionSlot(
	SlotID VARCHAR2(4),
	BranchID VARCHAR2(5),
	EmployeeID VARCHAR2(7),
	DriverID VARCHAR2(5),
	StartTime TIMESTAMP,
	EndTime TIMESTAMP,
	CollectMethod VARCHAR2(20),
	CONSTRAINT pk_collectslot_slotID PRIMARY KEY (SlotID),
	CONSTRAINT fk_collectslot_bID FOREIGN KEY (BranchID) REFERENCES Branch(BranchID),
	CONSTRAINT fk_collectslot_empID FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
	CONSTRAINT fk_collectslot_dID FOREIGN KEY (DriverID) REFERENCES Driver(DriverID)
);
--Insert data
INSERT INTO CollectionSlot (SlotID, BranchID, EmployeeID, DriverID, StartTime, EndTime)
VALUES ('S001', 'Br001', 'EMP0100', 'D9654', TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('22:00:00', 'HH24:MI:SS'));

INSERT INTO CollectionSlot (SlotID, BranchID, EmployeeID, DriverID, StartTime, EndTime)
VALUES ('S002', 'Br002', 'EMP3334', 'D1064', TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('23:30:00', 'HH24:MI:SS'));

INSERT INTO CollectionSlot (SlotID, BranchID, EmployeeID, DriverID, StartTime, EndTime)
VALUES ('S003', 'Br003', 'EMP3851', 'D3629', TO_TIMESTAMP('09:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('23:00:00', 'HH24:MI:SS'));

INSERT INTO CollectionSlot (SlotID, BranchID, EmployeeID, DriverID, StartTime, EndTime)
VALUES ('S004', 'Br004', 'EMP6546', 'D8911', TO_TIMESTAMP('09:30:00', 'HH24:MI:SS'), TO_TIMESTAMP('00:00:00', 'HH24:MI:SS'));

INSERT INTO CollectionSlot (SlotID, BranchID, EmployeeID, DriverID, StartTime, EndTime)
VALUES ('S005', 'Br003', 'EMP0359', 'D6356', TO_TIMESTAMP('09:30:00', 'HH24:MI:SS'), TO_TIMESTAMP('00:00:00', 'HH24:MI:SS'));

INSERT INTO CollectionSlot (SlotID, BranchID, EmployeeID, DriverID, StartTime, EndTime)
VALUES ('S006', 'Br005', 'EMP7492', 'D5353', TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('23:30:00', 'HH24:MI:SS'));

--12 Create MenuItem Table
CREATE TABLE MenuItem(
	MenuItemID VARCHAR2(6),
	ItemName VARCHAR2(20),
	ItemDescription VARCHAR2(150),
	Price NUMBER(10, 2) CHECK (Price >= 0),
	Category VARCHAR2(25),
	CONSTRAINT pk_menuItem_menuItemID PRIMARY KEY (MenuItemID)
);
--Insert data
INSERT INTO MenuItem (MenuItemID, ItemName, ItemDescription, Price, Category)
VALUES ('Ff-001', 'Mushroom Burger', 'Juicy beef patty with sautéed mushrooms & cheese', '13.50', 'Fast Food');

INSERT INTO MenuItem (MenuItemID, ItemName, ItemDescription, Price, Category)
VALUES ('Be-001', 'Iced Americano', 'Bold espresso with chilled water over ice', '5.00', 'Beverage');

INSERT INTO MenuItem (MenuItemID, ItemName, ItemDescription, Price, Category)
VALUES ('Wr-001', 'Chicken Wrap', 'Grilled chicken breast with fresh veggies & sauce in a soft tortilla', '10.00', 'Wrap');

INSERT INTO MenuItem (MenuItemID, ItemName, ItemDescription, Price, Category)
VALUES ('Be-002', 'Coke', 'Refreshing carbonated soft drink', '3.50', 'Beverage');

INSERT INTO MenuItem (MenuItemID, ItemName, ItemDescription, Price, Category)
VALUES ('Sn-001', 'Curly Fries', 'Crispy, seasoned curly-cut fries', '5.50', 'Side Dish');

--11 Create Inventory Table
CREATE TABLE Inventory(
	InventoryID VARCHAR2(5),
	BranchID VARCHAR2(5),
	MenuItemID VARCHAR2(6),
	IngredientName VARCHAR2(50),
	Quantity NUMBER CHECK (Quantity >= 0),
	ExpiredDate DATE,
	CONSTRAINT pk_inventory_invID PRIMARY KEY (InventoryID),
	CONSTRAINT fk_inventory_bID FOREIGN KEY (BranchID) REFERENCES Branch(BranchID),
	CONSTRAINT fk_inventory_menuItemID FOREIGN KEY (MenuItemID) REFERENCES MenuItem(MenuItemID)
);
--Insert data
INSERT INTO Inventory (InventoryID, BranchID, MenuItemID, IngredientName, Quantity, ExpiredDate)
VALUES ('In001', 'Br001', 'Ff-001', 'Beef Patty', '50', '25-Jul-2025');

INSERT INTO Inventory (InventoryID, BranchID, MenuItemID, IngredientName, Quantity, ExpiredDate)
VALUES ('In002', 'Br002', 'Be-001', 'Burger Bun', '100', '05-May-2025');

INSERT INTO Inventory (InventoryID, BranchID, MenuItemID, IngredientName, Quantity, ExpiredDate)
VALUES ('In003', 'Br003', 'Wr-001', 'Mozzarella Cheese', '30', '19-Oct-2025');

INSERT INTO Inventory (InventoryID, BranchID, MenuItemID, IngredientName, Quantity, ExpiredDate)
VALUES ('In004', 'Br004', 'Be-002', 'Coffee Beans', '40', '27-Dec-2025');

INSERT INTO Inventory (InventoryID, BranchID, MenuItemID, IngredientName, Quantity, ExpiredDate)
VALUES ('In005', 'Br005', 'Sn-001', 'Chicken Breast', '50', '30-Aug-2025');

--17 Create Kiosk Table
CREATE TABLE Kiosk(
	KioskID VARCHAR2(5),
	KioskStatus VARCHAR2(20),
	CONSTRAINT pk_kiosk_kID PRIMARY KEY(KioskID)
);
--Insert data
INSERT INTO Kiosk (KioskID, KioskStatus)
VALUES ('KK770', 'Online');

INSERT INTO Kiosk (KioskID, KioskStatus)
VALUES ('KK405', 'Online');

INSERT INTO Kiosk (KioskID, KioskStatus)
VALUES ('KK257', 'Offline');

INSERT INTO Kiosk (KioskID, KioskStatus)
VALUES ('KK371', 'Online');

INSERT INTO Kiosk (KioskID, KioskStatus)
VALUES ('KK046', 'Offline');

INSERT INTO Kiosk (KioskID, KioskStatus)
VALUES ('KK819', 'Online');

--14 Create FoodOrder Table
CREATE TABLE FoodOrder(
	OrderID VARCHAR2(7),
	CustomerID VARCHAR2(8),
	BranchID VARCHAR2(5),
	KioskID VARCHAR2(5),
	CounterNo VARCHAR2(4),
	SlotID VARCHAR2(4),
	OrderStatus VARCHAR2(20),
	OrderTime TIMESTAMP,
	Quantity NUMBER(10, 0) CHECK (Quantity >= 1),
	TotalPrice NUMBER(10, 2) CHECK (TotalPrice >= 0),
	OrderMethod VARCHAR2(20),
	CONSTRAINT pk_order_orderID PRIMARY KEY (OrderID),
	CONSTRAINT fk_order_cusID FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
	CONSTRAINT fk_order_bID FOREIGN KEY (BranchID) REFERENCES Branch(BranchID),
	CONSTRAINT fk_order_kID FOREIGN KEY (KioskID) REFERENCES Kiosk(KioskID),
	CONSTRAINT fk_order_sID FOREIGN KEY (SlotID) REFERENCES CollectionSlot(SlotID)
);
--Insert data
INSERT INTO FoodOrder (OrderID, CustomerID, BranchID, KioskID, CounterNo, SlotID, OrderStatus, OrderTime, Quantity, TotalPrice, OrderMethod)
VALUES ('O-1001', 'AYY12345', 'Br001', 'KK770', NULL, NULL, 'Completed', TO_TIMESTAMP('09-Feb-2025 20:15:02', 'DD-Mon-YYYY HH24:MI:SS'), '2', '20.00', 'Kiosk');

INSERT INTO FoodOrder (OrderID, CustomerID, BranchID, KioskID, CounterNo, SlotID, OrderStatus, OrderTime, Quantity, TotalPrice, OrderMethod)
VALUES ('O-1002', 'AYY68400', 'Br002', NULL, NULL, NULL, 'Pending', TO_TIMESTAMP('09-Feb-2025 20:30:49', 'DD-Mon-YYYY HH24:MI:SS'), '1', '3.50', 'Self-pickup');

INSERT INTO FoodOrder (OrderID, CustomerID, BranchID, KioskID, CounterNo, SlotID, OrderStatus, OrderTime, Quantity, TotalPrice, OrderMethod)
VALUES ('O-1003', 'AYY99256', 'Br003', 'KK819', NULL, NULL, 'Completed', TO_TIMESTAMP('18-Feb-2025 14:43:16', 'DD-Mon-YYYY HH24:MI:SS'), '2', '11.00', 'Kiosk');

INSERT INTO FoodOrder (OrderID, CustomerID, BranchID, KioskID, CounterNo, SlotID, OrderStatus, OrderTime, Quantity, TotalPrice, OrderMethod)
VALUES ('O-1004', 'AYY00178', 'Br004', NULL, 'C-01', NULL, 'Completed', TO_TIMESTAMP('26-Feb-2025 16:07:24', 'DD-Mon-YYYY HH24:MI:SS'), '3', '15.00', 'Counter');

INSERT INTO FoodOrder (OrderID, CustomerID, BranchID, KioskID, CounterNo, SlotID, OrderStatus, OrderTime, Quantity, TotalPrice, OrderMethod)
VALUES ('O-1005', 'AYY56301', 'Br005', NULL, NULL, 'S005', 'Preparing', TO_TIMESTAMP('10-Mar-2025 21:57:50', 'DD-Mon-YYYY HH24:MI:SS'), '1', '13.50', 'Delivery');

INSERT INTO FoodOrder (OrderID, CustomerID, BranchID, KioskID, CounterNo, SlotID, OrderStatus, OrderTime, Quantity, TotalPrice, OrderMethod)
VALUES ('O-1006', 'AYY49006', 'Br003', NULL, NULL, 'S003', 'Completed', TO_TIMESTAMP('15-Mar-2025 16:57:39', 'DD-Mon-YYYY HH24:MI:SS'), '2', '10.00', 'Delivery');

--19 Create CounterOrder Table
CREATE TABLE CounterOrder(
	OrderID VARCHAR2(6),
	CounterNo VARCHAR2(4),
	TableNo VARCHAR2(6),
	CONSTRAINT pk_counteror_orderID PRIMARY KEY (OrderID),
	CONSTRAINT fk_counteror_orderID FOREIGN KEY (OrderID) REFERENCES FoodOrder(OrderID),
	CONSTRAINT fk_counteror_counterID FOREIGN KEY (CounterNo) REFERENCES Counter(CounterNo)
);
--Insert data
INSERT INTO CounterOrder (OrderID, CounterNo, TableNo)
VALUES ('O-1004', NULL, NULL);

--16 Create KioskOrder Table
CREATE TABLE KioskOrder(
	OrderID VARCHAR2(6) NOT NULL,
	KioskID VARCHAR2(5) NOT NULL,
	TableNo VARCHAR2(6),
	CONSTRAINT pk_kioskor_orderID PRIMARY KEY (OrderID),
	CONSTRAINT fk_kioskor_orderID FOREIGN KEY (OrderID) REFERENCES FoodOrder(OrderID),
	CONSTRAINT fk_kioskor_kID FOREIGN KEY (KioskID) REFERENCES Kiosk(KioskID)
);
--Insert data
INSERT INTO KioskOrder (OrderID, KioskID, TableNo)
VALUES ('O-1001', 'KK770', 'Tb-001');

INSERT INTO KioskOrder (OrderID, KioskID, TableNo)
VALUES ('O-1003', 'KK819', 'Tb-002');

--13 Create Cart Table
CREATE TABLE Cart(
	CartID VARCHAR2(6),
	OrderID VARCHAR2(6),
	MenuItemID VARCHAR2(6),
	Quantity NUMBER(10, 0) CHECK (Quantity >= 1),
	CONSTRAINT pk_cart_cartID PRIMARY KEY (CartID),
	CONSTRAINT fk_cart_orderID FOREIGN KEY (OrderID) REFERENCES FoodOrder(OrderID),
	CONSTRAINT fk_cart_menuItemID FOREIGN KEY (MenuItemID) REFERENCES MenuItem(MenuItemID)
);
--Insert data
INSERT INTO Cart (CartID, OrderID, MenuItemID, Quantity)
VALUES ('Ca-001', 'O-1001', 'Wr-001', '2');

INSERT INTO Cart (CartID, OrderID, MenuItemID, Quantity)
VALUES ('Ca-002', 'O-1002', 'Be-002', '1');

INSERT INTO Cart (CartID, OrderID, MenuItemID, Quantity)
VALUES ('Ca-003', 'O-1003', 'Sn-001', '2');

INSERT INTO Cart (CartID, OrderID, MenuItemID, Quantity)
VALUES ('Ca-004', 'O-1004', 'Be-001', '3');

INSERT INTO Cart (CartID, OrderID, MenuItemID, Quantity)
VALUES ('Ca-005', 'O-1005', 'Ff-001', '1');

INSERT INTO Cart (CartID, OrderID, MenuItemID, Quantity)
VALUES ('Ca-006', 'O-1006', 'Be-001', '2');


--15 Create SelfPickupOrder Table
CREATE TABLE SelfPickupOrder(
	OrderID VARCHAR2(6),
	CollectMethod VARCHAR2(20),
	PickupStatus VARCHAR2(20),
	CONSTRAINT fk_selfpickup_orderID FOREIGN KEY (OrderID) REFERENCES FoodOrder(OrderID)
);
--Insert data
INSERT INTO SelfPickupOrder (OrderID, CollectMethod, PickupStatus)
VALUES ('O-1002', 'Drive-Thru', 'Pending');

--18 Create DeliveryOrder Table
CREATE TABLE DeliveryOrder(
	OrderID VARCHAR2(6),
	DeliveryAddress VARCHAR2(100),
	DeliveryStatus VARCHAR2(20),
	DeliveryPrice NUMBER(10, 2) CHECK (DeliveryPrice >= 0),
	CONSTRAINT pk_delior_orderID PRIMARY KEY(OrderID),
	CONSTRAINT fk_delior_orderID FOREIGN KEY (OrderID) REFERENCES FoodOrder(OrderID)
);
--Insert data
INSERT INTO DeliveryOrder (OrderID, DeliveryAddress, DeliveryStatus, DeliveryPrice)
VALUES ('O-1005', '2012, Jalan Seksyen 1, Muar', 'Food Preparing', '3.00');

INSERT INTO DeliveryOrder (OrderID, DeliveryAddress, DeliveryStatus, DeliveryPrice)
VALUES ('O-1006', '2908, Jalan Seksyen 1/4, KL', 'Delivered', '3.00');

--9 Create Payment Table
CREATE TABLE Payment(
	PaymentID VARCHAR2(6),
	OrderID VARCHAR2(6),
	CustomerID VARCHAR2(8),
	Amount NUMBER(10, 2) CHECK (Amount >= 0),
	PaymentMethod VARCHAR2(20),
	PaymentStatus VARCHAR2(20),
	PaymentTime TIMESTAMP,
	CONSTRAINT pk_payment_payID PRIMARY KEY (PaymentID),
	CONSTRAINT fk_payment_orderID FOREIGN KEY (OrderID) REFERENCES FoodOrder(OrderID),
	CONSTRAINT fk_payment_cusID FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
--Insert data
INSERT INTO Payment (PaymentID, OrderID, CustomerID, Amount, PaymentMethod, PaymentStatus, PaymentTime)
VALUES ('Py8001', 'O-1001', 'AYY12345', '20.00', 'Debit Card', 'Paid', TO_TIMESTAMP('09-Feb-2025 20:15:12', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Payment (PaymentID, OrderID, CustomerID, Amount, PaymentMethod, PaymentStatus, PaymentTime)
VALUES ('Py8002', 'O-1002', 'AYY68400', '3.50', 'E-Wallet', 'Processing', TO_TIMESTAMP('09-Feb-2025 20:30:59', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Payment (PaymentID, OrderID, CustomerID, Amount, PaymentMethod, PaymentStatus, PaymentTime)
VALUES ('Py8003', 'O-1003', 'AYY99256', '11.00', 'Cash', 'Paid', TO_TIMESTAMP('18-Feb-2025 14:43:26', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Payment (PaymentID, OrderID, CustomerID, Amount, PaymentMethod, PaymentStatus, PaymentTime)
VALUES ('Py8004', 'O-1004', 'AYY00178', '15.00', 'Cash', 'Cancelled', TO_TIMESTAMP('26-Feb-2025 16:07:34', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Payment (PaymentID, OrderID, CustomerID, Amount, PaymentMethod, PaymentStatus, PaymentTime)
VALUES ('Py8005', 'O-1005', 'AYY56301', '13.50', 'E-Wallet', 'Processing', TO_TIMESTAMP('10-Mar-2025 21:58:00', 'DD-Mon-YYYY HH24:MI:SS'));

--10 Create Transaction Table
CREATE TABLE Transaction(
	TransactionID VARCHAR2(5),
	PaymentID VARCHAR2(6),
	OrderID VARCHAR2(6),
	TransactionTime TIMESTAMP,
	CONSTRAINT pk_transaction_transID PRIMARY KEY (TransactionID),
	CONSTRAINT fk_transaction_payID FOREIGN KEY (PaymentID) REFERENCES Payment(PaymentID),
	CONSTRAINT fk_transaction_orderID FOREIGN KEY (OrderID) REFERENCES FoodOrder(OrderID)
);
--Insert data
INSERT INTO Transaction (TransactionID, PaymentID, OrderID, TransactionTime)
VALUES ('T6011', 'Py8001', 'O-1001', TO_TIMESTAMP('09-Feb-2025 20:15:07', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Transaction (TransactionID, PaymentID, OrderID, TransactionTime)
VALUES ('T6012', 'Py8002', 'O-1002', TO_TIMESTAMP('09-Feb-2025 20:30:54', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Transaction (TransactionID, PaymentID, OrderID, TransactionTime)
VALUES ('T6013', 'Py8003', 'O-1003', TO_TIMESTAMP('18-Feb-2025 14:43:21', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Transaction (TransactionID, PaymentID, OrderID, TransactionTime)
VALUES ('T6014', 'Py8004', 'O-1004', TO_TIMESTAMP('26-Feb-2025 16:07:29', 'DD-Mon-YYYY HH24:MI:SS'));

INSERT INTO Transaction (TransactionID, PaymentID, OrderID, TransactionTime)
VALUES ('T6015', 'Py8005', 'O-1005', TO_TIMESTAMP('10-Mar-2025 21:57:55', 'DD-Mon-YYYY HH24:MI:SS'));

COMMIT;