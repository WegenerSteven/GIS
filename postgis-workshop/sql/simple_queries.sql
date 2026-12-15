CREATE EXTENSION postgis;

SELECT postgis_full_version();

--- simple SQL
--
SELECT * FROM nyc_neighborhoods;
SELECT * FROM nyc_census_blocks;
SELECT * FROM nyc_homicides;
SELECT * FROM nyc_streets;
SELECT * FROM nyc_subway_stations;
SELECT * FROM spatial_ref_sys;


SELECT name FROM nyc_neighborhoods ORDER BY name ASC;

SELECT name, ST_Transform(geom, 4326) FROM nyc_neighborhoods LIMIT 100;

--- what are the names of all the neighbourhoods in Brooklyn?
SELECT name FROM nyc_neighborhoods WHERE boroname = 'Brooklyn';

--- what is the number of letters in the name of all the neighbourhoods in Brooklyn?
SELECT char_length(name) FROM nyc_neighborhoods WHERE boroname = 'Brooklyn';

--- what is the average number of letters and standard deviation of number of letters in the 
--- names of all the neighbourhoods in Brooklyn?

SELECT avg(char_length(name)), stddev(char_length(name))
    FROM nyc_neighborhoods WHERE  boroname = 'Brooklyn';

--- what is the average number of letters in the names of all the neigborhoods in nyc, reported by borough?
select boroname, avg(char_length(name)) from nyc_neighborhoods group by boroname;

-----------------------------------------------------------------------------------------------------
--how many records are in the nyc_streets table?
select Count(*)
 from nyc_streets;

 select name, ST_Transform(geom, 4326) from public.nyc_streets;

--- how many streets in nyc starts with "B"?
select name, Count(*) AS count
from nyc_streets where name LIKE 'B%' group by name;

--- what is the population of nyc? 8,175,032
select Sum(popn_total) As population from nyc_census_blocks;

--- what is the population of 'The Bronx'? = 1,385,108
select Sum(popn_total) from nyc_census_blocks where boroname = 'The Bronx';

--- how many neighborhoods are in each borough?
select boroname, Count(*)
from nyc_neighborhoods
group by boroname;

---For each borough in NYC, what is the percentage of the population is "white"
select boroname,
100.0 * Sum(popn_white)/Sum(popn_total) As pct
from nyc_census_blocks
group by boroname
order by pct desc;








































