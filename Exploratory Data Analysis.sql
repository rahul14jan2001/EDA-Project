-- Exploratory Data Analysis

use world_layoffs;
select * from datacleaning2;

-- Analyzing Max
 select Max(total_laid_off) as `1`, Max(percentage_laid_off) as `2` from datacleaning2;
 
select * from datacleaning2;

-- Company layoff Summaries
select company, SUM(total_laid_off) as SUM from datacleaning2 group by company order by 2 desc;

-- Date range Analysis
select MIN(`date`) as MIN_DATE, MAX(`date`) as MAX_DATE from datacleaning2;

-- Industry and country trends
select industry, SUM(total_laid_off) as SUM from datacleaning2 group by industry order by 2 desc;

select country, SUM(total_laid_off) as SUM from datacleaning2 group by country order by 2 desc;

-- Yearly and Stage analysis
select year(`date`), SUM(total_laid_off) as SUM from datacleaning2 group by year(`date`) order by 1 desc;
select stage, SUM(total_laid_off) as SUM from datacleaning2 group by stage order by 1 desc;
select stage, SUM(total_laid_off) as SUM from datacleaning2 group by stage order by 2 desc;

-- Monthly Rolling Total
select substring(`date`, 6,2) as `MONTH`, sum(total_laid_off) from datacleaning2 group by `MONTH` order by 1 asc;

-- Rolling Total Visualization
WITH Rolling_Total as
(
	select substring(`date`, 1,7) as `MONTH`, sum(total_laid_off) as tlo from datacleaning2 group by `MONTH` order by 1 asc
)
select `MONTH`, tlo, SUM(tlo) over(order by `MONTH`) as rolling_total from Rolling_Total;

-- Company ranking by year
select company, year(`date`) as  y_c,  SUM(total_laid_off) as SUM from datacleaning2 group by company,  y_c order by 3 desc;

-- Ranking Top companies
WITH Company_Year (company, years, total_laid_off) as 
(
	select company, year(`date`) as  y_c,  SUM(total_laid_off) as SUM from datacleaning2 group by company,  y_c
),
Company_year_rank as 
(
select *, dense_rank() over (partition by years order by total_laid_off desc) as `Rank` from Company_Year
)
select * from Company_year_rank where `Rank` <= 5 ;


