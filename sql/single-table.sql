-- Single-table inheritance design
USE vehicle_database_modeling;

-- Create the vehicle table
CREATE TABLE vehicles_single (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_type VARCHAR(10) NOT NULL,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    doors INT,
    body_style VARCHAR(30),
    payload DECIMAL(8,2),
    bed_length DECIMAL(5,2)
);

-- Insert two sample vehicle objects
INSERT INTO vehicles_single
    (vehicle_type, make, model, doors,
     body_style, payload, bed_length)
VALUES
    ('Car', 'Honda', 'Civic', 4,
     'Sedan', NULL, NULL),
    ('Truck', 'Ford', 'F-150', NULL,
     NULL, 2000.00, 6.50);

-- Display all vehicle records
SELECT * FROM vehicles_single;