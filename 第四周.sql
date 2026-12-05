USE TPCH;
SELECT DISTINCT name
FROM part
WHERE partkey IN (
    SELECT partkey
    FROM partsupp
    WHERE suppkey IN (
        SELECT suppkey
        FROM supplier
        WHERE nationkey IN (
            SELECT nationkey
            FROM nation
            WHERE regionkey = 2
        )
    )
);