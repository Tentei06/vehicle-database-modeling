# ============================================================
# CSC470 - Software Engineering
# Module 7 - Portfolio Project Milestone
# Author: Cody G. Walker
# Date: November 26, 2026
#
# Purpose:
#     Generate and display pseudocode demonstrating the
#     translation of UML class models into relational
#     database structures.
#
# Program Inputs:
#     No user input required.
#
# Program Outputs:
#     Structured pseudocode for vehicle inheritance,
#     object reconstruction, and Driver-Car relationships.
# ============================================================


def generate_pseudocode():
    pseudocode = """
============================================================
              VEHICLE DATABASE MODELING
                       PSEUDOCODE
============================================================

START

    --------------------------------------------------------
    SECTION 1: VEHICLE CLASS MODEL
    --------------------------------------------------------

    DEFINE CLASS Vehicle
        DECLARE make AS String
        DECLARE model AS String
    END CLASS

    DEFINE CLASS Car INHERITS Vehicle
        DECLARE doors AS Integer
        DECLARE bodyStyle AS String
    END CLASS

    DEFINE CLASS Truck INHERITS Vehicle
        DECLARE payload AS Decimal
        DECLARE bedLength AS Decimal
    END CLASS


    --------------------------------------------------------
    SECTION 2: SINGLE-TABLE DESIGN
    --------------------------------------------------------

    CREATE TABLE vehicles_single
        SET vehicle_id AS primary key
        ENABLE automatic ID generation
        INCLUDE vehicle_type
        INCLUDE make and model
        INCLUDE doors and body_style
        INCLUDE payload and bed_length
    END TABLE

    CREATE Car object
        SET make TO Honda
        SET model TO Civic
        SET doors TO 4
        SET body_style TO Sedan
    END OBJECT

    CREATE Truck object
        SET make TO Ford
        SET model TO F-150
        SET payload TO 2000.00
        SET bed_length TO 6.50
    END OBJECT

    FOR EACH vehicle object
        IF vehicle is a Car THEN
            SET vehicle_type TO Car
            SET truck-specific attributes TO NULL
        ELSE IF vehicle is a Truck THEN
            SET vehicle_type TO Truck
            SET car-specific attributes TO NULL
        END IF

        INSERT vehicle INTO vehicles_single
    END FOR

    DISPLAY all records FROM vehicles_single


    --------------------------------------------------------
    SECTION 3: TWO-TABLE DESIGN
    --------------------------------------------------------

    CREATE TABLE cars_two
        SET car_id AS primary key
        ENABLE automatic ID generation
        INCLUDE make and model
        INCLUDE doors and body_style
    END TABLE

    CREATE TABLE trucks_two
        SET truck_id AS primary key
        ENABLE automatic ID generation
        INCLUDE make and model
        INCLUDE payload and bed_length
    END TABLE

    CREATE two Car objects
        Honda Civic
        Ford Mustang

    CREATE two Truck objects
        Ford F-150
        Toyota Tacoma

    FOR EACH Car object
        INSERT inherited and subclass attributes
            INTO cars_two
    END FOR

    FOR EACH Truck object
        INSERT inherited and subclass attributes
            INTO trucks_two
    END FOR

    DISPLAY all records FROM cars_two
    DISPLAY all records FROM trucks_two


    --------------------------------------------------------
    SECTION 4: THREE-TABLE DESIGN
    --------------------------------------------------------

    CREATE TABLE vehicles_three
        SET vehicle_id AS primary key
        ENABLE automatic ID generation
        INCLUDE make and model
    END TABLE

    CREATE TABLE cars_three
        SET vehicle_id AS primary key
        SET vehicle_id AS foreign key
        REFERENCE vehicles_three
        INCLUDE doors and body_style
    END TABLE

    CREATE TABLE trucks_three
        SET vehicle_id AS primary key
        SET vehicle_id AS foreign key
        REFERENCE vehicles_three
        INCLUDE payload and bed_length
    END TABLE

    FOR EACH vehicle object
        INSERT shared attributes INTO vehicles_three
        RETAIN vehicle_id

        IF vehicle is a Car THEN
            INSERT vehicle_id and car-specific attributes
                INTO cars_three

        ELSE IF vehicle is a Truck THEN
            INSERT vehicle_id and truck-specific attributes
                INTO trucks_three
        END IF
    END FOR

    DISPLAY all records FROM vehicles_three
    DISPLAY all records FROM cars_three
    DISPLAY all records FROM trucks_three


    --------------------------------------------------------
    SECTION 5: OBJECT RECONSTRUCTION
    --------------------------------------------------------

    RETRIEVE record FROM cars_two
        WHERE car_id equals 1

    CREATE reconstructed Car object
        ASSIGN make FROM retrieved record
        ASSIGN model FROM retrieved record
        ASSIGN doors FROM retrieved record
        ASSIGN bodyStyle FROM retrieved record
    END OBJECT

    DISPLAY reconstructed Car object

    RETRIEVE record FROM trucks_two
        WHERE truck_id equals 1

    CREATE reconstructed Truck object
        ASSIGN make FROM retrieved record
        ASSIGN model FROM retrieved record
        ASSIGN payload FROM retrieved record
        ASSIGN bedLength FROM retrieved record
    END OBJECT

    DISPLAY reconstructed Truck object


    --------------------------------------------------------
    SECTION 6: ONE-TO-MANY RELATIONSHIP
    --------------------------------------------------------

    DEFINE CLASS Driver
        DECLARE firstName AS String
        DECLARE lastName AS String
    END CLASS

    CREATE TABLE drivers_one
        SET driver_id AS primary key
        ENABLE automatic ID generation
        INCLUDE first_name and last_name
    END TABLE

    CREATE TABLE cars_one
        SET car_id AS primary key
        ENABLE automatic ID generation
        SET driver_id AS required foreign key
        REFERENCE drivers_one
        INCLUDE make and model
        INCLUDE doors and body_style
    END TABLE

    CREATE Driver objects
        Kai Veyr
        Corren Veyr

    INSERT Driver objects INTO drivers_one

    CREATE Car objects
        Honda Civic
        Ford Mustang

    ASSIGN Honda Civic TO Kai Veyr
    ASSIGN Ford Mustang TO Corren Veyr

    FOR EACH Car object
        INSERT Car attributes and assigned driver_id
            INTO cars_one
    END FOR

    JOIN drivers_one WITH cars_one
        USING matching driver_id values

    DISPLAY all Driver-Car relationships


    --------------------------------------------------------
    SECTION 7: MANY-TO-MANY RELATIONSHIP
    --------------------------------------------------------

    CREATE TABLE drivers_many
        SET driver_id AS primary key
        ENABLE automatic ID generation
        INCLUDE first_name and last_name
    END TABLE

    CREATE TABLE cars_many
        SET car_id AS primary key
        ENABLE automatic ID generation
        INCLUDE make and model
        INCLUDE doors and body_style
    END TABLE

    CREATE TABLE driver_car
        SET driver_id and car_id AS composite primary key
        SET driver_id AS foreign key
        REFERENCE drivers_many
        SET car_id AS foreign key
        REFERENCE cars_many
    END TABLE

    INSERT Kai Veyr INTO drivers_many
    INSERT Corren Veyr INTO drivers_many

    INSERT Honda Civic INTO cars_many
    INSERT Ford Mustang INTO cars_many

    FOR EACH Driver object
        FOR EACH Car object
            INSERT driver_id and car_id INTO driver_car
        END FOR
    END FOR

    JOIN drivers_many WITH driver_car
        USING matching driver_id values

    JOIN driver_car WITH cars_many
        USING matching car_id values

    SORT results BY driver_id and car_id

    DISPLAY all four Driver-Car relationships

END

============================================================
                  END OF PSEUDOCODE
============================================================
"""
    print(pseudocode)


# Program entry point
if __name__ == "__main__":
    generate_pseudocode()