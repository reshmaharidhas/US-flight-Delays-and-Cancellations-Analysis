CREATE TABLE flights_cleaned AS SELECT * FROM flights_sample;
CREATE TABLE airports_cleaned AS SELECT * FROM airports;

SELECT * FROM flights_cleaned;
SELECT * FROM airports_cleaned;

-- INITIAL DATA EXPLORATION
SELECT COUNT(*) FROM flights_cleaned;  -- 4240 rows
SELECT COUNT(*) FROM airports_cleaned;  -- 69 rows
-- Columns datatype
SHOW COLUMNS FROM flights_cleaned;
SHOW COLUMNS FROM airports_cleaned;
-- Checking for NULL values
SELECT * FROM flights_cleaned WHERE flight_date IS NULL; -- No NULL values in flight_date column
SELECT * FROM flights_cleaned WHERE airline_code IS NULL;  -- No NULL values in 'airline_code' column
SELECT * FROM flights_cleaned WHERE sched_dep_time IS NULL OR dep_time IS NULL;
SELECT * FROM flights_cleaned WHERE late_aircraft_delay IS NULL;

-- Duplicate rows checking
WITH DuplicatesCTE AS (
	SELECT *, 
    ROW_NUMBER() OVER(
		PARTITION BY flight_date,airline,sched_dep_time,dep_time,wheels_off,wheels_on 
        ORDER BY flight_date,airline,sched_dep_time) AS rowNum 
	FROM flights_cleaned
)
SELECT * FROM DuplicatesCTE WHERE rowNum>1;  -- No duplicates in 'flights_cleaned' table.

WITH DuplicateAirportsCTE AS (
	SELECT iata_code,COUNT(*) AS total_count FROM airports_cleaned GROUP BY iata_code
)
SELECT * FROM DuplicateAirportsCTE WHERE total_count>1; -- No duplicates in 'airports_cleaned' table.

-- Checking inconsistencies in data
SELECT airline,COUNT(*) FROM flights_cleaned GROUP BY airline;
SELECT year,COUNT(*) FROM flights_cleaned GROUP BY year;
SELECT month,COUNT(*) FROM flights_cleaned GROUP BY month;
SELECT airline_code,COUNT(*) FROM flights_cleaned GROUP BY airline_code;
SELECT origin,COUNT(*) FROM flights_cleaned GROUP BY origin;
SELECT origin_city,COUNT(*) FROM flights_cleaned GROUP BY origin_city;
SELECT dest_city,COUNT(*) FROM flights_cleaned GROUP BY dest_city;
SELECT dest,COUNT(*) FROM flights_cleaned GROUP BY dest;
SELECT cancelled,COUNT(*) FROM flights_cleaned GROUP BY cancelled;
SELECT DISTINCT airport_type FROM airports_cleaned;  -- large_airport

-- DATA CLEANING
SELECT sched_dep_time,CHAR_LENGTH(sched_dep_time) FROM flights_cleaned;
SELECT CHAR_LENGTH(sched_dep_time),COUNT(*) FROM flights_cleaned GROUP BY CHAR_LENGTH(sched_dep_time);
/*
2	18
3	1408
4	2814
*/
-- The datatype of 'sched_dep_time' is 'int'. It has to be changed to VARCHAR before updating.
ALTER TABLE flights_cleaned MODIFY sched_dep_time VARCHAR(100);
SHOW COLUMNS FROM flights_cleaned;
-- Append "0" to 'sched_dep_time' column data.
UPDATE flights_cleaned 
SET sched_dep_time=
CASE 
	WHEN CHAR_LENGTH(sched_dep_time)=2 THEN CONCAT("00",sched_dep_time) 
    WHEN CHAR_LENGTH(sched_dep_time)=3 THEN CONCAT("0",sched_dep_time) 
    ELSE sched_dep_time 
END;
-- Change datatype of column 'dep_time' to VARCHAR.
ALTER TABLE flights_cleaned MODIFY dep_time VARCHAR(10);
UPDATE flights_cleaned SET dep_time=LPAD(dep_time,4,"0");
-- Change datatype of column 'wheels_off' to VARCHAR.
ALTER TABLE flights_cleaned MODIFY wheels_off VARCHAR(10);
UPDATE flights_cleaned SET wheels_off=LPAD(wheels_off,4,"0");
-- Change datatype of column 'wheels_on' to VARCHAR.
ALTER TABLE flights_cleaned MODIFY wheels_on VARCHAR(10);
UPDATE flights_cleaned SET wheels_on=LPAD(wheels_on,4,"0");
-- Change datatype of column 'sched_arr_time' to VARCHAR.
ALTER TABLE flights_cleaned MODIFY sched_arr_time VARCHAR(10);
UPDATE flights_cleaned SET sched_arr_time=LPAD(sched_arr_time,4,"0");
-- Change datatype of column 'arr_time' to VARCHAR.
ALTER TABLE flights_cleaned MODIFY arr_time VARCHAR(10);
UPDATE flights_cleaned SET arr_time=LPAD(arr_time,4,"0");
-- Include colon in the data of the above padded columns at index 2.
UPDATE flights_cleaned SET sched_dep_time=CONCAT(SUBSTR(sched_dep_time,1,2),":",SUBSTR(sched_dep_time,3,2));
UPDATE flights_cleaned SET dep_time=CONCAT(SUBSTR(dep_time,1,2),":",SUBSTR(dep_time,3,2));
UPDATE flights_cleaned SET wheels_off=CONCAT(SUBSTR(wheels_off,1,2),":",SUBSTR(wheels_off,3,2));
UPDATE flights_cleaned SET wheels_on=CONCAT(SUBSTR(wheels_on,1,2),":",SUBSTR(wheels_on,3,2));
UPDATE flights_cleaned SET sched_arr_time=CONCAT(SUBSTR(sched_arr_time,1,2),":",SUBSTR(sched_arr_time,3,2));
UPDATE flights_cleaned SET arr_time=CONCAT(SUBSTR(arr_time,1,2),":",SUBSTR(arr_time,3,2));
-- Replace data "24:00" in the time related columns with "00:00"
SELECT * FROM flights_cleaned WHERE sched_dep_time LIKE '24:00'; -- No rows
SELECT * FROM flights_cleaned WHERE dep_time LIKE '24:00';  -- No rows
SELECT * FROM flights_cleaned WHERE sched_arr_time LIKE '24:00'; -- No rows
SELECT * FROM flights_cleaned WHERE arr_time LIKE '24:00';  -- 3 rows
UPDATE flights_cleaned SET arr_time="00:00" WHERE arr_time LIKE '24:00';
SELECT * FROM flights_cleaned WHERE arr_time LIKE '24:00'; -- 0 rows
SELECT * FROM flights_cleaned WHERE wheels_on LIKE '24:00'; -- Has 2 rows
UPDATE flights_cleaned SET wheels_on="00:00" WHERE wheels_on LIKE '24:00';
SELECT * FROM flights_cleaned WHERE wheels_on LIKE '24:00';  -- 0 rows.
-- Convert the above columns to DATETIME datatype using STR_TO_DATE() function.
UPDATE flights_cleaned SET sched_dep_time=STR_TO_DATE(sched_dep_time,"%H:%i");
UPDATE flights_cleaned SET dep_time=STR_TO_DATE(dep_time,"%H:%i");
UPDATE flights_cleaned SET wheels_off=STR_TO_DATE(wheels_off,"%H:%i");
UPDATE flights_cleaned SET wheels_on=STR_TO_DATE(wheels_on,"%H:%i");
UPDATE flights_cleaned SET sched_arr_time=STR_TO_DATE(sched_arr_time,"%H:%i");
UPDATE flights_cleaned SET arr_time=STR_TO_DATE(arr_time,"%H:%i");
-- Changing 'origin_city' and 'dest_city' column data by removing the last 4 characters.
UPDATE flights_cleaned SET origin_city=LEFT(origin_city,CHAR_LENGTH(origin_city)-4);
UPDATE flights_cleaned SET dest_city=LEFT(dest_city,CHAR_LENGTH(dest_city)-4);
-- Change value of 'airport_type' column in 'airports_cleaned' table.
UPDATE airports_cleaned SET airport_type=CONCAT(UPPER(LEFT(REPLACE(airport_type,"_"," "),1)),SUBSTR(REPLACE(airport_type,"_"," "),2));

-- RENAME COLUMN NAMES
ALTER TABLE flights_cleaned RENAME COLUMN dep_delay TO dep_delay_mins;
ALTER TABLE flights_cleaned 
RENAME COLUMN dep_del15 TO dep_delay_above_15mins,
RENAME COLUMN dep_time TO actual_dep_time,
RENAME COLUMN arr_time TO actual_arr_time,
RENAME COLUMN taxi_out TO taxi_out_mins,
RENAME COLUMN taxi_in TO taxi_in_mins,
RENAME COLUMN arr_delay TO arr_delay_mins,
RENAME COLUMN arr_del15 TO arr_delay_above_15mins,
RENAME COLUMN air_time TO air_time_mins,
RENAME COLUMN distance TO great_circle_distance_miles,
RENAME COLUMN sched_elapsed_time TO sched_elapsed_mins,
RENAME COLUMN actual_elapsed_time TO actual_elapsed_mins,
RENAME COLUMN carrier_delay TO carrier_delay_mins,
RENAME COLUMN weather_delay TO weather_delay_mins,
RENAME COLUMN nas_delay TO nas_delay_mins,
RENAME COLUMN security_delay TO security_delay_mins,
RENAME COLUMN late_aircraft_delay TO late_aircraft_delay_mins;

-- Datatype change
UPDATE flights_cleaned SET flight_date=STR_TO_DATE(flight_date,"%Y-%m-%d");

-- FEATURE ENGINEERING
-- Creating new column 'holiday'
ALTER TABLE flights_cleaned ADD COLUMN holiday VARCHAR(100);
UPDATE flights_cleaned SET holiday="None";
UPDATE flights_cleaned SET holiday="New Year day" WHERE MONTH=1 AND EXTRACT(DAY FROM flight_date)=1;
-- Creating new column 'is_weekend'
ALTER TABLE flights_cleaned ADD COLUMN is_weekend VARCHAR(100);
UPDATE flights_cleaned SET is_weekend=CASE WHEN day_of_week>=6 THEN "Weekend" ELSE "Weekday" END;
SELECT is_weekend,COUNT(*) FROM flights_cleaned GROUP BY is_weekend;
-- Creating new column 'route_airports'
ALTER TABLE flights_cleaned ADD COLUMN route_airports VARCHAR(20);
UPDATE flights_cleaned SET route_airports=CONCAT(origin,"->",dest);
SELECT route_airports,COUNT(*) FROM flights_cleaned GROUP BY route_airports ORDER BY COUNT(*) DESC;
-- Creating new column 'total_taxi_mins'.
ALTER TABLE flights_cleaned ADD COLUMN total_taxi_mins INT;
UPDATE flights_cleaned SET total_taxi_mins=(taxi_out_mins+taxi_in_mins);

-- Creating new column 'dep_delay_severity_tier'.
ALTER TABLE flights_cleaned ADD COLUMN dep_delay_severity_tier VARCHAR(255);
-- Updating values.
UPDATE flights_cleaned SET dep_delay_severity_tier=
CASE 
	WHEN dep_delay_mins<0 THEN 'Early' WHEN dep_delay_mins=0 THEN 'On-time' 
    WHEN (dep_delay_mins>0 AND dep_delay_mins<=15) THEN 'Minor' 
    WHEN (dep_delay_mins>15 AND dep_delay_mins<45) THEN 'Moderate' 
    WHEN (dep_delay_mins>=45 AND dep_delay_mins<120) THEN 'Severe' 
    ELSE 'Major' 
END;
-- Create new column 'quarter'
ALTER TABLE flights_cleaned ADD COLUMN quarter VARCHAR(10);
UPDATE flights_cleaned SET quarter="Q1" WHERE month<=3;
-- Create new column 'season'
ALTER TABLE flights_cleaned ADD COLUMN season VARCHAR(20);
UPDATE flights_cleaned SET season=
CASE 
	WHEN (month>=3 AND month<=5) THEN "Spring" 
    WHEN (month>=6 AND month<=8) THEN "Summer" 
	WHEN (month>=9 AND month<=11) THEN "Autumn" 
    ELSE "Winter" 
END;
-- Create new column 'route_cities'
ALTER TABLE flights_cleaned ADD COLUMN route_cities VARCHAR(255);
UPDATE flights_cleaned SET route_cities=CONCAT(origin_city,"->",dest_city);
-- Create new column 'route_states'
ALTER TABLE flights_cleaned ADD COLUMN route_states VARCHAR(10);
UPDATE flights_cleaned SET route_states=CONCAT(origin_state,"->",dest_state);
-- Create new column 'distance_category'
ALTER TABLE flights_cleaned ADD COLUMN distance_category VARCHAR(255);
UPDATE flights_cleaned 
SET distance_category=
CASE 
	WHEN great_circle_distance_miles<310 THEN "Very-short haul" 
    WHEN (great_circle_distance_miles>=310 AND great_circle_distance_miles<932) THEN "Short-haul" 
    WHEN (great_circle_distance_miles>=932 AND great_circle_distance_miles<=2485) THEN "Medium-haul" 
    ELSE "Long-haul" 
END;
-- Create new column 'operated'
ALTER TABLE flights_cleaned ADD COLUMN operated INT;
UPDATE flights_cleaned SET operated=CASE WHEN (cancelled=0 AND diverted=0) THEN 1 ELSE 0 END;

-- Data Validation after cleaning
SHOW COLUMNS FROM flights_cleaned;

-- Display the tables
SELECT * FROM flights_cleaned;
SELECT * FROM airports_cleaned;




