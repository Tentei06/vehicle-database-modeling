-- Driver-Car one-to-many relationship
USE vehicle_database_modeling;

-- Remove existing tables before rebuilding
DROP TABLE IF EXISTS cars_one;
DROP TABLE IF EXISTS drivers_one;

-- Create the Driver table
CREATE TABLE drivers_one (
    driver_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

-- Create the Car table
CREATE TABLE cars_one (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    driver_id INT NOT NULL,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    doors INT NOT NULL,
    body_style VARCHAR(30) NOT NULL,
    FOREIGN KEY (driver_id)
        REFERENCES drivers_one(driver_id)
);

-- Insert two Driver objects
INSERT INTO drivers_one
    (first_name, last_name)
VALUES
    ('Kai', 'Veyr'),
    ('Corren', 'Veyr');

-- Insert two Car objects
INSERT INTO cars_one
    (driver_id, make, model, doors, body_style)
VALUES
    (1, 'Honda', 'Civic', 4, 'Sedan'),
    (2, 'Ford', 'Mustang', 2, 'Coupe');

-- Display all Driver records
SELECT * FROM drivers_one;

-- Display all Car records
SELECT * FROM cars_one;

-- Display the Driver-Car relationship
SELECT
    d.driver_id,
    d.first_name,
    d.last_name,
    c.car_id,
    c.make,
    c.model
FROM drivers_one AS d
JOIN cars_one AS c
    ON d.driver_id = c.driver_id;