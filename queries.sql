-- Useful queries for the frontend/backend team

-- 1. Get the full roll-up for a website and report
SELECT
  w.website_id,
  w.url,
  r.report_id,
  r.audit_date,
  r.overall_score,
  r.performance_score,
  r.accessibility_score,
  r.best_practice_score,
  r.seo_score,
  cd.category_name,
  md.metric_name,
  fd.factor_name,
  rm.measured_value,
  rm.calculated_score
FROM `02_Audit_Report` r
JOIN `01_Website` w ON w.website_id = r.website_id
LEFT JOIN `03_Category_Score` cs ON cs.report_id = r.report_id
LEFT JOIN `08_Category_Definition` cd ON cd.category_id = cs.category_id
LEFT JOIN `04_Metric_Score` ms ON ms.category_score_id = cs.category_score_id
LEFT JOIN `09_Metric_Definition` md ON md.metric_id = ms.metric_id
LEFT JOIN `05_Raw_Metric` rm ON rm.metric_score_id = ms.metric_score_id
LEFT JOIN `10_Factor_Definition` fd ON fd.factor_id = rm.factor_id
WHERE w.website_id = 1
ORDER BY cd.category_name, md.metric_name, fd.factor_name;

-- 2. Get the overall score for a website from the latest report
SELECT
  w.website_id,
  w.url,
  r.report_id,
  r.overall_score,
  r.performance_score,
  r.accessibility_score,
  r.best_practice_score,
  r.seo_score
FROM `02_Audit_Report` r
JOIN `01_Website` w ON w.website_id = r.website_id
WHERE w.website_id = 1
ORDER BY r.audit_date DESC
LIMIT 1;

-- 3. Calculate scores for a report from the raw metrics
-- This is the step that rolls up Level 3 raw values into Level 2, Level 1, and overall report scores.
CALL `sp_calculate_audit_scores`(1);
