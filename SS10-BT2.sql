CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 100000 DO

        INSERT INTO Patients
        (
            Full_Name,
            Phone,
            Age,
            Address
        )

        VALUES
        (
            CONCAT('Patient ', i),

            CONCAT(
                '090',
                LPAD(i, 7, '0')
            ),

            FLOOR(RAND() * 100),

            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;

END //

DELIMITER ;

CALL SeedPatients();

SELECT COUNT(*) AS TotalPatients
FROM Patients;

SELECT *
FROM Patients
WHERE Phone = '0900500000';

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900500000';

CREATE INDEX idx_phone
ON Patients(Phone);

SELECT *
FROM Patients
WHERE Phone = '0900500000';

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900500000';

DROP INDEX idx_phone
ON Patients;

DELIMITER //

CREATE PROCEDURE InsertTest_NoIndex()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO

        INSERT INTO Patients
        (
            Full_Name,
            Phone,
            Age,
            Address
        )

        VALUES
        (
            CONCAT('New Patient ', i),

            CONCAT(
                '099',
                LPAD(i, 7, '0')
            ),

            FLOOR(RAND() * 100),

            'Ha Noi'
        );

        SET i = i + 1;

    END WHILE;

END //

DELIMITER ;

CALL InsertTest_NoIndex();

CREATE INDEX idx_phone
ON Patients(Phone);

CALL InsertTest_NoIndex();

SHOW INDEX FROM Patients;

SELECT *
FROM Patients
LIMIT 10;