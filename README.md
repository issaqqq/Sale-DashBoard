# 🍔 Fast Food Sales Pipeline & Dashboard

## 📌 Project Overview
This project is a complete end-to-end data analytics pipeline demonstrating the ETL (Extract, Transform, Load) process. The goal of this project was to take raw, unformatted sales data from a spreadsheet, engineer a structured relational database, and connect it to a Business Intelligence tool to generate interactive, real-time insights.

## 🛠️ Tech Stack
* **Data Cleaning & Preparation:** Microsoft Excel
* **Relational Database:** MySQL & MySQL Workbench
* **Data Visualization:** Power BI
* **Languages Used:** SQL, DAX (Data Analysis Expressions)

## 📊 The Dataset
The dataset consists of transactional sales records for a fast-food distributor. The data includes:
* `Sale_Month` & `Sale_Year`
* `Product_Type` (Burgers, Fries, Hot Dogs, Ice Cream)
* `Product_ID`
* `Salesperson` & `Region`
* `Sales` (Revenue) & `Units` (Quantity Sold)

## 🚀 Project Workflow

### Phase 1: Data Cleaning (Excel)
* Cleaned raw formatting and ensured data types were consistent for database integration.
* Used logical `IFS` statements to programmatically assign missing `Product_ID` tags to thousands of rows based on `Product_Type`.
* Exported the cleaned dataset as a CSV file to prepare for database ingestion.

### Phase 2: Database Engineering (MySQL)
* Engineered a custom relational schema using `CREATE TABLE` scripts to map the Excel data into a structured SQL database.
* Handled common ETL roadblocks (such as trailing spaces and datatype mismatches) using SQL functions like `TRIM()`.
* Executed exploratory data analysis (EDA) using SQL queries to calculate core KPIs prior to visualization.

### Phase 3: Data Visualization (Power BI)
* Installed the MySQL Connector/NET to establish a direct, live connection between the local SQL server and Power BI Desktop.
* Built an interactive dashboard featuring:
  * **Dynamic KPI Cards:** Total Sales, Total Units Sold, and Average Order Value.
  * **Trend Analysis:** A chronological line chart mapping revenue over the 12 calendar months.
  * **Categorical Performance:** A clustered bar chart identifying top-performing products.
  * **Geospatial Insights:** A donut chart/map breaking down sales by region.
  * **Interactive Slicers:** Allowing users to filter the entire dashboard by specific product categories in real-time.

## 💡 Key Learnings
* Designing and populating relational databases from flat files.
* Resolving data type and syntax conflicts during the Load phase of ETL.
* Connecting BI tools to local server environments.
* Transforming raw tables into interactive, business-ready visual insights.

## ⚙️ How to Run This Project
1. Clone this repository.
2. Open MySQL Workbench and run the provided `schema_setup.sql` script to create the database and table.
3. Use the Table Data Import Wizard in MySQL to import the `cleaned_sales_data.csv`.
4. Open the `.pbix` file in Power BI Desktop.
5. Edit the data source credentials to point to your local `localhost` MySQL server and refresh the data.