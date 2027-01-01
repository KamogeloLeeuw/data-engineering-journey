# Retail Shop Database

A relational database for a fictional South African retail shop, built in PostgreSQL to practise database design and business analysis with SQL.

## Findings

These results come from generated practice data for 2026, using completed orders only.

### Which products earn the most?

**Answer:** Laptops earned the most, R1 091 999,16, which is 45.7% of revenue.

**Why it matters:** Nearly half the shop's income depends on one product, even though it sold only 84 units.

**What I'd do:** I'd order more laptops now, because the shop sells about 7 a month and the current stock of 15 would last only about 2 months.

### Which month earned the most?

**Answer:** April earned the most (R290 698,03) and December the least (R128 118,79).

**Why it matters:** April sold 12 laptops and 16 smartphones, compared with 3 and 12 in December. These two products explain about R137 000 of the R163 000 gap.

**What I'd do:** I'd check laptop and smartphone stock and sales every month, and promote smartphones so the shop relies less on laptops alone.

## Entity Relationship Diagram

![Entity Relationship Diagram](ERD.png)

## Data model

![Power BI model view](images/model-view.png)

## Database Structure

| Table | Description |
|-------|-------------|
| `categories` | Product categories |
| `products` | Products sold by the shop |
| `customers` | Customers who place orders |
| `employees` | Employees who process orders |
| `orders` | Customer orders |
| `order_items` | Individual products within each order |

## Files

| File | Purpose |
|------|---------|
| `schema.sql` | Creates the tables and foreign keys |
| `generate_data.sql` | Generates a year of practice sales (600 orders) |
| `sample_data.sql` | A small hand-written data set |
| `queries.sql` | Business queries |
| `views.sql` | Reporting views |
| `indexes.sql` | Indexes |

## How to Run

1. Create a PostgreSQL database named `retail_shop`.
2. Run `schema.sql`.
3. Run `generate_data.sql`. To use the small data set, run `sample_data.sql` instead.
4. Run `queries.sql`.
5. Optional: run `views.sql` and `indexes.sql`.

## SQL Used

Joins, aggregates, `GROUP BY`, `HAVING`, subqueries, CTEs, `CASE WHEN`, a window function (`RANK`), views and indexes.

## Tools

PostgreSQL, pgAdmin 4, Git and GitHub