USE cbsua_supply_office;

-- ---------------------------------------------------------
-- OFFICES (10)
-- ---------------------------------------------------------
INSERT INTO offices (id, office_code, name) VALUES
(1,'SPO','Supply and Property Office'),
(2,'OP','Office of the University President'),
(3,'VPAA','Office of the Vice President for Academic Affairs'),
(4,'ACCT','Accounting Office'),
(5,'CASH','Cashier''s Office'),
(6,'REG','Registrar''s Office'),
(7,'HRMO','Human Resource Management Office'),
(8,'ICTO','Information and Communications Technology Office'),
(9,'CAF','College of Agriculture and Forestry'),
(10,'UHS','University Health Services');

-- ---------------------------------------------------------
-- USERS (12)
-- ---------------------------------------------------------
INSERT INTO users (id, username, password_hash, role, first_name, middle_name, surname, employee_id, position, office_id, email, must_change_password, is_active) VALUES
(1,'admin','$2b$10$avHpuiV3nIVwgpdOdzOZp.2skCN88yUrsQQRY6KrrDir5OAH9049S','admin','Rosalinda','Santos','Buenaventura','EMP-2009-0041','Supply Officer III',1,'rbuenaventura@cbsua.edu.ph',0,1),
(2,'staff','$2b$10$c9OdSu7WCeEybrDe53SBv.mxh80AIA4k.HHDTGZmM67ijPiD4xxo6','staff','Jerome','Alvarez','Dela Cruz','EMP-2014-0127','Administrative Assistant II',1,'jdelacruz@cbsua.edu.ph',0,1),
(3,'lortega',NULL,'staff','Liza Mae','Reyes','Ortega','EMP-2017-0215','Administrative Aide VI',1,'lortega@cbsua.edu.ph',1,1),
(4,'mnapoles',NULL,'end-user','Marites','Bacolod','Napoles','EMP-2011-0066','Administrative Officer IV',2,'mnapoles@cbsua.edu.ph',1,1),
(5,'pgalang',NULL,'end-user','Patrick Joseph','Mendoza','Galang','EMP-2015-0143','Administrative Officer II',3,'pgalang@cbsua.edu.ph',1,1),
(6,'aretuya',NULL,'end-user','Angelica','Tolentino','Retuya','EMP-2016-0189','Accountant II',4,'aretuya@cbsua.edu.ph',1,1),
(7,'cfelipe',NULL,'end-user','Carlo Miguel','Dizon','Felipe','EMP-2018-0302','Administrative Officer I',5,'cfelipe@cbsua.edu.ph',1,1),
(8,'sbarcelona',NULL,'end-user','Shiela Marie','Abad','Barcelona','EMP-2013-0098','Administrative Officer IV',6,'sbarcelona@cbsua.edu.ph',1,1),
(9,'rquinto',NULL,'end-user','Ramon','Villanueva','Quinto','EMP-2010-0052','Administrative Officer V',7,'rquinto@cbsua.edu.ph',1,1),
(10,'emanalo',NULL,'end-user','Eduardo','Lacson','Manalo','EMP-2016-0201','Information Systems Analyst II',8,'emanalo@cbsua.edu.ph',1,1),
(11,'dbalane',NULL,'end-user','Dolores','Nacion','Balane','EMP-2008-0033','Associate Professor II',9,'dbalane@cbsua.edu.ph',1,1),
(12,'nlimbo',NULL,'end-user','Nenita','Salvador','Limbo','EMP-2012-0074','Nurse II',10,'nlimbo@cbsua.edu.ph',1,1);

-- ---------------------------------------------------------
-- ITEM CATEGORIES (8)
-- ---------------------------------------------------------
INSERT INTO item_categories (id, category_code, name) VALUES
(1,'CAT-001','Office Supplies'),
(2,'CAT-002','Janitorial Supplies'),
(3,'CAT-003','ICT Supplies'),
(4,'CAT-004','Medical and Laboratory'),
(5,'CAT-005','Agricultural Supplies'),
(6,'CAT-006','Furniture and Fixtures'),
(7,'CAT-007','ICT Equipment'),
(8,'CAT-008','Electrical and Appliances');

-- ---------------------------------------------------------
-- SUPPLIERS (10)
-- ---------------------------------------------------------
INSERT INTO suppliers (id, supplier_code, name, category, contact_person, phone, email, address, is_active) VALUES
(1,'SUP-001','Naga Prime Office Trading','Office Supplies','Gemma Aquino','054-473-2815','sales@nagaprimeoffice.ph','Magsaysay Avenue, Naga City, Camarines Sur',1),
(2,'SUP-002','Bicol Paper and School Supplies Corp.','Paper Products','Victor Mercado','054-472-9046','orders@bicolpaper.ph','Panganiban Drive, Naga City, Camarines Sur',1),
(3,'SUP-003','Camarines Janitorial and Hardware','Janitorial Supplies','Alma Rivera','054-811-3374','camjanitorial@gmail.com','Elias Angeles Street, Naga City, Camarines Sur',1),
(4,'SUP-004','Digital Edge Computer Center','ICT Supplies and Equipment','Rommel Pascual','054-473-6620','sales@digitaledge.ph','Diversion Road, Naga City, Camarines Sur',1),
(5,'SUP-005','Bicolandia MedLab Supplies','Medical and Laboratory','Cynthia Bautista','054-475-1189','info@bicolandiamedlab.ph','Peñafrancia Avenue, Naga City, Camarines Sur',1),
(6,'SUP-006','Agri-Pro Farm Inputs Trading','Agricultural Supplies','Danilo Estrada','054-871-4502','agripro.trading@gmail.com','Poblacion, Pili, Camarines Sur',1),
(7,'SUP-007','Naga Furniture and Fixtures','Furniture','Teresita Lopez','054-473-0937','nagafurniture@yahoo.com','Roxas Avenue, Naga City, Camarines Sur',1),
(8,'SUP-008','Metro Naga IT Hub','ICT Equipment','Kristoffer Ramos','054-473-8841','quotes@metronagaithub.ph','Magsaysay Avenue, Naga City, Camarines Sur',1),
(9,'SUP-009','Pili Electrical and Construction Supply','Electrical and Appliances','Benedicto Salazar','054-871-2230','pilielectrical@gmail.com','National Highway, San Agustin, Pili, Camarines Sur',1),
(10,'SUP-010','Iriga Office Solutions','Office Supplies','Marilou Francisco','054-299-4175','irigaofficesolutions@gmail.com','Highway 1, San Francisco, Iriga City, Camarines Sur',1);

-- ---------------------------------------------------------
-- INVENTORY ITEMS (100)
-- ---------------------------------------------------------
INSERT INTO inventory_items (id, item_code, name, description, category_id, supplier_id, supply_classification, unit, quantity_on_hand, initial_quantity, minimum_quantity, expiry_date, property_number, specifications, estimated_useful_life_years, unit_cost, date_acquired, created_by) VALUES
-- Office Supplies
(1,'ITM-001','Bond Paper A4 80gsm (500 sheets)',NULL,1,2,'Consumable','ream',400,400,100,NULL,NULL,NULL,NULL,245.00,'2025-12-10',2),
(2,'ITM-002','Bond Paper Legal 80gsm (500 sheets)',NULL,1,2,'Consumable','ream',350,350,80,NULL,NULL,NULL,NULL,285.00,'2025-12-10',2),
(3,'ITM-003','Bond Paper Short 70gsm (500 sheets)',NULL,1,2,'Consumable','ream',300,300,80,NULL,NULL,NULL,NULL,230.00,'2025-12-10',2),
(4,'ITM-004','Ballpen Black 0.5mm (50 pcs/box)',NULL,1,1,'Consumable','box',60,60,15,NULL,NULL,NULL,NULL,185.00,'2025-12-12',2),
(5,'ITM-005','Ballpen Blue 0.5mm (50 pcs/box)',NULL,1,1,'Consumable','box',55,55,15,NULL,NULL,NULL,NULL,185.00,'2025-12-12',2),
(6,'ITM-006','Sign Pen Black 0.7mm (12 pcs/box)',NULL,1,1,'Consumable','box',40,40,10,NULL,NULL,NULL,NULL,420.00,'2025-12-12',2),
(7,'ITM-007','Permanent Marker Black (12 pcs/box)',NULL,1,1,'Consumable','box',30,30,8,NULL,NULL,NULL,NULL,360.00,'2025-12-12',2),
(8,'ITM-008','Whiteboard Marker Assorted (12 pcs/box)',NULL,1,1,'Consumable','box',35,35,8,NULL,NULL,NULL,NULL,395.00,'2025-12-12',2),
(9,'ITM-009','Highlighter Assorted (6 pcs/box)',NULL,1,1,'Consumable','box',25,25,6,NULL,NULL,NULL,NULL,310.00,'2025-12-12',2),
(10,'ITM-010','Correction Tape 5mm (10 pcs/box)',NULL,1,10,'Consumable','box',20,20,5,NULL,NULL,NULL,NULL,540.00,'2025-12-15',2),
(11,'ITM-011','Paper Clip Vinyl No. 1 (100 pcs/box)',NULL,1,1,'Consumable','box',80,80,20,NULL,NULL,NULL,NULL,28.00,'2025-12-12',2),
(12,'ITM-012','Staple Wire No. 35 (5000 pcs/box)',NULL,1,1,'Consumable','box',120,120,30,NULL,NULL,NULL,NULL,22.00,'2025-12-12',2),
(13,'ITM-013','Paper Fastener Metal 8cm (50 sets/box)',NULL,1,1,'Consumable','box',45,45,10,NULL,NULL,NULL,NULL,135.00,'2025-12-12',2),
(14,'ITM-014','Folder Long Brown (100 pcs/pack)',NULL,1,2,'Consumable','pack',50,50,12,NULL,NULL,NULL,NULL,650.00,'2025-12-10',2),
(15,'ITM-015','Folder Short White (100 pcs/pack)',NULL,1,2,'Consumable','pack',40,40,10,NULL,NULL,NULL,NULL,520.00,'2025-12-10',2),
(16,'ITM-016','Expanding Envelope Long Green',NULL,1,2,'Consumable','pc',150,150,40,NULL,NULL,NULL,NULL,32.00,'2025-12-10',2),
(17,'ITM-017','Mailing Envelope Long White (500 pcs/box)',NULL,1,2,'Consumable','box',18,18,5,NULL,NULL,NULL,NULL,480.00,'2025-12-10',2),
(18,'ITM-018','Sticky Notes 3x3 inches (100 sheets/pad)',NULL,1,1,'Consumable','pad',200,200,50,NULL,NULL,NULL,NULL,24.00,'2025-12-15',2),
(19,'ITM-019','Packing Tape 2 inches x 100m',NULL,1,1,'Consumable','roll',90,90,20,NULL,NULL,NULL,NULL,48.00,'2025-12-15',2),
(20,'ITM-020','Masking Tape 1 inch x 25m',NULL,1,1,'Consumable','roll',100,100,25,NULL,NULL,NULL,NULL,38.00,'2025-12-15',2),
(21,'ITM-021','Cellophane Tape 3/4 inch x 36m',NULL,1,1,'Consumable','roll',120,120,30,NULL,NULL,NULL,NULL,18.00,'2025-12-15',2),
(22,'ITM-022','All-Purpose Glue 130g',NULL,1,1,'Consumable','bottle',45,45,10,NULL,NULL,NULL,NULL,52.00,'2025-12-15',2),
(23,'ITM-023','Scissors 8 inches',NULL,1,1,'Consumable','pc',30,30,8,NULL,NULL,NULL,NULL,85.00,'2025-12-15',2),
(24,'ITM-024','Cutter Knife Large',NULL,1,1,'Consumable','pc',40,40,10,NULL,NULL,NULL,NULL,45.00,'2025-12-15',2),
(25,'ITM-025','Plastic Ruler 12 inches',NULL,1,1,'Consumable','pc',60,60,15,NULL,NULL,NULL,NULL,12.00,'2025-12-15',2),
(26,'ITM-026','Desk Stapler No. 35',NULL,1,10,'Consumable','pc',25,25,6,NULL,NULL,NULL,NULL,165.00,'2025-12-15',2),
(27,'ITM-027','Staple Remover',NULL,1,10,'Consumable','pc',25,25,6,NULL,NULL,NULL,NULL,45.00,'2025-12-15',2),
(28,'ITM-028','Stamp Pad Violet (Medium)',NULL,1,10,'Consumable','pc',30,30,8,NULL,NULL,NULL,NULL,65.00,'2025-12-15',2),
(29,'ITM-029','Stamp Pad Ink Violet 50ml',NULL,1,10,'Consumable','bottle',30,30,8,NULL,NULL,NULL,NULL,58.00,'2025-12-15',2),
(30,'ITM-030','Record Book 300 pages',NULL,1,10,'Consumable','pc',40,40,10,NULL,NULL,NULL,NULL,155.00,'2025-12-15',2),
-- Janitorial Supplies
(31,'ITM-031','Liquid Bleach 1 liter',NULL,2,3,'Consumable','bottle',80,80,20,NULL,NULL,NULL,NULL,48.00,'2025-12-18',3),
(32,'ITM-032','Liquid Detergent 1 gallon',NULL,2,3,'Consumable','gallon',25,25,6,NULL,NULL,NULL,NULL,235.00,'2025-12-18',3),
(33,'ITM-033','Disinfectant Spray 400ml',NULL,2,3,'Consumable','can',70,70,20,NULL,NULL,NULL,NULL,135.00,'2025-12-18',3),
(34,'ITM-034','Toilet Tissue 2-ply (12 rolls/pack)',NULL,2,3,'Consumable','pack',200,200,50,NULL,NULL,NULL,NULL,118.00,'2025-12-18',3),
(35,'ITM-035','Interfolded Paper Towel (200 sheets/pack)',NULL,2,3,'Consumable','pack',100,100,25,NULL,NULL,NULL,NULL,75.00,'2025-12-18',3),
(36,'ITM-036','Trash Bag XL Black (10 pcs/pack)',NULL,2,3,'Consumable','pack',150,150,40,NULL,NULL,NULL,NULL,85.00,'2025-12-18',3),
(37,'ITM-037','Cotton Mop Head',NULL,2,3,'Consumable','pc',40,40,10,NULL,NULL,NULL,NULL,95.00,'2025-12-18',3),
(38,'ITM-038','Soft Broom',NULL,2,3,'Consumable','pc',50,50,12,NULL,NULL,NULL,NULL,110.00,'2025-12-18',3),
(39,'ITM-039','Plastic Dustpan',NULL,2,3,'Consumable','pc',40,40,10,NULL,NULL,NULL,NULL,45.00,'2025-12-18',3),
(40,'ITM-040','Walis Tingting',NULL,2,3,'Consumable','pc',80,80,20,NULL,NULL,NULL,NULL,35.00,'2025-12-18',3),
(41,'ITM-041','Scouring Pad (10 pcs/pack)',NULL,2,3,'Consumable','pack',60,60,15,NULL,NULL,NULL,NULL,40.00,'2025-12-18',3),
(42,'ITM-042','Liquid Hand Soap 500ml',NULL,2,3,'Consumable','bottle',90,90,25,NULL,NULL,NULL,NULL,85.00,'2025-12-18',3),
(43,'ITM-043','Ethyl Alcohol 70% 1 liter',NULL,2,3,'Consumable','bottle',100,100,30,'2028-06-30',NULL,NULL,NULL,98.00,'2025-12-18',3),
(44,'ITM-044','Air Freshener 280ml',NULL,2,3,'Consumable','can',60,60,15,NULL,NULL,NULL,NULL,120.00,'2025-12-18',3),
(45,'ITM-045','Muriatic Acid 1 gallon',NULL,2,3,'Consumable','gallon',15,15,4,NULL,NULL,NULL,NULL,210.00,'2025-12-18',3),
-- ICT Supplies
(46,'ITM-046','Ink Bottle Black 65ml (Ink Tank Printer)',NULL,3,4,'Consumable','bottle',120,120,30,NULL,NULL,NULL,NULL,320.00,'2026-01-05',2),
(47,'ITM-047','Ink Bottle Cyan 65ml (Ink Tank Printer)',NULL,3,4,'Consumable','bottle',60,60,15,NULL,NULL,NULL,NULL,320.00,'2026-01-05',2),
(48,'ITM-048','Ink Bottle Magenta 65ml (Ink Tank Printer)',NULL,3,4,'Consumable','bottle',60,60,15,NULL,NULL,NULL,NULL,320.00,'2026-01-05',2),
(49,'ITM-049','Ink Bottle Yellow 65ml (Ink Tank Printer)',NULL,3,4,'Consumable','bottle',60,60,15,NULL,NULL,NULL,NULL,320.00,'2026-01-05',2),
(50,'ITM-050','Toner Cartridge Black 85A Compatible',NULL,3,4,'Consumable','pc',24,24,6,NULL,NULL,NULL,NULL,2650.00,'2026-01-05',2),
(51,'ITM-051','Toner Cartridge Black 78A Compatible',NULL,3,4,'Consumable','pc',18,18,5,NULL,NULL,NULL,NULL,2380.00,'2026-01-05',2),
(52,'ITM-052','Dot Matrix Printer Ribbon LX-310',NULL,3,4,'Consumable','pc',30,30,8,NULL,NULL,NULL,NULL,420.00,'2026-01-05',2),
(53,'ITM-053','USB Flash Drive 32GB',NULL,3,4,'Consumable','pc',40,40,10,NULL,NULL,NULL,NULL,285.00,'2026-01-05',2),
(54,'ITM-054','USB Flash Drive 64GB',NULL,3,4,'Consumable','pc',30,30,8,NULL,NULL,NULL,NULL,420.00,'2026-01-05',2),
(55,'ITM-055','External Hard Drive 1TB USB 3.0',NULL,3,4,'Semi-expendable','pc',12,12,3,NULL,'SPLV-2025-11-0001','Portable external HDD, 1TB, USB 3.0, shock-resistant casing',3.00,3250.00,'2025-11-20',2),
(56,'ITM-056','UTP Cable Cat6 (305 meters/box)',NULL,3,4,'Consumable','box',6,6,2,NULL,NULL,NULL,NULL,5200.00,'2026-01-05',2),
(57,'ITM-057','RJ45 Connector Cat6 (100 pcs/box)',NULL,3,4,'Consumable','box',10,10,3,NULL,NULL,NULL,NULL,650.00,'2026-01-05',2),
(58,'ITM-058','HDMI Cable 3 meters',NULL,3,4,'Consumable','pc',20,20,5,NULL,NULL,NULL,NULL,280.00,'2026-01-05',2),
(59,'ITM-059','Computer Mouse USB Optical',NULL,3,4,'Consumable','pc',40,40,10,NULL,NULL,NULL,NULL,185.00,'2026-01-05',2),
(60,'ITM-060','Computer Keyboard USB',NULL,3,4,'Consumable','pc',35,35,8,NULL,NULL,NULL,NULL,320.00,'2026-01-05',2),
-- Electrical and Appliances (extension cords / surge protectors)
(61,'ITM-061','Extension Cord 4-Gang 3 meters',NULL,8,9,'Consumable','pc',30,30,8,NULL,NULL,NULL,NULL,345.00,'2026-01-14',3),
(62,'ITM-062','Surge Protector 6-Outlet',NULL,8,9,'Consumable','pc',20,20,5,NULL,NULL,NULL,NULL,480.00,'2026-01-14',3),
-- ICT Supplies (continued)
(63,'ITM-063','Webcam Full HD 1080p',NULL,3,4,'Semi-expendable','pc',15,15,4,NULL,'SPLV-2025-11-0002','Full HD 1080p USB webcam with built-in microphone',3.00,1450.00,'2025-11-20',2),
(64,'ITM-064','USB Headset with Microphone',NULL,3,4,'Semi-expendable','pc',20,20,5,NULL,'SPLV-2025-11-0003','Over-ear USB headset with noise-cancelling microphone',3.00,780.00,'2025-11-20',2),
(65,'ITM-065','Thermal Paper Roll 57mm',NULL,3,10,'Consumable','roll',200,200,50,NULL,NULL,NULL,NULL,22.00,'2026-01-08',2),
-- Medical and Laboratory
(66,'ITM-066','Face Mask 3-Ply Disposable (50 pcs/box)',NULL,4,5,'Consumable','box',100,100,30,'2028-03-31',NULL,NULL,NULL,95.00,'2025-12-02',3),
(67,'ITM-067','Examination Gloves Nitrile Medium (100 pcs/box)',NULL,4,5,'Consumable','box',40,40,10,'2028-05-31',NULL,NULL,NULL,420.00,'2025-12-02',3),
(68,'ITM-068','Paracetamol 500mg Tablet (100 tabs/box)',NULL,4,5,'Consumable','box',25,25,8,'2027-11-30',NULL,NULL,NULL,280.00,'2025-12-02',3),
(69,'ITM-069','Mefenamic Acid 500mg Capsule (100 caps/box)',NULL,4,5,'Consumable','box',20,20,6,'2027-09-30',NULL,NULL,NULL,520.00,'2025-12-02',3),
(70,'ITM-070','Povidone Iodine 10% Solution 120ml',NULL,4,5,'Consumable','bottle',30,30,8,'2027-12-31',NULL,NULL,NULL,115.00,'2025-12-02',3),
(71,'ITM-071','Sterile Gauze Pad 4x4 (100 pcs/box)',NULL,4,5,'Consumable','box',30,30,8,'2028-01-31',NULL,NULL,NULL,180.00,'2025-12-02',3),
(72,'ITM-072','Adhesive Bandage (100 pcs/box)',NULL,4,5,'Consumable','box',40,40,10,'2028-04-30',NULL,NULL,NULL,95.00,'2025-12-02',3),
(73,'ITM-073','Infrared Thermometer (Non-contact)',NULL,4,5,'Semi-expendable','pc',10,10,3,NULL,'SPLV-2025-10-0001','Non-contact infrared forehead thermometer, digital LCD display',3.00,350.00,'2025-10-15',3),
(74,'ITM-074','Digital Blood Pressure Monitor',NULL,4,5,'Semi-expendable','pc',4,4,1,NULL,'SPLV-2025-10-0002','Automatic upper-arm digital blood pressure monitor with cuff',5.00,2400.00,'2025-10-15',3),
(75,'ITM-075','First Aid Kit Complete',NULL,4,5,'Consumable','set',15,15,4,NULL,NULL,NULL,NULL,1850.00,'2025-12-02',3),
(76,'ITM-076','Microscope Slides 25x75mm (72 pcs/box)',NULL,4,5,'Consumable','box',20,20,5,NULL,NULL,NULL,NULL,165.00,'2025-12-02',3),
(77,'ITM-077','Glass Beaker 250ml',NULL,4,5,'Consumable','pc',30,30,8,NULL,NULL,NULL,NULL,135.00,'2025-12-02',3),
(78,'ITM-078','Glass Petri Dish 90mm',NULL,4,5,'Consumable','pc',60,60,15,NULL,NULL,NULL,NULL,85.00,'2025-12-02',3),
-- Agricultural Supplies
(79,'ITM-079','Complete Fertilizer 14-14-14 (50kg)',NULL,5,6,'Consumable','bag',80,80,20,NULL,NULL,NULL,NULL,1850.00,'2026-01-20',3),
(80,'ITM-080','Urea Fertilizer 46-0-0 (50kg)',NULL,5,6,'Consumable','bag',60,60,15,NULL,NULL,NULL,NULL,1650.00,'2026-01-20',3),
(81,'ITM-081','Vermicompost (25kg)',NULL,5,6,'Consumable','sack',100,100,25,NULL,NULL,NULL,NULL,320.00,'2026-01-20',3),
(82,'ITM-082','Hybrid Corn Seeds',NULL,5,6,'Consumable','kg',120,120,30,'2027-06-30',NULL,NULL,NULL,285.00,'2026-01-20',3),
(83,'ITM-083','Certified Inbred Rice Seeds (20kg)',NULL,5,6,'Consumable','sack',70,70,20,'2027-05-31',NULL,NULL,NULL,1050.00,'2026-01-20',3),
(84,'ITM-084','Pechay Seeds (100g)',NULL,5,6,'Consumable','pack',50,50,12,'2027-08-31',NULL,NULL,NULL,180.00,'2026-01-20',3),
(85,'ITM-085','Garden Hand Trowel',NULL,5,6,'Consumable','pc',40,40,10,NULL,NULL,NULL,NULL,75.00,'2026-01-20',3),
(86,'ITM-086','Pruning Shears',NULL,5,6,'Consumable','pc',25,25,6,NULL,NULL,NULL,NULL,320.00,'2026-01-20',3),
(87,'ITM-087','Knapsack Sprayer 16 liters',NULL,5,6,'Semi-expendable','pc',12,12,3,NULL,'SPLV-2025-09-0001','Manual pressure knapsack sprayer, 16L capacity, with brass lance',5.00,1850.00,'2025-09-22',3),
(88,'ITM-088','Bolo (Farm Knife)',NULL,5,6,'Consumable','pc',30,30,8,NULL,NULL,NULL,NULL,220.00,'2026-01-20',3),
(89,'ITM-089','Rubber Boots',NULL,5,6,'Consumable','pair',40,40,10,NULL,NULL,NULL,NULL,450.00,'2026-01-20',3),
(90,'ITM-090','Seedling Tray 72-Cell',NULL,5,6,'Consumable','pc',300,300,80,NULL,NULL,NULL,NULL,28.00,'2026-01-20',3),
-- Furniture and Fixtures
(91,'ITM-091','Executive Office Chair',NULL,6,7,'Semi-expendable','pc',10,10,2,NULL,'SPFE-2025-11-0001','Executive high-back office chair, PU leather, adjustable armrest, gas lift',7.00,6800.00,'2025-11-25',2),
(92,'ITM-092','Office Table 120x60cm',NULL,6,7,'Semi-expendable','pc',8,8,2,NULL,'SPFE-2025-11-0002','Office table 120x60cm, melamine board, with 2 drawers',10.00,7500.00,'2025-11-25',2),
(93,'ITM-093','Steel Filing Cabinet 4-Drawer',NULL,6,7,'Semi-expendable','pc',6,6,2,NULL,'SPFE-2025-11-0003','Steel filing cabinet 4-drawer, legal size, with lock',10.00,9800.00,'2025-11-25',2),
(94,'ITM-094','Plastic Monobloc Chair',NULL,6,7,'Consumable','pc',100,100,20,NULL,NULL,NULL,NULL,185.00,'2025-11-25',2),
(95,'ITM-095','Steel Cabinet 2-Door',NULL,6,7,'Semi-expendable','pc',5,5,1,NULL,'SPFE-2025-11-0004','Steel cabinet 2-door, 183cm height, adjustable shelves, with lock',10.00,11500.00,'2025-11-25',2),
-- ICT Equipment and Appliances
(96,'ITM-096','Laptop Computer 15.6 inches',NULL,7,8,'Semi-expendable','unit',6,6,1,NULL,'SPLV-2026-03-0001','Laptop 15.6" FHD, Intel Core i5, 8GB RAM, 512GB SSD, Windows 11 Pro',5.00,42500.00,'2026-03-12',2),
(97,'ITM-097','Desktop Computer Set',NULL,7,8,'Fixed Asset','unit',5,5,1,NULL,'2026-05-02-0001','Desktop computer, Intel Core i5, 16GB RAM, 512GB SSD, 21.5" monitor, keyboard and mouse',5.00,58500.00,'2026-03-12',2),
(98,'ITM-098','Multifunction Ink Tank Printer',NULL,7,8,'Semi-expendable','unit',8,8,2,NULL,'SPLV-2026-03-0002','Multifunction inkjet ink tank printer, print/scan/copy, A4, Wi-Fi',5.00,9800.00,'2026-03-12',2),
(99,'ITM-099','LED Monitor 24 inches',NULL,7,8,'Semi-expendable','unit',10,10,2,NULL,'SPLV-2026-03-0003','LED monitor 24-inch FHD IPS, HDMI and VGA input',5.00,7200.00,'2026-03-12',2),
(100,'ITM-100','Split-Type Inverter Air Conditioner 2.0HP',NULL,8,9,'Fixed Asset','unit',3,3,1,NULL,'2026-05-03-0001','Split-type inverter air conditioner, 2.0 HP, R32 refrigerant, wall-mounted',10.00,58500.00,'2026-04-28',3);

-- Opening balance movements for every item
INSERT INTO stock_movements (item_id, movement_type, quantity_change, quantity_after, performed_by, notes)
SELECT id, 'Opening', initial_quantity, initial_quantity, 1, 'Opening balance'
FROM inventory_items ORDER BY id;

-- ---------------------------------------------------------
-- STOCK REQUESTS (16)
-- ---------------------------------------------------------
INSERT INTO stock_requests (id, request_code, request_date, office_id, requester_id, recipient_name, recipient_employee_id, item_id, quantity, supply_classification, document_type, fund_cluster, specifications, estimated_useful_life_years, unit_cost, amount, status, reviewed_by, reviewed_at, cancelled_by, cancelled_at, remarks) VALUES
(1,'RIS-2026-0001','2026-01-12',3,5,'Patrick Joseph M. Galang','EMP-2015-0143',1,20,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,245.00,4900.00,'Issued',1,'2026-01-13 09:15:00',NULL,NULL,NULL),
(2,'RIS-2026-0002','2026-01-20',4,6,'Angelica T. Retuya','EMP-2016-0189',2,15,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,285.00,4275.00,'Issued',1,'2026-01-21 10:00:00',NULL,NULL,NULL),
(3,'RIS-2026-0003','2026-02-03',5,7,'Carlo Miguel D. Felipe','EMP-2018-0302',4,5,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,185.00,925.00,'Issued',1,'2026-02-04 09:30:00',NULL,NULL,NULL),
(4,'RIS-2026-0004','2026-02-10',2,4,'Marites B. Napoles','EMP-2011-0066',34,30,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,118.00,3540.00,'Issued',1,'2026-02-11 14:20:00',NULL,NULL,NULL),
(5,'RIS-2026-0005','2026-03-05',6,8,'Shiela Marie A. Barcelona','EMP-2013-0098',53,5,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,285.00,1425.00,'Issued',2,'2026-03-06 11:10:00',NULL,NULL,NULL),
(6,'RIS-2026-0006','2026-03-18',10,12,'Nenita S. Limbo','EMP-2012-0074',31,10,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,48.00,480.00,'Issued',1,'2026-03-19 08:50:00',NULL,NULL,NULL),
(7,'ICS-2026-0001','2026-04-07',8,10,'Eduardo L. Manalo','EMP-2016-0201',96,1,'Semi-expendable','ICS','01 - Regular Agency Fund','Laptop 15.6" FHD, Intel Core i5, 8GB RAM, 512GB SSD, Windows 11 Pro',5.00,42500.00,42500.00,'Issued',1,'2026-04-08 13:40:00',NULL,NULL,NULL),
(8,'ICS-2026-0002','2026-04-21',7,9,'Ramon V. Quinto','EMP-2010-0052',91,1,'Semi-expendable','ICS','01 - Regular Agency Fund','Executive high-back office chair, PU leather, adjustable armrest, gas lift',7.00,6800.00,6800.00,'Issued',1,'2026-04-22 09:05:00',NULL,NULL,NULL),
(9,'PAR-2026-0001','2026-05-12',9,11,'Dolores N. Balane','EMP-2008-0033',100,1,'Fixed Asset','PAR','01 - Regular Agency Fund','Split-type inverter air conditioner, 2.0 HP, R32 refrigerant, wall-mounted',10.00,58500.00,58500.00,'Issued',1,'2026-05-13 10:00:00',NULL,NULL,NULL),
(10,'ICS-2026-0003','2026-06-02',8,10,'Eduardo L. Manalo','EMP-2016-0201',98,1,'Semi-expendable','ICS','01 - Regular Agency Fund','Multifunction inkjet ink tank printer, print/scan/copy, A4, Wi-Fi',5.00,9800.00,9800.00,'Issued',1,'2026-06-03 15:25:00',NULL,NULL,NULL),
(11,'RIS-2026-0007','2026-11-24',5,7,'Carlo Miguel D. Felipe','EMP-2018-0302',5,10,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,185.00,1850.00,'Pending',NULL,NULL,NULL,NULL,NULL),
(12,'RIS-2026-0008','2026-12-02',3,5,'Patrick Joseph M. Galang','EMP-2015-0143',18,24,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,24.00,576.00,'Pending',NULL,NULL,NULL,NULL,NULL),
(13,'RIS-2026-0009','2026-12-03',10,12,'Nenita S. Limbo','EMP-2012-0074',42,12,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,85.00,1020.00,'Approved',1,'2026-12-04 09:20:00',NULL,NULL,NULL),
(14,'ICS-2026-0004','2026-12-01',4,6,'Angelica T. Retuya','EMP-2016-0189',99,2,'Semi-expendable','ICS','01 - Regular Agency Fund','LED monitor 24-inch FHD IPS, HDMI and VGA input',5.00,7200.00,14400.00,'Approved',2,'2026-12-04 10:05:00',NULL,NULL,NULL),
(15,'PAR-2026-0002','2026-10-15',8,10,'Eduardo L. Manalo','EMP-2016-0201',97,5,'Fixed Asset','PAR','01 - Regular Agency Fund','Desktop computer, Intel Core i5, 16GB RAM, 512GB SSD, 21.5" monitor, keyboard and mouse',5.00,58500.00,292500.00,'Rejected',1,'2026-10-17 14:00:00',NULL,NULL,'Requested quantity exceeds the approved annual allocation. Please resubmit with justification.'),
(16,'RIS-2026-0010','2026-11-05',5,7,'Carlo Miguel D. Felipe','EMP-2018-0302',8,6,'Consumable','RIS','01 - Regular Agency Fund',NULL,NULL,395.00,2370.00,'Cancelled',NULL,NULL,7,'2026-11-06 08:45:00','Cancelled by requester; item no longer needed.');

-- ---------------------------------------------------------
-- ANNUAL REQUEST BUDGETS (2026)
-- ---------------------------------------------------------
INSERT INTO item_annual_request_budgets (item_id, allocation_year, annual_limit, q1_limit, q2_limit, q3_limit, q4_limit, updated_by) VALUES
(1,2026,600,150,150,150,150,1),
(2,2026,400,100,100,100,100,1),
(3,2026,300,75,75,75,75,1),
(4,2026,120,30,30,30,30,1),
(5,2026,120,30,30,30,30,1),
(8,2026,60,15,15,15,15,1),
(18,2026,300,75,75,75,75,1),
(31,2026,160,40,40,40,40,1),
(34,2026,400,100,100,100,100,1),
(42,2026,200,50,50,50,50,1),
(53,2026,40,10,10,10,10,1),
(59,2026,40,10,10,10,10,1);

-- ---------------------------------------------------------
-- OFFICE ITEM QUOTAS (2026)
-- ---------------------------------------------------------
INSERT INTO office_item_request_quotas (office_id, item_id, allocation_year, annual_limit, updated_by) VALUES
(3,1,2026,120,1),
(4,1,2026,80,1),
(4,2,2026,60,1),
(5,4,2026,24,1),
(5,5,2026,24,1),
(5,8,2026,12,1),
(2,34,2026,60,1),
(6,53,2026,8,1),
(10,31,2026,36,1),
(10,42,2026,48,1),
(7,91,2026,2,1),
(8,96,2026,2,1);

-- ---------------------------------------------------------
-- STOCK RECEIPTS (10)
-- ---------------------------------------------------------
INSERT INTO stock_receipts (id, receipt_code, item_id, supplier_id, quantity, unit_cost, received_date, received_by, delivery_reference, batch_number, expiry_date, remarks, attachment_name) VALUES
(1,'RCT-2026-0001',3,2,100,230.00,'2026-01-08',2,'DR-20260108-114',NULL,NULL,NULL,'DR-20260108-114.pdf'),
(2,'RCT-2026-0002',12,1,60,22.00,'2026-01-15',3,'DR-NPO-5521',NULL,NULL,NULL,'DR-NPO-5521.pdf'),
(3,'RCT-2026-0003',46,4,40,320.00,'2026-02-17',2,'DR-DEC-30874',NULL,NULL,NULL,'DR-DEC-30874.pdf'),
(4,'RCT-2026-0004',50,4,12,2650.00,'2026-03-10',3,'DR-DEC-31102',NULL,NULL,NULL,'DR-DEC-31102.pdf'),
(5,'RCT-2026-0005',66,5,50,95.00,'2026-03-24',2,'DR-BMS-0764','MK2603-A','2028-03-31',NULL,'DR-BMS-0764.pdf'),
(6,'RCT-2026-0006',79,6,40,1850.00,'2026-05-05',3,'DR-APF-2210',NULL,NULL,NULL,'DR-APF-2210.pdf'),
(7,'RCT-2026-0007',36,3,100,85.00,'2026-06-16',2,'DR-CJH-4418',NULL,NULL,NULL,'DR-CJH-4418.pdf'),
(8,'RCT-2026-0008',59,4,20,185.00,'2026-08-11',3,'DR-DEC-32560',NULL,NULL,NULL,'DR-DEC-32560.pdf'),
(9,'RCT-2026-0009',43,3,50,98.00,'2026-09-22',2,'DR-CJH-4602','AL2609-B','2028-06-30',NULL,'DR-CJH-4602.pdf'),
(10,'RCT-2026-0010',58,4,10,280.00,'2026-10-13',3,'DR-DEC-33017',NULL,NULL,NULL,'DR-DEC-33017.pdf');

-- ---------------------------------------------------------
-- STOCK ISSUANCES (10) -- one per issued request
-- ---------------------------------------------------------
INSERT INTO stock_issuances (id, issuance_code, request_id, item_id, quantity, issued_date, office_id, recipient_name, recipient_employee_id, handled_by, remarks) VALUES
(1,'ISS-2026-0001',1,1,20,'2026-01-14',3,'Patrick Joseph M. Galang','EMP-2015-0143',2,NULL),
(2,'ISS-2026-0002',2,2,15,'2026-01-22',4,'Angelica T. Retuya','EMP-2016-0189',2,NULL),
(3,'ISS-2026-0003',3,4,5,'2026-02-05',5,'Carlo Miguel D. Felipe','EMP-2018-0302',3,NULL),
(4,'ISS-2026-0004',4,34,30,'2026-02-12',2,'Marites B. Napoles','EMP-2011-0066',3,NULL),
(5,'ISS-2026-0005',5,53,5,'2026-03-09',6,'Shiela Marie A. Barcelona','EMP-2013-0098',2,NULL),
(6,'ISS-2026-0006',6,31,10,'2026-03-20',10,'Nenita S. Limbo','EMP-2012-0074',3,NULL),
(7,'ISS-2026-0007',7,96,1,'2026-04-09',8,'Eduardo L. Manalo','EMP-2016-0201',2,'Serial number recorded on ICS'),
(8,'ISS-2026-0008',8,91,1,'2026-04-23',7,'Ramon V. Quinto','EMP-2010-0052',3,NULL),
(9,'ISS-2026-0009',9,100,1,'2026-05-14',9,'Dolores N. Balane','EMP-2008-0033',2,'Installed at CAF Dean''s Office'),
(10,'ISS-2026-0010',10,98,1,'2026-06-04',8,'Eduardo L. Manalo','EMP-2016-0201',3,NULL);

-- ---------------------------------------------------------
-- STOCK MOVEMENTS for receipts and issuances
-- ---------------------------------------------------------
INSERT INTO stock_movements (item_id, movement_type, quantity_change, quantity_after, receipt_id, issuance_id, performed_by, notes) VALUES
(3,'Receipt',100,400,1,NULL,2,'Received per DR-20260108-114'),
(12,'Receipt',60,180,2,NULL,3,'Received per DR-NPO-5521'),
(46,'Receipt',40,160,3,NULL,2,'Received per DR-DEC-30874'),
(50,'Receipt',12,36,4,NULL,3,'Received per DR-DEC-31102'),
(66,'Receipt',50,150,5,NULL,2,'Received per DR-BMS-0764'),
(79,'Receipt',40,120,6,NULL,3,'Received per DR-APF-2210'),
(36,'Receipt',100,250,7,NULL,2,'Received per DR-CJH-4418'),
(59,'Receipt',20,60,8,NULL,3,'Received per DR-DEC-32560'),
(43,'Receipt',50,150,9,NULL,2,'Received per DR-CJH-4602'),
(58,'Receipt',10,30,10,NULL,3,'Received per DR-DEC-33017'),
(1,'Issuance',-20,380,NULL,1,2,'Issued per RIS-2026-0001'),
(2,'Issuance',-15,335,NULL,2,2,'Issued per RIS-2026-0002'),
(4,'Issuance',-5,55,NULL,3,3,'Issued per RIS-2026-0003'),
(34,'Issuance',-30,170,NULL,4,3,'Issued per RIS-2026-0004'),
(53,'Issuance',-5,35,NULL,5,2,'Issued per RIS-2026-0005'),
(31,'Issuance',-10,70,NULL,6,3,'Issued per RIS-2026-0006'),
(96,'Issuance',-1,5,NULL,7,2,'Issued per ICS-2026-0001'),
(91,'Issuance',-1,9,NULL,8,3,'Issued per ICS-2026-0002'),
(100,'Issuance',-1,2,NULL,9,2,'Issued per PAR-2026-0001'),
(98,'Issuance',-1,7,NULL,10,3,'Issued per ICS-2026-0003');

-- Sync quantity_on_hand with receipts and issuances
UPDATE inventory_items i
SET i.quantity_on_hand = i.initial_quantity
  + COALESCE((SELECT SUM(r.quantity) FROM stock_receipts r WHERE r.item_id = i.id), 0)
  - COALESCE((SELECT SUM(s.quantity) FROM stock_issuances s WHERE s.item_id = i.id), 0);

-- ---------------------------------------------------------
-- REQUEST STATUS HISTORY (generated from the requests above)
-- ---------------------------------------------------------
INSERT INTO request_status_history (request_id, old_status, new_status, changed_by, remarks, changed_at)
SELECT id, NULL, 'Pending', requester_id, 'Request submitted', TIMESTAMP(request_date, '08:30:00')
FROM stock_requests;

INSERT INTO request_status_history (request_id, old_status, new_status, changed_by, remarks, changed_at)
SELECT id, 'Pending', 'Approved', reviewed_by, 'Request approved', reviewed_at
FROM stock_requests WHERE status IN ('Approved','Issued');

INSERT INTO request_status_history (request_id, old_status, new_status, changed_by, remarks, changed_at)
SELECT r.id, 'Approved', 'Issued', s.handled_by, 'Items released to requester', TIMESTAMP(s.issued_date, '10:00:00')
FROM stock_requests r JOIN stock_issuances s ON s.request_id = r.id;

INSERT INTO request_status_history (request_id, old_status, new_status, changed_by, remarks, changed_at)
SELECT id, 'Pending', 'Rejected', reviewed_by, remarks, reviewed_at
FROM stock_requests WHERE status = 'Rejected';

INSERT INTO request_status_history (request_id, old_status, new_status, changed_by, remarks, changed_at)
SELECT id, 'Pending', 'Cancelled', cancelled_by, remarks, cancelled_at
FROM stock_requests WHERE status = 'Cancelled';

-- ---------------------------------------------------------
-- PASSWORD RESET REQUESTS
-- ---------------------------------------------------------
INSERT INTO password_reset_requests (user_id, status, requested_at, reviewed_by, reviewed_at, completed_at) VALUES
(9,'Completed','2026-07-14 09:12:00',1,'2026-07-14 10:05:00','2026-07-14 10:30:00'),
(7,'Pending','2026-12-07 13:45:00',NULL,NULL,NULL);
