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
proc sql;
CREATE TABLE R4 AS
SELECT model, AVG(dep_delay) as delay
    FROM g_a.F_W_P_A_AR4
    GROUP BY model
    ORDER BY 2 DESC
;
quit;
/*dept delay per hour*/
PROC SQL;
CREATE TABLE bbB AS
SELECT dest, hour, AVG(dep_delay) as avg_del
	FROM g_a.flights 
	GROUP BY dest
	ORDER BY  avg_del DESC
;
QUIT;

/*dept delay per hour*/
PROC SQL;
CREATE TABLE g_a.delay_hour AS
SELECT hour, AVG(dep_delay) as avg_del
	FROM g_a.flights 
	GROUP BY hour
	ORDER BY  avg_del DESC
;
QUIT;
/****************************************************/
