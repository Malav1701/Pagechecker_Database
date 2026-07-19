# PageChecker — Database

Hello everyone! Today I'd like to share one of the projects I'm currently working on, called **PageChecker**.

The goal of this project is to analyze any website and generate performance scores similar to **Google PageSpeed Insights**. Before starting the frontend and backend development, I wanted to build a strong foundation by designing the complete scoring system and database.

This repo is that foundation — the **MySQL database design** for PageChecker.

\---

## What's in this repo

* **`PageChecker\_Full.sql`** — the full schema (all tables, keys, relationships)
* **`intro\_pageChecker.mp4`** — this is the introduction vedio
* **`PageChecker\_ER\_Diagram.png`** — visual ER diagram of the database
* **`PageChecker\_Database\_Schema.xlsx`** — data dictionary and table relationships
* **`PageChecker\_informations.xlsx`** — scoring formulas and worked examples

## What's going on here

PageChecker audits a website and scores it across four categories — **Performance, Accessibility, Best Practices, and SEO** — the same way Lighthouse/PageSpeed does. Each audit breaks down into categories → sub-factor metrics → raw measurements, and every score rolls back up into a single overall score, with recommendations generated along the way.

The database is designed to store that entire hierarchy — websites, audit runs, category/metric scores, raw metrics, and recommendations — in a normalized structure, with the scoring rules and thresholds kept as configurable lookup tables rather than hard-coded.

\---

*Feedback and suggestions welcome!*

