-- Two-table inheritance design
USE vehicle_database_modeling;

-- Create the Car table
CREATE TABLE cars_two (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    doors INT NOT NULL,
    body_style VARCHAR(30) NOT NULL
);

-- Create the Truck table
CREATE TABLE trucks_two (
    truck_id INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    payload DECIMAL(8,2) NOT NULL,
    bed_length DECIMAL(5,2) NOT NULL
);

-- Insert two Car objects
INSERT INTO cars_two
    (make, model, doors, body_style)
VALUES
    ('Honda', 'Civic', 4, 'Sedan'),
    ('Ford', 'Mustang', 2, 'Coupe');

-- Insert two Truck objects
INSERT INTO trucks_two
    (make, model, payload, bed_length)
VALUES
    ('Ford', 'F-150', 2000.00, 6.50),
    ('Toyota', 'Tacoma', 1500.00, 5.00);

-- Display all Car records
SELECT * FROM cars_two;

-- Display all Truck records
SELECT * FROM trucks_two;