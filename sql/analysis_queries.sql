-- KPI summary
SELECT SUM(employees) AS employees_total,
       SUM(leavers) AS leavers_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data;

-- Performance by department
SELECT department, SUM(employees) AS employees_total,
       SUM(leavers) AS leavers_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data GROUP BY department ORDER BY average_rate_pct DESC;

-- Monthly trend
SELECT month, SUM(employees) AS employees_total, SUM(leavers) AS leavers_total
FROM data GROUP BY month ORDER BY month;
