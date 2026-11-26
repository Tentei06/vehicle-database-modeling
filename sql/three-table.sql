-- Three-table inheritance design
USE vehicle_database_modeling;

-- Create the parent Vehicle table
CREATE TABLE vehicles_three (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL
);

-- Create the Car subclass table
CREATE TABLE cars_three (
    vehicle_id INT PRIMARY KEY,
    doors INT NOT NULL,
    body_style VARCHAR(30) NOT NULL,
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles_three(vehicle_id)
);

-- Create the Truck subclass table
CREATE TABLE trucks_three (
    vehicle_id INT PRIMARY KEY,
    payload DECIMAL(8,2) NOT NULL,
    bed_length DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles_three(vehicle_id)
);

-- Insert parent Vehicle records
INSERT INTO vehicles_three
    (vehicle_id, make, model)
VALUES
    (1, 'Honda', 'Civic'),
    (2, 'Ford', 'Mustang'),
    (3, 'Ford', 'F-150'),
    (4, 'Toyota', 'Tacoma');

-- Insert two Car objects
INSERT INTO cars_three
    (vehicle_id, doors, body_style)
VALUES
    (1, 4, 'Sedan'),
    (2, 2, 'Coupe');

-- Insert two Truck objects
INSERT INTO trucks_three
    (vehicle_id, payload, bed_length)
VALUES
    (3, 2000.00, 6.50),
    (4, 1500.00, 5.00);

-- Display all Vehicle records
SELECT * FROM vehicles_three;

-- Display all Car records
SELECT * FROM cars_three;

-- Display all Truck records
SELECT * FROM trucks_three;