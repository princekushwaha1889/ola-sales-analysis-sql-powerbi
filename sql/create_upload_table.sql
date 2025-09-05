---- After created database create table and column set column type which can match with csv data-    -------------

CREATE TABLE Ola_Data_Base (
Date TIMESTAMP,
Time TIME,
Booking_ID VARCHAR(30),
Booking_Status VARCHAR(30),
Customer_ID VARCHAR(30),
Vehicle_Type VARCHAR(30),
Pickup_Location VARCHAR(30),
Drop_Location VARCHAR(30),
V_TAT INT NULL,
C_TAT INT NULL,
Canceled_Rides_by_Customer VARCHAR(100) NULL,
Canceled_Rides_by_Driver VARCHAR(100) NULL,
Incomplete_Rides VARCHAR(100) NULL,
Incomplete_Rides_Reason VARCHAR(100) NULL,
Booking_Value INT NULL,
Payment_Method VARCHAR(100) NULL,
Ride_Distance INT NULL,
Driver_Ratings NUMERIC(5,1) NULL,
Customer_Rating NUMERIC(5,1) NULL,
Vehicle_Images VARCHAR(100) NULL
);

--------- uploading data into data base from csv file -------------------------

COPY Ola_Data_Base(Date,
Time,
Booking_ID,
Booking_Status,
Customer_ID,
Vehicle_Type,
Pickup_Location,
Drop_Location,
V_TAT,
C_TAT,
Canceled_Rides_by_Customer,
Canceled_Rides_by_Driver,
Incomplete_Rides,
Incomplete_Rides_Reason,
Booking_Value,
Payment_Method,
Ride_Distance,
Driver_Ratings,
Customer_Rating,
Vehicle_Images)
FROM 'data\Bookings-100000-Rows - July.csv'
DELIMITER ','
CSV HEADER
NULL 'null';

--**************************************************************************************************************************************************************

------------- add driver id data in the existing table ------------------------------------

CREATE TABLE driver_details(num INT ,
driver_id VARCHAR(20)); -- create a temproray table

COPY driver_details FROM 'data\driver_ids1.csv'
CSV HEADER; -- load data into temprorary table--

SELECT * FROM driver_details
WHERE driver_id IS NOT NULL; --- check any mistake in data?

ALTER TABLE ola_data_base
ADD COLUMN driver_id VARCHAR(20),
ADD COLUMN num INT  
GENERATED ALWAYS AS IDENTITY (START WITH 0 INCREMENT BY 1 MINVALUE 0); -- add column into main table 

UPDATE ola_data_base o
SET driver_id = d.driver_id
FROM driver_details d
WHERE o.num = d.num;

select * FROM ola_data_base 
WHERE driver_id IS NOT NULL;

DROP TABLE driver_details;
ALTER TABLE ola_data_base
DROP COLUMN num;


--------------- Remove all null rows which was created by mistake during add driver id column first time ----------------------- 
-- you can also use this code in any sql editor to remove all null rows from any table just olnly replace the table name 
/*
DO $$ -- fully ai generated code just to remove all null rows no need to understand "olnly replace the table name"
DECLARE
    col_list TEXT;
    sql_query TEXT;
BEGIN
    SELECT string_agg(column_name || ' IS NULL', ' AND ')
    INTO col_list
    FROM information_schema.columns
    WHERE table_name = 'ola_data_base';

    sql_query := 'DELETE FROM ola_data_base WHERE ' || col_list || ';';
    EXECUTE sql_query;
END $$;
/*










