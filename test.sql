CREATE DATABASE garden_management;
USE garden_management;

CREATE TABLE Zones (
	zone_id VARCHAR(5) primary key NOT NULL unique,
    zone_name VARCHAR(100) NOT NULL,
    area_square_meters DECIMAL(10,2) NOT NULL,
    light_condition VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE Crops (
	crop_id VARCHAR(5) primary key NOT NULL unique,
    crop_name VARCHAR(100) NOT NULL UNIQUE,
	growth_time_days INT NOT null,
    water_requirement VARCHAR(50) NOT NULL,
    expected_yield DECIMAL(10,2) NOT NULL
);

CREATE TABLE Planting_Logs (
	log_id INT primary key Not Null auto_increment,
    zone_id varchar(5) not null,
    crop_id varchar(5) not null,
    planting_date DATE not null,
    last_watered DATETIME,
    is_automated BOOLEAN NOT NULL,
    foreign key (zone_id) references Zones(zone_id),
    foreign key (crop_id) references Crops(crop_id)
);

CREATE TABLE Harvests (
	harvest_id INT primary key not null auto_increment,
	log_id iNT NOT NULL,
	harvest_date DATE NOT NULL,
    actual_yield decimal(10,2) NOT NULL,
    quality_grade VARCHAR(10) NOT NULL,
    foreign key (log_id) references Planting_Logs(log_id)
);

SELECT * FROM Zones;
SELECT * FROM Crops;
SELECT * FROM Planting_Logs;
SELECT * FROM Harvests;

INSERT INTO Zones(zone_id,zone_name,area_square_meters,light_condition,status)
VALUES ('Z01', 'Khu nhà màng 01', 50.5, 'Full Sun', 'Occupied'),
		('Z02', 'Khu thủy canh 02', 30.0, 'Partial Shade', 'Occupied'),
		('Z03', 'Vườn rau gia vị', 15.0, 'Full Sun', 'Available'),
		('Z04', 'Nhà kính trung tâm', 100.0, 'Full Sun', 'Occupied'),
		('Z05', 'Khu thực nghiệm', 25.0, 'Shade', 'Maintenance');
        
INSERT INTO Crops(crop_id,crop_name,growth_time_days,water_requirement,expected_yield)
VALUES ('C01', 'Xà lách thủy tinh', 45, 'High', 2.5),
		('C02', 'Cà chua Cherry', 90, 'Medium', 5.0),
		('C03', 'Cải bó xôi', 35, 'High', 1.8),
		('C04', 'Dưa lưới Nhật', 85, 'Medium', 4.0),
		('C05', 'Ớt chuông', 110, 'Medium', 3.5);
        
INSERT INTO  Planting_Logs (log_id,zone_id,crop_id,planting_date,last_watered,is_automated)
VALUES (1, 'Z01', 'C02', '2025-10-01', '2025-11-10 08:00:00', 1),
		(2, 'Z02', 'C01', '2025-11-05', '2025-11-10 17:30:00', 1),
		(3, 'Z01', 'C03', '2025-11-08', NULL, 0),
		(4, 'Z04', 'C04', '2025-09-15', '2025-11-11 09:00:00', 1),
		(5, 'Z04', 'C05', '2025-11-01', '2025-11-11 10:00:00', 1);
        
INSERT INTO Harvests(harvest_id,log_id,harvest_date,actual_yield,quality_grade)
VALUES (1, 1, '2025-12-30', 250.0, 'A'),
		(2, 4, '2025-12-10', 380.5, 'A'),
		(3, 3, '2025-11-25', 65.0, 'B'),
		(4, 2, '2025-12-20', 0.0, 'C');

UPDATE Crops 
SET expected_yield = expected_yield * 1.1 
WHERE crop_id = 'C01';

UPDATE Zones 
SET status = 'Maintenance' 
WHERE zone_id = 'Z03';

DELETE FROM Harvests 
WHERE actual_yield = 0 OR quality_grade = 'C';

ALTER TABLE Zones 
ADD CONSTRAINT chk_area_positive CHECK (area_square_meters > 0);

ALTER TABLE Planting_Logs 
ALTER COLUMN is_automated SET DEFAULT 1;

ALTER TABLE Crops 
ADD fertilizer_type VARCHAR(50);

SELECT * FROM Crops 
WHERE growth_time_days < 50;

SELECT zone_name, area_square_meters 
FROM Zones 
WHERE light_condition = 'Full Sun';

SELECT crop_name, expected_yield 
FROM Crops 
ORDER BY expected_yield DESC;

SELECT * FROM Planting_Logs 
ORDER BY planting_date DESC 
LIMIT 3;

SELECT zone_name, status 
FROM Zones 
LIMIT 2 OFFSET 1;

UPDATE Planting_Logs 
SET last_watered = NOW() 
WHERE is_automated = 1;

UPDATE Crops 
SET crop_name = UPPER(crop_name);

SELECT 
pl.log_id, 
z.zone_name, 
c.crop_name, 
pl.planting_date
FROM Planting_Logs pl
JOIN Zones z ON pl.zone_id = z.zone_id
JOIN Crops c ON pl.crop_id = c.crop_id
WHERE z.status = 'Occupied';

SELECT 
z.zone_name, 
COUNT(pl.log_id) AS total_plantings
FROM Zones z
LEFT JOIN Planting_Logs pl ON z.zone_id = pl.zone_id
GROUP BY z.zone_id, z.zone_name;







        




