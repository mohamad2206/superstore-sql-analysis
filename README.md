
# Superstore Sales Analysis (SQL)

## Problem Statement
Which regions, sub-categories and discount levels drive profit or loss?

## Tools Used
MySQL 8.0, MySQL Workbench

## Dataset
Sample Superstore dataset (Kaggle), 9,994 orders.

## SQL Concepts Used
GROUP BY, ORDER BY, CASE WHEN, Window Functions (RANK, PARTITION BY), Subqueries

## Key Insights
1. West has the highest profit (108,418, margin 14.9%); Central has the lowest margin (7.9%).
2. Tables (-17,725), Bookcases (-3,473) and Supplies (-1,189) are loss-making sub-categories.
3. Orders with discount up to 20% earn +100,785 profit; orders above 20% discount lose -135,376.
4. Above 40% discount alone loses -99,559 across 933 orders.
5. Top profit states: California (76,381), New York (74,039), Washington (33,403).

## Recommendation
Cap discounts at 20% and review pricing for Tables and Bookcases.

## Files
- `superstore_analysis.sql`: table creation and 5 analysis queries
