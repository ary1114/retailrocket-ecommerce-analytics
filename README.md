# Retailrocket E-commerce Analytics
### Digital Product Analytics & Customer Journey Intelligence

An end-to-end e-commerce analytics project exploring customer behavior, product engagement, visitor segmentation, and activity patterns using Python, SQL, DuckDB, and Power BI.

---

## 1. Project Overview

Understanding how customers interact with an e-commerce platform is essential for improving product discovery, customer engagement, and purchasing behavior.

This project analyzes the Retailrocket e-commerce event dataset to investigate how visitors interact with products, how frequently browsing activity progresses to cart activity and transactions, and how engagement varies across products and time.

The analysis combines Python-based data preparation, SQL-based analytical modeling, and Power BI visualization to transform raw behavioral event data into actionable business insights.

## 2. Business Problem

E-commerce businesses generate large volumes of behavioral data, but raw event records do not automatically explain customer behavior or product performance.

This project investigates several business questions:

- How do visitors interact with the platform?
- How much browsing activity progresses to add-to-cart events and transactions?
- Which products attract the most views and transaction activity?
- How do visitors differ in their engagement behavior?
- When does platform activity peak across weekdays and hours?
- Where might the business investigate potential customer journey friction?

## 3. Project Objectives

1. Clean and validate raw e-commerce event data.
2. Analyze the distribution of views, add-to-cart events, and transactions.
3. Examine product-level engagement and transaction activity.
4. Segment visitors based on observed behavioral activity.
5. Identify daily, weekday, and hourly activity patterns.
6. Develop an interactive Power BI dashboard.
7. Translate analytical findings into practical business recommendations.

## 4. Dataset

**Source:** [Retailrocket E-commerce Dataset — Kaggle](https://www.kaggle.com/retailrocket/ecommerce-dataset)

**Primary file:** `events.csv`

The dataset contains behavioral events recorded on an e-commerce platform.

| Column | Description |
|---|---|
| timestamp | Time at which an event occurred |
| visitorid | Anonymous visitor identifier |
| event | Event type: view, addtocart, or transaction |
| itemid | Product identifier |
| transactionid | Transaction identifier, where available |

**Analysis period:** May 3 – September 18, 2015, as observed in the raw data.

For full-day weekday and hourly comparisons, the two incomplete boundary dates were excluded, resulting in 137 complete days from May 4 to September 17, 2015.

## 5. Tools & Technologies

- **Python:** Data cleaning, transformation, validation, and exploratory analysis.
- **Pandas & NumPy:** Data manipulation and numerical operations.
- **DuckDB:** SQL-based analysis and analytical views.
- **SQL:** Aggregation, filtering, segmentation, and analytical queries.
- **Power BI:** KPI reporting and interactive dashboard development.
- **Google Colab:** Cloud-based Python environment.

## 6. Data Cleaning & Preparation

The original dataset contained approximately 2.76 million event records.

Key preparation steps included:

- Examining dataset structure and data quality.
- Identifying and removing 460 duplicate records.
- Converting Unix millisecond timestamps into datetime values.
- Converting transaction identifiers into nullable integer values.
- Creating derived date, hour, and weekday columns.
- Investigating missing transaction identifiers.
- Validating event counts, unique visitors, products, and transaction identifiers.
- Loading the cleaned data into DuckDB for SQL analysis.

**Important data-quality decision:** Missing transaction IDs were retained for view and add-to-cart events because transaction identifiers are only expected for transaction events. Removing these records would have incorrectly discarded valid behavioral activity.

After cleaning, the dataset contained **2,755,641 records** with no remaining duplicate rows.

## 7. Analytical Approach

### 7.1 Event Analysis

Examined the distribution of the three recorded event types and the number of unique visitors associated with each.

### 7.2 Product Performance Analysis

Evaluated products using:

- Total product views.
- Unique viewers.
- Add-to-cart events.
- Unique cart visitors.
- Transaction events.
- Unique transaction visitors.
- Cart events per 100 views.
- Transaction events per 100 views.

### 7.3 Visitor Segmentation

Grouped visitors into four behavioral segments:

- Single-Event Visitors.
- Repeat Browsers.
- Cart-Only Visitors.
- Transacting Visitors.

Visitors were assigned to one mutually exclusive segment using a priority-based classification: transacting visitors first, followed by cart-only visitors, repeat browsers, and single-event visitors.

### 7.4 Time-Based Analysis

Analyzed daily activity and weekday/hour patterns to identify periods of higher platform engagement.

The weekday/hour analysis excludes the two incomplete boundary dates.

## 8. Key Findings

### 8.1 Event Distribution

| Event Type | Events | Share |
|---|---:|---:|
| Views | 2,664,218 | 96.68% |
| Add to Cart | 68,966 | 2.50% |
| Transactions | 22,457 | 0.81% |

Browsing activity accounts for the overwhelming majority of recorded events.

### 8.2 Visitor Behavior

The dataset contains **1,407,580 unique visitors**.

| Visitor Segment | Visitors | Share |
|---|---:|---:|
| Single-Event Visitors | 998,984 | 70.97% |
| Repeat Browsers | 369,731 | 26.27% |
| Cart-Only Visitors | 27,146 | 1.93% |
| Transacting Visitors | 11,719 | 0.83% |

The majority of visitors generated only one recorded event. This indicates substantial scope for investigating engagement and repeat-visit behavior.

### 8.3 Customer Journey

Using the project's sequential visitor-level funnel criteria:

| Funnel Stage | Unique Visitors |
|---|---:|
| Product View Visitors | 1,404,179 |
| View → Add to Cart | 32,934 |
| Cart → Transaction | 9,952 |

- View-to-cart progression: 2.35%.
- Cart-to-transaction progression: 30.22%.

These are visitor-level progression measures, not session-based conversion rates.

### 8.4 Product Performance

Product-level analysis revealed differences between products attracting high browsing activity and products generating transaction events.

This highlights the importance of evaluating product engagement alongside transaction activity rather than relying solely on view counts.

### 8.5 Time-Based Activity

Daily activity and weekday/hour analysis were used to identify periods of elevated platform engagement.

The analysis distinguishes between all observed daily records and complete-day comparisons to avoid treating partial dates as full-day activity.

## 9. Business Recommendations

Based on the observed behavioral patterns:

**1. Investigate browsing-to-cart friction**

The relatively low visitor progression from product views to add-to-cart activity suggests an opportunity to investigate product information, pricing presentation, availability, and user experience.

**2. Examine high-engagement products**

Compare products with high view counts against their cart and transaction activity to identify products that may deserve further investigation.

**3. Improve visitor engagement**

The large single-event visitor segment suggests opportunities to investigate product discovery, recommendations, and mechanisms that encourage repeat engagement.

**4. Study cart-stage behavior**

Investigate the customer experience between add-to-cart activity and transaction events to identify potential checkout friction.

**5. Use time-based patterns for further investigation**

Explore higher-activity periods when evaluating campaign timing, platform monitoring, and operational planning.

These recommendations are analytical hypotheses for further business investigation, not proven causes of customer behavior.

## 10. Power BI Dashboard

### Executive Overview

![Executive Overview](screenshots/executive_overview.png)

### Product Performance

![Product Performance](screenshots/product_performance.png)

The dashboard provides an overview of platform activity and a deeper examination of product-level engagement and transaction performance.

## 11. Repository Structure

```text
retailrocket-ecommerce-analytics/
│
├── notebooks/
│   └── Python data cleaning and analysis notebook
│
├── sql/
│   └── analysis_queries.sql
│
├── dashboard/
│   └── Retailrocket_Ecommerce_Analytics.pbix
│
├── screenshots/
│   ├── executive_overview.png
│   └── product_performance.png
│
└── README.md
```

## 12. Limitations

- The dataset covers approximately 4.5 months of activity from 2015 and should not be treated as representative of current e-commerce behavior.
- Visitor identifiers are anonymous and do not provide demographic or customer-profile information.
- The dataset does not provide monetary transaction values, product prices, revenue, profit, or average order value.
- Event records do not provide explicit session identifiers.
- Visitor-level event progression should not be interpreted as session-based conversion.
- Behavioral associations do not establish causation.
- The dataset's incomplete boundary dates require care when comparing daily activity.

## 13. Dataset Attribution & License

Dataset: [Retailrocket E-commerce Dataset](https://www.kaggle.com/retailrocket/ecommerce-dataset)

The original dataset is distributed under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** license.

The dataset is not included in this repository. Users should obtain it from the original source and comply with its licensing requirements.

---

## 14. Project Status

**Completed:** Data cleaning, validation, SQL analysis, visitor segmentation, product analysis, time-based analysis, and Power BI dashboard development.

**Tools:** Python | SQL | DuckDB | Power BI | Google Colab
