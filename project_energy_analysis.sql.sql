create database energydb;
use energydb;
select * from consum_3;
select * from country_3;
select * from gdp_3;
select * from emission_3;
select * from population_3;
select * from production_3;
-- the top 5 countries by GDP in the most recent year?
SELECT country, value
FROM gdp_3
WHERE year = (SELECT MAX(year) FROM gdp_3)
ORDER BY value DESC
limit 5;

-- What is the total emission per country for the most recent year available?
SELECT country, SUM(emission) AS total_emission
FROM emission_3
WHERE year = (SELECT MAX(year) FROM emission_3)
GROUP BY country
ORDER BY total_emission DESC;

-- Which energy types contribute most to emissions across all countries?
SELECT energy type, SUM(emission) AS total_emission
FROM emission_3
GROUP BY energy type
ORDER BY total_emission DESC;

SELECT `energy type`, SUM(emission) AS total_emission
FROM emission_3
WHERE year = (SELECT MAX(year) FROM emission_3)
GROUP BY `energy type`
ORDER BY total_emission DESC;

-- How have global emissions changed year over year?
SELECT year,SUM(emission) AS total_global_emission
FROM emission_3
GROUP BY year
ORDER BY year;

-- What is the trend in GDP for each country over the given years?
SELECT Country,year,Value AS gdp
FROM gdp_3
ORDER BY Country, year;

-- How has population growth affected total emissions in each country?

-- Has energy consumption increased or decreased over the years for major economies?

