DROP TABLE IF EXISTS cheapcars;
create table cheapcars(
	cheapcarsID Int Auto_Increment Primary Key,
    Name Varchar(50) Not Null,
    address varchar(50),
    phone VarChar(12)
);
INSERT INTO cheapcars (name, address, phone) VALUES
('CheapCars Austin', '123 Main St', '512-555-1000'),
('Budget Motors', '45 Dealership Ave', '512-555-2000'),
('Value Auto Sales', '78 Highway Rd', '512-555-3000');

create table vehicles(
	VIN varchar(17) Primary Key,
    Sold Boolean,
    Make varchar(50),
    Model varchar(50),
    year int
);
INSERT INTO vehicles (VIN, make, model, year, sold) VALUES
('1HGCM82633A004352', 'Honda', 'Accord', 2019, FALSE),
('1FTFW1ET1EKE92123', 'Ford', 'F-150', 2020, TRUE),
('2T3ZFREV5FW222456', 'Toyota', 'RAV4', 2021, FALSE),
('1N4AL3AP8JC123789', 'Nissan', 'Altima', 2018, FALSE),
('3FA6P0HD6KR189234', 'Ford', 'Fusion', 2020, TRUE);

create table inventory(
	cheapcarsID int,
    VIN varchar(17),
    foreign key(cheapcarsID) references cheapcars(cheapcarsID),
    foreign key(vin) references vehicles(vin)
);
INSERT INTO inventory (cheapcarsID, VIN) VALUES
(1, '1HGCM82633A004352'),
(1, '1FTFW1ET1EKE92123'),
(2, '2T3ZFREV5FW222456'),
(3, '1N4AL3AP8JC123789'),
(2, '3FA6P0HD6KR189234');

create table salescontracts(
/*Sewit says you decide is whatever you think is relevant to the columns*/
	ID Int Auto_Increment Primary Key,
    VIN varchar(17),
    sale_price decimal(10,2),
    sale_date date,
    foreign key(vin) references vehicles(vin)
);
INSERT INTO sales_contracts (VIN, sale_price, sale_date) VALUES
('1FTFW1ET1EKE92123', 28000.00, '2024-10-12'),
('3FA6P0HD6KR189234', 19000.00, '2024-11-01');

create table lease_contracts(
	ID Int Auto_Increment Primary Key,
    VIN varchar(17),
    monthly_payment decimal(10,2),
    lease_start date,
    lease_end date,
    foreign key(vin) references vehicles(vin)
);
INSERT INTO lease_contracts (VIN, monthly_payment, lease_start, lease_end) VALUES
('1HGCM82633A004352', 350.00, '2024-01-01', '2027-01-01'),
('2T3ZFREV5FW222456', 420.00, '2024-03-15', '2027-03-15');


