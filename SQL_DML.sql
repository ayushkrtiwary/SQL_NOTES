/*DML stands for Data Manipulation Language.

It is a part of SQL used to manipulate data inside a database (not the structure, only the data).

🔹 Main DML Commands:
INSERT → Add new data
UPDATE → Modify existing data
DELETE → Remove data
SELECT → Retrieve data (sometimes considered separately, but often included in DML in basics)
*/

/*
-- INSERT :- Manual Entry the values
INSERT INTO table_name (column1, column2, column3)
VALUES (value1, value2, value3);
RULES :
Table must already exist
Column names must be correct
Number of columns = number of values
Data types must match (INT, VARCHAR, etc.)
String values must be in single quotes ' '
Order of values must match columns (if column names not given)
NOT NULL columns must have values
Primary key must be unique (no duplicates)
Default values can be skipped (if defined)
Auto-increment column → no need to insert value
*/

/*
1.The number columns must be equal to number values
2.you can multilple insert in one go.
*/
insert into customers (id,first_name,country,score)
VALUES
	(6,'Anna','USA',NULL),
	(7,'Sam',NULL,100),
	(8,'USA','MAX',NULL),
	(9,'Andreas','Germany',NULL),
    (10,'Sahara',NULL,NULL)
/*

CAUTION:-Columns and Values must be in the same order.
RULES:- Matching Data Type,Column Count & Constraints
NOTE:- you can Skip the Columns if you insert Values for Every column 
TIP:- Always list columns explicitly for clarity and maintainability
NOTE:-Columns not included in INSERT become NULL (unless a default or constraint exists)
--------------------------------ABOVE ONE IS KNOW AS MANUAL ENTRY (VALUES) --------------------------------------------------------
In this section We take a data from Source table and put it on Target table:
Doing above task we need flow two step :
*SELECT the data From the source table .
* we take this command and insert into target table.
*/
---Q18.Copy data from 'customers'table into 'persons'
--ANS Insert data from 'customers' into 'persons'
INSERT INTO persons(id,person_name,birth_date,phone)
SELECT  
Id,
first_name,
NULL,
'UNknow'
FROM Customers;

SELECT * FROM persons 


--- here in the above query we move data from one table to the another table .

--DATA Manipulation Language (DML):-
---UPDATE:-It is used the content which already exits.
--SYNTAX OF UPDATE:-
UPDATE TABLE_NAME
	SET COLUMN1=value1,
		COLUMN2=value2
	WHERE <Condition>
NOTE:- Always use WHERE to avoid UPDATING all rows  unintentionally
--Q19.Change the score of customer 6 to 0 */
	SELECT * 
	fROM Customers;
UPDATE customers
SET score=0
WHERE id =6

SELECT * 
FROM customers
WHERE id=6
--Q20.Change the Score of Customers 10 to 0
----and update the country to UK*
UPDATE customers
SET score=0,
 COUNTRY ='UK'
WHERE id=10;

SELECT * FROM customers;

--Q21.Update all Customer with a NULL score 
---by setting their score to 0.
UPDATE Customers
SET score =0
WHERE score IS NULL 

SELECT *
FROM customers 
WHERE Score IS NULL
-------------------------------------------------------------------------------------------------------
--DATA Manipulation Language (DML)
--DELETE SYNTAX 
--DELETE FROM table_name
--WHERE <condition>
--NOTE:-ALWAYS USE WHERE To AVOID DELETING ALL ROWS UNINTENTIONALLY
-----------------------------------------------------------------------------------------------------
--Q22.DELETE All Customers With An ID Greater than 5.
DELETE FROM customers 
WHERE ID > 5;
--------------------------------------------------------------------------------------------------------
---CAUTION :-
--Without A WHERE , all ROWS	Will be UPDATED !
---------------------------------------------------------------------------
SELECT * FROM Customers 
WHERE ID>5;

-----------------------------------------------------------------------------------
--Q23.DELETE All DATA FROM THE PERSON TABLE 
DELETE FROM persons 

--TRUNCATE :-Clear the whole table at once without checking or logging		
---WHY we USE TRUNCATE BECAUSE IT IS WAY FASTER THAN DELETE .
TRUNCATE TABLE persons.
-------------------------------------------------------------------------------
/*
🔹 1. DELETE
It is a DML (Data Manipulation Language) command
Used to delete specific rows from a table
You can use WHERE condition

👉 Example:

DELETE FROM table_name
WHERE condition;
Deletes row by row
Can be rolled back (if used inside transaction)
Slower compared to TRUNCATE
Triggers are activated
🔹 2. TRUNCATE
It is a DDL (Data Definition Language) command
Used to delete all rows from a table

👉 Example:

TRUNCATE TABLE table_name;
Removes all data at once
Cannot use WHERE condition
Faster than DELETE
Cannot be rolled back (generally)
Triggers are NOT activated
Also resets identity (auto-increment) to 0
🔥 Key Difference (Short Table)
Feature	DELETE	TRUNCATE
Type	DML	DDL
WHERE clause	✅ Yes	❌ No
Speed	Slow	Fast
Rollback	✅ Yes	❌ No
Trigger	✅ Yes	❌ No
Delete	Selected rows	All rows
Identity reset	❌ No	✅ Yes
*/
/*
🔥 Key Difference (Easy Table)
Feature	DELETE	TRUNCATE	DROP
Deletes	Some rows	All rows	Entire table
WHERE	✅ Yes	❌ No	❌ No
Speed	Slow	Fast	Very fast
Rollback	✅ Yes	❌ No	❌ No
Table exists?	✅ Yes	✅ Yes	❌ No
🧠 One-Line Memory Trick

👉 DELETE → Data hatao
👉 TRUNCATE → Data jaldi se saaf karo
👉 DROP → Table hi uda do 💣

DROP → DDL (Data Definition Language)
👉 Table ka structure hi delete kar deta hai
*/