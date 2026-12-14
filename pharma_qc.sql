-- Query 1: Overall Fail Rate
SELECT 
  COUNT(*) AS total_batches,
  SUM(CASE WHEN result = 'Pass' THEN 1 ELSE 0 END) AS passed,
  SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) AS failed,
  ROUND(SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS fail_rate_pct
FROM qc_batches;

-- Query 2: Fail Rate by Machine
SELECT 
  machine,
  COUNT(*) AS total,
  SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) AS fails,
  ROUND(SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS fail_rate_pct
FROM qc_batches
GROUP BY machine
ORDER BY fail_rate_pct DESC;

-- Query 3: Fail Rate by Product
SELECT 
  product,
  COUNT(*) AS total,
  SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) AS fails,
  ROUND(SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS fail_rate_pct
FROM qc_batches
GROUP BY product
ORDER BY fail_rate_pct DESC;

-- Query 4: Fail Reasons
SELECT 
  fail_reason,
  COUNT(*) AS fail_count,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM qc_batches WHERE result = 'Fail'), 2) AS pct_of_fails
FROM qc_batches
WHERE result = 'Fail'
GROUP BY fail_reason
ORDER BY fail_count DESC;

-- Query 5: Fail Rate by Month
SELECT 
  DATE_FORMAT(test_date, '%Y-%m') AS month,
  COUNT(*) AS total,
  SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) AS fails,
  ROUND(SUM(CASE WHEN result = 'Fail' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS fail_rate_pct
FROM qc_batches
GROUP BY month
ORDER BY month;

-- Query 6: Machine + Fail Reason Combo
SELECT 
  machine,
  fail_reason,
  COUNT(*) AS fail_count
FROM qc_batches
WHERE result = 'Fail'
GROUP BY machine, fail_reason
ORDER BY fail_count DESC
LIMIT 5;
