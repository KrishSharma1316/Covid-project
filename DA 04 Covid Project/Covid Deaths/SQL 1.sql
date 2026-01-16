create database da04_project;
use da04_project;

select *
from covidonlydeaths
where continent is not null
order by 1,4
;
-- avg population by continent
select continent , avg(population) as avg_population
from covidonlydeaths
where continent is not null
group by continent
order by continent
;
-- avg population
select location , avg(population) as avg_population
from covidonlydeaths
where continent is not null
group by location
order by location
;

-- overall data

select location , date , total_cases , new_cases , total_deaths 
from covidonlydeaths
where continent is not null
order by location
;

-- percentage of total deaths cases by population per day

select location , date , total_cases , population,(total_cases/population)*100 as percentpop
from covidonlydeaths
where continent is not null
order by date
;


-- changing the problem in percentpop
select location , date , total_cases , population , round(cast(total_cases as float)/nullif(population,0 )*100,2) as percent_cases
from covidonlydeaths
where continent is not null
order by date
;


-- percentage of total cases by population per location
select location , round(avg(cast(total_cases as float)/nullif(population,0 )*100),2) as percent_cases
from covidonlydeaths
where continent is not null
group by location
order by percent_cases
;

-- percentage of total deaths by population per location
select location , round(avg(cast(total_deaths as float)/nullif(population,0 )*100),2) as percent_deaths
from covidonlydeaths
where continent is not null
group by location
order by percent_deaths
;

-- percentage of new cases vs total cases per loction
select location , round(avg(cast(new_cases as float)/nullif(total_cases,0))*100,2) as rate_of_increase
from covidonlydeaths
group by location
order by rate_of_increase
;

-- percentage of total deaths by total_cases per location
select location , round(avg(cast(total_deaths as float)/nullif(total_cases,0 )*100),2) as death_rate
from covidonlydeaths
where continent is not null
group by location
order by death_rate desc
;

-- continent and population

select continent , location , population
from covidonlydeaths
where continent is not null
;