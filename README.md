# Vehicle Database Modeling

![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-Pseudocode-3776AB?logo=python&logoColor=white)
![UML](https://img.shields.io/badge/UML-Software%20Modeling-orange)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)

## Project Overview

This project explores the relationship between object-oriented software design and relational database modeling. It demonstrates how UML class structures, inheritance, object reconstruction, and class associations can be translated into functional relational database schemas using MySQL.

The project was developed as part of the CSC470 Software Engineering course at Colorado State University Global and serves as a portfolio demonstration of software modeling, database design, and technical documentation.

Rather than implementing a single database structure, the project evaluates three different inheritance mapping strategies and examines their respective advantages, limitations, and implementation requirements.

## Project Objectives

- Develop UML class diagrams representing object-oriented inheritance.
- Translate object-oriented class structures into relational database tables.
- Implement and compare three inheritance mapping strategies.
- Reconstruct objects using relational database records.
- Model one-to-many and many-to-many relationships.
- Implement primary keys, foreign keys, and composite primary keys.
- Generate structured pseudocode using Python.
- Document database behavior through SQL query results and visual models.
- Apply software engineering principles to database design and implementation.

## Technologies and Tools

| Technology | Purpose |
|---|---|
| MySQL | Relational database implementation |
| MySQL Workbench | Database development, query execution, and result verification |
| Python 3 | Structured pseudocode generation |
| UML | Object-oriented and relational database modeling |
| Draw.io | Class diagram development and visualization |
| Git | Version control |
| GitHub | Repository management and project documentation |

## Repository Structure

```text
vehicle-database-modeling/
│
├── diagrams/
│   ├── vehicle-class-diagram.drawio
│   ├── vehicle-class-diagram.png
│   ├── single-table-design.drawio
│   ├── single-table-design.png
│   ├── two-table-design.drawio
│   ├── two-table-design.png
│   ├── three-table-design.drawio
│   ├── three-table-design.png
│   ├── driver-car-one-to-many.drawio
│   ├── driver-car-one-to-many.png
│   ├── driver-car-many-to-many.drawio
│   ├── driver-car-many-to-many.png
│   ├── relational-table-diagram.drawio
│   ├── relational-table-diagram.png
│   └── SQL query result screenshots
│
├── docs/
│
├── scripts/
│   ├── generate_pseudocode.py
│   └── pseudocode-output.txt
│
├── sql/
│   ├── create-database.sql
│   ├── single-table.sql
│   ├── two-table.sql
│   ├── three-table.sql
│   ├── object-reconstruction.sql
│   ├── one-to-many.sql
│   └── many-to-many.sql
│
├── LICENSE
└── README.md
```

The `diagrams` directory contains editable Draw.io source files, exported UML diagrams, and screenshots documenting SQL query results.

The `sql` directory contains the database implementation scripts, while the `scripts` directory contains the Python pseudocode generator and its exported output.

The `docs` directory is reserved for additional project documentation.

## UML Class Model

The initial object-oriented model consists of three classes: `Vehicle`, `Car`, and `Truck`.

The `Vehicle` class serves as the parent class and contains attributes shared by both vehicle types. The `Car` and `Truck` classes inherit these attributes while introducing their own specialized properties.

| Class | Attributes |
|---|---|
| Vehicle | make, model |
| Car | doors, bodyStyle |
| Truck | payload, bedLength |

![Vehicle UML Class Diagram](diagrams/vehicle-class-diagram.png)

This model establishes the foundation for evaluating how object-oriented inheritance can be represented within a relational database.

## Database Inheritance Strategies

Three relational database designs were implemented to explore different approaches to storing inherited and specialized attributes.

### Single-Table Design

The single-table approach stores all vehicle objects within one relational table.

A `vehicle_type` discriminator identifies whether each record represents a car or a truck. Attributes that do not apply to a particular vehicle type are assigned `NULL` values.

![Single-Table Design](diagrams/single-table-design.png)

**Advantages**

- Simplified database structure.
- All vehicle records are accessible through a single table.
- Reduced need for joins when retrieving vehicle information.
- Straightforward implementation for small inheritance hierarchies.

**Limitations**

- Specialized attributes may contain unused `NULL` values.
- Additional subclasses can increase table complexity.
- Additional constraints may be required to enforce vehicle-specific attributes.

**Implementation:** [single-table.sql](sql/single-table.sql)

**Query Results:** [Single-Table Results](diagrams/single-table-results.png)

### Two-Table Design

The two-table approach creates separate relational tables for cars and trucks.

Each table stores both inherited attributes and attributes specific to its vehicle type.

![Two-Table Design](diagrams/two-table-design.png)

**Advantages**

- Eliminates unrelated subclass attributes.
- Simplifies retrieval of individual vehicle types.
- Allows specialized attributes to be defined as required fields.
- Provides a straightforward approach to object reconstruction.

**Limitations**

- Shared attributes must be defined in multiple tables.
- Retrieving all vehicle types may require combining query results.
- Changes to shared attributes may require modifications across multiple tables.

**Implementation:** [two-table.sql](sql/two-table.sql)

**Query Results:**

- [Car Records](diagrams/two-table-car-results.png)
- [Truck Records](diagrams/two-table-truck-results.png)

### Three-Table Design

The three-table approach separates shared vehicle attributes from subclass-specific attributes.

A parent `vehicles_three` table stores common vehicle information, while `cars_three` and `trucks_three` store specialized attributes.

Each subclass uses `vehicle_id` as both its primary key and a foreign key referencing the parent table.

![Three-Table Design](diagrams/three-table-design.png)

**Advantages**

- Centralizes shared vehicle attributes.
- Reduces duplication of shared attribute definitions.
- Maintains a direct relationship between parent and subclass records.
- Provides a relational structure that closely reflects the original UML inheritance model.

**Limitations**

- Requires joins to retrieve complete vehicle information.
- Introduces additional relational dependencies.
- Requires careful management of parent and subclass records.
- Additional constraints or application logic would be needed to ensure that every parent record belongs to exactly one subclass.

**Implementation:** [three-table.sql](sql/three-table.sql)

**Query Results:**

- [Vehicle Records](diagrams/three-table-vehicle-results.png)
- [Car Records](diagrams/three-table-car-results.png)
- [Truck Records](diagrams/three-table-truck-results.png)

### Inheritance Strategy Comparison

| Characteristic | Single Table | Two Tables | Three Tables |
|---|---|---|---|
| Number of tables | 1 | 2 | 3 |
| Shared attributes | Centralized | Repeated definitions | Centralized |
| Unused subclass fields | Present | None | None |
| Complete object retrieval | Direct query | Direct query | Join required |
| Implementation complexity | Low | Moderate | Higher |
| Representation of inheritance | Discriminator | Separate concrete tables | Parent and subclass tables |

Each approach demonstrates a different balance between simplicity, maintainability, data organization, and query complexity.

The appropriate strategy depends on the requirements and anticipated growth of the application.

## Object Reconstruction

Object reconstruction demonstrates how information stored within relational database tables can be retrieved to represent an object from the original UML class model.

The two-table design was used to reconstruct a Car object and a Truck object by retrieving their attributes using primary key values.

### Reconstructed Car

| Attribute | Value |
|---|---|
| car_id | 1 |
| make | Honda |
| model | Civic |
| doors | 4 |
| body_style | Sedan |

![Reconstructed Car](diagrams/reconstructed-car.png)

### Reconstructed Truck

| Attribute | Value |
|---|---|
| truck_id | 1 |
| make | Ford |
| model | F-150 |
| payload | 2000.00 |
| bed_length | 6.50 |

![Reconstructed Truck](diagrams/reconstructed-truck.png)

The SQL implementation retrieves the records needed to reconstruct each object. The accompanying pseudocode demonstrates how those retrieved values could be assigned to object attributes within an application.

**Implementation:** [object-reconstruction.sql](sql/object-reconstruction.sql)

## Database Relationships

In addition to inheritance, the project explores how associations between objects can be represented using relational database structures.

A `Driver` class was introduced to demonstrate both one-to-many and many-to-many relationships with the `Car` class.

### One-to-Many Relationship

The one-to-many relationship allows a driver to be associated with multiple cars, while each car is associated with one driver.

![Driver-Car One-to-Many Relationship](diagrams/driver-car-one-to-many.png)

The relationship is implemented using a foreign key within the `cars_one` table that references the primary key of the `drivers_one` table.

The foreign key ensures that each car references an existing driver.

The sample database contains two fictional drivers and two cars.

| Driver | Assigned Vehicle |
|---|---|
| Kai Veyr | Honda Civic |
| Corren Veyr | Ford Mustang |

The relational implementation allows a driver to exist without an assigned car, although each car must reference a valid driver.

**Implementation:** [one-to-many.sql](sql/one-to-many.sql)

**Query Results:**

- [Driver Records](diagrams/one-to-many-driver-results.png)
- [Car Records](diagrams/one-to-many-car-results.png)
- [One-to-Many Join Results](diagrams/one-to-many-join-results.png)

### Many-to-Many Relationship

The many-to-many relationship expands the original design by allowing multiple drivers to be associated with multiple cars.

![Driver-Car Many-to-Many Relationship](diagrams/driver-car-many-to-many.png)

This relationship is implemented through a junction table named `driver_car`.

The junction table contains two foreign keys:

- `driver_id`, referencing `drivers_many`.
- `car_id`, referencing `cars_many`.

Together, these fields form a composite primary key that prevents duplicate Driver-Car associations.

The sample implementation establishes all four possible associations between two drivers and two cars.

| Driver | Vehicle |
|---|---|
| Kai Veyr | Honda Civic |
| Kai Veyr | Ford Mustang |
| Corren Veyr | Honda Civic |
| Corren Veyr | Ford Mustang |

**Implementation:** [many-to-many.sql](sql/many-to-many.sql)

**Query Results:**

- [Driver Records](diagrams/many-to-many-driver-results.png)
- [Car Records](diagrams/many-to-many-car-results.png)
- [Junction Table Records](diagrams/many-to-many-junction-results.png)
- [Many-to-Many Join Results](diagrams/many-to-many-join-results.png)

## Relational Table Modeling

The final relational class diagram demonstrates how the database tables, primary keys, foreign keys, and relationships are represented through UML.

Classes representing relational database tables are identified using the `<<table>>` stereotype.

![Relational Table Diagram](diagrams/relational-table-diagram.png)

This diagram provides a visual connection between the conceptual object-oriented model and its relational database implementation.

## Pseudocode Generation

A Python script was developed to generate structured pseudocode documenting the database modeling process.

The script organizes the project into seven logical sections:

1. Vehicle class model.
2. Single-table inheritance design.
3. Two-table inheritance design.
4. Three-table inheritance design.
5. Object reconstruction.
6. One-to-many relationship.
7. Many-to-many relationship.

The pseudocode describes the creation of classes and tables, assignment of attributes, insertion of objects, management of primary and foreign keys, and reconstruction of relational associations.

The Python script does not connect to MySQL or execute SQL statements. Its purpose is to generate a structured, language-independent representation of the database model and its underlying logic.

**Source Code:** [generate_pseudocode.py](scripts/generate_pseudocode.py)

**Generated Output:** [pseudocode-output.txt](scripts/pseudocode-output.txt)

## Getting Started

### Prerequisites

The following software is recommended:

- MySQL Server
- MySQL Workbench
- Python 3
- Git
- Draw.io or diagrams.net for editing UML source files

The Python script uses standard Python functionality and does not require additional packages.

### Clone the Repository

```bash
git clone https://github.com/Tentei06/vehicle-database-modeling.git
cd vehicle-database-modeling
```

### Database Setup

Open MySQL Workbench and connect to a local MySQL Server instance.

Execute the following SQL script first:

```text
sql/create-database.sql
```

This creates the project database:

```sql
CREATE DATABASE IF NOT EXISTS vehicle_database_modeling;
USE vehicle_database_modeling;
```

### Execute the Database Scripts

Execute the remaining SQL scripts in the following order:

| Order | Script | Purpose |
|---|---|---|
| 1 | create-database.sql | Create and select the database |
| 2 | single-table.sql | Implement single-table inheritance |
| 3 | two-table.sql | Implement two-table inheritance |
| 4 | three-table.sql | Implement three-table inheritance |
| 5 | object-reconstruction.sql | Retrieve Car and Truck objects |
| 6 | one-to-many.sql | Implement the Driver-Car one-to-many relationship |
| 7 | many-to-many.sql | Implement the Driver-Car many-to-many relationship |

Each implementation script includes sample data and SQL queries for examining the resulting records.

The object reconstruction script depends on the tables created by `two-table.sql`.

**Important:** The inheritance scripts are intended for initial execution against a clean project database. Running them again when their tables already exist may produce table creation errors.

The one-to-many and many-to-many scripts include `DROP TABLE IF EXISTS` statements to rebuild their respective tables. Running these scripts again will remove existing data from those tables and replace it with the sample records.

Use a dedicated development database when executing these scripts.

### Generate Pseudocode

From the root directory of the repository, execute:

```bash
python scripts/generate_pseudocode.py
```

To export the generated pseudocode to a text file, execute:

```bash
python scripts/generate_pseudocode.py > scripts/pseudocode-output.txt
```

On systems where Python 3 is invoked using `python3`, substitute that command for `python`.

## Testing and Validation

The database implementation was manually evaluated using MySQL Workbench by executing SQL statements and examining the resulting records.

Validation focused on comparing query results against the intended UML models, sample data, and relational structures.

| Test Case | Expected Result |
|---|---|
| Single-table inheritance | Two vehicle records with appropriate vehicle types |
| Two-table Car implementation | Two Car records |
| Two-table Truck implementation | Two Truck records |
| Three-table Vehicle implementation | Four parent Vehicle records |
| Three-table Car implementation | Two Car subclass records |
| Three-table Truck implementation | Two Truck subclass records |
| Car reconstruction | Honda Civic record with the correct attributes |
| Truck reconstruction | Ford F-150 record with the correct attributes |
| One-to-many relationship | Two Driver-Car associations |
| Many-to-many junction table | Four unique Driver-Car associations |
| Many-to-many join | Four complete Driver-Car associations |
| Python pseudocode generation | Seven structured modeling sections |

### Example Many-to-Many Query Results

![Many-to-Many SQL Query Results](diagrams/many-to-many-join-results.png)

The query result screenshots provide visual documentation of the database implementation and its sample records.

The project demonstrates manual functional verification and relationship validation. A dedicated automated test suite is outside the scope of the current implementation.

## Design Considerations

This project demonstrates several important software engineering considerations:

- Conceptual models and physical database implementations serve different purposes.
- Database inheritance strategies involve tradeoffs between simplicity, duplication, and query complexity.
- Primary and foreign keys establish relational integrity.
- Junction tables provide a scalable approach to many-to-many associations.
- UML diagrams help communicate software architecture before implementation.
- Pseudocode provides a structured representation of system logic without depending on a specific programming language.
- Testing should evaluate actual results against expected behavior rather than simply confirming successful execution.
- Version control supports incremental development, documentation, and troubleshooting.

The database schemas are educational implementations designed to demonstrate fundamental modeling concepts rather than production-ready vehicle management systems.

## Lessons Learned

Developing this project reinforced the importance of planning software architecture before implementation.

Creating UML diagrams before writing SQL provided a clearer understanding of how classes, inherited attributes, and object relationships could be represented within a relational database.

Implementing multiple inheritance strategies also demonstrated that there is rarely a single universally correct design. Each approach introduces different advantages and limitations that must be evaluated against the requirements of the application.

The development process further emphasized the importance of incremental implementation, verification, technical documentation, and maintainable project organization.

These principles are applicable beyond database development and provide a foundation for future work in software engineering, application development, and game development.

## Potential Future Improvements

Although the current implementation fulfills its educational objectives, potential extensions include:

- Automated database validation tests.
- Additional vehicle subclasses.
- Stronger inheritance integrity constraints.
- Reusable database initialization scripts.
- Application-level object reconstruction using Python.
- Object-relational mapping integration.
- Performance comparisons between inheritance strategies.
- A graphical interface for managing vehicles and drivers.

These improvements are potential extensions rather than requirements of the current project.

## Academic Context

| Information | Details |
|---|---|
| Institution | Colorado State University Global |
| Course | CSC470 - Software Engineering |
| Project | Portfolio Project - Option 1: Database Model |
| Completion | December 2026 |
| Author | Cody G. Walker |

## Author

**Cody G. Walker**

Computer Science student with interests in software engineering, database development, technical game design, and interactive application development.

GitHub: [Tentei06](https://github.com/Tentei06)

## License

This project is licensed under the MIT License.

See the [LICENSE](LICENSE) file for additional information.
