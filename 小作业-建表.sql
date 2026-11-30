CREATE DATABASE TPCH CHARACTER SET utf8mb4;
USE TPCH;
CREATE TABLE Region(
regionkey INT,
name CHAR(25),
comment VARCHAR(152),
CONSTRAINT PK_Region PRIMARY KEY(regionkey)
);
CREATE TABLE Nation(
nationkey INT,
name CHAR(25),
regionkey INT,
comment VARCHAR(152),
CONSTRAINT PK_Nation PRIMARY KEY(nationkey),
CONSTRAINT FK_Nation FOREIGN KEY(regionkey) REFERENCES Region(regionkey)
);
CREATE TABLE Supplier(
suppkey INT,
name CHAR(25),
address VARCHAR(40),
nationkey INT,
phone CHAR(15),
accbal DECIMAL(10,2),
comment VARCHAR(152),
CONSTRAINT PK_Supplier PRIMARY KEY(suppkey),
CONSTRAINT FK_Supplier FOREIGN KEY(nationkey) REFERENCES Nation(nationkey)
);
CREATE TABLE Part(
partkey INT,
name VARCHAR(55),
mfgr CHAR(25),
brand CHAR(10),
type VARCHAR(25),
size INT,
container CHAR(10),
retailprice DECIMAL(10,2),
comment VARCHAR(23),
CONSTRAINT PK_Part PRIMARY KEY(partkey)
);
CREATE TABLE Partsupp(
partkey INT,
suppkey INT,
availqty INT,
supplycost DECIMAL(10,2),
comment VARCHAR(199),
CONSTRAINT PK_Partsupp PRIMARY KEY(partkey,suppkey),
CONSTRAINT FK_Partsupp_F FOREIGN KEY(partkey) REFERENCES Part(partkey),
CONSTRAINT FK_Partsupp_S FOREIGN KEY(suppkey) REFERENCES Supplier(suppkey)
);
CREATE TABLE Customer (
    custkey     INT,
    name        VARCHAR(25),
    address     VARCHAR(40),
    nationkey   INT,
    phone       CHAR(15),
    acctbal     DECIMAL(10, 2),
    mktsegment  CHAR(10),
    comment   VARCHAR(117),
    CONSTRAINT PK_Customer PRIMARY KEY (custkey),
    CONSTRAINT FK_Customer FOREIGN KEY (nationkey) REFERENCES Nation(nationkey)
);
CREATE TABLE Orders (
    orderkey      INT,
    custkey       INT,
    orderstatus   CHAR(1),
    totalprice    DECIMAL(10, 2),
    orderdate     DATE,
    orderpriority CHAR(15),
    clerk         CHAR(15),
    shippriority  INT,
    comment     VARCHAR(79),
    CONSTRAINT PK_Orders PRIMARY KEY (orderkey),
    CONSTRAINT FK_Orders FOREIGN KEY (custkey) REFERENCES Customer(custkey)
);
CREATE TABLE Lineitem (
    orderkey       INT,
    partkey        INT,
    suppkey        INT,
    linenumber     INT,
    quantity       DECIMAL(10, 2),
    extendedprice  DECIMAL(10, 2),
    discount       DECIMAL(10, 2),
    tax            DECIMAL(10, 2),
    returnflag     CHAR(1),
    linestatus     CHAR(1),
    shipdate       DATE,
    commitdate     DATE,
    receiptdate    DATE,
    shipinstruct   CHAR(25),
    shipmode       CHAR(10),
    comment      VARCHAR(44),
    CONSTRAINT PK_Lineitem PRIMARY KEY (orderkey, linenumber),
    CONSTRAINT FK_Lineitem_Orders FOREIGN KEY (orderkey) REFERENCES Orders(orderkey),
    CONSTRAINT FK_Lineitem_PartSupp FOREIGN KEY (partkey, suppkey) REFERENCES PartSupp(partkey, suppkey)
);
ALTER TABLE Part
ADD CONSTRAINT CK_Part_Price CHECK(retailprice > 0);
ALTER TABLE Partsupp
ADD CONSTRAINT CK_PartSupp_AvailQty CHECK(availqty >= 0);