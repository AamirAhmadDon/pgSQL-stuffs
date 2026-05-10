-- Drop tables if they already exist (to avoid errors while re-running)
DROP TABLE IF EXISTS VetVisits CASCADE;
DROP TABLE IF EXISTS Adoptions CASCADE;
DROP TABLE IF EXISTS Pets CASCADE;
DROP TABLE IF EXISTS Customers CASCADE;
DROP TABLE IF EXISTS Employees CASCADE;

-- PETS TABLE
CREATE TABLE Pets (
    pet_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    species VARCHAR(20) CHECK (species IN ('Cat','Dog','Rat','Pig','Chicken','Mouse','Rabbit')),
    breed VARCHAR(50),
    age INT CHECK (age >= 0),
    color VARCHAR(30),
    adopted BOOLEAN DEFAULT FALSE
);

-- EMPLOYEES TABLE
CREATE TABLE Employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50),
    hire_date DATE,
    salary DECIMAL(10,2) CHECK (salary >= 0)
);

-- CUSTOMERS TABLE
CREATE TABLE Customers (
    cust_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(100)
);

-- ADOPTIONS TABLE
CREATE TABLE Adoptions (
    adoption_id SERIAL PRIMARY KEY,
    pet_id INT REFERENCES Pets(pet_id),
    cust_id INT REFERENCES Customers(cust_id),
    adoption_date DATE NOT NULL,
    adoption_fee DECIMAL(7,2) CHECK (adoption_fee >= 0),
    handled_by INT REFERENCES Employees(emp_id)
);

-- VET VISITS TABLE
CREATE TABLE VetVisits (
    visit_id SERIAL PRIMARY KEY,
    pet_id INT REFERENCES Pets(pet_id),
    emp_id INT REFERENCES Employees(emp_id),
    visit_date DATE NOT NULL,
    notes VARCHAR(255),
    cost DECIMAL(7,2) CHECK (cost >= 0)
);

INSERT INTO Pets (name, species, breed, age, color, adopted) VALUES
('miau miau', 'Cat', 'british short hair', 1, 'tabby', TRUE),
('samyak', 'Dog', 'mongrel', 4, 'black', FALSE),
('oink', 'Pig', 'swine', 8, 'pink', FALSE),
('bruno', 'Dog', 'mongrel', 3, 'brown', TRUE),
('snowy', 'Cat', 'persian', 2, 'white', FALSE),
('nugget', 'Chicken', 'broiler', 1, 'yellow', TRUE),
('cheddar', 'Mouse', 'fancy', 1, 'gray', FALSE),
('pebbles', 'Rabbit', 'angora', 2, 'white', TRUE),
('Shraddha', 'Cat', 'tabby', 3, 'brown', TRUE),
('Ankit', 'Rat', 'hamster', 1, 'gray', FALSE),
('Aamir', 'Cat', 'Royal', 3, 'black', TRUE);

INSERT INTO Employees (first_name, last_name, position, hire_date, salary) VALUES
('Alex', 'Pereira', 'Manager', '2023-03-15', 55000.00),
('Sean', 'Strickland', 'Vet', '2024-01-10', 45000.00),
('Israel', 'Adesanya', 'Receptionist', '2024-06-01', 30000.00),
('Jose', 'Aldo', 'clerk', '2025-01-25', 10000.01),
('Dustin', 'Chaudhary', 'helper', '2026-05-12', 12000.00),
('Birju', 'Labh', 'janitor', '2024-05-13', 9000.50);

INSERT INTO Customers (first_name, last_name, phone, email, address) VALUES
('Michael', 'Brown', '5551234567', 'michael.brown@email.com', 'LN'),
('Emily', 'Davis', '5559876543', 'emily.davis@email.com', 'TK'),
('Daniel', 'Wilson', '5554567891', 'daniel.wilson@email.com', 'IB'),
('Sophia', 'Taylor', '5556541238', 'sophia.taylor@email.com', 'DL'),
('James', 'Anderson', '5553219876', 'james.anderson@email.com', 'SY'),
('Olivia', 'Thomas', '5557891234', 'olivia.thomas@email.com', 'PR'),
('William', 'Jackson', '5551472583', 'william.jackson@email.com', 'BD'),
('Ava', 'White', '5553692581', 'ava.white@email.com', 'RM'),
('Benjamin', 'Harris', '5552583697', 'benjamin.harris@email.com', 'MX'),
('Mia', 'Martin', '5557418529', 'mia.martin@email.com', 'CA');

INSERT INTO Adoptions (pet_id, cust_id, adoption_date, adoption_fee, handled_by) VALUES
(2, 3, '2025-01-15', 120.00, 2),
(3, 4, '2025-01-20', 90.00, 1),
(5, 5, '2025-02-05', 200.00, 3),
(6, 6, '2025-02-12', 110.00, 2),
(7, 7, '2025-02-18', 130.00, 1),
(8, 8, '2025-03-02', 95.00, 3),
(9, 9, '2025-03-08', 180.00, 2),
(10, 10, '2025-03-15', 140.00, 1),
(3, 6, '2025-03-20', 85.00, 3),
(5, 2, '2025-03-25', 210.00, 2);


INSERT INTO VetVisits (pet_id, emp_id, visit_date, notes, cost) VALUES
(3, 1, '2025-03-05', 'Dental cleaning', 70.00),
(4, 2, '2025-03-07', 'Injury treatment', 120.00),
(5, 3, '2025-03-12', 'Routine checkup', 60.00),
(6, 1, '2025-03-14', 'Vaccination', 35.00),
(7, 2, '2025-03-18', 'Skin allergy treatment', 80.00),
(8, 3, '2025-03-22', 'Follow-up visit', 45.00),
(9, 1, '2025-03-25', 'Surgery consultation', 150.00),
(10, 2, '2025-03-28', 'Routine checkup', 55.00),
(2, 3, '2025-04-01', 'Deworming', 25.00),
(1, 1, '2025-04-03', 'Vaccination booster', 40.00);


SELECT * FROM Pets WHERE name IN ('Aamir','Shraddha') and species = 'Cat';
SELECT * FROM Pets WHERE species = 'Cat' AND color in ('tabby', 'black','grey') AND adopted;
SELECT * FROM VetVisits WHERE visit_date;
SELECT * FROM VetVisits WHERE visit_date <= '2025-03-18' AND notes IN ('Routine checkup', 'Dental cleaning', 'Deworming');
SELECT pets.name, VetVisits.pet_id, VetVisits.visit_date FROM VetVisits INNER JOIN Pets ON VetVisits.pet_id = Pets.pet_id;
SELECT a.pet_id, a.cust_id, a.adoption_date FROM Adoptions a INNER JOIN Customers c ON a.cust_id = c.cust_id;
SELECT p.pet_id, p.species, a.cust_id, a.adoption_date FROM Pets p LEFT JOIN Adoptions a ON p.pet_id = a.pet_id;
SELECT a.adoption_id, p.pet_id FROM Adoptions a RIGHT JOIN Pets p ON a.pet_id = p.pet_id;
SELECT p.name, a.adoption_id FROM Pets p FULL OUTER JOIN Adoptions a ON p.pet_id = a.pet_id;