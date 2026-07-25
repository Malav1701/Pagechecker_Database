DROP DATABASE IF EXISTS `PageChecker`;
CREATE DATABASE `PageChecker`;
USE `PageChecker`;

SET FOREIGN_KEY_CHECKS = 0;

-- Level 1 = Category (Performance, Accessibility, Best Practices, SEO)
-- Level 2 = Metric / Sub-factor (LCP, TBT, CLS, Color Contrast, etc.)
-- Level 3 = Factor / Raw measurement (Time to First Byte, Missing Alt Text, etc.)

CREATE TABLE `08_Category_Definition` (
  `category_id` VARCHAR(10) NOT NULL,
  `category_name` VARCHAR(100) NOT NULL,
  `description` TEXT NULL,
  `default_weight` DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB;

CREATE TABLE `12_Units` (
  `unit_id` VARCHAR(10) NOT NULL,
  `unit_name` VARCHAR(50) NOT NULL,
  `symbol` VARCHAR(10) NOT NULL,
  `description` TEXT NULL,
  PRIMARY KEY (`unit_id`)
) ENGINE=InnoDB;

CREATE TABLE `09_Metric_Definition` (
  `metric_id` INT AUTO_INCREMENT NOT NULL,
  `category_id` VARCHAR(10) NOT NULL,
  `metric_name` VARCHAR(150) NOT NULL,
  `unit_id` VARCHAR(10) NOT NULL,
  `description` TEXT NULL,
  `default_weight` DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (`metric_id`),
  FOREIGN KEY (`category_id`) REFERENCES `08_Category_Definition`(`category_id`),
  FOREIGN KEY (`unit_id`) REFERENCES `12_Units`(`unit_id`)
) ENGINE=InnoDB;

CREATE TABLE `10_Factor_Definition` (
  `factor_id` INT AUTO_INCREMENT NOT NULL,
  `metric_id` INT NOT NULL,
  `factor_name` VARCHAR(255) NOT NULL,
  `unit_id` VARCHAR(10) NOT NULL,
  `formula_type` VARCHAR(50) NOT NULL,
  `threshold_value` DECIMAL(10,2) NULL,
  `good_range` VARCHAR(100) NULL,
  `description` TEXT NULL,
  PRIMARY KEY (`factor_id`),
  FOREIGN KEY (`metric_id`) REFERENCES `09_Metric_Definition`(`metric_id`),
  FOREIGN KEY (`unit_id`) REFERENCES `12_Units`(`unit_id`)
) ENGINE=InnoDB;

CREATE TABLE `10_Scoring_Rules` (
  `rule_id` INT AUTO_INCREMENT NOT NULL,
  `metric_id` INT NOT NULL,
  `formula_type` VARCHAR(50) NOT NULL,
  `min_value` DECIMAL(10,2) NULL,
  `max_value` DECIMAL(10,2) NULL,
  `good_score` DECIMAL(5,2) NULL,
  `poor_score` DECIMAL(5,2) NULL,
  `weight` DECIMAL(5,2) NULL,
  PRIMARY KEY (`rule_id`),
  FOREIGN KEY (`metric_id`) REFERENCES `09_Metric_Definition`(`metric_id`)
) ENGINE=InnoDB;

CREATE TABLE `11_Thresholds` (
  `threshold_id` INT AUTO_INCREMENT NOT NULL,
  `metric_id` INT NOT NULL,
  `good_min` DECIMAL(10,2) NULL,
  `good_max` DECIMAL(10,2) NULL,
  `average_min` DECIMAL(10,2) NULL,
  `average_max` DECIMAL(10,2) NULL,
  `poor_min` DECIMAL(10,2) NULL,
  `poor_max` DECIMAL(10,2) NULL,
  PRIMARY KEY (`threshold_id`),
  FOREIGN KEY (`metric_id`) REFERENCES `09_Metric_Definition`(`metric_id`)
) ENGINE=InnoDB;

CREATE TABLE `13_Device_Type` (
  `device_id` VARCHAR(10) NOT NULL,
  `device_name` VARCHAR(50) NOT NULL,
  `description` TEXT NULL,
  PRIMARY KEY (`device_id`)
) ENGINE=InnoDB;

CREATE TABLE `14_Audit_Status` (
  `status_id` VARCHAR(10) NOT NULL,
  `status_name` VARCHAR(50) NOT NULL,
  `description` TEXT NULL,
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB;

CREATE TABLE `01_Website` (
  `website_id` INT AUTO_INCREMENT NOT NULL,
  `url` VARCHAR(500) NOT NULL,
  `domain` VARCHAR(255) NOT NULL,
  `protocol` VARCHAR(10) NOT NULL,
  `created_at` DATETIME NOT NULL,
  `updated_at` DATETIME NULL,
  PRIMARY KEY (`website_id`)
) ENGINE=InnoDB;

CREATE TABLE `02_Audit_Report` (
  `report_id` INT AUTO_INCREMENT NOT NULL,
  `website_id` INT NOT NULL,
  `device_id` VARCHAR(10) NOT NULL,
  `audit_date` DATETIME NOT NULL,
  `lighthouse_version` VARCHAR(20) NULL,
  `overall_score` DECIMAL(5,2) NULL,
  `performance_score` DECIMAL(5,2) NULL,
  `accessibility_score` DECIMAL(5,2) NULL,
  `best_practice_score` DECIMAL(5,2) NULL,
  `seo_score` DECIMAL(5,2) NULL,
  `audit_status` VARCHAR(10) NOT NULL,
  PRIMARY KEY (`report_id`),
  FOREIGN KEY (`website_id`) REFERENCES `01_Website`(`website_id`),
  FOREIGN KEY (`device_id`) REFERENCES `13_Device_Type`(`device_id`),
  FOREIGN KEY (`audit_status`) REFERENCES `14_Audit_Status`(`status_id`)
) ENGINE=InnoDB;

CREATE TABLE `03_Category_Score` (
  `category_score_id` INT AUTO_INCREMENT NOT NULL,
  `report_id` INT NOT NULL,
  `category_id` VARCHAR(10) NOT NULL,
  `score` DECIMAL(5,2) NOT NULL DEFAULT 0.00,
  `weight` DECIMAL(5,2) NOT NULL,
  `status` VARCHAR(20) NULL,
  PRIMARY KEY (`category_score_id`),
  FOREIGN KEY (`report_id`) REFERENCES `02_Audit_Report`(`report_id`),
  FOREIGN KEY (`category_id`) REFERENCES `08_Category_Definition`(`category_id`)
) ENGINE=InnoDB;

CREATE TABLE `04_Metric_Score` (
  `metric_score_id` INT AUTO_INCREMENT NOT NULL,
  `category_score_id` INT NOT NULL,
  `metric_id` INT NOT NULL,
  `score` DECIMAL(5,2) NOT NULL DEFAULT 0.00,
  `weight` DECIMAL(5,2) NOT NULL,
  `status` VARCHAR(20) NULL,
  PRIMARY KEY (`metric_score_id`),
  FOREIGN KEY (`category_score_id`) REFERENCES `03_Category_Score`(`category_score_id`),
  FOREIGN KEY (`metric_id`) REFERENCES `09_Metric_Definition`(`metric_id`)
) ENGINE=InnoDB;

CREATE TABLE `05_Raw_Metric` (
  `raw_metric_id` INT AUTO_INCREMENT NOT NULL,
  `metric_score_id` INT NOT NULL,
  `factor_id` INT NULL,
  `factor_name` VARCHAR(255) NOT NULL,
  `measured_value` DECIMAL(10,2) NOT NULL,
  `unit_id` VARCHAR(10) NOT NULL,
  `threshold_id` INT NULL,
  `weight` DECIMAL(5,2) NULL,
  `calculated_score` DECIMAL(5,2) NULL,
  PRIMARY KEY (`raw_metric_id`),
  FOREIGN KEY (`metric_score_id`) REFERENCES `04_Metric_Score`(`metric_score_id`),
  FOREIGN KEY (`factor_id`) REFERENCES `10_Factor_Definition`(`factor_id`),
  FOREIGN KEY (`unit_id`) REFERENCES `12_Units`(`unit_id`),
  FOREIGN KEY (`threshold_id`) REFERENCES `11_Thresholds`(`threshold_id`)
) ENGINE=InnoDB;

CREATE TABLE `06_Recommendation` (
  `recommendation_id` INT AUTO_INCREMENT NOT NULL,
  `report_id` INT NOT NULL,
  `audit_ref` VARCHAR(100) NULL,
  `title` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `impact` VARCHAR(20) NULL,
  `priority` INT NULL,
  `status` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`recommendation_id`),
  FOREIGN KEY (`report_id`) REFERENCES `02_Audit_Report`(`report_id`)
) ENGINE=InnoDB;

CREATE TABLE `07_Recommendation_History` (
  `history_id` INT AUTO_INCREMENT NOT NULL,
  `recommendation_id` INT NOT NULL,
  `old_status` VARCHAR(20) NULL,
  `new_status` VARCHAR(20) NOT NULL,
  `changed_by` VARCHAR(100) NULL,
  `changed_at` DATETIME NOT NULL,
  PRIMARY KEY (`history_id`),
  FOREIGN KEY (`recommendation_id`) REFERENCES `06_Recommendation`(`recommendation_id`)
) ENGINE=InnoDB;

CREATE TABLE `15_Audit_Log` (
  `log_id` INT AUTO_INCREMENT NOT NULL,
  `report_id` INT NOT NULL,
  `request_time` DATETIME NOT NULL,
  `response_time` DATETIME NULL,
  `api_status` VARCHAR(20) NOT NULL,
  `execution_time` INT NULL,
  `error_message` TEXT NULL,
  PRIMARY KEY (`log_id`),
  FOREIGN KEY (`report_id`) REFERENCES `02_Audit_Report`(`report_id`)
) ENGINE=InnoDB;

DELIMITER $$
DROP PROCEDURE IF EXISTS `sp_calculate_audit_scores`$$
CREATE PROCEDURE `sp_calculate_audit_scores`(IN p_report_id INT)
BEGIN
  DECLARE v_metric_score_id INT;
  DECLARE v_metric_score DECIMAL(10,2);
  DECLARE v_metric_weight_total DECIMAL(10,2);
  DECLARE v_category_score_id INT;
  DECLARE v_category_score DECIMAL(10,2);
  DECLARE v_category_weight_total DECIMAL(10,2);
  DECLARE v_done INT DEFAULT FALSE;

  DECLARE metric_cursor CURSOR FOR
    SELECT ms.metric_score_id
    FROM `04_Metric_Score` ms
    JOIN `03_Category_Score` cs ON cs.category_score_id = ms.category_score_id
    WHERE cs.report_id = p_report_id;

  DECLARE category_cursor CURSOR FOR
    SELECT cs.category_score_id
    FROM `03_Category_Score` cs
    WHERE cs.report_id = p_report_id;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = TRUE;

  SET v_done = FALSE;
  OPEN metric_cursor;
  metric_loop: LOOP
    FETCH metric_cursor INTO v_metric_score_id;
    IF v_done THEN
      LEAVE metric_loop;
    END IF;

    SELECT COALESCE(SUM(rm.calculated_score * rm.weight), 0), COALESCE(SUM(rm.weight), 0)
    INTO v_metric_score, v_metric_weight_total
    FROM `05_Raw_Metric` rm
    WHERE rm.metric_score_id = v_metric_score_id;

    IF COALESCE(v_metric_weight_total, 0) = 0 THEN
      SET v_metric_score = 0.00;
    ELSE
      SET v_metric_score = ROUND(v_metric_score / v_metric_weight_total, 2);
    END IF;

    UPDATE `04_Metric_Score`
    SET `score` = v_metric_score
    WHERE `metric_score_id` = v_metric_score_id;
  END LOOP;
  CLOSE metric_cursor;

  SET v_done = FALSE;
  OPEN category_cursor;
  category_loop: LOOP
    FETCH category_cursor INTO v_category_score_id;
    IF v_done THEN
      LEAVE category_loop;
    END IF;

    SELECT COALESCE(SUM(ms.score * ms.weight), 0), COALESCE(SUM(ms.weight), 0)
    INTO v_category_score, v_category_weight_total
    FROM `04_Metric_Score` ms
    WHERE ms.category_score_id = v_category_score_id;

    IF COALESCE(v_category_weight_total, 0) = 0 THEN
      SET v_category_score = 0.00;
    ELSE
      SET v_category_score = ROUND(v_category_score / v_category_weight_total, 2);
    END IF;

    UPDATE `03_Category_Score`
    SET `score` = v_category_score
    WHERE `category_score_id` = v_category_score_id;
  END LOOP;
  CLOSE category_cursor;

  UPDATE `02_Audit_Report`
  SET `performance_score` = (
    SELECT ROUND(COALESCE(SUM(cs.score * cs.weight), 0) / NULLIF(SUM(cs.weight), 0), 2)
    FROM `03_Category_Score` cs
    WHERE cs.report_id = p_report_id AND cs.category_id = 'CAT001'
  ),
      `accessibility_score` = (
    SELECT ROUND(COALESCE(SUM(cs.score * cs.weight), 0) / NULLIF(SUM(cs.weight), 0), 2)
    FROM `03_Category_Score` cs
    WHERE cs.report_id = p_report_id AND cs.category_id = 'CAT002'
  ),
      `best_practice_score` = (
    SELECT ROUND(COALESCE(SUM(cs.score * cs.weight), 0) / NULLIF(SUM(cs.weight), 0), 2)
    FROM `03_Category_Score` cs
    WHERE cs.report_id = p_report_id AND cs.category_id = 'CAT003'
  ),
      `seo_score` = (
    SELECT ROUND(COALESCE(SUM(cs.score * cs.weight), 0) / NULLIF(SUM(cs.weight), 0), 2)
    FROM `03_Category_Score` cs
    WHERE cs.report_id = p_report_id AND cs.category_id = 'CAT004'
  ),
      `overall_score` = (
    SELECT ROUND(COALESCE(SUM(cs.score * cs.weight), 0) / NULLIF(SUM(cs.weight), 0), 2)
    FROM `03_Category_Score` cs
    WHERE cs.report_id = p_report_id
  )
  WHERE `report_id` = p_report_id;
END$$
DELIMITER ;

CREATE OR REPLACE VIEW `vw_audit_score_rollup` AS
SELECT
  w.website_id,
  w.url,
  r.report_id,
  r.audit_date,
  cd.category_id,
  cd.category_name,
  md.metric_id,
  md.metric_name,
  fd.factor_id,
  fd.factor_name,
  rm.measured_value,
  rm.calculated_score AS level3_score,
  ms.score AS level2_score,
  cs.score AS level1_score,
  r.overall_score
FROM `02_Audit_Report` r
JOIN `01_Website` w ON w.website_id = r.website_id
JOIN `03_Category_Score` cs ON cs.report_id = r.report_id
JOIN `08_Category_Definition` cd ON cd.category_id = cs.category_id
JOIN `04_Metric_Score` ms ON ms.category_score_id = cs.category_score_id
JOIN `09_Metric_Definition` md ON md.metric_id = ms.metric_id
LEFT JOIN `05_Raw_Metric` rm ON rm.metric_score_id = ms.metric_score_id
LEFT JOIN `10_Factor_Definition` fd ON fd.factor_id = rm.factor_id;

SET FOREIGN_KEY_CHECKS = 1;