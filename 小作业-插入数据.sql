USE TPCH;
INSERT INTO Region (regionkey, name, comment) VALUES
(0, 'AFRICA', 'Africa region'),
(1, 'AMERICA', 'America region'),
(2, 'ASIA', 'Asia region'),
(3, 'EUROPE', 'Europe region'),
(4, 'MIDDLE EAST', 'Middle East region');
INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES
(1, 'ALGERIA', 0, 'Located in Africa'),
(2, 'BRAZIL', 1, 'Located in America'),
(3, 'CHINA', 2, 'Located in Asia'),
(4, 'JAPAN', 2, 'Located in Asia'),
(5, 'GERMANY', 3, 'Located in Europe');
INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES
(101, '金仓集团', '北京市海淀区', 3, '138-0011-0011', 50000.00, '知名国产数据库厂商'),
(102, '华为', '深圳市龙岗区', 3, '139-0012-0012', 80000.00, '通信与IT设备供应商'),
(103, 'SONY', '东京都港区', 4, '135-0013-0013', 65000.00, '电子产品制造商');
INSERT INTO Customer (custkey, name, address, nationkey, phone, acctbal,
mktsegment, comment) VALUES
(201, '苏举库', '上海市浦东新区', 3, '186-1111-2222', 12000.00, 'BUILDING', '重要客
户'),
(202, '张三', '广州市天河区', 3, '186-3333-4444', 8500.00, 'AUTOMOBILE', '普通客户'),
(203, 'John Smith', 'New York', 2, '188-5555-6666', 25000.00, 'HOUSEHOLD',
'Overseas customer');
INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice,
comment) VALUES
(1, '螺丝钉A', 'MFGR#1', 'BRAND#11', 'SMALL', 1, 'SM BOX', 0.50, 'Standard
screw'),
(2, '芯片B', 'MFGR#2', 'BRAND#22', 'MEDIUM', 5, 'MD PKG', 150.00, 'High-
performance chip'),
(3, '外壳C', 'MFGR#1', 'BRAND#11', 'LARGE', 50, 'LG CASE', 80.00, 'Plastic case');
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment) VALUES
(1, 101, 10000, 0.20, '金仓集团供应螺丝钉A'),
(2, 101, 500, 180.50, '金仓集团供应芯片B'), -- 供应价 > 零售价
(3, 102, 2, 60.00, '华为供应外壳C'),
(1, 103, 5000, 0.25, 'SONY供应螺丝钉A');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate,
orderpriority, clerk, shippriority, comment) VALUES
(1001, 201, 'F', 1680.50, CURDATE() - INTERVAL 3 DAY, '1-URGENT', 'Clerk#01', 0,
'苏举库的订单1'),
(1002, 202, 'O', 800.00, CURDATE() - INTERVAL 10 DAY, '3-MEDIUM', 'Clerk#02', 1,
'张三的订单'),
(1003, 201, 'F', 500.00, CURDATE() - INTERVAL 20 DAY, '5-LOW', 'Clerk#01', 1, '苏
举库的订单2');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity,
extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate,
receiptdate, shipinstruct, shipmode, comment) VALUES
(1001, 2, 101, 1, 10, 1500.00, 0.05, 0.08, 'N', 'F', CURDATE(), CURDATE(),
CURDATE(), 'TAKE BACK RETURN', 'AIR', '明细1'),
(1001, 1, 101, 2, 500, 250.00, 0.05, 0.08, 'N', 'F', CURDATE(), CURDATE(),
CURDATE(), 'TAKE BACK RETURN', 'AIR', '明细2'),
(1002, 3, 102, 1, 10, 800.00, 0.0, 0.08, 'A', 'F', CURDATE(), CURDATE(),
CURDATE(), 'DELIVER IN PERSON', 'TRUCK', '明细3'),
(1003, 1, 103, 1, 1000, 250.00, 0.0, 0.0, 'R', 'F', CURDATE(), CURDATE(),
CURDATE(), 'NONE', 'MAIL', '明细4');
INSERT INTO Customer (custkey, name, address, nationkey, phone, acctbal,
mktsegment, comment) VALUES
(204, '李四', '北京市朝阳区', 3, '138-5555-6666', 20000.00, 'FURNITURE', '新客户');
INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES
(104, '海大', '大连市甘井子区', 3, '133-7777-8888', 95000.00, '船舶设备供应商');
INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice,
comment) VALUES
(4, '船舶模拟驾驶舱', '海大', 'BRAND#33', 'LARGE', 200, 'LG CRATE', 50000.00, '高端模
拟设备');
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment) VALUES
(4, 104, 10, 42000.00, '海大供应船舶模拟驾驶舱');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate,
orderpriority, clerk, shippriority, comment) VALUES
(1004, 201, 'F', 51000.00, CURDATE() - INTERVAL 1 DAY, '1-URGENT', 'Clerk#03', 0,
'苏举库的大额订单');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity,
extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate,
receiptdate, shipinstruct, shipmode, comment) VALUES
(1004, 4, 104, 1, 1, 50000.00, 0, 0.08, 'N', 'F', CURDATE(), CURDATE(),
CURDATE(), 'FRAGILE', 'TRUCK', '驾驶舱明细');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate,
orderpriority, clerk, shippriority, comment) VALUES
(1005, 202, 'O', 200.00, CURDATE() - INTERVAL 5 DAY, '3-MEDIUM', 'Clerk#02', 1,
'张三的新订单');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity,
extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate,
receiptdate, shipinstruct, shipmode, comment) VALUES
(1005, 1, 101, 1, 100, 50.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(),
'NONE', 'MAIL', '螺丝钉A'),
(1005, 2, 101, 2, 1, 150.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(),
'NONE', 'MAIL', '芯片B');
INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate,
orderpriority, clerk, shippriority, comment) VALUES
(1006, 204, 'O', 350.00, CURDATE() - INTERVAL 2 DAY, '2-HIGH', 'Clerk#03', 0, '李
四的订单');
INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity,
extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate,
receiptdate, shipinstruct, shipmode, comment) VALUES
(1006, 1, 101, 1, 100, 50.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(),
'NONE', 'AIR', '螺丝钉A'),
(1006, 2, 101, 2, 1, 150.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(),
'NONE', 'AIR', '芯片B'),
(1006, 3, 102, 3, 2, 160.00, 0, 0, 'N', 'O', CURDATE(), CURDATE(), CURDATE(),
'NONE', 'AIR', '外壳C');