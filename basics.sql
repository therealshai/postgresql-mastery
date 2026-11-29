CREATE TABLE IF NOT EXISTS cities (
  name VARCHAR(50),
  country VARCHAR(50),
  population INTEGER,
  area INTEGER
);

INSERT INTO cities (name , country, population, area)
VALUES ('Tokyo','Japan',38505000,8223),
('Delhi','India',28125000,2240),
('Shanghai','China',221250000,4015),
('Sao Paulo','Brazil',20935000,3043);

SELECT * FROM cities;

SELECT name,  population /area as density FROM cities;

SELECT CONCAT(name, ' , ', country) as city_country from cities;

-- filtering records 
SELECT name, area from cities WHERE area > 4000;

SELECT name , area from cities WHERE area <> 8223;

SELECT * from cities WHERE name IN ('Delhi','Tokyo');

SELECT * from cities WHERE name NOT IN ('Delhi','Tokyo');

-- update records 

UPDATE cities
SET population = 39505000 
WHERE name ='Tokyo';

SELECT * FROM cities;

DELETE FROM cities WHERE name ='Tokyo';

INSERT INTO cities (name , country, population, area)
VALUES ('Tokyo','Japan',38505000,8223);

SELECT * FROM cities;