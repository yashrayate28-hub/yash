CREATE DATABASE INDEXING;
USE INDEXING;

SHOW TABLES;
RENAME TABLE `global superstore 2018 _ csv format` TO `SUPERSTORE`;
SHOW TABLES;

DESCRIBE SUPERSTORE; 

ALTER TABLE SUPERSTORE RENAME COLUMN `ï»¿Row ID` TO Row_id;

select * from superstore
order by Row_id;

explain analyze
select * from superstore
where row_id = 21550;
--  (cost=421 rows=397) (actual time=29.9..43.4 rows=1 loops=1)

CREATE INDEX IDX_ROW_ID ON SUPERSTORE(ROW_ID);

explain analyze
select * from superstore
where row_id = 21550;
-- (cost=0.35 rows=1) (actual time=0.124..0.131 rows=1 loops=1)
SHOW INDEXES FROM SUPERSTORE;
DESCRIBE SUPERSTORE;

-- FIND THE REGIONWISE SALES
EXPLAIN ANALYZE
SELECT REGION, ROUND(SUM(SALES),2) AS SALE FROM SUPERSTORE
GROUP BY REGION
ORDER BY SUM(SALES) DESC;
--     (cost=421 rows=3967) (actual time=0.118..20.1 rows=3984 loops=1)

CREATE INDEX IDX_REGION
ON SUPERSTORE(REGION (50));
EXPLAIN ANALYZE
SELECT REGION, ROUND(SUM(SALES),2) AS SALE FROM SUPERSTORE
GROUP BY REGION
ORDER BY SUM(SALES) DESC;
--  (cost=421 rows=3967) (actual time=0.0659..16.7 rows=3984 loops=1)
SHOW INDEXES FROM SUPERSTORE;

explain analyze
select * FROM SUPERSTORE
WHERE `CUSTOMER ID` = 'EA-140355' AND REGION = 'South America';
-- '->  (cost=0.7 rows=2) (actual time=0.145..0.187 rows=2 loops=1)(actual time=0.134..0.173 rows=2 loops=1)

-- CREATING A COMPOSITE INDEX
CREATE INDEX IDX_CUST_REGION
ON SUPERSTORE(REGION (50), `CUSTOMER ID`(30));

explain analyze
select * FROM SUPERSTORE
WHERE `CUSTOMER ID` = 'EA-140355' AND REGION = 'South America';
-- '->  (cost=0.7 rows=2) (actual time=0.145..0.187 rows=2 loops=1)(actual time=0.134..0.173 rows=2 loops=1)
 
SELECT * FROM SUPERSTORE;
SHOW INDEXES FROM SUPERSTORE;

drop index idx_cust_region on superstore;
