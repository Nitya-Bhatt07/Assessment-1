-- Database drop aur create
DROP DATABASE IF EXISTS AssessmentFirst;
CREATE DATABASE AssessmentFirst;
USE AssessmentFirst;

-- Tables ko drop karne ke liye (agar exist karte hain)
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS City;
DROP TABLE IF EXISTS Country;

-- Country Table
CREATE TABLE Country(
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(50),
    country_name_eng VARCHAR(50),
    country_code VARCHAR(20)    
);

-- City Table
CREATE TABLE City(
    city_id INT AUTO_INCREMENT PRIMARY KEY,
    city_name VARCHAR(50),
    country_id INT,
    FOREIGN KEY (country_id) REFERENCES Country(country_id)
);

-- Customer Table
CREATE TABLE Customer(
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50),
    city_id INT,
    FOREIGN KEY (city_id) REFERENCES City(city_id)
);

-- Insert values into Country
INSERT INTO Country (country_name, country_name_eng, country_code)
VALUES
('Deutschland', 'Germany', 'DEU'),
('Hrvatska', 'Croatia', 'HRV'),
('United States of America', 'United States of America', 'USA'),
('España', 'Spain', 'ESP'),
('Rossiya', 'Russia', 'RUS');

-- Insert values into City
INSERT INTO City (city_name, country_id)
VALUES
('Berlin', 1),          -- city related to Germany   
('Zagreb', 3),         -- city related to Croatia
('New York', 4);      -- city related to USA


-- Insert values into Customer
INSERT INTO Customer (customer_name, city_id)
VALUES
('Janvi', 1 ),
('Ram', 2 ),
('Carl', 3),
('Riya', 1);

USE AssessmentFirst;

-- Task 1: LEFT JOIN
SELECT 
    co.country_name_eng AS Country,
    ci.city_name AS City,
    cu.customer_name AS Customer
FROM Country co
LEFT JOIN City ci ON co.country_id = ci.country_id
LEFT JOIN Customer cu ON ci.city_id = cu.city_id
ORDER BY co.country_name_eng, ci.city_name, cu.customer_name;

-- Task 2: INNER JOIN + LEFT JOIN
SELECT 
    co.country_name_eng AS Country,
    ci.city_name AS City,
    cu.customer_name AS Customer
FROM Country co
INNER JOIN City ci ON co.country_id = ci.country_id
LEFT JOIN Customer cu ON ci.city_id = cu.city_id
ORDER BY co.country_name_eng, ci.city_name, cu.customer_name;
