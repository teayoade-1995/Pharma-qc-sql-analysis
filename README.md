# Pharma QC Failure Analysis - SQL Project

## Overview
Analyzed 400 pharmaceutical QC batches to find why batches were failing and which machine was causing the most failures.

## Dataset
- Table: qc_batches
- Rows: 400 batches
- Columns: batch_id, product, machine, test_type, result, fail_reason, test_date

## Tools Used
- MySQL Workbench
- SQL (GROUP BY, COUNT, CASE)

## Key Findings
1. Overall fail rate: 6.5% (26 fails out of 400 batches)
2. HPLC-02 is the worst machine: 10.71% fail rate - almost double the others
3. Top fail reason: Impurity high - 42% of all fails (11 out of 26)
4. Smoking gun: HPLC-02 + Impurity high = 9 fails - 1/3 of ALL failures from ONE machine + ONE problem

## Recommendation
Investigate and recalibrate HPLC-02 for Impurity testing first. Fixing this one combination could reduce total failures by ~35%.

## Files in this Repo
- QC_Project.sql - All 6 SQL queries
- screenshots/ - Screenshots of query results

## Author
Aspiring Data Analyst | Pharma QC & Manufacturing Analytics
