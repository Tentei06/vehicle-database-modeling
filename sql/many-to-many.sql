-- Driver-Car many-to-many relationship
USE vehicle_database_modeling;

-- Remove existing tables before rebuilding
DROP TABLE IF EXISTS driver_car;
DROP TABLE IF EXISTS cars_many;
DROP TABLE IF EXISTS drivers_many;

-- Create the Driver table
CREATE TABLE drivers_many (
    driver_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

-- Create the Car table
CREATE TABLE cars_many (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    doors INT NOT NULL,
    body_style VARCHAR(30) NOT NULL
);

-- Create the junction table
CREATE TABLE driver_car (
    driver_id INT NOT NULL,
    car_id INT NOT NULL,
    PRIMARY KEY (driver_id, car_id),
    FOREIGN KEY (driver_id)
        REFERENCES drivers_many(driver_id),
    FOREIGN KEY (car_id)
        REFERENCES cars_many(car_id)
);

-- Insert two Driver objects
INSERT INTO drivers_many
    (first_name, last_name)
VALUES
    ('Kai', 'Veyr'),
    ('Corren', 'Veyr');

-- Insert two Car objects
INSERT INTO cars_many
    (make, model, doors, body_style)
VALUES
    ('Honda', 'Civic', 4, 'Sedan'),
    ('Ford', 'Mustang', 2, 'Coupe');

-- Establish many-to-many associations
INSERT INTO driver_car
    (driver_id, car_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 1),
    (2, 2);

-- Display all Driver records
SELECT * FROM drivers_many;

-- Display all Car records
SELECT * FROM cars_many;

-- Display all junction table records
SELECT * FROM driver_car;

-- Display the complete many-to-many relationship
SELECT
    d.driver_id,
    d.first_name,
    d.last_name,
    c.car_id,
    c.make,
    c.model
FROM drivers_many AS d
JOIN driver_car AS dc
    ON d.driver_id = dc.driver_id
JOIN cars_many AS c
    ON dc.car_id = c.car_id
ORDER BY d.driver_id, c.car_id;