# Walmart Retail Sales Analysis & Forecasting

## Project Overview

This end-to-end Business Analytics project analyzes Walmart's historical retail sales data from February 2010 to October 2012 to identify sales trends, evaluate store and department performance, assess seasonal and economic factors, and forecast future sales to support data-driven business decisions.

The project integrates Python, SQL, Power BI and Excel for data cleaning, validation, statistical analysis, visualization and forecasting.

## Project Objectives

- Analyze historical sales trends and seasonal patterns.
- Evaluate store and department performance.
- Compare sales across store types and sizes.
- Assess the statistical significance of holiday sales.
- Examine the relationship between external economic factors and sales.
- Identify and address data-quality issues.
- Develop interactive dashboards and sales forecasts.
- Provide actionable business recommendations.

## Dataset Overview

| Metric | Value |
|---|---:|
| Data Period | February 2010 – October 2012 |
| Total Records | 421,570 |
| Stores | 45 |
| Departments | 81 |
| Reporting Weeks | 143 |
| Total Sales | $6.74 Billion |
| Average Weekly Sales | $47.11 Million |

## Tools & Technologies

| Tool | Application |
|---|---|
| Python | Data cleaning, preprocessing, exploratory data analysis, hypothesis testing, correlation analysis and time-series forecasting |
| SQL | Data validation, record count verification, sales aggregation and store ranking |
| Power BI | Interactive dashboards, KPI visualization, store performance and sales per square foot analysis |
| Excel | PivotTables, sales contribution analysis, monthly comparisons and cross-validation |

## Project Methodology

1. Data cleaning and preprocessing
2. Data integration and validation
3. Exploratory data analysis (EDA)
4. Store and department performance analysis
5. Statistical hypothesis testing
6. Correlation analysis
7. Interactive dashboard development
8. Time-series forecasting
9. Business recommendations

## Key Findings

### 1. Sales Trends & Seasonality

- Total recorded sales: **$6.74 billion**
- Average weekly sales: **$47.11 million**
- Highest weekly sales: **$80.93 million**
- Lowest weekly sales: **$39.60 million**
- Significant seasonal sales peaks were observed during November and December.

### 2. Store & Department Performance

- Store 20 generated the highest sales of **$301.40 million**, contributing 4.47% of total sales.
- Store 33 generated the lowest sales of **$37.16 million**.
- Department 92 was the highest-performing department, generating **$483.94 million**, accounting for 7.18% of total sales.
- Department 95 was the second-highest-performing department, generating $449.32 million.

Store size and sales per square foot were also analyzed to support store performance comparisons.

### 3. Store Type Analysis

| Store Type | Sales Contribution |
|---|---:|
| Type A | 64.28% |
| Type B | 29.70% |
| Type C | 6.02% |

Type A stores contributed the largest share of total sales. However, differences in store counts must be considered when comparing individual store performance.

### 4. Holiday Sales & Hypothesis Testing

| Metric | Holiday Weeks | Non-Holiday Weeks |
|---|---:|---:|
| Number of Weeks | 10 | 133 |
| Average Weekly Sales | $50.53M | $46.86M |

- Average holiday-week sales were $3.67 million higher.
- Hypothesis testing returned a **p-value of 0.2156**.
- The difference was not statistically significant at the 5% significance level.

### 5. Correlation Analysis

| External Factor | Correlation with Sales |
|---|---:|
| Temperature | -0.06 |
| Fuel Price | +0.01 |
| Consumer Price Index (CPI) | -0.07 |
| Unemployment | -0.11 |

None of the analyzed external factors demonstrated a strong correlation with sales.

### 6. Data Quality & Validation

- Identified 1,285 negative sales records.
- Identified 73 zero-sales records.
- Identified missing promotion-related data, particularly before November 2011.
- Retained negative and zero-sales records because their underlying causes could not be verified.
- Validated all 421,570 sales records after data integration.
- Cross-validated sales totals using Python, SQL and Excel to ensure consistency.

### 7. Time-Series Forecasting

Applied the Holt-Winters forecasting model to estimate total weekly sales.

| Forecast Metric | Result |
|---|---:|
| Training Period | 114 Weeks |
| Testing Period | 29 Weeks |
| Mean Absolute Error (MAE) | $0.95 Million |
| Mean Absolute Percentage Error (MAPE) | 2.03% |

The model demonstrated strong forecasting performance during the holdout testing period, with an average absolute percentage error of approximately 2%.

## Business Recommendations

- Optimize inventory levels ahead of peak seasonal demand.
- Plan staffing requirements before high-sales periods.
- Investigate underperforming stores to identify improvement opportunities.
- Prioritize product availability in high-performing departments.
- Utilize sales forecasts for inventory and workforce planning.
- Regularly update and validate forecasts using new sales data.

## Project Limitations

- The dataset represents historical sales from 2010–2012 and may not reflect current Walmart performance.
- Missing promotion data limits promotional impact analysis.
- Monthly comparisons may be affected by differences in reporting weeks.
- The limited number of holiday weeks reduces certainty in statistical comparisons.
- The forecast testing period does not include the main November–December holiday season.
- Correlation does not establish causation.

## Project Files

- **Jupyter Notebook:** Data cleaning, preprocessing, exploratory data analysis (EDA), hypothesis testing, correlation analysis and time-series forecasting.
- **SQL File:** Data validation, sales aggregation, record count verification and store performance ranking.
- **Power BI Dashboard:** Interactive dashboards featuring sales KPIs, sales trends, store and department performance, store type comparisons and sales per square foot.
- **Business Report:** Detailed analytical findings, visualizations, forecasting results, business recommendations and project limitations.

## Skills Demonstrated

- Business Analytics
- Retail Sales Analysis
- Python
- SQL
- Power BI
- Microsoft Excel
- Data Cleaning & Preprocessing
- Data Integration & Validation
- Exploratory Data Analysis
- KPI Reporting
- Data Visualization
- Hypothesis Testing
- Correlation Analysis
- Time-Series Forecasting
- Business Intelligence
- Data-Driven Decision-Making

## Conclusion

This project demonstrates an integrated analytical approach to transforming raw retail sales data into meaningful business insights. By combining Python, SQL, Power BI and Excel, the analysis identifies key sales patterns, evaluates business performance, validates analytical results and provides actionable recommendations for inventory management, workforce planning and demand forecasting.
