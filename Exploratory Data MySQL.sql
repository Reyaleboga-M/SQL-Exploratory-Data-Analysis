-- Exploratory Data Analysis

Select *
From layoffs_staging2;

-- Looking for the MAX total_laid_off
Select MAX(total_laid_off)
FROM layoffs_staging2;

-- MAX total_laid_off and MAX percentage_laid_off combined
Select MAX(total_laid_off),MAX(percentage_laid_off)
FROM layoffs_staging2;

Select *
FROM layoffs_staging2
WHERE percentage_laid_off= 1 ;

Select *
FROM layoffs_staging2 
WHERE percentage_laid_off =1
ORDER BY funds_raised_millions DESC;

-- USING GROUP BY FOR COMPANY
Select company,SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC ;

-- Looking at the `date` range where companies had layoffs or a few people
Select MIN(`date`),MAX(`date`)
FROM layoffs_staging2 ;

-- Industries that got hit the most or had most layoffs
Select industry,SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC ;

Select *
FROM layoffs_staging2 ;

-- Results of countries where people lost their jobs within 3 years
Select country ,SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC ;

--  A total of employees  that were laid off each YEAR (`date`) and SUM(Total_laid_off)
Select Year (`date`) ,SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR (`date`)
ORDER BY 1 DESC ;

-- Different STAGES of each Company and a SUM(total_laid_off)
Select Stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY Stage
ORDER BY 1 DESC ;

-- We are looking at percentage_laid_off
Select *
From layoffs_staging2 ;

-- Rolling the table using CTE
WITH Rolling_total AS 
(
Select SUBSTRING(`date`,1,7 ) AS `Month` , SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `Month`
ORDER BY 1 ASC
)
Select `Month` , total_off
, SUM(total_off) OVER(ORDER BY `Month`) AS rolling_total
FROM Rolling_total ;

-- COMPANY
WITH Company_Year (company ,years,total_laid_off) AS 
(
Select company ,YEAR(`date`),SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company,YEAR(`date`)
)
Select *, DENSE_Rank() OVER (PARTITION BY years ORDER BY total_laid_off DESC)
FROM company_year
WHERE years IS NOT NULL;

-- RANKING them we add ORDER BY
WITH Company_YEAR(company,years,total_laid_off) AS
(
Select company ,YEAR(`date`),SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company ,YEAR(`date`)
)
Select *,DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS RANKING
FROM Company_Year
WHERE years IS NOT NULL
ORDER BY RANKING ASC ;

-- FILTER BY TOP 5 COMPANIES PER YEAR
WITH company_year(company,years,total_laid_off) AS
(
Select company ,YEAR(`date`),SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company,YEAR(`date`)
),Company_Year_RANK AS
(Select *,
DENSE_RANK () OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS RANKING
FROM Company_Year
WHERE years IS NOT NULL
)
Select *
FROM Company_Year_Rank
WHERE RANKING <=5
;



















