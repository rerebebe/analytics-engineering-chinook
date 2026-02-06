# Chinook Analytics Engineering with dbt & Snowflake

This project demonstrates an analytics engineering workflow using dbt and Snowflake to transform and model the Chinook sample database into analytics-ready datasets.

The goal is to showcase modern ELT practices including staging, data modeling, testing, and documentation in a cloud data warehouse.

---

## Tech Stack

- **Data Warehouse**: Snowflake  
- **Transformation**: dbt  
- **Modeling**: Kimball dimensional modeling  
- **Data Source**: Chinook sample database  
- **Testing**: dbt tests (not null, unique, relationships)  
- **Keys**: Surrogate keys via `dbt_utils.generate_surrogate_key`

---

## Project Architecture

Raw Data → Snowflake RAW schema → dbt STAGING models → dbt MARTS (fact & dimension tables)

---

## What I Built

### Data Ingestion
- Loaded Chinook source tables into Snowflake as raw tables

### Staging Layer (dbt)
- Cleaned and standardized raw data
- Applied consistent naming, typing, and deduplication

### Analytics Layer (dbt marts)
- Fact tables for transactional data
- Dimension tables for customers, artists, albums, and tracks
- Modeled for analytics and reporting use cases

### Data Quality
- dbt tests for primary keys, relationships, and null checks
- Documented models and columns using dbt docs

---

## Example Analytics Use Cases
- Revenue by customer and country
- Monthly revenue trends


---

## Key Learnings

- Designing staging and mart layers in dbt
- Applying analytics engineering best practices
- Building fact and dimension models in a cloud warehouse
- Using automated data tests for reliability

---

