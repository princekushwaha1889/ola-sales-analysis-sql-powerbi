-- Find successfull ride
CREATE VIEW Successfull_Booking AS
SELECT * FROM ola_data_base
WHERE Booking_Status = 'Success';

SELECT COUNT(*) FROM Successfull_Booking;

SELECT * FROM Successfull_Booking;

select driver_id from ola_data_base;

----------------------------------------------------------------------------------------------------------------------------------------

-- Avg distance travel by each vehicles
SELECT vehicle_type, ROUND(AVG(ride_distance)::NUMERIC,2) FROM ola_data_base
GROUP BY vehicle_type;

-- percentage diffrence form totla average 
CREATE VIEW Avg_distance_by_vehicles AS
SELECT 
    vehicle_type,
    AVG(ride_distance) AS avg_distance,
    ROUND(
        ((AVG(ride_distance) - (SELECT AVG(ride_distance) FROM ola_data_base)) 
        / (SELECT AVG(ride_distance) FROM ola_data_base)) * 100, 2
    ) AS percent_diff_from_total_avg
FROM ola_data_base
GROUP BY vehicle_type;

SELECT * FROM Avg_distance_by_vehicles;

----------------------------------------------------------------------------------------------------------------------------------------

------- Booking stauts by city ________________

---- ?? which city has most cancellation due to customer ??_ -------------
SELECT  Pickup_Location ,COUNT(Booking_Status) AS cancelled_by_customer FROM ola_data_base
WHERE Booking_status = 'Canceled by Customer'
GROUP BY Pickup_Location  
ORDER BY COUNT(Booking_Status) DESC;

-- create function for see booking status record for specific city 
CREATE OR REPLACE FUNCTION get_booking_status(p_location VARCHAR)
RETURNS TABLE (
    status VARCHAR,
    total_count BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        Booking_Status,
        COUNT(*) AS total_count
    FROM ola_data_base
    WHERE Pickup_Location = p_location
    GROUP BY Booking_Status;
END;
$$ LANGUAGE plpgsql;


SELECT * FROM get_booking_status('Basavanagudi');
SELECT * FROM get_booking_status('HSR Layout');

-- concat multiple outputs
SELECT 'Basavanagudi' AS pickup_location, * 
FROM get_booking_status('Basavanagudi')
UNION ALL
SELECT 'HSR Layout' AS pickup_location, * 
FROM get_booking_status('HSR Layout');

-- view of all booking status for all city 
CREATE VIEW booking_status_all_city AS
SELECT 
    Pickup_Location,
    COUNT(*) AS Total_Booking,
    COUNT(CASE WHEN Booking_Status = 'Success' THEN 1 END) AS Success,
    COUNT(CASE WHEN Booking_Status = 'Canceled by Customer' THEN 1 END) AS Canceled_By_Customer,
    COUNT(CASE WHEN Booking_Status = 'Canceled by Driver' THEN 1 END) AS Canceled_By_Driver,
    COUNT(CASE WHEN Booking_Status = 'Driver Not Found' THEN 1 END) AS Driver_Not_Found
FROM ola_data_base
GROUP BY Pickup_Location
ORDER BY COUNT(*) DESC;

SELECT * FROM booking_status_all_city;

----------------------------------------------------------------------------------------------------------------------------------------

-- what is the Number of booking by each customer
SELECT Customer_ID, COUNT (*) AS Total_booking FROM ola_data_base
GROUP BY Customer_ID
ORDER BY Total_booking DESC ;

/* what is the frequency of booking by customer 
   how much cutomer books ride how much times */
 CREATE VIEW total_booking_of_every_customer AS
 SELECT Customer_ID, COUNT(*) AS total_booking,
	SUM(booking_value) AS total_amount
    FROM ola_data_base
	WHERE booking_status = 'Success'
    GROUP BY Customer_ID;



CREATE VIEW how_many_customer_book_how_many_time AS
WITH customer_bookings AS (
    SELECT Customer_ID, COUNT(*) AS total_booking,
	SUM(booking_value) AS total_amount
    FROM ola_data_base
	WHERE booking_status = 'Success'
    GROUP BY Customer_ID
)
SELECT total_booking, COUNT(*) AS number_of_customer,
SUM(total_amount) AS revenue
FROM customer_bookings
GROUP BY total_booking
ORDER BY total_booking DESC;

SELECT * FROM how_many_customer_book_how_many_time;

----------------------------------------------------------------------------------------------------------------------------------------

---?? what is the number of cancelled ride by driver and for what reason ??-------------
CREATE VIEW how_many_ride_cancelled_by_driver_with_reason AS
SELECT canceled_rides_by_driver AS Reason , 
COUNT (*) AS total_cancellation FROM ola_data_base 
WHERE canceled_rides_by_driver IS NOT NULL
GROUP BY ROLLUP(Reason)
ORDER BY total_cancellation;


SELECT * FROM how_many_ride_cancelled_by_driver_with_reason;

-- ? what is the number of cancelled ride by customer and for what reason ?------------
CREATE VIEW how_many_rides_cancelled_by_customer_with_reason AS
SELECT canceled_rides_by_customer AS reason,
COUNT(*) AS Total_cancellation FROM ola_data_base
WHERE canceled_rides_by_customer IS NOT NULL
GROUP BY ROLLUP(reason)
ORDER BY total_cancellation;

SELECT * FROM how_many_rides_cancelled_by_customer_with_reason;

---- cancelled booking due to driver not found -------
SELECT COUNT(Booking_status) FROM ola_data_base 
WHERE BOOKING_STATUS = 'Driver Not Found';

---- total cancelled booking -------
SELECT COUNT(Booking_status) FROM ola_data_base 
WHERE BOOKING_STATUS != 'Success';

 ---- total successfull booking -------
SELECT COUNT(Booking_status) FROM ola_data_base
WHERE BOOKING_STATUS = 'Success';

--------------------------------------------------------------------------------------------------------------------------------------------

-- who is the top driver this month who confirms highest rides ---- 
SELECT driver_id , 
COUNT(*)AS Total_ride,
SUM(ride_distance) AS total_distance_cover,
SUM(booking_value) AS Total_earning
FROM ola_data_base
WHERE booking_status = 'Success'
GROUP BY driver_id
ORDER BY Total_ride DESC;

-- who is the driver this month who cover highest distance ---
SELECT driver_id , 
SUM(ride_distance) AS total_distance_cover,
COUNT(*)AS Total_ride,
SUM(booking_value) AS Total_earning
FROM ola_data_base
WHERE booking_status = 'Success'
GROUP BY driver_id
ORDER BY total_distance_cover DESC;

-- who is the driver who got highest booking value----
CREATE VIEW top_driver_by_revenue AS 
SELECT driver_id , 
SUM(booking_value) AS Total_earning,
COUNT(*)AS Total_ride,
SUM(ride_distance) AS total_distance_cover
FROM ola_data_base
WHERE booking_status = 'Success'
GROUP BY driver_id
ORDER BY Total_earning DESC;

SELECT * FROM top_driver_by_revenue;


------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- What is the average,max,min rating of every vehicle by customer ----
SELECT vehicle_type AS vehicle,
ROUND(AVG(customer_rating)::NUMERIC,2) AS avg_rating,
ROUND(MIN(customer_rating)::NUMERIC,2) AS min_rating,
ROUND(MAX(customer_rating)::NUMERIC,2) AS max_rating
FROM ola_data_base
GROUP BY vehicle
ORDER BY avg_rating DESC;

-- what is the average rating of divers by customer --
SELECT driver_id ,
ROUND(AVG(customer_rating)::NUMERIC,2) AS rating
FROM ola_data_base
GROUP BY driver_id
ORDER BY rating DESC;

-- how many driver got avg rating 4+ --- 
SELECT driver_id ,
ROUND(AVG(customer_rating)::NUMERIC,2) AS rating
FROM ola_data_base
GROUP BY driver_id
HAVING AVG(customer_rating) >= 4
ORDER BY rating DESC;

-- which driver got the most 5 star rating by customer -- 
CREATE VIEW top_5star_driver AS
SELECT driver_id AS driver,
COUNT(*) AS rating_5_star
FROM ola_data_base
WHERE customer_rating = 5
GROUP BY driver 
ORDER BY rating_5_star DESC;

SELECT * FROM top_5star_driver;


-- how many total 5stars drivers got this month --
SELECT COUNT(*) FROM ola_data_base WHERE customer_rating = 5;

-- how many driver get how many five star --
WITH rate_to_driver AS (
	SELECT driver_id AS driver,
	COUNT(*) AS five_rating_star
	FROM ola_data_base
	WHERE customer_rating = 5
	GROUP BY driver 
)
SELECT five_rating_star ,
COUNT(*) AS driver_count
FROM rate_to_driver
GROUP BY five_rating_star
ORDER BY five_rating_star DESC;

-- list of driver who got 0 five star this month -- 
SELECT DISTINCT driver_id FROM ola_data_base
EXCEPT
SELECT DISTINCT driver_id FROM ola_data_base 
WHERE customer_rating = 5;

-- Find the maximum and minimum driver ratings for vehicles --
SELECT vehicle_type,
MIN(driver_ratings),
MAX(driver_ratings),
ROUND(AVG(driver_ratingS)::NUMERIC,2) AS avg_rating
FROM ola_data_base 
GROUP BY vehicle_type;

------------------------------------------------------------------------------------------------------------------------------------------------

-- what is the number of diffrent payment method --- 

select payment_method,
count(*) AS number_of_transaction,
TO_CHAR(SUM(booking_value) / 1000000, 'FM999,999,990.00') || 'M' AS amount
from ola_data_base
WHERE payment_method IS NOT NULL
GROUP BY payment_method
ORDER BY number_of_transaction DESC;




















