USE TPCH;
CREATE TABLE StockAlert_Log (
    alert_id INT AUTO_INCREMENT PRIMARY KEY,
    partkey INT,
    suppkey INT,
    alert_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //
CREATE TRIGGER trg_partsupp_lowstock
AFTER UPDATE ON PartSupp
FOR EACH ROW
BEGIN
    IF NEW.availqty < 10 AND OLD.availqty >= 10 THEN
        INSERT INTO StockAlert_Log(partkey, suppkey)
        VALUES (NEW.partkey, NEW.suppkey);
    END IF;
END //
DELIMITER ;
UPDATE PartSupp SET availqty = 5 WHERE partkey=1 AND suppkey=101;
UPDATE PartSupp SET availqty = 12 WHERE partkey=1 AND suppkey=103;
SELECT * FROM StockAlert_Log;