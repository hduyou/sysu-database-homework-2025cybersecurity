USE TPCH;
CREATE VIEW asia_customer AS
SELECT c.*
FROM customer c
JOIN nation n ON c.nationkey = n.nationkey
JOIN region r ON n.regionkey = r.regionkey
WHERE r.name = 'ASIA';