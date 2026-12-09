create database storetrackdb;
use storetrackdb;

create table suppliers(
  supplier_id INT PRIMARY KEY AUTO_INCREMENT,
  supplier_name VARCHAR(100) NOT NULL,
  city VARCHAR(50),
  rating DECIMAL(2,1), 
  status INT
);

create table supplier_contact(
  contact_id INT PRIMARY KEY AUTO_INCREMENT,
  contact_name VARCHAR(130) NOt NULL,
  phone_no VARCHAR(100),
  supplier_id INT,
  designation VARCHAR(50),
  email VARCHAR(120),
  FOREIGN KEY(supplier_id) REFERENCES suppliers(suppliers_id) 
);

create table categories(
  category_id INT PRIMARY KEY AUTO_INCREMENT,
  category_name VARCHAR(70) NOT NULL,
  description VARCHAR(255)
);

create table Products(
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  units VARCHAR(30) UNIQUE NOT NULL,
  product_name VARCHAR(100) NOT NULL,
  category_id INT,
  prices_units DECIMAL(10,2),
  Reorder INT NOT NULL
);

create table wareHouses(
 warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
 warehouse_name VARCHAR(120) NOT NULL,
 location VARCHAR(100) NOT NULL,
 qty_units INT
);

create table wareHouseStorage_location(
  location_id INT PRIMARY KEY AUTO_INCREMENT,
  warehouse_id INT,
  zone VARCHAR(30),
  Aisle_bin VARCHAR(30),
  FOREIGN KEY (warehouse_id) REFERENCES wareHouses(warehouse_id)
);

create table Inventory_Stock(
   Stock_id INT PRIMARY KEY AUTO_INCREMENT,
   product_id INT,
   warehouse_id INT,
   location_id INT,
   quantity_available INT NOT NULL,
   last_updated DATE,
   FOREIGN KEY (product_id) REFERENCES Products(product_id),
   FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
   FOREIGN KEY (location_id) REFERENCES wareHouseStorage(location_id)
);

create table purchase_orders(
orders_id INT PRIMARY KEY AUTO_INCREMENT,
supplier_id INT,
warehouse_id INT,
order_date DATE NOT NULL,
expected_deliver_date DATE,
status ENUM('pending','partially recieved','completed','cancelled'),
FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id),
FOREIGN KEY (warehouse_id) REFERENCES warHouses(warehouse_id)                                                                                                                           
);

create table added_order_items(
   item_id INT PRIMARY KEY AUTO_INCREMENT,
   orders_id INT,
   product_id INT,
   qty INT NOT NULL,
   price DECIMAL(10,2) NOT NULL,
   FOREIGN KEY(orders_Id) REFERENCES purchase_orders,
   FOREIGN KEY(product_id) REFERENCES Products
);

create table Bill(
bill_id INT PRIMARY KEY AUTO_INCREMENT,
product_id INT,
delivered_date DATE NOT NULL,
delivered_by VARCHAR(100),
FOREIGN KEY(po_id) REFERENCES purchase_orders
);

create table items_bill(
  bill_id INT PRIMARY KEY AUTO_INCREMENT,
  product_id INT,
  qty_delivered INT NOT NULL,
  FOREIGN KEY(bill_id) REFERENCES Bill,
  FOREIGN KEY(product_id) REFERENCES Products(product_id)  
);

create table dispatch(
  track_id INT PRIMARY KEY AUTO_INCREMENT,
  warehouse_id INT,
  track_date INT,
  track_name VARCHAR(60),
  track_number VARCHAR(50) UNIQUE,
  track_status ENUM('packed','in transit','out for delivery','delayed')
);

create table items_dispatch(
item_id INT PRIMARY KEY AUTO_INCREMENT,
track_id INT,
product_id INT,
item_qty INT NOT NULL,
FOREIGN KEY(dispatch_id) REFERENCES dispatch(track_id),
FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

INSERT INTO suppliers(supplier_name,city,rating,status) VALUES
('TechSupply India','Chennai',4.7,4),
('PureLogistics','Kolkata',4.3,6),
('MetaFabrics','Chennai',4.5,2),
('SafeGear Corp','Chennai',4.8,3);

INSERT INTO supplier_contact(supplier_id,contact_name,designation,phone_no,email) VALUES
(1,'Ankit Bedi', 'Procurement Head','+91-9840123456','ankit@techsupply.in'),
(2,'Rahul Khan', 'Logistics Manager','+91-9721122334','rahul@purelogistics.in'),
(3,'Priya Malhotra','Purchase Officer','+91-983004456','priya@metafabrics.in'),
(4,'Neha Roy', 'Safety Equipment','+91-9841055667','neha@safegearcorp.in');

INSERT INTO categories(category_name,description) VALUES
('Electronics','Sensors,circuit boards,and power units'),
('Packaging','corrugated boxes,bubble wrap and pallets'),
('Safety Gear','Helmets,gloves and reflective vests'),
('Machinery Parts','Bearings,belts,and industrial valves');

INSERT INTO Products(product_name,category_id,prices_units,Reorder) VALUES
('Industrial Barcode Scanner',1,4500.00,15),
('Smart Iot Temp Sensor',1,1200.00,30),
('Heavy Duty Carton (50-Pack)',2,850.00,50),
('High-Visibility Safety Vest',3,250.00,40),
('Steel Ball Bearing Set',4,600.00,25);


INSERT INTO wareHouses(warehouse_name,location_city,qty_units) VALUES
('North Hub - Punjab','Amritsar',50000),
('Central Hub - NCR', 'Gurugram',80000),
('West Hub - Maharashtra','Pune',65000);


