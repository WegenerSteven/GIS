---GEOMETRICS
---Creating a table with geometry
create table
	geometries (name varchar, geom geometry);

---inSerting data into table geometries
insert into
	geometries (name, geom)
values
	('Point', 'POINT(0 0)'),
	('Linestring', 'LINESTRING(0 0, 1 1, 2 1, 2 2)'),
	('Polygon', 'POLYGON((0 0, 1 0, 1 1, 0 1, 0 0))'),
	(
		'PolygonWithHole',
		'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0),(1 1, 1 2, 2 2, 2 1, 1 1))'
	),
	(
		'Collection',
		'GEOMETRYCOLLECTION(POINT(2 0),POLYGON((0 0, 1 0, 1 1, 0 1, 0 0)))'
	);

SELECT
	name,
	ST_AsText (geom)
FROM
	geometries;

--geometry_columns
SELECT
	*
FROM
	geometry_columns;

---- Metadata functions
SELECT
	name,
	ST_GeometryType (geom),
	ST_NDims (geom),
	ST_SRID (geom)
FROM
	geometries;

----points
SELECT
	ST_AsText (geom)
FROM
	geometries
WHERE
	name = 'Point';

SELECT
	ST_X (geom),
	ST_Y (geom)
FROM
	geometries
WHERE
	name = 'Point';

SELECT
	name,
	ST_AsText (geom)
FROM
	nyc_subway_stations
LIMIT
	1;