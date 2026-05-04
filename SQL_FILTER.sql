---------------------------------------------------FILTERTING DATA--------------------------------------
    /*                            WHERE Operators
                                │
 ───────────────┬───────────────┬───────────────┬───────────────┬───────────────
 │              │               │               │               │
Comparison     Logical         Range        Membership        Search
Operators      Operators       Operator      Operator         Operator
 │              │               │               │               │
 =              AND             BETWEEN        IN              LIKE
 <>  !=         OR                              NOT IN
 >              NOT
 >=
 <
 <=

 */
/*
Comparison → Compare values (=, >, <)
Logical → Conditions combine (AND, OR, NOT)
Range → Value range me (BETWEEN)
Membership → List check (IN, NOT IN)
Search → Pattern match (LIKE)


What is comparison operator :-
Compare two things 
Condition:-EXPERSION ,OPERTORS , EXPERSION
COLUMN1=COLUMN2         FIRST_NAME=LAST_NAME
COlUMN1=VALUE           FIRST_NAME='JHON'
FUNCTION = VALUE        UPPER (FIRST_NAME)='JHON'
EXPERSION=VALUE         PRICE*QUANTITY=1000
SUBQUERY=VALUE          (SELECT AVG(SALES)=1000
                          FROM ORDERS)

*/

--COMPARSION OPERATORS:-

-->[=]-->Check if two values are equal 
--Q24.RETRIVE ALL CUSTOMERS FROM GERMANY:-
SELECT * FROM customers
Where  COUNTRY='Germany';

-->[<> !=]-->Check if two values are not equal 
--Q25.RETRIVE ALL CUSTOMERS  NOT FROM GERMANY:-
SELECT * FROM customers
Where  COUNTRY != 'Germany';

-->  [>]-->Check if Values are Greater than
---Q.26Retrieve all Customers with a score greater than 500.
SELECT *
FROM customers
WHERE score > 500

-->  [<]-->Check if the values are less than
---Retrieve all Customers with a score Less than 500.
SELECT *
FROM customers
WHERE score < 500

--->[>=]Check if a value is greater than or equal to another Value
SELECT *
FROM customers
WHERE score >= 500

--->[<=]Check if a value is greater than or equal to another Value
SELECT *
FROM customers 
WHERE SCORE <= 500


--Q25.RETRIEVE ALL CUSTOMERS WITH A SCORE OF 500 or less
SELECT *
FROM customers 
WHERE SCORE <= 500

---------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------
----LOGICAL OPERATORS :-
/*
AND → "Mujhe chai aur samosa dono chahiye"
OR → "Mujhe chai ya coffee chalega"
NOT → "Mujhe chai nahi chahiye"
*/
--1. AND

--👉 Dono condition true honi chahiye
--Q24.Retrieve all customers who are from the USA AND have a Score greater than 500.
SELECT * 
FROM customers
WHERE score>500
AND COuntry='USA';

--2. OR

--👉 Koi bhi ek condition true ho to chalega
--OR
--At least one condition must be TRUE
 --Q24.Retrieve all customers who are from the USA OR have a Score greater than 500.
SELECT * 
FROM customers
WHERE score>500
OR COuntry='USA';

--3. NOT

---👉 Condition ko reverse (ulta) kar deta hai
--OR
---(REVERSE)EXClUDES Matching Values
 --Q25.Retrieve all customers with Score less than 500.
 SELECT * 
 FROM Customers
 WHERE NOT SCORE <500;

 ------------------------------------------------------
 --🔹 BETWEEN Operator (SQL)

---👉 BETWEEN ka use range ke andar values filter karne ke liye hota hai.
--Q26.Retrieve all Customers whose score falls in the range between 100 and 500
SELECT *
FROM customers
WHERE Score  BETWEEN 100 AND 500  ;

--TIP :-
--Explicit Comparisons clearly show that both boundaries are included .
------------------------------------------------------------------------------
--IN:-
--🔹 IN Operator (SQL)
--👉 IN ka use tab hota hai jab hume multiple values me se match check karna ho
--➡️ Matlab: “ye value in list me hai ya nahi?”
/*Q.27 Retrieve all customers from either Germany or USA*/
SELECT *
FROM Customers
WHERE COUNTRY IN ('Germany','USA');
/*
--🔴 NOT IN Operator (SQL)

--👉 NOT IN ka use tab hota hai jab hume multiple values ko exclude karna ho
---➡️ Matlab: “ye value is list me nahi honi chahiye”
SELECT column_name
FROM table_name
WHERE column_name NOT IN (value1, value2, value3);
*/
/*Q.28 Retrieve all customers from either Germany or USA*/
SELECT * 
FROM Customers
WHERE COUNTRY NOT IN ('Germany','USA');


