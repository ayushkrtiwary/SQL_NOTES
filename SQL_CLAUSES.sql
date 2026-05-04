use MyDatabase;
-- This is a Comments 
/*
hi 
everyone
*/
----Retrive all Customer data
SELECT * 
From customers
---Retrive all order data
SELECT * 
FROM orders
---Q1.Retrive each customer's name,country and score.
SELECT  
	first_name,
	country,
	score
FROM customers;---the order Comes like that how we select the data ...like in down the data has been order you can 
------------------run  see that which data has been coming the first .
----------------------------------------------------------------------
SELECT  
	country,
	first_name,
	score
FROM customers;
------------------------------------------------------------------------
/* 
SELECT statments has been used to display the data on the s

"SELECT"-->Determines which columns to show.
SELECT* -------> Retrives all columns 
FROM--------->Identifies the table containing the data. or Tell SQL WHERE to find your data.
WHERE------>Filters the rows based on specific conditions.
ORDER BY------>"Sorts the results (e.g., A-Z or highest price first)."ASC,DESC
JOIN------>Combines data from two or more related tables.
*/
--------------------------------------------------------------------------
-----where Clauses has been used to filter our data on the basis of the row.
--Q2.Retrive customers with a score not equal to 0.
SELECT * 
FROM customers
where SCORE !=0;
---Q3.Retrive CUStomers From Germany
SELECT *
FROM customers
Where country='Germany';
---------------------------------------------------------------------------------------------------------
/*
order by 
it sort the data on the 
basis of the ASC AND DESC.
by DEFAULT it is ascending order 
*/
--Q4.Retrive all customers and sort the result 
---by the highest score first ....
SELECT *
FROM customers
order by SCORE DESC;
--Q5.Retrive all customers and sort the result 
---by the lowest score first ....
SELECT *
FROM customers
order by SCORE ASC;
---SQL QUERY NESTED ORDER BY 
---Retrive all Customers and 
---sort the result by the country and then by the highest score .
SELECT * 
FROM Customers
ORDER BY country ASC , score DESC;
-------------------------------------------------------------------------------------------------------------
--GROUP BY ---> *Combines rows with same value 
--GROUP BY --->Aggregates a column by another Column

---here two main things that is Category,aggregation
---------------------------------------------------------------------------------------------------------------
--Q6.Find the total_Score for each country
SELECT 
Country,
SUM(Score) AS total_Score          ----->AS(ALIAS) 
FROM customers                     ----->AS (ALIAS):-Shorthand name (Label) assigned to a 
GROUP BY Country                   ---->column or table in a query..
-------------------------------------------------------------------------------------
----Column 'customers.first_name' is invalid in the select list because it is not 
---contained in either an aggregate function or the GROUP BY clause.
SELECT 
Country,
first_name,
SUM(Score) AS total_Score
FROM customers
GROUP BY Country
-----------------------------------------------------------------------------------------------
/*
Rules for Group by
* All Columns in the SElECT must be either aggregated or included in the Group by ..
* The Result of Group by Determined by the unique values of the groped Columns.
        #Group by wahi rows ko ek group mai daalta hai jinke columns 
		# ke values same hote hain.
		# Aur result mai sirf unique values dikkhata hai .. coloumn ka...
*/
---Q7.Find the total score for each country
SELECT country,sum(score) AS Total_Score_of_Country
FROM customers
GROUP BY country
----Q8.Find the total score and total number of customers for each country.
SELECT country,sum(score) AS Total_Score,count(id)AS total_no_customer
FROM customers
GROUP BY country;
--------------------------------------------------------------------------------------------------
/*--HAVING :Filter Data After Aggregation Can be used only with Group by .
--
---FROM--->GROUP BY----> Having
---Q9.What is difference between HAVING AND WHERE.
ANS :-when we need to filter the data before aggregation we need to use --WHERE
where as after  aggregation we need to use --- having


WHERE CLAUSE:-
Used to filter rows BEFORE grouping
Works on individual records
Cannot use aggregate functions (like SUM, COUNT)
2. HAVING Clause
Used to filter data AFTER GROUP BY
Works on grouped data
Can use aggregate functions

*/
--Q10.Find the average score for each country considering only customers with a score  not equal to 0.
--AND retun only those countries with an average score greater than 430.
SELECT country,AVG(score) AS Avg_Score
FROM Customers
where Score>0
Group by country
Having AVG(score)>430;


--------------------------------------------------------------------------------------------------------
--DISTINCT :-
----Remove Duplicates (Repeated Values )
----Each values appers only once
 --DISTINCT is used to remove duplicate values from the result and show only unique records.
 -------------------------------------------------------------------------------------------------------
 --Q11.Return Unique list of all countries.
SELECT 
	DISTINCT(Country)
FROM customers
--------------------------------------------------------------------------------------------------
--TOP(Limit)
--Restrict the number of Rows Returned in the result .
---Return the number of Rows in customers
-----------------------------------------------------------------------------------------------------
--Q12.Retrive only 3 Customers
SELECT * 
FROM CUstomers


SELECT 
	TOP 3*
FROM CUstomers
---Q13.Retrive the Top 3 Customers with the Highest Scores
SELECT 
	TOP 3*
FROM Customers 
ORDER BY Score DESC
---Q14.Retrive the Lowest 2 Customers based on the Score 
SELECT 
	TOP 2*
FROM customers
ORDER BY SCORE ASC;


SELECT *
FROM orders


---Q15.Get the two most recent ordes.
SELECT top 2*
FROM orders
ORDER BY order_date DESC; 
----------------------------------------------------------------------------------------------------------
/*
--Coding Order of query  
SELECT DISTINCT TOP2
	col 1,
	SUM(col2)
FROM Table 
WHERE COL=10
GROUP BY COL1
HAVING SUM(COL2)>30
ORDER BY COL1 ASC 

-----------------------------------------------------------------------------------------------------------


-- FIVE DIFFERENT FILTER  USED ARE:
FILTER Columns -->SELECT
FILTER Duplicates --> DISTINCT 
FIlTER ReSult ROWS --> TOP2
FILTER ROW before aggregation-->WHERE 
FILTER ROW AFTER Aggregation-->HAVING

-----------------------------------------------------------------------------
✅ Correct Execution Order:
FROM → Select table
WHERE → Filter rows
GROUP BY → Group data
HAVING → Filter groups
SELECT → Choose columns
DISTINCT → Remove duplicates
ORDER BY → Sort result
TOP / LIMIT → Limit number of rows



SELECT DISTINCT department
FROM employees
WHERE salary > 30000
GROUP BY department
HAVING COUNT(*) > 2
ORDER BY department
LIMIT 5;


---------------------------------------------------------------------------------------------------
*/
--Multi-Queries :
SELECT * FROM customers;
SELECT * FROM orders;
--The semicolon (;) is used to separate multiple SQL statements (queries).
/*
🔹 Static Values in SQL

Static values are fixed (hardcoded) values written directly inside a query instead of coming from a table.

*/
SELECT 'Ayush' AS Name;
SELECT 123 AS Static_number
SELECT 'Hello' AS Static_string

SELECT 
id,
first_name,
'NEW CUSTOMER' AS customer_type
FROM customers


--------------------------------------------------------------------------------------
-----Highlight and Execute in Microsoft SQL Server (SSMS)

---------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*
DATA DEFINITION LANGUAGE
(DDL COMMANDS)
Define Structure of your Data :
