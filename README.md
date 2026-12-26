# Data Warehouse and Analytics Project

Welcome to the **Data Warehouse and Analytics Project** repository! 🚀

This project demonstrates a comprehensive data warehousing and analytics solution, from building a data warehouse to generating actionable insights. Designed as a portfolio project, it highlights industry best practices in data engineering and analytics.

---

## 📖 Project Overview

This project involves:

1. **Data Architecture:** Designing a Modern Data Warehouse Using Medallion Architecture (Bronze, Silver, and Gold layers).
2. **ETL Pipelines:** Extracting, transforming, and loading data from source systems into the warehouse.
3. **Data Modeling:** Developing fact and dimension tables optimized for analytical queries.
4. **Analytics & Reporting:** Creating SQL-based reports and dashboards for actionable insights.

🎯 This repository is an excellent resource for professionals and students looking to showcase expertise in:

- SQL Development
- Data Architect
- Data Engineering
- ETL Pipeline Developer
- Data Modeling
- Data Analytics

---

## 🛠️ Important Links & Tools

Everything is for Free!

- **Datasets:** Access to the project dataset (CSV files).
- **SQL Server Express:** Lightweight server for hosting your SQL database.
- **SQL Server Management Studio (SSMS):** GUI for managing and interacting with databases.
- **Git Repository:** Set up a GitHub account and repository to manage, version, and collaborate on your code efficiently.
- **DrawIO:** Design data architecture, models, flows, and diagrams.
- **Notion:** All-in-one tool for project management and organization.
- **Notion Project Steps:** Access to All Project Phases and Tasks.

---

## 🚀 Project Requirements

### 1. Building the Data Warehouse (Data Engineering)

**Objective**

Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

**Specifications**

- **Data Sources:** Import data from two source systems (ERP and CRM) provided as CSV files.
- **Data Quality:** Cleanse and resolve data quality issues prior to analysis.
- **Integration:** Combine both sources into a single, user-friendly data model designed for analytical queries.
- **Scope:** Focus on the latest dataset only; historization of data is not required.
- **Documentation:** Provide clear documentation of the data model to support both business stakeholders and analytics teams.

### 2. Generating Analytics & Reporting

Develop SQL-based analytics to deliver detailed insights into:

- **Customer Behavior**
- **Product Performance**
- **Sales Trends**

These insights empower stakeholders with key business metrics, enabling strategic decision-making.

For more details, refer to [docs/requirements.md](docs/requirements.md).

---

## 🏗️ Data Architecture

The data architecture for this project follows Medallion Architecture: Bronze, Silver, and Gold layers.

### Medallion Architecture Layers

1. **Bronze Layer:** Stores raw data as-is from the source systems. Data is ingested from CSV files into SQL Server Database.

2. **Silver Layer:** This layer includes data cleansing, standardization, and normalization processes to prepare data for analysis.

3. **Gold Layer:** Houses business-ready data modeled into a star schema required for reporting and analytics.
![logo][(https://github.com/AshwiniKR470/SQL_Data_Warehouse_Project/issues/1#issue-7292392244](https://private-user-images.githubusercontent.com/213066728/760002966-a159e9e0-9e57-4be6-8cbf-fea907c35d8e.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3OTgyOTc3MDksIm5iZiI6MTc5ODI5NzQwOSwicGF0aCI6Ii8yMTMwNjY3MjgvNzYwMDAyOTY2LWExNTllOWUwLTllNTctNGJlNi04Y2JmLWZlYTkwN2MzNWQ4ZS5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjYxMjI2JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI2MTIyNlQxNTAzMjlaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT0zNTUxZTU3YWFjYTQ5MTVlNTg0NjQ0ODlhMjI1ZjJiOWEzZTE5N2YzNzM5MzhlYzAwZTllYTFiNGQ1ZTczYTNlJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCZyZXNwb25zZS1jb250ZW50LXR5cGU9aW1hZ2UlMkZwbmcifQ.GQGQGZm7XLRvXyFPgq563Verco06697JsBOb4RLT4eI))
---

## 📁 Repository Structure

```text
data-warehouse-project/
│
├── datasets/                     # Raw datasets used for the project (ERP and CRM data)
│
├── docs/                         # Project documentation and architecture details
│   ├── etl.drawio                # Draw.io file shows different techniques and methods of ETL
│   ├── data_architecture.drawio  # Draw.io file shows the project's architecture
│   ├── data_catalog.md           # Catalog of datasets, including field descriptions and metadata
│   ├── data_flow.drawio          # Draw.io file for the data flow diagram
│   ├── data_models.drawio        # Draw.io file for data models (star schema)
│   └── naming-conventions.md     # Consistent naming guidelines for tables, columns, and files
│
├── scripts/                      # SQL scripts for ETL and transformations
│   ├── bronze/                   # Scripts for extracting and loading raw data
│   ├── silver/                   # Scripts for cleaning and transforming data
│   └── gold/                     # Scripts for creating analytical models
│
├── tests/                        # Test scripts and quality files
│
├── README.md                     # Project overview and instructions
├── LICENSE                       # License information for the repository
├── .gitignore                    # Files and directories to be ignored by Git
└── requirements.txt              # Dependencies and requirements for the project
```
---
## License
This Project is licensed under [MIT License].(LICENSE). You are free to use, modify, and share this project with proper attributions.

## About Me
Hi there! I'm **Ashwini K R**, I'm Computer Science and Engineering student who is always eager to learn new technologies and apply those technologies in the real world projects in order to understand the workflow in a better way.

