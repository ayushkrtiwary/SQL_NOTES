/*


DDL stands for Data Definition Language in SQL.
It is used to define, modify, and delete the structure of database objects like tables, schemas, indexes, etc.
Common DDL commands:
Key points about DDL:
It changes the database schema/structure.
Most DDL commands are auto-committed, meaning changes are saved immediately.
DDL deals with tables, views, indexes, constraints, etc.


*/

/*
-- CREATE command:
-- Used to create a new database object such as a table, database, view, or index.

Q15. Create a new table called persons 
with columns : id,person_name,birth_date, and phone
*/
Create table persons(
id int NOT NULL,
person_name VARCHAR(50) NOT NULL,
birth_date bigint,
phone varchar(12) NOT NULL
CONSTRAINT pk_persons PRIMARY KEY(id)
)
SELECT * FROM persons;
DROP table persons;
/* 
-- ALTER command:
-- Used to modify the structure of an existing database object,
-- such as adding, deleting, or changing columns in a table.
*/
--Q16. Add a new column called email to the persons table.
ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL


SELECT * FROM persons
--- ADDING COLUMNS:The new column are appended at the end of table by default

--Q17 Remove the column phone from the persons table:
ALTER TABLE persons 
DROP COLUMN phone

SELECT * FROM persons

-- DROP command:
-- Used to permanently delete an existing database object
-- such as a table, database, or view.

DROP TABLE persons;