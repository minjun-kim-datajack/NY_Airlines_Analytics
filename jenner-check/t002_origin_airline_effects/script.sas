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
CREATE TABLE g_a.origin_total_rain AS
	SELECT origin, SUM(precip) as Total_rain, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;

/*Effect of wind_gust on delays*/
PROC SQL;
CREATE TABLE g_a.origin_wind_gust AS
	SELECT origin, AVG(wind_gust) as Wind_gust, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;

/*Effect of wind_dir on delays*/
PROC SQL;
CREATE TABLE g_a.origin_wind_dir AS
	SELECT origin, AVG(wind_dir) as Wind_dir, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;

/*Effect of pressure on delays*/
PROC SQL;
CREATE TABLE g_a.origin_pressure AS
	SELECT origin, AVG(pressure) as Pressure, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;


/*Effect of precipitation on delays*/
PROC SQL;
CREATE TABLE g_a.origin_total_rain AS
	SELECT origin, SUM(precip) as Total_rain, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;

/*Effect of wind_gust on delays*/
PROC SQL;
CREATE TABLE g_a.origin_wind_gust AS
	SELECT origin, AVG(wind_gust) as Wind_gust, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;

/*Effect of wind_dir on delays*/
PROC SQL;
CREATE TABLE g_a.origin_wind_dir AS
	SELECT origin, AVG(wind_dir) as Wind_dir, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;

/*Effect of pressure on delays*/
PROC SQL;
CREATE TABLE g_a.origin_pressure AS
	SELECT origin, AVG(pressure) as Pressure, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY origin;
QUIT;
RUN;

/*airline_name*/
/*Effect of precipitation on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_total_rain AS
	SELECT airline_name, SUM(precip) as Total_rain, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;

/*Effect of wind_gust on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_wind_gust AS
	SELECT airline_name, AVG(wind_gust) as Wind_gust, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;

/*Effect of wind_dir on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_wind_dir AS
	SELECT airline_name, AVG(wind_dir) as Wind_dir, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;

/*Effect of pressure on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_pressure AS
	SELECT airline_name, AVG(pressure) as Pressure, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;


/*Effect of precipitation on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_total_rain AS
	SELECT airline_name, SUM(precip) as Total_rain, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;

/*Effect of wind_gust on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_wind_gust AS
	SELECT airline_name, AVG(wind_gust) as Wind_gust, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;

/*Effect of wind_dir on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_wind_dir AS
	SELECT airline_name, AVG(wind_dir) as Wind_dir, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;

/*Effect of pressure on delays*/
PROC SQL;
CREATE TABLE g_a.airline_name_pressure AS
	SELECT airline_name, AVG(pressure) as Pressure, AVG(dep_delay) as Avg_dep_delay, AVG(arr_delay) as Avg_arr_delay
	FROM g_a.f_w_p_a_ar4
	GROUP BY airline_name;
QUIT;
RUN;
