--Walmart Project
--Create database
CREATE DATABASE Walmart;
USE Walmart;

--create Table
DROP TABLE IF EXISTS saless;
CREATE TABLE saless (
    invoice_id        VARCHAR(20) PRIMARY KEY,
    Branch            VARCHAR(10),
    City              VARCHAR(50),
    category          VARCHAR(50),
    unit_price        DECIMAL(10,2),
    quantity          INT,
    date              DATE,
    time              TIME,
    payment_method    VARCHAR(30),
    rating            DECIMAL(3,1),
    profit_margin     DECIMAL(5,2)
);

SELECT * FROM walmart;

--Insert Sales values

INSERT INTO saless (invoice_id, Branch, City, category, unit_price, quantity, date, time, payment_method, rating, profit_margin) VALUES
('1','WALM003','San Antonio','Health and beauty',74.69,7,'2019-01-05','13:08:00','Ewallet',9.1,0.48),
('2','WALM048','Harlingen','Electronic accessories',15.28,5,'2019-03-08','10:29:00','Cash',9.6,0.48),
('3','WALM067','Haltom City','Home and lifestyle',46.33,7,'2019-03-03','13:23:00','Credit card',7.4,0.33),
('4','WALM064','Bedford','Health and beauty',58.22,8,'2019-01-27','20:33:00','Ewallet',8.4,0.33),
('5','WALM013','Irving','Sports and travel',86.31,7,'2019-02-08','10:37:00','Ewallet',5.3,0.48),
('6','WALM026','Denton','Electronic accessories',85.39,7,'2019-03-25','18:30:00','Ewallet',4.1,0.48),
('7','WALM088','Cleburne','Electronic accessories',68.84,6,'2019-02-25','14:36:00','Ewallet',5.8,0.33),
('8','WALM100','Canyon','Home and lifestyle',73.56,10,'2019-02-24','11:38:00','Ewallet',8,0.18),
('9','WALM066','Grapevine','Health and beauty',36.26,2,'2019-01-10','17:15:00','Credit card',7.2,0.33),
('10','WALM065','Texas City','Food and beverages',54.84,3,'2019-02-20','13:27:00','Credit card',5.9,0.33),
('11','WALM013','Irving','Fashion accessories',14.48,4,'2019-02-06','18:07:00','Ewallet',4.5,0.48),
('12','WALM035','San Angelo','Electronic accessories',25.51,4,'2019-03-09','17:03:00','Cash',6.8,0.48),
('13','WALM027','Abilene','Electronic accessories',46.95,5,'2019-02-12','10:25:00','Ewallet',7.1,0.48),
('14','WALM035','San Angelo','Food and beverages',43.19,10,'2019-02-07','16:48:00','Ewallet',8.2,0.48),
('15','WALM031','Lewisville','Health and beauty',71.38,10,'2019-03-29','19:21:00','Cash',5.7,0.48),
('16','WALM008','Corpus Christi','Sports and travel',93.72,6,'2019-01-15','16:19:00','Cash',4.5,0.48),
('17','WALM029','Round Rock','Health and beauty',68.93,7,'2019-03-11','11:03:00','Credit card',4.6,0.48),
('18','WALM061','Cedar Park','Sports and travel',72.61,6,'2019-01-01','10:39:00','Credit card',6.9,0.33),
('19','WALM053','Conroe','Food and beverages',54.67,3,'2019-01-21','18:00:00','Credit card',8.6,0.57),
('20','WALM013','Irving','Home and lifestyle',40.30,2,'2019-03-11','15:30:00','Ewallet',4.4,0.48),
('21','WALM044','Pharr','Electronic accessories',86.04,5,'2019-02-25','11:24:00','Ewallet',4.8,0.48),
('22','WALM088','Cleburne','Health and beauty',87.98,3,'2019-03-05','10:40:00','Ewallet',5.1,0.33),
('23','WALM083','Farmers Branch','Home and lifestyle',33.20,2,'2019-03-15','12:20:00','Credit card',4.4,0.33),
('24','WALM067','Haltom City','Electronic accessories',34.56,5,'2019-02-17','11:15:00','Ewallet',9.9,0.33),
('25','WALM023','Midland','Sports and travel',88.63,3,'2019-03-02','17:36:00','Ewallet',6,0.48),
('26','WALM001','Houston','Home and lifestyle',52.59,8,'2019-03-22','19:20:00','Credit card',8.5,0.36),
('27','WALM072','Lancaster','Fashion accessories',33.52,1,'2019-02-08','15:31:00','Cash',6.7,0.33),
('28','WALM046','Temple','Fashion accessories',87.67,2,'2019-03-10','12:17:00','Credit card',7.7,0.48),
('29','WALM012','Garland','Food and beverages',88.36,5,'2019-01-25','19:48:00','Cash',9.6,0.48),
('30','WALM075','San Marcos','Health and beauty',24.89,9,'2019-03-15','15:36:00','Cash',7.4,0.33),
('31','WALM076','Huntsville','Fashion accessories',94.13,5,'2019-02-25','19:39:00','Credit card',4.8,0.33),
('32','WALM098','Mineral Wells','Sports and travel',78.07,9,'2019-01-28','12:43:00','Cash',4.5,0.18),
('33','WALM021','McAllen','Sports and travel',83.78,8,'2019-01-10','14:49:00','Cash',5.1,0.48),
('34','WALM096','Eagle Pass','Health and beauty',96.58,2,'2019-03-15','10:12:00','Credit card',5.1,0.18),
('35','WALM022','Mesquite','Food and beverages',99.42,4,'2019-02-06','10:42:00','Ewallet',7.5,0.48),
('36','WALM095','Big Spring','Sports and travel',68.12,1,'2019-01-07','12:28:00','Ewallet',6.8,0.33),
('37','WALM041','Mission','Sports and travel',62.62,5,'2019-03-10','19:15:00','Ewallet',7,0.48),
('38','WALM070','Hurst','Electronic accessories',60.88,9,'2019-01-15','17:17:00','Ewallet',4.7,0.33),
('39','WALM070','Hurst','Health and beauty',54.92,8,'2019-03-23','13:24:00','Ewallet',7.6,0.33);

--Retrieve Walmart 
SELECT * FROM saless;