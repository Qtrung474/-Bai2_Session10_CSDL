
DROP TABLE IF EXISTS Patients;
CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(255),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);


DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET AUTOCOMMIT = 0; 
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
    COMMIT;
    SET AUTOCOMMIT = 1;
END //
DELIMITER ;

CALL SeedPatients();


SELECT * FROM Patients WHERE Phone = '090456789';
EXPLAIN SELECT * FROM Patients WHERE Phone = '090456789';


DELIMITER //
CREATE PROCEDURE TestInsertSpeed(IN label VARCHAR(50))
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE start_time TIMESTAMP(6);
    DECLARE end_time TIMESTAMP(6);
    
    SET start_time = NOW(6);
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient', CONCAT('011', i), 30, 'Hanoi');
        SET i = i + 1;
    END WHILE;
    SET end_time = NOW(6);
    
    SELECT label AS 'Test Case', TIMEDIFF(end_time, start_time) AS 'Duration';
END //
DELIMITER ;

CALL TestInsertSpeed('Insert 1000 rows - NO INDEX');


CREATE INDEX idx_phone ON Patients(Phone);

SELECT * FROM Patients WHERE Phone = '090456789';
EXPLAIN SELECT * FROM Patients WHERE Phone = '090456789';


CALL TestInsertSpeed('Insert 1000 rows - WITH INDEX');