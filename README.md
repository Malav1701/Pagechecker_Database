# PageChecker — Database

Hello everyone! Today I'd like to share one of the projects I'm currently working on, called **PageChecker**.

The goal of this project is to analyze any website and generate performance scores similar to **Google PageSpeed Insights**. Before starting the frontend and backend development, I wanted to build a strong foundation by designing the complete scoring system and database.

This repo is that foundation — the **MySQL database design** for PageChecker.

\---

## What's in this repo

* **`PageChecker_Full.sql`** — the full database schema with tables, relationships, stored procedures, and score roll-up view
* **`seed_data.sql`** — sample reference data and example audit records
* **`queries.sql`** — example queries for viewing scores and running the calculation procedure
* **`PageChecker_Database_Schema.xlsx`** — schema reference and table relationship details
* **`PageChecker_informations.xlsx`** — scoring reference and examples

## What's going on here

PageChecker audits a website and scores it across four categories — **Performance, Accessibility, Best Practices, and SEO** — the same way Lighthouse/PageSpeed does. Each audit breaks down into categories → sub-factor metrics → raw measurements, and every score rolls back up into a single overall score, with recommendations generated along the way.

The database is designed to store that entire hierarchy — websites, audit runs, category/metric scores, raw metrics, and recommendations — in a normalized structure, with the scoring rules and thresholds kept as configurable lookup tables rather than hard-coded. It supports a three-level structure of Level 1 categories, Level 2 metrics, and Level 3 raw factors/measurements. When Level 3 data is inserted, the stored procedure `sp_calculate_audit_scores` can roll those values up to metric, category, and report-level scores, including the overall score.

So yes, if your backend sends Level 3 data into the database and then runs the score calculation process, the database can return the overall score.

\---

*Feedback and suggestions welcome!*

