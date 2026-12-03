USE TPCH;
SELECT 
    Nation.name,
    COUNT(DISTINCT Supplier.suppkey),
    COUNT(DISTINCT PartSupp.partkey),
    SUM(PartSupp.availqty),
    AVG(PartSupp.supplycost)
FROM Nation,Supplier,PartSupp
WHERE Nation.nationkey = Supplier.nationkey 
AND Supplier.suppkey = PartSupp.suppkey
GROUP BY Nation.name
HAVING SUM(PartSupp.availqty) > 500;
SELECT
    C.name AS 顾客姓名,
    N.name AS 国家名称,
    C.acctbal AS 顾客账户余额
FROM Customer C
JOIN Nation N ON C.nationkey = N.nationkey
WHERE C.acctbal > (
    SELECT AVG(C2.acctbal)
    FROM Customer C2
    WHERE C2.nationkey = C.nationkey
);
USE TPCH;
SELECT C.name, C.custkey
FROM Customer C
WHERE NOT EXISTS (
    SELECT *
    FROM Orders O
    WHERE O.custkey = C.custkey
);