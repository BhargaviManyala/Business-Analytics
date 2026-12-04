CREATE DATABASE Walmart_Sales_Project;
USE  Walmart_Sales_Project;

# To check records in all the three datasets
Select count(*) AS Total_records_train from train_cleaned;
Select count(*) AS Total_records_features from features_cleaned;
Select count(*) AS Total_records_stores from stores_cleaned;

# To check column names and data types
DESCRIBE train_cleaned;
DESCRIBE features_cleaned;
DESCRIBE stores_cleaned;

# To change date column from text to date
ALTER TABLE train_cleaned
MODIFY COLUMN Date DATE;
ALTER TABLE features_cleaned
MODIFY COLUMN Date DATE;

DESCRIBE train_cleaned;
DESCRIBE features_cleaned;

# To Join Sales, Features, and Store Attributes Using a CTE
WITH Walmart_Data AS (
    SELECT
	t.Store,
	t.Dept,
	t.Date,
	t.Weekly_Sales,
	t.IsHoliday,
	t.Year,
	t.Month,
	t.Week,
	s.Type,
	s.Size,
	f.Temperature
    FROM train_cleaned AS t
    LEFT JOIN features_cleaned AS f
	ON t.Store = f.Store AND t.Date = f.Date
    LEFT JOIN stores_cleaned AS s
	ON t.Store = s.Store
)
SELECT *
FROM Walmart_Data
LIMIT 10;

# To validate Join records
WITH Walmart_Data AS (
    SELECT
	t.Store,
	t.Dept,
	t.Date,
	t.Weekly_Sales,
	t.IsHoliday,
	t.Year,
	t.Month,
	t.Week,
	s.Type,
	s.Size,
	f.Temperature
    FROM train_cleaned AS t
    LEFT JOIN features_cleaned AS f
	ON t.Store = f.Store AND t.Date = f.Date
    LEFT JOIN stores_cleaned AS s
	ON t.Store = s.Store
)
SELECT count(*) AS total_records
FROM Walmart_Data


# Filter sales by date, store, department, and holiday status
Select * FROM train_cleaned
WHERE Date = '2011-11-25'
AND Store = 20
AND Dept = 92
AND IsHoliday = 'True';
  
# To Calculate Total and Average Weekly Sales by Store–Department–Store Type Combination 
WITH Walmart_Data AS (
    SELECT
	t.Store,
	t.Dept,
	t.Date,
	t.Weekly_Sales,
	t.IsHoliday,
	t.Year,
	t.Month,
	t.Week,
	s.Type,
	s.Size,
	f.Temperature
    FROM train_cleaned AS t
    LEFT JOIN features_cleaned AS f
	ON t.Store = f.Store AND t.Date = f.Date
    LEFT JOIN stores_cleaned AS s
	ON t.Store = s.Store
)
SELECT Store, Dept, Type,
round(sum(Weekly_Sales),2) AS Total_Sales,
round(sum(Weekly_Sales) / count(distinct date),2) AS Average_Weekly_Sales
FROM Walmart_Data
group by store, dept, type
Order by Total_Sales DESC;

# To Identify TOP 10 stores with total sales above $150 million using HAVING
WITH Walmart_Data AS (
    SELECT
	t.Store,
	t.Dept,
	t.Date,
	t.Weekly_Sales,
	t.IsHoliday,
	t.Year,
	t.Month,
	t.Week,
	s.Type,
	s.Size,
	f.Temperature
    FROM train_cleaned AS t
    LEFT JOIN features_cleaned AS f
	ON t.Store = f.Store AND t.Date = f.Date
    LEFT JOIN stores_cleaned AS s
	ON t.Store = s.Store
)
SELECT Store,
round(sum(Weekly_Sales),2) AS Total_Sales,
round(sum(Weekly_Sales) / count(distinct date),2) AS Average_Weekly_Sales
FROM Walmart_Data
group by store
having sum(Weekly_Sales) > 150000000
Order by Total_Sales DESC
LIMIT 10;

# To Identify BOTTOM 10 stores with total sales below $150 million using HAVING
WITH Walmart_Data AS (
    SELECT
	t.Store,
	t.Dept,
	t.Date,
	t.Weekly_Sales,
	t.IsHoliday,
	t.Year,
	t.Month,
	t.Week,
	s.Type,
	s.Size,
	f.Temperature
    FROM train_cleaned AS t
    LEFT JOIN features_cleaned AS f
	ON t.Store = f.Store AND t.Date = f.Date
    LEFT JOIN stores_cleaned AS s
	ON t.Store = s.Store
)
SELECT Store,
round(sum(Weekly_Sales),2) AS Total_Sales,
round(sum(Weekly_Sales) / count(distinct date),2) AS Average_Weekly_Sales
FROM Walmart_Data
group by store
having sum(Weekly_Sales) < 150000000
Order by Total_Sales ASC
LIMIT 10;

# To rank Walmart stores by total sales using DENSE_RANK()
WITH Walmart_Data AS (
    SELECT
	t.Store,
	t.Dept,
	t.Date,
	t.Weekly_Sales,
	t.IsHoliday,
	t.Year,
	t.Month,
	t.Week,
	s.Type,
	s.Size,
	f.Temperature
    FROM train_cleaned AS t
    LEFT JOIN features_cleaned AS f
	ON t.Store = f.Store AND t.Date = f.Date
    LEFT JOIN stores_cleaned AS s
	ON t.Store = s.Store
)
SELECT Store,
round(sum(Weekly_Sales),2) AS Total_Sales,
DENSE_RANK() Over(ORDER BY sum(Weekly_Sales) DESC) AS Sales_Rank
FROM Walmart_Data
group by store
Order by Sales_Rank asc;

# To display the Walmart KPI Summary
SELECT * FROM Walmart_KPI_Summary;
