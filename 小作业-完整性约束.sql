USE TPCH;
INSERT INTO Region(regionkey,name,comment) VALUES(2,'ASIA','ASIA REGION');
INSERT INTO Nation(nationkey,name,regionkey,comment) VALUES(6,'BRAZIL',5,'LOCATED IN SOUTH AMERICA');
INSERT INTO Region(regionkey,name,comment) VALUES(5,'SOUTH AMERICA','SOUTH AMERICA REGION');
INSERT INTO Nation(nationkey,name,comment) VALUES(6,'BERU',5,'LOCATED IN SOUTH AMERICA');
DELETE FROM Region WHERE regionkey=5;
INSERT INTO Part(partkey,name,retailprice) VALUES (5,'轴承',-1);
INSERT INTO Partsupp(partkey,suppkey,availqty) VALUES(1,1,-1);