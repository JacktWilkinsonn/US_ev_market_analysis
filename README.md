# US EV Market Analysis

## Overview

This project analyzes electric vehicle adoption across the United States using vehicle registration data by state and fuel type.

The analysis focuses on:
- EV adoption rates by state
- Fuel type distribution
- Alternative fuel usage
- Infrastructure and policy opportunities

## Tools

- SQL (MySQL)
- Tableau

## Repository Structure

```text
data_raw/      Original datasets
data_clean/    Cleaned datasets
sql/           Cleaning and analysis queries
tableau/       Dashboard workbook and exports
```

## Data

### data_raw
Original source data.

### data_clean
Processed datasets used for analysis.

## SQL Files

### 01_cleaning.sql
- Data cleaning
- Missing value handling
- Field standardization

### 02_analysis.sql
- Exploratory analysis
- Aggregations
- Trend identification

## Dashboard

Tableau workbook:
- us_ev_dashboard.twbx

Visualizations include:
- EV adoption by state
- Fuel type market share
- Geographic comparisons
- Alternative fuel analysis

## Questions Answered

1. What percentage of vehicles in each state are EVs, PHEVs, HEVs, and gasoline vehicles?

2. Which states have the highest EV adoption rates?

3. Which alternative fuels are significant versus niche?

4. Where should EV infrastructure investment be prioritized?

## Key Findings

- EV adoption varies significantly by state.
- Gasoline vehicles remain the dominant vehicle type.
- Alternative fuels beyond EVs represent a relatively small share of registrations.
- State-level differences highlight opportunities for targeted infrastructure investment.
