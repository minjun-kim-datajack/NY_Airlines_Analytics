options obs=100; /* cap input rows for the captured run */
libname g_a "."; /* stands in for the original C:\ path */
libname planes_d ".";

/* small stand-ins for the nycflights13 tables the script reads */
data g_a.airlines;
  input carrier $ name $20.;
  datalines;
UA United_Air_Lines
AA American_Airlines
DL Delta_Air_Lines
;
data g_a.airports;
  input faa $ name $12. lat lon alt;
  datalines;
EWR Newark_Intl 40.69 -74.17 18
JFK John_F_Kenn 40.64 -73.78 13
LGA La_Guardia 40.78 -73.87 22
;
data g_a.planes;
  input tailnum $ year type $ manufacturer $ model $ engines seats speed engine $;
  datalines;
N101 2001 FW Boeing B737 2 149 . Turbo-fan
N102 2005 FW Airbus A320 2 182 . Turbo-fan
N103 1999 FW Boeing B757 2 178 850 Turbo-jet
N104 2010 FW Embraer E190 2 100 . Turbo-fan
;
data g_a.flights;
  input year month day hour carrier $ tailnum $ flight origin $ dest $ dep_delay arr_delay arr_time air_time distance time_hour $13.;
  datalines;
2013 1 1 5 UA N101 11 EWR IAH 2 11 830 227 1400 2013-01-01-05
2013 1 1 5 AA N102 12 JFK MIA -4 20 850 160 1089 2013-01-01-05
2013 1 1 6 DL N103 13 LGA ATL -2 -5 812 116 762 2013-01-01-06
2013 1 2 7 UA N104 14 EWR ORD 15 30 920 150 719 2013-01-02-07
2013 2 3 8 AA N101 15 JFK LAX 40 55 1100 345 2475 2013-02-03-08
2013 2 3 8 DL N102 16 LGA ATL 3 -10 905 120 762 2013-02-03-08
2013 2 4 9 UA N103 17 EWR IAH 25 38 1005 230 1400 2013-02-04-09
2013 3 5 10 AA N104 18 JFK MIA -1 -3 1130 155 1089 2013-03-05-10
2013 3 5 10 DL N101 19 LGA ORD 8 12 1150 140 733 2013-03-05-10
2013 3 6 11 UA N102 20 EWR LAX 60 72 1500 340 2454 2013-03-06-11
;
data g_a.weather;
  input origin $ year month day hour temp dewp humid wind_dir wind_speed wind_gust precip pressure visib time_hour $13.;
  datalines;
EWR 2013 1 1 5 39.0 26.1 59.4 270 10.4 11.9 0 1012 10 2013-01-01-05
JFK 2013 1 1 5 38.5 25.0 58.0 250 9.2 10.5 0 1013 10 2013-01-01-05
LGA 2013 1 1 6 39.2 27.0 61.0 260 8.1 9.3 0.02 1011 9 2013-01-01-06
EWR 2013 1 2 7 33.0 20.0 55.0 300 12.7 15.0 0 1015 10 2013-01-02-07
JFK 2013 2 3 8 30.0 18.0 52.0 310 14.4 18.4 0.1 1017 8 2013-02-03-08
LGA 2013 2 3 8 31.0 19.0 53.0 320 15.0 19.6 0.05 1016 7 2013-02-03-08
EWR 2013 2 4 9 28.0 15.0 49.0 280 11.5 13.8 0 1018 10 2013-02-04-09
JFK 2013 3 5 10 41.0 30.0 66.0 200 6.9 8.1 0.2 1009 6 2013-03-05-10
LGA 2013 3 5 10 42.0 31.0 68.0 210 7.5 9.0 0.15 1008 6 2013-03-05-10
EWR 2013 3 6 11 45.0 33.0 64.0 240 9.8 11.5 0 1010 10 2013-03-06-11
;
