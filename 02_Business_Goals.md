# Business Goals

## Movie Rental Data Warehouse

The main goal of this project is to transform the Sakila operational database into a dimensional data warehouse that supports analytical reporting and business decision-making.

## Business Questions

| Business Question | Fact Table | Measure | Dimension | Business Importance |
|---|---|---|---|---|
| Which films are rented most frequently? | Fact_Rental | Rental Count | Film | Identify popular films. |
| Which films generate the highest revenue? | Fact_Payment | Payment Amount | Film | Identify high-revenue films. |
| Which categories are most popular? | Fact_Rental | Rental Count | Category | Understand customer preferences. |
| Which store has the most rentals? | Fact_Rental | Rental Count | Store | Compare store activity. |
| Which store generates the highest revenue? | Fact_Payment | Payment Amount | Store | Evaluate financial performance by rental store. |
| Which customers rent the most films? | Fact_Rental | Rental Count | Customer | Identify active customers. |
| Which customers spend the most money? | Fact_Payment | Payment Amount | Customer | Identify high-value customers. |
| How does rental activity change over time? | Fact_Rental | Rental Count | Date | Identify rental trends. |
| How does monthly revenue change? | Fact_Payment | Payment Amount | Date | Monitor revenue trends. |
| Which staff members process the most rentals? | Fact_Rental | Rental Count | Staff | Evaluate staff activity. |
| Which films are returned late most often? | Fact_Rental | Late Return Flag | Film | Identify late-return patterns. |
| What is the average rental duration by category? | Fact_Rental | Actual Duration | Category | Understand rental behavior. |

## Selected Business Processes

1. Movie Rental Transactions
2. Payment Transactions

## Selected Fact Tables

- Fact_Rental: One row per rental transaction.
- Fact_Payment: One row per payment transaction.

## Source Data Profile

- Customers: 599
- Films: 1,000
- Inventory records: 4,581
- Rental transactions: 16,044
- Payment transactions: 16,044
- Total payment amount: 67,406.56
- Rentals without recorded return dates: 183
- Stores: 2
- Staff members: 2
- Film categories: 16

These values will be used as a reference during data quality validation.