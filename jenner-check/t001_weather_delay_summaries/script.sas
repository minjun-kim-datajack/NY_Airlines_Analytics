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
PROC SQL;
SELECT origin, max(dewp) AS Max_dewp, min(dewp) AS Min_dewp, avg(dewp) AS Avg_dewp, avg(dep_delay) AS Dep_delay, avg(arr_delay) AS Arr_delay
FROM g_a.F_W_P_A_AR4
GROUP BY 1;
QUIT;
RUN;

/*Humid*/

PROC SQL;
SELECT origin, max(humid) AS Max_humid, min(humid) AS Min_humid, avg(humid) AS Avg_humid, avg(dep_delay) AS Dep_delay, avg(arr_delay) AS Arr_delay
FROM g_a.F_W_P_A_AR4
GROUP BY 1;
QUIT;
RUN;

/*Wind_dir*/

PROC SQL;
SELECT origin, max(wind_dir) AS Max_wind_dir, min(wind_dir) AS Min_wind_dir, avg(wind_dir) AS Avg_wind_dir, avg(dep_delay) AS Dep_delay, avg(arr_delay) AS Arr_delay
FROM g_a.F_W_P_A_AR4
GROUP BY 1;
QUIT;
RUN;

/*Wind_gust*/

PROC SQL;
SELECT origin, max(wind_gust) AS Max_wind_gust, min(wind_gust) AS Min_wind_gust, avg(wind_gust) AS Avg_wind_gust, avg(dep_delay) AS Dep_delay, avg(arr_delay) AS Arr_delay
FROM g_a.F_W_P_A_AR4
GROUP BY 1;
QUIT;
RUN;

/*Precip*/

PROC SQL;
SELECT origin, max(precip) AS Max_precip, min(precip) AS Min_precip, avg(precip) AS Avg_precipt, avg(dep_delay) AS Dep_delay, avg(arr_delay) AS Arr_delay
FROM g_a.F_W_P_A_AR4
GROUP BY 1;
QUIT;
RUN;
