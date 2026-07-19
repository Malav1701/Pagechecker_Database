DROP DATABASE IF EXISTS `PageChecker`;
CREATE DATABASE `PageChecker`;
USE `PageChecker`;

SET FOREIGN_KEY_CHECKS=0;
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
  `score` DECIMAL(5,2) NOT NULL,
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
  `score` DECIMAL(5,2) NOT NULL,
  `weight` DECIMAL(5,2) NOT NULL,
  `status` VARCHAR(20) NULL,
  PRIMARY KEY (`metric_score_id`),
  FOREIGN KEY (`category_score_id`) REFERENCES `03_Category_Score`(`category_score_id`),
  FOREIGN KEY (`metric_id`) REFERENCES `09_Metric_Definition`(`metric_id`)
) ENGINE=InnoDB;

CREATE TABLE `05_Raw_Metric` (
  `raw_metric_id` INT AUTO_INCREMENT NOT NULL,
  `metric_score_id` INT NOT NULL,
  `factor_name` VARCHAR(255) NOT NULL,
  `measured_value` DECIMAL(10,2) NOT NULL,
  `unit_id` VARCHAR(10) NOT NULL,
  `threshold_id` INT NULL,
  `weight` DECIMAL(5,2) NULL,
  `calculated_score` DECIMAL(5,2) NULL,
  PRIMARY KEY (`raw_metric_id`),
  FOREIGN KEY (`metric_score_id`) REFERENCES `04_Metric_Score`(`metric_score_id`),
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

CREATE TABLE `08_Category_Definition` (
  `category_id` VARCHAR(10) NOT NULL,
  `category_name` VARCHAR(100) NOT NULL,
  `description` TEXT NULL,
  `default_weight` DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (`category_id`)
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

CREATE TABLE `12_Units` (
  `unit_id` VARCHAR(10) NOT NULL,
  `unit_name` VARCHAR(50) NOT NULL,
  `symbol` VARCHAR(10) NOT NULL,
  `description` TEXT NULL,
  PRIMARY KEY (`unit_id`)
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

SET FOREIGN_KEY_CHECKS=1;