USE tpch;
SELECT P.name,P.retailprice FROM part P;

SELECT C.name,C.phone FROM customer C
WHERE C.acctbal < 10000;

SELECT * FROM orders ORDER BY orderdate DESC;

SELECT N.nationkey, N.name, COUNT(S.suppkey) AS supplier_count
FROM nation N LEFT JOIN supplier S ON N.nationkey = S.nationkey
GROUP BY N.nationkey, N.name;

SELECT N.name
FROM nation N, region R
WHERE N.regionkey = R.regionkey AND R.name = 'ASIA';

SELECT P.name, P.brand
FROM part P, supplier S, partsupp PS
WHERE P.partkey = PS.partkey
  AND PS.suppkey = S.suppkey
  AND S.name = '华为';

SELECT * FROM customer
WHERE custkey NOT IN (SELECT custkey FROM orders);