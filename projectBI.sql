# CREATE database project_bi;
#
# use project_bi;

CREATE TABLE `Dim_Delivery` (
  `Delivery_ID` int PRIMARY KEY,
  `Delivery_status` varchar(255),
  `Late_delivery_risk` varchar(255)
);

CREATE TABLE `Dim_Product` (
  `Product_ID` int PRIMARY KEY,
  `Product_name` varchar(255),
  `Product_price` decimal,
  `Product_status` varchar(255),
  `Category_name` varchar(255),
  `Department_name` varchar(255)
);

CREATE TABLE `Dim_Customer` (
  `Customer_ID` int PRIMARY KEY,
  `Sales_per_customer` decimal,
  `Customer_fname` varchar(255),
  `Customer_city` varchar(255),
  `Customer_country` varchar(255),
  `Customer_segment` varchar(255),
  `Customer_state` varchar(255)
);

CREATE TABLE `Dim_Shipping` (
  `Shipping_ID` int PRIMARY KEY,
  `Days_for_shipping_actual` int,
  `Days_for_shipping_scheduled` int,
  `Shipping_date` datetime,
  `Shipping_mode` varchar(255)
);

CREATE TABLE `Dim_Order` (
  `Order_ID` int PRIMARY KEY,
  `Benefit_per_order` decimal,
  `Order_city` varchar(255),
  `Order_country` varchar(255),
  `Order_date` datetime,
  `Order_type` varchar(255),
  `Order_item_discount_rate` decimal,
  `Order_item_product_price` decimal,
  `Order_item_profit_ratio` decimal,
  `Order_region` varchar(255),
  `Order_state` varchar(255),
  `Order_status` varchar(255)
);

CREATE TABLE `FACT_TABLE` (
  `Delivery_ID` int,
  `Product_ID` int,
  `Customer_ID` int,
  `Order_ID` int,
  `Shipping_ID` int,
  `Order_item_discount` decimal,
  `Order_item_quantity` int,
  `Sales` decimal
);

ALTER TABLE `FACT_TABLE` ADD FOREIGN KEY (`Delivery_ID`) REFERENCES `Dim_Delivery` (`Delivery_ID`);

ALTER TABLE `FACT_TABLE` ADD FOREIGN KEY (`Product_ID`) REFERENCES `Dim_Product` (`Product_ID`);

ALTER TABLE `FACT_TABLE` ADD FOREIGN KEY (`Customer_ID`) REFERENCES `Dim_Customer` (`Customer_ID`);

ALTER TABLE `FACT_TABLE` ADD FOREIGN KEY (`Order_ID`) REFERENCES `Dim_Order` (`Order_ID`);

ALTER TABLE `FACT_TABLE` ADD FOREIGN KEY (`Shipping_ID`) REFERENCES `Dim_Shipping` (`Shipping_ID`);

-- 1. Matikan pengecekan Foreign Key agar bisa edit struktur
SET FOREIGN_KEY_CHECKS = 0;

-- 2. Kosongkan semua tabel (Wajib, agar hitungan mulai dari 1 lagi)
-- Hapus Fact Table dulu karena dia anak dari tabel lain
TRUNCATE TABLE FACT_TABLE;
TRUNCATE TABLE Dim_Delivery;
TRUNCATE TABLE Dim_Product;
TRUNCATE TABLE Dim_Customer;
TRUNCATE TABLE Dim_Shipping;
TRUNCATE TABLE Dim_Order;

-- 3. Ubah semua Primary Key menjadi AUTO_INCREMENT
ALTER TABLE Dim_Delivery MODIFY COLUMN Delivery_ID INT AUTO_INCREMENT;
ALTER TABLE Dim_Product  MODIFY COLUMN Product_ID  INT AUTO_INCREMENT;
ALTER TABLE Dim_Customer MODIFY COLUMN Customer_ID INT AUTO_INCREMENT;
ALTER TABLE Dim_Shipping MODIFY COLUMN Shipping_ID INT AUTO_INCREMENT;
ALTER TABLE Dim_Order    MODIFY COLUMN Order_ID    INT AUTO_INCREMENT;

-- 4. Nyalakan kembali keamanan Foreign Key
SET FOREIGN_KEY_CHECKS = 1;