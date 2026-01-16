use covidvaccines;

select *
from vaccinedata
where continent is not null
;

-- pop density
select location , avg(population_density) as pop_density
from vaccinedata
where continent is not null
group by location
order by location
;
--overall data
select continent , location , date,new_tests,total_tests,people_fully_vaccinated,people_vaccinated,median_age,hospital_beds_per_thousand,life_expectancy
from vaccinedata
where continent is not null
order by location
;

-- median age by country
select location, avg(cast(median_age as bigint)) as median_age,avg(cast(people_fully_vaccinated as bigint)) as fully_vaccinated
from vaccinedata
where continent is not null
group by location
;


-- median age vs stringency percentage

select location,date , new_tests , stringency_index as strictnessOfGovt
from vaccinedata
where continent is not null
order by strictnessOfGovt
;


-- gdp per capita

select location, avg(gdp_per_capita) as perCapita_income
from vaccinedata
group by location
order by location
;


select location, avg(hospital_beds_per_thousand)as hospitalbedsPER1k , avg(life_expectancy) as life_expectancy
from vaccinedata
where continent is not null
group by location
;


select location , avg(new_tests) as new_tests ,avg( stringency_index )as strictnessOfGovt
from vaccinedata
where continent is not null
group by location
;