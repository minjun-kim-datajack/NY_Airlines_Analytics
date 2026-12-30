PROC SQL;
CREATE TABLE g_a.F_W_P_A_AR4 AS 
SELECT f.carrier, f.month, f.tailnum, f.dep_delay, f.arr_delay, f.flight, f.origin, f.dest, f.distance, f.time_hour, f.air_time,  w.temp, w.dewp, w.humid, w.wind_dir, w.wind_speed, w.wind_gust, 
w.precip, w.pressure, w.visib, p.type, p.manufacturer, p.model, p.engines, p.seats, p.engine, a.name AS airline_name,
ar.name AS airport_name, ar.lat AS Latitude, ar.lon AS Longitude, ar.alt AS Airport_Altitude
	FROM g_a.flights AS f, g_a.weather AS w, g_a.planes AS p, g_a.airlines AS a, g_a.airports AS ar
	WHERE f.time_hour = w.time_hour
	AND f.tailnum = p.tailnum
	AND f.carrier = a.carrier
	AND f.origin = ar.faa /*not matched to destination*/
;
QUIT;
RUN;
proc SQL;
create table g_a.precip_and_airport as
SELECT W.precip as Precipitation, A.name as Departure_Airport,
	sum(F.dep_delay) as Departure_Delay,
	sum(F.air_time) as Total_air_time,
	sum(F.dep_delay)/count(F.time_hour) as Average_Delay_per_Flight
FROM g_a.Flights F, g_a.Weather W, g_a.Airports A
WHERE W.year = F.year
AND W.month = F.month
AND W.day = F.day
AND F.origin = A.faa 
GROUP BY 1,2
ORDER BY 1 desc;
quit;
run;

proc SQL;
create table g_a.humid_and_airport as
SELECT w.humid as Humidity, A.name as Departure_Airport,
	sum(F.dep_delay) as Departure_Delay,
	sum(F.air_time) as Total_air_time,
	sum(F.dep_delay)/count(F.time_hour) as Average_Delay_per_Flight
FROM g_a.Flights F, g_a.Weather W, g_a.Airports A
WHERE W.year = F.year
AND W.month = F.month
AND W.day = F.day
AND F.origin = A.faa 
GROUP BY 1,2
ORDER BY 1 desc;
quit;
run;

proc SQL;
create table g_a.dewp_and_airport as
SELECT W.dewp as Dew_point, A.name as Departure_Airport,
	sum(F.dep_delay) as Departure_Delay,
	sum(F.air_time) as Total_air_time,
	sum(F.dep_delay)/count(F.time_hour) as Average_Delay_per_Flight
FROM g_a.Flights F, g_a.Weather W, g_a.Airports A
WHERE W.year = F.year
AND W.month = F.month
AND W.day = F.day
AND F.origin = A.faa 
GROUP BY 1,2
ORDER BY 1 desc;
quit;
run;

proc SQL;
create table g_a.temp_and_airport as
SELECT W.temp as Temperature, A.name as Departure_Airport,
	sum(F.dep_delay) as Departure_Delay,
	sum(F.air_time) as Total_air_time,
	sum(F.dep_delay)/count(F.time_hour) as Average_Delay_per_Flight
FROM g_a.Flights F, g_a.Weather W, g_a.Airports A
WHERE W.year = F.year
AND W.month = F.month
AND W.day = F.day
AND F.origin = A.faa 
GROUP BY 1,2
ORDER BY 1 desc;
quit;
run;

proc SQL;
create table g_a.pressure_and_airport as
SELECT W.pressure as Pressure, A.name as Departure_Airport,
	sum(F.dep_delay) as Departure_Delay,
	sum(F.air_time) as Total_air_time,
	sum(F.dep_delay)/count(F.time_hour) as Average_Delay_per_Flight
FROM g_a.Flights F, g_a.Weather W, g_a.Airports A
WHERE W.year = F.year
AND W.month = F.month
AND W.day = F.day
AND F.origin = A.faa 
GROUP BY 1,2
ORDER BY 1 desc;
quit;
run;

proc SQL;
create table g_a.visib_and_airport as
SELECT visib as Visbility, A.name as Departure_Airport,
	sum(F.dep_delay) as Departure_Delay,
	sum(F.air_time) as Total_air_time,
	sum(F.dep_delay)/count(F.time_hour) as Average_Delay_per_Flight
FROM g_a.Flights F, g_a.Weather W, g_a.Airports A
WHERE W.year = F.year
AND W.month = F.month
AND W.day = F.day
AND F.origin = A.faa 
GROUP BY 1,2
ORDER BY 1 desc;
quit;
run;

/*Planes*/
