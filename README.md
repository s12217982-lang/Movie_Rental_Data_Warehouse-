# Movie Rental Data Warehouse

## 1. Project Overview

This project focuses on designing and implementing a Data Warehouse for the Sakila Movie Rental Database to support business intelligence, analytical reporting, and decision-making.

## 2. Business Objectives

- Identify the most rented movies.
- Identify the movies generating the highest revenue.
- Analyze popular movie categories.
- Compare rental activity between stores.
- Compare revenue between stores.
- Identify the most active customers.
- Identify the highest-spending customers.
- Analyze monthly rental trends.
- Analyze monthly revenue trends.
- Evaluate staff activity.
- Analyze late movie returns.
- Analyze average rental duration by category.

## 3. Dimensional Model

The Data Warehouse uses a Galaxy Schema (Fact Constellation Schema) consisting of two fact tables, six dimension tables, and one bridge table.

### Fact Tables

- fact_rental
- fact_payment

### Dimension Tables

- dim_customer
- dim_film
- dim_store
- dim_staff
- dim_category
- dim_date

### Bridge Table

- bridge_film_category

## 4. ETL Process

The ETL process consists of three main stages:

- **Extract:** Retrieve data from the Sakila OLTP database.
- **Transform:** Clean, merge, calculate, and prepare data for analytical processing.
- **Load:** Insert the transformed data into the Data Warehouse.

## 5. Tools and Technologies

- Python
- MySQL
- Pandas
- NumPy
- SQLAlchemy
- Matplotlib
- Jupyter Notebook
- Visual Studio Code
- DBeaver

## 6. Data Visualization

The project uses SQL queries and Matplotlib charts to analyze the twelve business objectives and present meaningful business insights.

## 7. Data Quality

Data quality checks include:

- Record count validation.
- Duplicate detection.
- Missing value analysis.
- Revenue reconciliation.
- Referential integrity validation.
- Negative value detection.
- Late return calculation validation.

## 8. Project Results

| Metric | Value |
|---|---:|
| Fact Tables | 2 |
| Dimension Tables | 6 |
| Bridge Tables | 1 |
| Customers | 599 |
| Movies | 1,000 |
| Rentals | 16,044 |
| Payments | 16,044 |
| Total Revenue | 67,406.56 |
| Total Data Warehouse Records | 34,974 |
| Business Objectives | 12 |

## 9. Database Diagram

![Data Warehouse Diagram](movie_rental_dw.png)

## 10. Conclusion

The project transforms operational movie rental data into a dimensional Data Warehouse that supports business analysis, reporting, and decision-making.

The implemented model represents a current snapshot of the source data. Historical dimension tracking and automated incremental ETL are potential future improvements.

## 11. Setup and Execution

Requirements: MySQL 8.0 (the supplied Sakila dump was exported from MySQL 8.0.40), Python, and a Jupyter-compatible notebook environment such as VS Code. Run the notebooks from the project directory.

1. Install Python dependencies: `python -m pip install -r requirements.txt`.
2. Copy `config.example.py` to `config.py` and set `DB_PASSWORD` to your local MySQL root password. Keep `config.py` private. The notebooks use `localhost`, port 3306, and user `root`; adjust the connection settings locally if necessary. Passwords containing URL-reserved characters may require URL encoding in the SQLAlchemy connection URLs.
3. In MySQL, create a fresh source database with `CREATE DATABASE IF NOT EXISTS sakila;` and select it with `USE sakila;`. Import `fileDB.sql` into that database. **Warning:** the dump contains DROP TABLE statements; do not import it into an existing database with data you need to preserve. If Sakila is already installed with the required sample data, skip the import.
4. Run `01_Import_Data.ipynb` to explore the source data.
5. Run `03_Create_DW.sql` to create the warehouse schema. On a fresh warehouse, run `05_Data_Quality_Fix.sql` once to add the unique constraints before loading. Do not rerun the constraint script if those constraints already exist.
6. Run all cells of `05_ETL.ipynb` in order to populate the warehouse.
7. Run `06_Visualization.ipynb` to generate the charts.
8. Run `07_Data_Quality.ipynb` to validate the warehouse and regenerate `08_Data_Quality_Results.csv`.

The ETL skips tables that already contain rows; it is not an incremental update or a partial-load recovery mechanism. Use a fresh warehouse for a complete reproducible load. The saved notebook outputs and CSV show the results of the existing project run.

The final report is available in [09_Final_Report_Updated.pdf](09_Final_Report_Updated.pdf).
