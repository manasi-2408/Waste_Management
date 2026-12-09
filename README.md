
# ♻️ Municipal Waste Management Analytics

### Turning Waste Collection Data into Operational Intelligence

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

A complete end-to-end data analytics project exploring municipal waste collection operations through **Python, SQL and Power BI**.

The project focuses on identifying operational inefficiencies, analysing collection performance, evaluating vehicle and contractor utilisation, and understanding patterns associated with delays, complaints and operating costs.

---

## Project Overview

This project analyses a synthetic dataset containing **16,040 collection records and 22 original attributes** to uncover patterns in waste collection, service reliability, resource utilisation and operational expenditure.

The objective is to transform raw operational data into actionable business insights that can support better operational planning and decision-making.

## Business Objectives

- Identify zones with the highest and lowest waste collection volumes.
- Evaluate collection efficiency and completion rates.
- Analyse delayed, missed and partially completed operations.
- Compare contractor performance and operational workload.
- Examine vehicle utilisation, fuel efficiency and operating costs.
- Identify frequently reported delay reasons.
- Analyse waste distribution across disposal facilities.
- Investigate monthly, daily and hourly collection patterns.
- Explore relationships between operational variables.
- Develop an interactive Power BI dashboard for management reporting.

---

## Tech Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning, transformation and exploratory analysis |
| Pandas | Data manipulation and aggregation |
| NumPy | Numerical operations |
| Matplotlib | Data visualisation |
| Seaborn | Statistical visualisation and correlation analysis |
| MySQL | SQL-based querying and business analysis |
| Power BI | Interactive dashboard and KPI reporting |
| Jupyter Notebook | Development and documentation |

---

## Project Structure

```text
Waste_Management/
│
├── data/
│   ├── cleaned_data.csv
│   └── municipal_waste_collection_operations_messy_16040.csv
│
├── images/
│   ├── img.png
│   ├── img2.png
│   └── img3.png
│
├── notebooks/
│   ├── cleaning.ipynb
│   ├── EDA.ipynb
│   └── feature_extraction.ipynb
│
├── powerbi/
│   └── waste_management.pbix
│
├── reports/
│   └── waste_management.docx
│
└── sql/
    ├── sql_EDA.ipynb
    └── waste_management.sql
```

---

## Project Workflow

**Data Collection → Data Cleaning → Feature Engineering → Exploratory Data Analysis → SQL Analysis → Power BI Dashboard → Business Insights**

### 1. Data Cleaning & Preparation

The raw dataset was inspected and cleaned using Python and Pandas.

Key operations included:

- Dataset inspection and structural analysis.
- Handling missing numerical and categorical values.
- Standardising text values and column formatting.
- Converting numerical columns into appropriate data types.
- Parsing date and time columns.
- Identifying and removing duplicate records.
- Applying IQR-based outlier treatment.
- Exporting the cleaned dataset for further analysis.

**Output:** `cleaned_data.csv`

### 2. Feature Engineering

New analytical features were created to measure operational performance.

| Feature | Formula |
|---|---|
| Collection Efficiency | (Collected Tonnes / Planned Tonnes) × 100 |
| Collection Shortfall | Planned Tonnes − Collected Tonnes |
| Fuel Efficiency | Distance (KM) / Fuel Consumed (L) |
| Cost Per Tonne | Operating Cost / Collected Tonnes |
| Waste Per Crew Member | Collected Tonnes / Crew Size |
| Collection Month | Extracted from Collection Date |
| Collection Day | Extracted from Collection Date |
| Collection Hour | Extracted from Collection Time |

### 3. Exploratory Data Analysis (EDA)

EDA was performed using Pandas, NumPy, Matplotlib and Seaborn.

The analysis covered:

- Zone-wise collection performance.
- Waste type distribution and collection efficiency.
- Vehicle utilisation and fuel consumption.
- Contractor performance.
- Collection status and service reliability.
- Disposal site utilisation.
- Weather conditions and delay reasons.
- Monthly, weekday and hourly trends.
- Numerical relationships and correlation analysis.
- Engineered operational performance metrics.

### 4. SQL Analysis

MySQL was used to perform structured business analysis on the cleaned and feature-engineered dataset.

SQL concepts used:

- SELECT and WHERE
- GROUP BY and ORDER BY
- Aggregate functions: SUM(), AVG(), COUNT()
- DISTINCT
- CASE WHEN
- Conditional filtering
- Date and time functions
- Multi-dimensional aggregations

The SQL analysis covered zones, waste types, vehicles, contractors, collection status, disposal sites, weather, delay reasons and time-based performance.

---

## Power BI Dashboard

An interactive two-page Power BI dashboard was developed to convert analytical findings into an accessible management reporting interface.

### Page 1: Executive Overview & Collection Performance

![Executive Overview](images/img.png)

**Key components:**

- KPI cards for completion rate, missed operations, delayed operations, collection efficiency, complaints, collected tonnes, total operations and operating cost.
- Zone-wise collected tonnes comparison.
- Collection status analysis.
- Waste type distribution.
- Monthly collection trends.
- Zone-level performance matrix.
- Interactive slicers for date, zone, waste type, vehicle type, contractor, collection status and weather.

### Page 2: Operational Efficiency, Resources & Service Reliability

![Operational Efficiency](images/img2.png)

**Key components:**

- Contractor performance scorecard.
- Contractor completion rate and cost per tonne.
- Average complaints per operation.
- Average contractor overtime.
- Vehicle cost comparison.
- Vehicle-wise collection performance.

### Additional Operational Analysis

![Operational Analysis](images/img3.png)

- Delay reason distribution.
- Weather-based performance comparison.
- Disposal site utilisation.
- Monthly waste collection and complaint trends.

---

## Key Business Insights

### 1. Zone Performance

- Harbour Zone recorded the highest total collected waste.
- Harbour also recorded the highest collection shortfall in the supplied analysis.
- Harbour experienced the highest delayed and missed operations, complaints, overtime, fuel consumption and operating costs.
- West Zone recorded the highest completion rate.

**Business implication:** Harbour Zone requires further investigation into vehicle allocation, contractor capacity, collection schedules and route planning.

### 2. Waste Type Analysis

- Mixed Household was the most frequently collected waste category.
- Medical Waste recorded the lowest collection volume.
- Construction Debris recorded the highest average collection efficiency.

**Business implication:** Waste-specific collection planning and resource allocation can help improve operational coordination.

### 3. Vehicle Performance

- Compactor Trucks handled the highest total collected waste.
- Compactor Trucks also recorded the highest total fuel consumption and distance travelled.
- Tractor Trailers recorded the highest average fuel efficiency.
- Mini Tippers recorded the highest completion rate.

**Business implication:** Vehicle deployment and route allocation should be reviewed to understand differences in workload, fuel consumption and operating costs.

### 4. Contractor Performance

- MetroSanitation Ltd handled the highest number of operations and total waste.
- EcoCollect recorded the highest completion rate and collection efficiency.
- CivicWorks recorded the highest average cost per tonne in the supplied analysis.

**Business implication:** Contractor evaluation should consider completion rates, cost per tonne, complaints and operational workload together.

### 5. Service Reliability

- Cancelled and missed operations recorded the highest average collection shortfall.
- Delayed and missed operations recorded higher average complaints than completed operations.
- Trip duration and overtime showed a strong positive correlation of approximately **0.928**.

**Business implication:** Route planning and operational interruptions deserve further investigation.

### 6. Time-Based Analysis

- October recorded the highest total collected waste, complaints and operating costs.
- June recorded the highest average collection efficiency.
- May recorded the highest number of delayed operations.
- January recorded the highest number of missed operations.

**Business implication:** Historical monthly patterns can help inform operational capacity planning and resource allocation.

---

## Statistical Analysis

Correlation analysis was used to investigate relationships between numerical operational variables.

| Variable Relationship | Correlation |
|---|---:|
| Trip Duration vs Overtime | 0.9278 |
| Trip Duration vs Operating Cost | 0.5686 |
| Distance vs Operating Cost | 0.3996 |
| Fuel Consumption vs Operating Cost | 0.3600 |
| Complaints vs Operating Cost | 0.0489 |
| Crew Size vs Trip Duration | 0.0035 |
| Distance vs Trip Duration | 0.0043 |

**Key observation:** Trip duration and overtime showed the strongest positive linear relationship among the examined variable pairs.

*Note: Correlation indicates association, not causation.*

---

## Recommendations

1. **Harbour Zone Operations:** Review collection schedules, vehicle allocation and contractor capacity.
2. **Vehicle Utilisation:** Examine fuel consumption, vehicle workload and route assignments.
3. **Contractor Monitoring:** Introduce performance scorecards using completion rates, complaints and cost per tonne.
4. **Route Optimisation:** Investigate the relationship between trip duration and overtime.
5. **Weather Contingency Planning:** Develop operational backup plans for weather-related disruptions.
6. **Disposal Site Allocation:** Review waste routing and disposal facility utilisation.
7. **Monthly Capacity Planning:** Use monthly collection and cost patterns to anticipate operational demand.

---

## Project Deliverables

| Deliverable | File |
|---|---|
| Raw Dataset | `municipal_waste_collection_operations_messy_16040.csv` |
| Cleaned Dataset | `cleaned_data.csv` |
| Data Cleaning Notebook | `cleaning.ipynb` |
| Feature Engineering Notebook | `feature_extraction.ipynb` |
| EDA Notebook | `EDA.ipynb` |
| SQL Analysis | `waste_management.sql` |
| SQL EDA Notebook | `sql_EDA.ipynb` |
| Power BI Dashboard | `waste_management.pbix` |
| Project Documentation | `waste_management.docx` |

---

## Dataset Disclaimer

This project uses a **synthetic dataset** created for educational and analytical practice. The records do not represent verified real-world municipal waste collection operations.

The findings and recommendations demonstrate analytical techniques and should not be interpreted as actual municipal performance assessments.

---

## Author

**Manasi Bhutra**

Aspiring Data Analyst | Python | SQL | Power BI

[GitHub Profile](https://github.com/manasi-2408)

---

⭐ If you found this project interesting, consider giving the repository a star!
