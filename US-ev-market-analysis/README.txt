# US EV Market Analysis

## Overview
This project involves understanding the growth and distribution of electric vehicles across the United States.
The dataset contains vehicle registration counts for multiple fuel types (EV, PHEV, HEV, gasoline, diesel, etc.) by state.
The goal is to uncover where EV adoption is happening fastest, how EVs compare to traditional fuels, and what insights can be drawn for policymakers and automakers.

## Data
- **vehicle_data_raw:** `data_raw/` – original dataset(s) as obtained.
- **vehicle_data_clean:** `data_clean/` – processed datasets used for analysis.

## SQL
All cleaning and analysis logic is in `sql/`:
- `01_cleaning.sql` – data cleaning, handling missing values, standardizing fields.
- `02_analysis.sql` – exploratory queries, aggregations, and insights.

Comments in the SQL files (e.g. `##abcd`) describe the purpose of each section.

## Visualizations
Tableau dashboards and worksheets are in `tableau/`:
- `us_ev_dashboard.twbx` – main dashboard.
- Exported images (`.png`) for quick viewing.

## Key Questions Answered
- What percentage of vehicles in each state are EVs, PHEVs, HEVs, and gasoline?

- Which states have the highest EV adoption rates, and which states lag behind?

- Which alternative fuels (biodiesel, ethanol, hydrogen) are significant vs. niche?

- Where should policymakers prioritize EV infrastructure investment based on adoption trends and gaps in support?

## Tools Used
- SQL (MySQL)
- Tableau