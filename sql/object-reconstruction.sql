-- Object reconstruction using the two-table design
USE vehicle_database_modeling;

-- Reconstruct a Car object
SELECT
    car_id,
    make,
    model,
    doors,
    body_style
FROM cars_two
WHERE car_id = 1;

-- Reconstruct a Truck object
SELECT
    truck_id,
    make,
    model,
    payload,
    bed_length
FROM trucks_two
WHERE truck_id = 1;