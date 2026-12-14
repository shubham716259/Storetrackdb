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
  FOREIGN KEY(supplier_id) REFERENCES suppliers(supplier_id)
);

create table categories(
  category_id INT PRIMARY KEY AUTO_INCREMENT,
  category_name VARCHAR(70) NOT NULL,
  description VARCHAR(255)
);

create table Products(
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  product_name VARCHAR(100) NOT NULL,
  category_id INT,
  prices_units DECIMAL(10,2) NOT NULL,
  Reorder INT NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories(category_id)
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
   quantity_avail INT NOT NULL,
   last_updated DATE,
   FOREIGN KEY (product_id) REFERENCES Products(product_id),
   FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
   FOREIGN KEY (location_id) REFERENCES wareHouseStorage_location(location_id)
);

create table purchase_orders(
orders_id INT PRIMARY KEY AUTO_INCREMENT,
supplier_id INT,
warehouse_id INT,
order_date DATE NOT NULL,
expected_deliver_date DATE,
status ENUM('pending','partially recieved','completed','cancelled'),
FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id),
FOREIGN KEY (warehouse_id) REFERENCES wareHouses(warehouse_id)                                                                                                                           
);

create table added_order_items(
   item_id INT PRIMARY KEY AUTO_INCREMENT,
   orders_id INT,
   product_id INT,
   qty INT NOT NULL,
   price DECIMAL(10,2) NOT NULL,
   FOREIGN KEY(orders_Id) REFERENCES purchase_orders(orders_Id),
   FOREIGN KEY(product_id) REFERENCES Products(product_id)
);


CREATE TABLE Bill(
  bill_id INT PRIMARY KEY AUTO_INCREMENT,
  orders_id INT,
  delivered_date DATE NOT NULL,
  delivered_by VARCHAR(100),
  item_condition VARCHAR(400),
  FOREIGN KEY(orders_id) REFERENCES purchase_orders(orders_id)
);

CREATE TABLE items_bill(
  item_bill_id INT PRIMARY KEY AUTO_INCREMENT,
  bill_id INT,
  product_id INT,
  qty_delivered INT NOT NULL,
  FOREIGN KEY(bill_id) REFERENCES Bill(bill_id),
  FOREIGN KEY(product_id) REFERENCES Products(product_id)
);


create table dispatch(
  track_id INT PRIMARY KEY AUTO_INCREMENT,
  warehouse_id INT,
  track_date DATE,
  track_name VARCHAR(60),
  track_number VARCHAR(50) UNIQUE,
  track_status ENUM('packed','in transit','out for delivery','delayed','delivered'),
  FOREIGN KEY (warehouse_id) REFERENCES wareHouses(warehouse_id)
);

create table items_dispatch(
item_id INT PRIMARY KEY AUTO_INCREMENT,
track_id INT,
product_id INT,
item_qty INT NOT NULL,
FOREIGN KEY(track_id) REFERENCES dispatch(track_id),
FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

INSERT INTO suppliers(supplier_name,city,rating,status) VALUES
('TechSupply India','Mumbai',4.7,4),
('PureLogistics','Kolkata',4.3,6),
('MetaFabrics','Delhi',4.5,2),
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


INSERT INTO wareHouses(warehouse_name,location,qty_units) VALUES
('North Hub - Punjab','Amritsar',50000),
('Central Hub - NCR', 'Gurugram',80000),
('West Hub - Maharashtra','Pune',65000);

INSERT INTO wareHouseStorage_location(warehouse_id,zone,Aisle_bin) VALUES
(1, 'Z-A', 'Aisle 01 - Bin 04'),
(1, 'Z-B', 'Aisle 03 - Bin 12'),
(2, 'Z-A', 'Aisle 02 - Bin 01'),
(2, 'Z-C', 'Aisle 05 - Bin 09'),
(3, 'Z-A', 'Aisle 01 - Bin 02');


INSERT INTO Inventory_stock(product_id,warehouse_id,location_id,quantity_avail,last_updated) VALUES
(1, 1, 1, 8, '2026-11-10'), 
(2, 1, 2, 45, '2026-11-10'),
(3, 2, 3, 32, '2026-11-09'),  
(4, 2, 4, 120, '2026-11-11'),
(5, 3, 5, 18, '2026-11-08');


INSERT INTO purchase_orders(supplier_id,warehouse_id,order_date,expected_deliver_date,status) VALUES
 (2, 1, '2026-11-01', '2026-11-06', 'Completed'),
(3, 2, '2026-11-05', '2026-11-07', 'Completed'),
(2, 1, '2026-11-10', '2026-11-15', 'Pending'),       
(1, 3, '2026-11-11', '2026-11-14', 'Pending');      


INSERT INTO added_order_items(orders_id,product_id,qty,price) VALUES
(1, 1, 20, 4450.00),
(1, 2, 50, 1180.00),
(2, 3, 100, 840.00),
(3, 1, 25, 4500.00),
(4, 5, 40, 590.00);

INSERT INTO Bill(orders_id,delivered_date,delivered_by,item_condition) VALUES
(1,'2026-11-06','Manpreet Singh','All items intact, verified serials'),
(2,'2026-11-08','Deepak Verma','Delivered 1 day late, packaging good'),
(3,'2026-11-15','Rohit Verma','All scanners intact, serials verified'),
(4,'2026-11-16','Sandeep Singh','Delivered 2 days late, packaging good');


INSERT INTO items_bill(bill_id,product_id,qty_delivered) VALUES
(1,1,20),
(1,2,50),
(2,3,100),
(3,1,25),
(4,5,40);


INSERT INTO dispatch(warehouse_id,track_name,track_date,track_number,track_status) VALUES
(1, 'RetailMart Ludhiana', '2026-11-09','BD99887766', 'delivered'),
(2, 'MetroStore Noida', '2026-11-11', 'DL55443322', 'In transit'),
(2, 'QuickShop Jaipur', '2026-11-12', 'SE11223344', 'packed');

INSERT INTO items_dispatch(track_id,product_id,item_qty) VALUES
(1, 1, 12),
(1, 2, 5),
(2, 3, 68),
(3, 4, 30);

-- ALTER TABLE Products
-- DROP COLUMN units;

-- ALTER TABLE dispatch
-- MODIFY track_date DATE;

-- ALTER TABLE dispatch
-- MODIFY track_status ENUM(
--     'packed',
--     'in transit',
--     'out for delivery',
--     'delayed',
--     'delivered'
-- );

-- Delimiter //
-- CREATE PROCEDURE getallrows()
-- BEGIN 
-- SELECT * FROM suppliers;
--     SELECT * FROM supplier_contact;
--     SELECT * FROM categories;
--     SELECT * FROM Products;
--     SELECT * FROM wareHouses;
--     SELECT * FROM wareHouseStorage_location;
--     SELECT * FROM Inventory_Stock;
--     SELECT * FROM purchase_orders;
--     SELECT * FROM added_order_items;
--     SELECT * FROM Bill;
--     SELECT * FROM items_bill;
--     SELECT * FROM dispatch;
--     SELECT * FROM items_dispatch;
--   END //
-- CALL getallrows();
-- -- ALTER TABLE Bill ADD COLUMN item_condition VARCHAR(400);-- 


-- -- UPDATE suppliers
-- -- SET city = 'Delhi'
-- -- where supplier_id = 3;

DELIMITER //

CREATE PROCEDURE sp_receive_order(IN p_orders_id INT)
BEGIN

    DECLARE v_prod INT;
    DECLARE v_qty INT;
    DECLARE v_wh INT;
    DECLARE v_status VARCHAR(30);
    DECLARE done INT DEFAULT 0;

    DECLARE c_items CURSOR FOR
        SELECT product_id, qty
        FROM added_order_items
        WHERE orders_id = p_orders_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    SELECT warehouse_id, status
    INTO v_wh, v_status
    FROM purchase_orders
    WHERE orders_id = p_orders_id
    FOR UPDATE;
    IF v_status <> 'pending' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Order is not pending';
    END IF;
    SET done = 0;

    OPEN c_items;

    read_loop: LOOP

        FETCH c_items INTO v_prod, v_qty;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        IF EXISTS (
            SELECT 1
            FROM inventory_stock
            WHERE product_id = v_prod
            AND warehouse_id = v_wh
        ) THEN

            UPDATE inventory_stock
            SET quantity_avail = quantity_avail + v_qty,
                last_updated = CURDATE()
            WHERE product_id = v_prod
            AND warehouse_id = v_wh
            LIMIT 1;
        ELSE
            INSERT INTO inventory_stock
            (product_id, warehouse_id, quantity_avail, last_updated)
            VALUES
            (v_prod, v_wh, v_qty, CURDATE());
        END IF;
    END LOOP;
    CLOSE c_items;
    UPDATE purchase_orders
    SET status = 'completed'
    WHERE orders_id = p_orders_id;
    COMMIT;
END //
DELIMITER ;
SELECT *
FROM inventory_stock;
CALL sp_receive_order(4);

DELIMITER //
CREATE FUNCTION fn_order_total(p_orders_id INT) RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
  DECLARE v_total DECIMAL(12,2);
  SELECT IFNULL(SUM(qty * price), 0) INTO v_total
    FROM added_order_items WHERE orders_id = p_orders_id;
  RETURN v_total;
END //
DELIMITER ;
 
SELECT orders_id, fn_order_total(orders_id) AS total_amount FROM purchase_orders;

DELIMITER //
CREATE TRIGGER trg_no_negative_stock
BEFORE UPDATE ON inventory_stock
FOR EACH ROW
BEGIN
  IF NEW.quantity_avail < 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock cannot be negative';
  END IF;
END //
DELIMITER ;
UPDATE inventory_stock SET quantity_avail = -3 WHERE stock_id = 1;

UPDATE inventory_stock
SET quantity_avail = 33
WHERE stock_id = 1;

SELECT stock_id, product_id, quantity_avail
FROM inventory_stock
WHERE stock_id = 1;

DELIMITER //
CREATE PROCEDURE sp_dispatch_item(IN p_track INT, IN p_prod INT, IN p_qty INT)
BEGIN
  DECLARE v_wh INT;
  DECLARE v_stock_id INT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SELECT 'Dispatch failed: insufficient or invalid stock' AS message;
  END;
 
  START TRANSACTION;
  SELECT warehouse_id INTO v_wh FROM dispatch WHERE track_id = p_track;
  SELECT stock_id INTO v_stock_id
    FROM inventory_stock
   WHERE product_id = p_prod AND warehouse_id = v_wh
     AND quantity_avail>= p_qty
   ORDER BY quantity_avail DESC LIMIT 1 FOR UPDATE;
 
  IF p_qty <= 0 OR v_stock_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient stock';
  ELSE
    INSERT INTO items_dispatch(track_id, product_id, item_qty) VALUES (p_track, p_prod, p_qty);
    UPDATE inventory_stock SET quantity_avail = quantity_avail - p_qty
     WHERE stock_id = v_stock_id;
    COMMIT;
    SELECT 'Item dispatched successfully' AS message;
  END IF;
END //
DELIMITER ;
CALL sp_dispatch_item(1, 1, 10);
CALL sp_dispatch_item(1, 1, 5000);

DELIMITER //
CREATE PROCEDURE sp_low_stock_report()
BEGIN
  SELECT p.product_id, p.product_name, p.reorder,
         IFNULL(SUM(i.quantity_avail), 0) AS total_stock
    FROM products p
    LEFT JOIN inventory_stock i ON i.product_id = p.product_id
   GROUP BY p.product_id, p.product_name, p.reorder
  HAVING IFNULL(SUM(i.quantity_avail), 0) <= p.reorder;
END //
DELIMITER ;
 
CALL sp_low_stock_report();


SELECT s.supplier_name,
       (SELECT GROUP_CONCAT(contact_name SEPARATOR ', ')
          FROM supplier_contact c
         WHERE c.supplier_id = s.supplier_id) AS contacts,
       COUNT(DISTINCT po.orders_id) AS total_orders,
       SUM(oi.qty * oi.price)       AS total_value
  FROM suppliers s
  JOIN purchase_orders po    ON po.supplier_id = s.supplier_id
  JOIN added_order_items oi  ON oi.orders_id = po.orders_id
 GROUP BY s.supplier_id, s.supplier_name
HAVING SUM(oi.qty * oi.price) > (SELECT AVG(order_value) FROM
        (SELECT SUM(qty * price) AS order_value
           FROM added_order_items GROUP BY orders_id) AS t)
 ORDER BY total_value DESC;

DELIMITER //
CREATE TRIGGER trg_check_po_dates
BEFORE INSERT ON purchase_orders
FOR EACH ROW
BEGIN
  IF NEW.expected_deliver_date IS NOT NULL
     AND NEW.expected_deliver_date < NEW.order_date THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Expected delivery date cannot be before order date';
  END IF;
END //
DELIMITER ;
 
INSERT INTO purchase_orders(supplier_id, warehouse_id, order_date, expected_deliver_date, status)
VALUES (2, 2, '2026-12-01', '2026-11-01', 'pending');

CREATE TABLE temp_notes (
  note_id INT PRIMARY KEY,
  note_text VARCHAR(50)
);
-- LTER TABLE temp_notes ADD COLUMN created_by VARCHAR(40);
-- ALTER TABLE temp_notes MODIFY note_text VARCHAR(200) NOT NULL;
-- ALTER TABLE temp_notes RENAME COLUMN created_by TO author_name;
-- ALTER TABLE temp_notes DROP COLUMN author_name;
-- DESCRIBE temp_notes;
-- DROP TABLE temp_notes;

-- ALTER TABLE suppliers ADD CONSTRAINT chk_rating CHECK (rating BETWEEN 0 AND 5);
-- ALTER TABLE products ADD CONSTRAINT chk_price CHECK (prices_units > 0);
-- ALTER TABLE products ADD CONSTRAINT chk_reorder CHECK (reorder > 0);
-- ALTER TABLE inventory_stock ADD CONSTRAINT chk_qty CHECK (quantity_avail >= 0);
-- ALTER TABLE added_order_items ADD CONSTRAINT chk_item_qty CHECK (qty > 0);


-- UPDATE suppliers
-- SET rating = 6
-- WHERE supplier_id = 1;


-- UPDATE products
-- SET prices_units = -100
-- WHERE product_id = 1;


-- UPDATE products
-- SET reorder = 0
-- WHERE product_id = 1;


-- UPDATE inventory_stock
-- SET quantity_avail = -10
-- WHERE stock_id = 1;

-- UPDATE added_order_items
-- SET qty = -5
-- WHERE item_id = 1;

-- SELECT * FROM suppliers;
-- SELECT * FROM products;
-- SELECT * FROM inventory_stock;


-- UPDATE suppliers 
-- SET rating = 4.9
-- WHERE supplier_id = 4;

-- UPDATE products
-- SET prices_units = prices_units * 1.05
-- WHERE category_id = 1
-- AND product_id > 0;

-- INSERT INTO categories(category_name, description) VALUES 
-- ('Temp Category', 'To be deleted');

-- DELETE FROM categories 
-- WHERE category_id = 5;

-- SELECT supplier_id, supplier_name, rating
-- FROM suppliers
-- WHERE supplier_name = 'SafeGear Corp';

-- SELECT
--     product_id,
--     product_name,
--     prices_units AS updated_price
-- FROM products
-- WHERE category_id = 1;


-- SELECT *
-- FROM categories
-- WHERE category_id = 5;

-- SELECT product_name, prices_units
--   FROM products
--  WHERE prices_units > 500
--  ORDER BY prices_units DESC;

-- SELECT supplier_name, city, rating
--   FROM suppliers
--  WHERE city = 'Chennai' AND rating >= 4.5
--  ORDER BY rating DESC;


-- SELECT COUNT(*) AS total_products,
--        MIN(prices_units) AS cheapest,
--        MAX(prices_units) AS costliest,
--        AVG(prices_units) AS average_price,
--        SUM(reorder)      AS total_reorder_level
--   FROM products;
--  
-- SELECT warehouse_id, SUM(quantity_avail) AS total_stock
--   FROM inventory_stock
--  GROUP BY warehouse_id
-- HAVING SUM(quantity_avail) > 50;

-- SELECT p.product_name, c.category_name
--   FROM products p
--   INNER JOIN categories c ON c.category_id = p.category_id;
--  

-- SELECT p.product_name, i.warehouse_id, i.quantity_avail
--   FROM products p
--   LEFT JOIN inventory_stock i ON i.product_id = p.product_id;
--  

-- SELECT w.warehouse_name, d.track_number, d.track_status
--   FROM dispatch d
--   RIGHT JOIN warehouses w ON w.warehouse_id = d.warehouse_id;
--  

-- SELECT s.supplier_name, po.orders_id
--   FROM suppliers s LEFT JOIN purchase_orders po ON po.supplier_id = s.supplier_id
-- UNION
-- SELECT s.supplier_name, po.orders_id
--   FROM suppliers s RIGHT JOIN purchase_orders po ON po.supplier_id = s.supplier_id;
--   
--   
--   
-- SELECT product_name, prices_units
-- FROM products
-- WHERE prices_units > (SELECT AVG(prices_units) FROM products);
--  
-- SELECT supplier_name FROM suppliers
--  WHERE supplier_id IN (SELECT supplier_id FROM purchase_orders);

-- SELECT i.stock_id, i.warehouse_id, i.quantity_avail
--   FROM inventory_stock i
--  WHERE i.quantity_avail > (SELECT AVG(quantity_avail)
--                                  FROM inventory_stock
--                                 WHERE warehouse_id = i.warehouse_id);

-- SELECT city AS city_name FROM suppliers
-- UNION
-- SELECT location FROM warehouses;
--  
-- SELECT product_id FROM inventory_stock
--  WHERE product_id IN (SELECT product_id FROM added_order_items);
--  
-- SELECT product_id FROM inventory_stock
--  WHERE product_id NOT IN (SELECT product_id FROM added_order_items);
--  
--  CREATE VIEW v_stock_summary AS
-- SELECT p.product_name, w.warehouse_name, i.quantity_avail
--   FROM inventory_stock i
--   JOIN products p   ON p.product_id = i.product_id
--   JOIN warehouses w ON w.warehouse_id = i.warehouse_id;
--  
-- SELECT * FROM v_stock_summary WHERE quantity_avail < 50;
--  
-- CREATE OR REPLACE VIEW v_stock_summary AS
-- SELECT p.product_name, w.warehouse_name, i.quantity_avail, i.last_updated
--   FROM inventory_stock i
--   JOIN products p   ON p.product_id = i.product_id
--   JOIN warehouses w ON w.warehouse_id = i.warehouse_id;
--   DROP VIEW v_stock_summary;
--  
-- INSERT INTO suppliers(supplier_id, supplier_name) VALUES (1, 'Test Co');
-- INSERT INTO dispatch(warehouse_id, track_number) VALUES (1, 'BD1001');
-- INSERT INTO products(product_name, reorder) VALUES (NULL, 10);
-- INSERT INTO supplier_contact(contact_name, supplier_id) VALUES ('Test', 99);
-- INSERT INTO suppliers(supplier_name, rating) VALUES ('Test Co', 7.5);
-- UPDATE inventory_stock SET quantity_available = -3 WHERE stock_id = 1;
-- INSERT INTO products(product_name, reorder) VALUES ('Test Item', 10); SELECT units FROM products WHERE product_name = 'Test Item';
-- DELETE FROM suppliers WHERE supplier_id = 1;
-- UPDATE warehouses SET qty_units = 90000 WHERE warehouse_id = 2;
-- DELETE FROM categories WHERE category_name = 'Temp Category';


Delimiter //
CREATE Trigger trg_no_negative_stock
BEFORE UPDATE on inventory_stock
FOR EACH ROW
BEGIN
 if NEw.quantity.avail < 0 THEN
 SIGNAL SQLSTATE '45000'
 SET message_text = 'Stock is invalid';
 END IF;
 END //

-- Alter table Products
-- ADD CONSTRAINT fk_products_category
-- FOREIGN KEY (category_id) REFERENCES categories(category_id);

ALTER table dispatch
ADD CONSTRAINT fk_dispatch_warehouse
FOREIGN KEY(warehouse_id) REFERENCES warehouses(warehouse_id);





