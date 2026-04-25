drop table if exists largest_companies;

create table largest_companies
(
rank int,
name varchar(100), 
industry varchar(100), 
revenue_usd_millions float, 
revenue_growth float,
employees bigint, 
city varchar(100), 
state varchar(100)
);

--SELECT ALL TABELS
select * from largest_companies;

--SELECT TOP 10 COMPANIES BASED ON REVENUE
SELECT name, revenue_usd_millions
FROM largest_companies
ORDER BY revenue_usd_millions DESC
LIMIT 10;

--Bottom 10 Companies by Revenue
SELECT name, revenue_usd_millions
FROM largest_companies
ORDER BY revenue_usd_millions ASC
LIMIT 10;

--Fastest Growing Companies
SELECT name, revenue_growth
FROM largest_companies
ORDER BY revenue_growth DESC
LIMIT 10;

--Number of Companies per Industry
SELECT industry,COUNT(*) as total_companies
FROM largest_companies
group by industry
order by total_companies DESC;

--Average Revenue by Industry
SELECT industry, AVG(revenue_usd_millions) AS avg_revenue
FROM largest_companies
GROUP BY industry
ORDER BY avg_revenue DESC;

--Top Companies by Employees
SELECT name, employees
FROM largest_companies
ORDER BY employees DESC
LIMIT 10;

--Total Revenue of All Companies
SELECT SUM(revenue_usd_millions) AS total_revenue
FROM largest_companies;

--Average Revenue Growth
SELECT AVG(revenue_growth) AS avg_growth
FROM largest_companies;

--Cities with Most Companies
SELECT city, COUNT(*) AS total_companies
FROM largest_companies
GROUP BY city
ORDER BY total_companies DESC
LIMIT 10;

--State-wise Company Distribution
SELECT state, COUNT(*) AS total_companies
FROM largest_companies
GROUP BY state
ORDER BY total_companies DESC;

--Companies with Above Average Revenue
SELECT name, revenue_usd_millions
FROM largest_companies
WHERE revenue_usd_millions > (
    SELECT AVG(revenue_usd_millions) FROM largest_companies
);

--Revenue vs Employees Efficiency
SELECT name,
       revenue_usd_millions,
       employees,
       (revenue_usd_millions / employees) AS revenue_per_employee
FROM largest_companies
ORDER BY revenue_per_employee DESC;

--Industry with Highest Total Revenue
SELECT industry, SUM(revenue_usd_millions) AS total_revenue
FROM largest_companies
GROUP BY industry
ORDER BY total_revenue DESC
LIMIT 1;

--Top 3 Companies in Each Industry
SELECT *
FROM (
    SELECT name, industry, revenue_usd_millions,
           row_number() OVER (PARTITION BY industry ORDER BY revenue_usd_millions DESC) AS rank_in_industry
    FROM largest_companies
) 
WHERE rank_in_industry <= 3;

--Companies with High Growth & High Revenue
SELECT name, revenue_usd_millions, revenue_growth
FROM largest_companies
WHERE revenue_usd_millions > 500000
  AND revenue_growth > 10
ORDER BY revenue_growth DESC;