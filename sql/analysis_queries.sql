
-- Q1: Top Inventors
SELECT 
    i.name,
    i.country,
    COUNT(DISTINCT r.patent_id) AS total_patents
FROM inventors i
JOIN relationships r ON i.inventor_id = r.inventor_id
GROUP BY i.name, i.country
ORDER BY total_patents DESC
LIMIT 10;


-- Q2: Top Companies
SELECT 
    c.name,
    COUNT(DISTINCT r.patent_id) AS total_patents
FROM companies c
JOIN relationships r ON c.company_id = r.company_id
WHERE c.name IS NOT NULL
GROUP BY c.name
ORDER BY total_patents DESC
LIMIT 10;


-- Q3: Countries Producing the Most Patents
SELECT 
    i.country,
    COUNT(DISTINCT r.patent_id) AS total_patents
FROM inventors i
JOIN relationships r ON i.inventor_id = r.inventor_id
WHERE i.country IS NOT NULL
  AND i.country != 'Unknown'
GROUP BY i.country
ORDER BY total_patents DESC
LIMIT 10;


-- Q4: Trends Over Time
SELECT 
    year,
    COUNT(*) AS total_patents
FROM patents
WHERE year IS NOT NULL
GROUP BY year
ORDER BY year;


-- Q5: JOIN Query: Patents + Inventors + Companies
SELECT 
    p.patent_id,
    p.title,
    p.year,
    i.name AS inventor_name,
    i.country,
    c.name AS company_name
FROM patents p
JOIN relationships r ON p.patent_id = r.patent_id
LEFT JOIN inventors i ON r.inventor_id = i.inventor_id
LEFT JOIN companies c ON r.company_id = c.company_id
LIMIT 50;


-- Q6: CTE Query
WITH inventor_counts AS (
    SELECT 
        i.inventor_id,
        i.name,
        i.country,
        COUNT(DISTINCT r.patent_id) AS total_patents
    FROM inventors i
    JOIN relationships r ON i.inventor_id = r.inventor_id
    GROUP BY i.inventor_id, i.name, i.country
)
SELECT 
    name,
    country,
    total_patents
FROM inventor_counts
WHERE total_patents >= 2
ORDER BY total_patents DESC
LIMIT 20;


-- Q7: Ranking Query Using Window Function
SELECT 
    name,
    country,
    total_patents,
    RANK() OVER (ORDER BY total_patents DESC) AS inventor_rank
FROM (
    SELECT 
        i.name,
        i.country,
        COUNT(DISTINCT r.patent_id) AS total_patents
    FROM inventors i
    JOIN relationships r ON i.inventor_id = r.inventor_id
    GROUP BY i.name, i.country
)
LIMIT 20;
