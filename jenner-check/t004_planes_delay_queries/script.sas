proc sql;
CREATE TABLE DestDelays AS
	SELECT DISTINCT F.dest, avg(dep_delay) AS DepartureDel, avg(arr_delay) AS ArrivalDel
	FROM planes_d.flights AS F 
	GROUP BY f.dest; 
	quit;
	run;

/*This query checks engine and model with assosiated delays.*/
proc sql;
CREATE TABLE Eng_Delaysv2 AS
	SELECT F.time_hour, P.model,COUNT(f.flight) AS No_OfFlights,P.seats, P.tailnum AS FlightNo, avg(P.engines) AS Avg_Engines, F.arr_delay
	FROM planes_d.planes AS P, planes_d.flights AS F
		WHERE P.tailnum=f.tailnum
	GROUP BY P.model
	ORDER BY 5 DESC;
	quit;
	run;
/* This query checks the year of manufacturing with delays. It joins two tables plane and flights using tailnumber. */
proc sql;
CREATE TABLE ManY_Delayv2 AS
	SELECT P.year,P.manufacturer,avg(F.dep_delay) AS Departure_Delay, avg(F.arr_delay) AS Arrival_Delay
	FROM planes_d.planes AS P, planes_d.flights AS F
		WHERE P.tailnum=F.tailnum
	GROUP BY P.manufacturer
	ORDER BY 3 DESC;
	quit;
	run;

/*This query checks the airline vs delays*/	
proc sql;
CREATE TABLE Airline_Arrdelay AS
	SELECT P.type, A.name, engines, model, F.origin, F.dest, count(flight) AS Number_ofFlights, avg(F.arr_delay) AS Arrival_Delay, avg(F.dep_delay) AS Departure_Delay
	FROM planes_d.planes AS P, planes_d.flights AS F, planes_d.airlines AS A
		WHERE P.tailnum=F.tailnum
		AND A.carrier=F.carrier		
	GROUP BY origin
	ORDER BY 4, 5 DESC;
	quit;
	run;
/*This query checks the speed and arrival delay and check with inner join */
proc sql;
CREATE TABLE Speed_AD AS
	SELECT DISTINCT(P.tailnum), P.type, max(P.speed) AS Speed, engines, model, avg(F.arr_delay) AS Arrival_Delay, avg(F.dep_delay) AS Departure_Delay
	FROM planes_d.planes AS P 
		INNER JOIN planes_d.flights AS F
			ON P.tailnum=F.tailnum
		INNER JOIN planes_d.airlines AS A
			ON F.carrier=A.carrier
	WHERE P.speed IS NOT NULL
	GROUP BY P.tailnum 
	ORDER BY 4 DESC, 5 DESC;
	quit;
	run;

/* This query checks how origin can impact arrival delay - origin, dest, distance, speed, delay*/
proc sql;
CREATE TABLE Ori_del AS
	SELECT P.tailnum, F.carrier, F.origin, F.dest, P.seats, F.distance, avg(F.arr_delay) AS Arrival_Delay
	FROM planes_d.planes AS P, planes_d.flights AS F
		WHERE P.tailnum=F.tailnum
	GROUP BY P.tailnum
	ORDER BY 7 DESC;
quit;
run;

/* This query checks how distance impact arrival delay - origin, dest, distance, speed, delay*/


proc sql outobs=100;
CREATE TABLE Dist_delv2 AS
	SELECT DISTINCT P.tailnum, F.carrier, F.origin, F.dest, P.seats AS total_seats, F.distance, avg(F.arr_delay) AS Arrival_Delay, avg(F.dep_delay) AS Departure_Delay
	FROM planes_d.planes AS P, planes_d.flights AS F
		WHERE P.tailnum=F.tailnum
	GROUP BY P.tailnum
	ORDER BY 7 DESC;
quit;
run;
