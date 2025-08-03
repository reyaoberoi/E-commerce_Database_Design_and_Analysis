CREATE DATABASE DBMS_Forsarees;
use DBMS_Forsarees;
CREATE TABLE Product (
    Product_ID VARCHAR(5) PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Description TEXT,
    Fabric ENUM('Cotton', 'Silk', 'Cotton Silk') NOT NULL,
    Weave ENUM('Kalamkari', 'Kantha', 'Chanderi Cotton', 'Pochampally', 'Ajrakh Cotton') NOT NULL,
    Color ENUM('Red', 'Green', 'Blue', 'Yellow', 'Black') NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL,
    Published BOOLEAN DEFAULT TRUE
);

CREATE TABLE Customer (
    Customer_ID VARCHAR(5) PRIMARY KEY,
    First_Name VARCHAR(100) NOT NULL,
    Last_Name VARCHAR(100),
    Email VARCHAR(255) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Accepts_Email_Marketing BOOLEAN DEFAULT FALSE,
    Accepts_SMS_Marketing BOOLEAN DEFAULT FALSE,
    Total_Spent DECIMAL(10, 2) DEFAULT 0.00,
    Total_Orders INT DEFAULT 0,
    Note TEXT
);

CREATE TABLE Address (
    Address_ID VARCHAR(5) PRIMARY KEY,
    Customer_ID VARCHAR(5),
    Address_Line1 VARCHAR(255) NOT NULL,
    Address_Line2 VARCHAR(255),
    City VARCHAR(100) NOT NULL,
    State VARCHAR(100) NOT NULL,
    Zip VARCHAR(10) NOT NULL,
    Country VARCHAR(100) NOT NULL,
    Default_Address BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);


CREATE TABLE `Order` (
    Order_ID VARCHAR(5) PRIMARY KEY,
    Customer_ID VARCHAR(5),
    Order_Date DATE NOT NULL,
    Order_Status ENUM('Pending', 'Processing', 'Completed', 'Cancelled') DEFAULT 'Pending',
    Total_Amount DECIMAL(10, 2) NOT NULL,
    Payment_Status ENUM('Pending', 'Paid', 'Failed') DEFAULT 'Pending',
    Discount_Applied DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

CREATE TABLE OrderItem (
    OrderItem_ID VARCHAR(6) PRIMARY KEY,
    Order_ID VARCHAR(5),
    Product_ID VARCHAR(5),
    Quantity INT NOT NULL,
    Price_Per_Item DECIMAL(10, 2) NOT NULL,
    Discount_Per_Item DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (Order_ID) REFERENCES `Order`(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

CREATE TABLE Payment (
    Payment_ID VARCHAR(5) PRIMARY KEY,
    Order_ID VARCHAR(5),
    Payment_Method ENUM('Credit Card', 'Debit Card', 'Net Banking', 'UPI', 'Cash on Delivery') NOT NULL,
    Payment_Status ENUM('Pending', 'Completed', 'Failed') DEFAULT 'Pending',
    Amount_Paid DECIMAL(10, 2) NOT NULL,
    Amount_Pending DECIMAL(10, 2) DEFAULT 0.00,
    Transaction_Date DATE NOT NULL,
    FOREIGN KEY (Order_ID) REFERENCES `Order`(Order_ID)
);

CREATE TABLE SocialMedia (
    SocialMedia_ID VARCHAR(6) PRIMARY KEY,
    Product_ID VARCHAR(5),
    Platform ENUM('Facebook', 'Instagram', 'Twitter', 'Pinterest') NOT NULL,
    Engagement_Likes INT DEFAULT 0,
    Engagement_Shares INT DEFAULT 0,
    Engagement_Comments INT DEFAULT 0,
    Promotion_Type ENUM('Organic', 'Paid') NOT NULL,
    Sales_Attributed_To_Ad INT DEFAULT 0,
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

CREATE TABLE CustomerActivity (
    Activity_ID VARCHAR(6) PRIMARY KEY,
    Customer_ID VARCHAR(5),
    Last_Login DATE,
    Browsing_History TEXT,
    Wishlist_Items TEXT,
    Abandoned_Cart_Count INT DEFAULT 0,
    Average_Session_Duration INT DEFAULT 0,
    Referral_Source VARCHAR(255),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

CREATE TABLE ReturnsAndRefunds (
    Return_ID VARCHAR(5) PRIMARY KEY,
    Order_ID VARCHAR(5),
    Product_ID VARCHAR(5),
    Return_Reason TEXT,
    Refund_Amount DECIMAL(10,2),
    Refund_Status ENUM('Pending', 'Completed', 'Rejected') DEFAULT 'Pending',
    Return_Date DATE,
    FOREIGN KEY (Order_ID) REFERENCES `Order`(Order_ID) ON DELETE CASCADE,
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID) ON DELETE CASCADE
);

CREATE TABLE LoyaltyProgram (
    Loyalty_ID VARCHAR(5) PRIMARY KEY,
    Customer_ID VARCHAR(5),
    Membership_Level ENUM('Bronze', 'Silver', 'Gold', 'Platinum') DEFAULT 'Bronze',
    Reward_Points INT DEFAULT 0,
    Last_Redeemed DATE,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID) ON DELETE CASCADE
);

DESC Product;
DESC Customer;
DESC Address;
DESC `Order`;
DESC OrderItem;
DESC Payment;
DESC SocialMedia;
DESC CustomerActivity;
DESC ReturnsAndRefunds;
DESC LoyaltyProgram;

-- Insert into Product 
INSERT INTO Product (Product_ID, Title, Description, Fabric, Weave, Color, Price, Stock, Published) VALUES
('P001', 'Gold Lotus Modal Silk Ajrakh', 'Handcrafted Ajrakh block print on soft modal silk.', 'Silk', 'Ajrakh Cotton', 'Yellow', 6500.00, 15, 1),
('P002', 'Black Linen Zari Saree', 'Elegant black linen saree with zari work.', 'Cotton', 'Pochampally', 'Black', 4000.00, 20, 1),
('P003', 'Pink Ekla Cholo Stole', 'Soft pink stole from Ekla Cholo collection.', 'Cotton', 'Kalamkari', 'Red', 1040.00, 30, 1),
('P004', 'Dark Grey Silk Sozni Kashmiri', 'Silk saree with Kashmiri Sozni embroidery.', 'Silk', 'Kantha', 'Black', 15000.00, 10, 1),
('P005', 'Yellow Silk Ajrakh', 'Authentic Ajrakh print on yellow silk.', 'Silk', 'Ajrakh Cotton', 'Yellow', 7000.00, 12, 1),
('P006', 'Muave Pochampally Ikat Silk', 'Pochampally Ikat weaving in mulberry silk.', 'Silk', 'Pochampally', 'Blue', 12000.00, 8, 1),
('P007', 'Sage Green Chanderi Silk', 'Chanderi silk saree in sage green.', 'Silk', 'Chanderi Cotton', 'Green', 14500.00, 5, 1),
('P008', 'Green Applique Cotton', 'Green cotton saree with Barmer applique work.', 'Cotton', 'Kantha', 'Green', 3500.00, 18, 1),
('P009', 'Brown Stripes Kota Block Print', 'Kota cotton saree with Dabu print.', 'Cotton', 'Kalamkari', 'Red', 3000.00, 25, 1),
('P010', 'Sage Green Jamdani Cotton', 'Jamdani cotton saree with woven motifs.', 'Cotton', 'Chanderi Cotton', 'Green', 5500.00, 15, 1);





-- Insert into Customer 
INSERT INTO Customer (Customer_ID, First_Name, Last_Name, Email, Phone, Accepts_Email_Marketing, Accepts_SMS_Marketing, Total_Spent, Total_Orders, Note) VALUES
('C001', 'Rahul', 'Sharma', 'rahul.sharma@example.com', '9876543210', TRUE, TRUE, 12000.00, 5, 'Frequent Buyer'),
('C002', 'Neha', 'Gupta', 'neha.gupta@example.com', '9823456789', TRUE, FALSE, 8000.00, 3, 'Regular'),
('C003', 'Anita', 'Patel', 'anita.patel@example.com', '9834567890', FALSE, TRUE, 5000.00, 2, 'VIP'),
('C004', 'Amit', 'Verma', 'amit.verma@example.com', '9812345678', TRUE, FALSE, 4000.00, 1, 'New Customer'),
('C005', 'Priya', 'Singh', 'priya.singh@example.com', '9887654321', TRUE, TRUE, 15000.00, 6, 'Frequent Buyer'),
('C006', 'Ravi', 'Kumar', 'ravi.kumar@example.com', '9876543001', FALSE, FALSE, 7000.00, 4, 'Regular'),
('C007', 'Pooja', 'Iyer', 'pooja.iyer@example.com', '9822005003', TRUE, TRUE, 20000.00, 8, 'VIP'),
('C008', 'Sanjay', 'Mehta', 'sanjay.mehta@example.com', '9898001234', FALSE, FALSE, 6000.00, 2, 'Regular'),
('C009', 'Kiran', 'Desai', 'kiran.desai@example.com', '9867554321', TRUE, FALSE, 9000.00, 4, 'Frequent Buyer'),
('C010', 'Swati', 'Joshi', 'swati.joshi@example.com', '9845567890', FALSE, TRUE, 4500.00, 1, 'New Customer');

-- Insert into Address
INSERT INTO Address (Address_ID, Customer_ID, Address_Line1, City, State, Zip, Country, Default_Address) VALUES
('A001', 'C001', '123 MG Road', 'Mumbai', 'Maharashtra', '400001', 'India', TRUE),
('A002', 'C002', '45 Park Street', 'Kolkata', 'West Bengal', '700016', 'India', TRUE),
('A003', 'C003', '678 Anna Salai', 'Chennai', 'Tamil Nadu', '600002', 'India', TRUE),
('A004', 'C004', '56 Brigade Road', 'Bangalore', 'Karnataka', '560001', 'India', TRUE),
('A005', 'C005', '88 Connaught Place', 'Delhi', 'Delhi', '110001', 'India', TRUE),
('A006', 'C006', '9 Law Garden', 'Ahmedabad', 'Gujarat', '380006', 'India', TRUE),
('A007', 'C007', '34 Banjara Hills', 'Hyderabad', 'Telangana', '500034', 'India', TRUE),
('A008', 'C008', '22 Koregaon Park', 'Pune', 'Maharashtra', '411001', 'India', TRUE),
('A009', 'C009', '65 Elliot Road', 'Kolkata', 'West Bengal', '700017', 'India', TRUE),
('A010', 'C010', '98 Malabar Hill', 'Mumbai', 'Maharashtra', '400006', 'India', TRUE);


-- Insert into Order
INSERT INTO `Order` (Order_ID, Customer_ID, Order_Date, Order_Status, Total_Amount, Payment_Status, Discount_Applied) VALUES
('O001', 'C001', '2024-01-12', 'Processing', 5300.34, 'Paid', 430.64),
('O002', 'C002', '2024-03-21', 'Completed', 6593.00, 'Paid', 406.56),
('O003', 'C003', '2024-03-16', 'Cancelled', 3665.53, 'Paid', 495.09),
('O004', 'C004', '2024-03-16', 'Processing', 4520.97, 'Paid', 436.27),
('O005', 'C005', '2024-02-14', 'Completed', 13884.90, 'Paid', 343.47),
('O006', 'C006', '2024-02-10', 'Processing', 6071.62, 'Pending', 321.83),
('O007', 'C007', '2024-01-07', 'Pending', 7221.71, 'Paid', 435.13),
('O008', 'C008', '2024-02-17', 'Pending', 16450.27, 'Paid', 430.61),
('O009', 'C009', '2024-02-14', 'Processing', 15288.61, 'Pending', 96.83),
('O010', 'C010', '2024-01-10', 'Processing', 3362.52, 'Paid', 445.53);

-- Insert into OrderItem
INSERT INTO OrderItem (OrderItem_ID, Order_ID, Product_ID, Quantity, Price_Per_Item, Discount_Per_Item) VALUES
('OI001', 'O001', 'P007', 4, 7217.29, 210.77),
('OI002', 'O004', 'P002', 4, 3234.12, 483.01),
('OI003', 'O009', 'P009', 4, 3025.44, 101.53),
('OI004', 'O008', 'P004', 2, 7669.45, 172.18),
('OI005', 'O005', 'P006', 1, 6519.28, 137.23),
('OI006', 'O004', 'P010', 1, 2011.73, 257.38),
('OI007', 'O008', 'P007', 2, 4902.63, 368.86),
('OI008', 'O008', 'P002', 4, 3504.96, 192.05),
('OI009', 'O002', 'P005', 4, 2759.83, 491.71),
('OI010', 'O001', 'P007', 2, 5600.24, 442.99);

-- Insert into Payment 
INSERT INTO Payment (Payment_ID, Order_ID, Payment_Method, Payment_Status, Amount_Paid, Amount_Pending, Transaction_Date) VALUES
('PY001', 'O001', 'Credit Card', 'Completed', 4500.00, 0.00, '2024-03-05'),
('PY002', 'O002', 'UPI', 'Pending', 0.00, 6593.00, '2024-03-21'),
('PY003', 'O003', 'Debit Card', 'Completed', 3665.53, 0.00, '2024-03-16'),
('PY004', 'O004', 'Net Banking', 'Completed', 4520.97, 0.00, '2024-03-16'),
('PY005', 'O005', 'Cash on Delivery', 'Completed', 13884.90, 0.00, '2024-02-14'),
('PY006', 'O006', 'Credit Card', 'Pending', 0.00, 6071.62, '2024-02-10'),
('PY007', 'O007', 'Debit Card', 'Completed', 7221.71, 0.00, '2024-01-07'),
('PY008', 'O008', 'UPI', 'Completed', 16450.27, 0.00, '2024-02-17'),
('PY009', 'O009', 'Net Banking', 'Pending', 0.00, 15288.61, '2024-02-14'),
('PY010', 'O010', 'Cash on Delivery', 'Completed', 3362.52, 0.00, '2024-01-10');



-- Insert into SocialMedia
INSERT INTO SocialMedia (SocialMedia_ID, Product_ID, Platform, Engagement_Likes, Engagement_Shares, Engagement_Comments, Promotion_Type, Sales_Attributed_To_Ad) VALUES
('SM101', 'P001', 'Instagram', 5000, 200, 150, 'Paid', 1200),
('SM102', 'P002', 'Facebook', 3000, 100, 80, 'Organic', 800),
('SM103', 'P003', 'Twitter', 4000, 150, 120, 'Paid', 950),
('SM104', 'P004', 'Pinterest', 2500, 80, 60, 'Organic', 600),
('SM105', 'P005', 'Instagram', 7000, 300, 250, 'Paid', 1500),
('SM106', 'P006', 'Facebook', 5500, 250, 200, 'Organic', 1100),
('SM107', 'P007', 'Twitter', 6200, 270, 220, 'Paid', 1300),
('SM108', 'P008', 'Pinterest', 2900, 90, 70, 'Organic', 700),
('SM109', 'P009', 'Instagram', 8000, 350, 300, 'Paid', 1800),
('SM110', 'P010', 'Facebook', 3300, 120, 100, 'Organic', 900);

-- Insert into CustomerActivity
INSERT INTO CustomerActivity (Activity_ID, Customer_ID, Last_Login, Browsing_History, Wishlist_Items, Abandoned_Cart_Count, Average_Session_Duration, Referral_Source) VALUES
('CA001', 'C001', '2024-03-10', 'Sarees, Handloom', 'Wishlist Item 1', 2, 120, 'Google'),
('CA002', 'C002', '2024-03-12', 'Silk Sarees', 'Wishlist Item 2', 1, 90, 'Instagram'),
('CA003', 'C003', '2024-03-15', 'Cotton Sarees', 'Wishlist Item 3', 3, 150, 'Facebook'),
('CA004', 'C004', '2024-03-16', 'Handwoven Sarees', 'Wishlist Item 4', 0, 80, 'YouTube'),
('CA005', 'C005', '2024-03-18', 'Printed Sarees', 'Wishlist Item 5', 1, 110, 'Google'),
('CA006', 'C006', '2024-03-20', 'Chanderi Sarees', 'Wishlist Item 6', 2, 130, 'Instagram'),
('CA007', 'C007', '2024-03-22', 'Jamdani Sarees', 'Wishlist Item 7', 3, 140, 'Facebook'),
('CA008', 'C008', '2024-03-25', 'Banarasi Sarees', 'Wishlist Item 8', 1, 100, 'YouTube'),
('CA009', 'C009', '2024-03-27', 'Embroidered Sarees', 'Wishlist Item 9', 2, 125, 'Google'),
('CA010', 'C010', '2024-03-29', 'Ikat Sarees', 'Wishlist Item 10', 0, 85, 'Instagram');

-- Insert into ReturnsAndRefunds
INSERT INTO ReturnsAndRefunds (Return_ID, Order_ID, Product_ID, Return_Reason, Refund_Amount, Refund_Status, Return_Date) VALUES
('R001', 'O002', 'P002', 'Defective product', 3000.00, 'Pending', '2024-03-12'),
('R002', 'O004', 'P004', 'Color mismatch', 4500.00, 'Completed', '2024-03-15'),
('R003', 'O006', 'P006', 'Fabric issue', 3200.00, 'Rejected', '2024-03-17'),
('R004', 'O008', 'P008', 'Wrong item delivered', 2800.00, 'Pending', '2024-03-19'),
('R005', 'O010', 'P010', 'Customer changed mind', 5000.00, 'Completed', '2024-03-21'),
('R006', 'O001', 'P001', 'Defective product', 3500.00, 'Rejected', '2024-03-23'),
('R007', 'O003', 'P003', 'Fabric issue', 2700.00, 'Pending', '2024-03-25'),
('R008', 'O005', 'P005', 'Color mismatch', 3300.00, 'Completed', '2024-03-27'),
('R009', 'O007', 'P007', 'Wrong item delivered', 2900.00, 'Pending', '2024-03-29'),
('R010', 'O009', 'P009', 'Customer changed mind', 4000.00, 'Rejected', '2024-03-31');

-- Insert into LoyaltyProgram
INSERT INTO LoyaltyProgram (Loyalty_ID, Customer_ID, Membership_Level, Reward_Points, Last_Redeemed) VALUES
('LP001', 'C001', 'Gold', 5000, '2024-02-14'),
('LP002', 'C002', 'Silver', 3000, '2024-03-01'),
('LP003', 'C003', 'Bronze', 2000, '2024-03-05'),
('LP004', 'C004', 'Platinum', 7000, '2024-03-10'),
('LP005', 'C005', 'Gold', 5500, '2024-03-15'),
('LP006', 'C006', 'Silver', 3500, '2024-03-20'),
('LP007', 'C007', 'Bronze', 1500, '2024-03-25'),
('LP008', 'C008', 'Platinum', 7500, '2024-03-28'),
('LP009', 'C009', 'Gold', 6000, '2024-03-30'),
('LP010', 'C010', 'Silver', 4000, '2024-03-31');


SELECT * FROM Product;
SELECT * FROM Customer;
SELECT * FROM Address;
SELECT * FROM `Order`;
SELECT * FROM OrderItem;
SELECT * FROM Payment;
SELECT * FROM SocialMedia;
SELECT * FROM CustomerActivity;
SELECT * FROM ReturnsAndRefunds;
SELECT * FROM LoyaltyProgram;


-- Best-Selling Products
SELECT P.Product_ID, P.Title, SUM(OI.Quantity) AS Total_Sold, SUM(OI.Quantity * OI.Price_Per_Item) AS Total_Revenue
FROM OrderItem OI
JOIN Product P ON OI.Product_ID = P.Product_ID
GROUP BY P.Product_ID, P.Title
ORDER BY Total_Sold DESC
LIMIT 5;

-- Customer Lifetime Value (CLV)
SELECT C.Customer_ID, CONCAT(C.First_Name, ' ', C.Last_Name) AS Customer_Name, SUM(O.Total_Amount) AS Lifetime_Spend
FROM `Order` O
JOIN Customer C ON O.Customer_ID = C.Customer_ID
GROUP BY C.Customer_ID
ORDER BY Lifetime_Spend DESC
LIMIT 10;

-- Payment Status Breakdown
SELECT Payment_Status, COUNT(*) AS Payment_Count, SUM(Amount_Paid) AS Total_Paid, SUM(Amount_Pending) AS Total_Pending
FROM Payment
GROUP BY Payment_Status;


-- Impact of Discounts on Sales
SELECT ROUND(AVG(Discount_Applied), 2) AS Avg_Discount, SUM(Total_Amount) AS Total_Revenue
FROM `Order`;

-- Social Media Impact on Sales
SELECT SM.Platform, SUM(SM.Engagement_Likes + SM.Engagement_Shares + SM.Engagement_Comments) AS Total_Engagement, 
       SUM(SM.Sales_Attributed_To_Ad) AS Sales_From_Ads
FROM SocialMedia SM
GROUP BY SM.Platform
ORDER BY Sales_From_Ads DESC;


-- Customer Orders & Returns Analysis

SELECT C.Customer_ID, CONCAT(C.First_Name, ' ', C.Last_Name) AS Customer_Name, COUNT(DISTINCT O.Order_ID) AS Total_Orders,
       COUNT(DISTINCT R.Return_ID) AS Total_Returns
FROM Customer C
LEFT JOIN `Order` O ON C.Customer_ID = O.Customer_ID
LEFT JOIN ReturnsAndRefunds R ON O.Order_ID = R.Order_ID
GROUP BY C.Customer_ID
ORDER BY Total_Returns DESC
LIMIT 10;

-- Most Returned Products
SELECT P.Product_ID, P.Title, COUNT(R.Return_ID) AS Total_Returns
FROM ReturnsAndRefunds R
JOIN Product P ON R.Product_ID = P.Product_ID
GROUP BY P.Product_ID
ORDER BY Total_Returns DESC
LIMIT 5;

-- Orders Pending Payment
SELECT O.Order_ID, C.First_Name, C.Last_Name, O.Total_Amount, P.Amount_Pending
FROM `Order` O
JOIN Payment P ON O.Order_ID = P.Order_ID
JOIN Customer C ON O.Customer_ID = C.Customer_ID
WHERE P.Payment_Status = 'Pending';


-- Customers with Abandoned Carts
SELECT C.Customer_ID, CONCAT(C.First_Name, ' ', C.Last_Name) AS Customer_Name, 
       CA.Abandoned_Cart_Count, CA.Average_Session_Duration
FROM Customer C
JOIN CustomerActivity CA ON C.Customer_ID = CA.Customer_ID
WHERE CA.Abandoned_Cart_Count > 0
ORDER BY CA.Abandoned_Cart_Count DESC;

-- Loyalty Program Analysis
SELECT Membership_Level, COUNT(*) AS Customer_Count, AVG(Reward_Points) AS Avg_Points
FROM LoyaltyProgram
GROUP BY Membership_Level;


-- give the details of customers- silver membership and how many of the orders placed by them have come under the return and refund category
SELECT C.Customer_ID,  CONCAT(C.First_Name, ' ', C.Last_Name) AS Customer_Name, COUNT(R.Return_ID) AS Total_Returns 
FROM Customer C
JOIN `Order` O ON O.Customer_ID = C.Customer_ID
JOIN ReturnsAndRefunds R ON R.Order_ID = O.Order_ID
JOIN LoyaltyProgram L ON L.Customer_ID = C.Customer_ID
WHERE L.Membership_Level = 'Silver'
GROUP BY C.Customer_ID, Customer_Name;


-- customer pay pending  prod cost> cost green applique cotton
SELECT DISTINCT C.Customer_ID, C.First_Name, C.Last_Name, P.Amount_Pending, PR.Title, PR.Price
FROM Customer C
JOIN `Order` O ON C.Customer_ID = O.Customer_ID
JOIN Payment P ON O.Order_ID = P.Order_ID
JOIN OrderItem OI ON O.Order_ID = OI.Order_ID
JOIN Product PR ON OI.Product_ID = PR.Product_ID
WHERE P.Payment_Status = 'Pending' AND PR.Price > (SELECT Price FROM Product WHERE Title = 'Green Applique Cotton');

