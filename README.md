# 🏢 US Largest Companies — End-to-End Data Analysis Project

> Scraped → Cleaned → Analyzed → Visualized. A complete data pipeline built from scratch on the Fortune 100.

---

## 📌 Project Overview

This project is a full-cycle data analysis of the **100 largest companies in the United States by revenue**, sourced directly from Wikipedia using a custom web scraper. The goal was to go beyond surface-level exploration — building a repeatable pipeline from raw HTML to a polished Power BI dashboard.

Every step was done manually: no pre-cleaned datasets, no shortcuts.

---

## 🗂️ Project Structure

```
├── webscraping.py              # Scrapes the Wikipedia table using BeautifulSoup
├── largest_companies.py        # Cleans, transforms, and exports the CSV
├── cleaned_largest_companies.csv  # Final cleaned dataset (100 rows, 8 columns)
├── largest_companies.sql       # SQL queries for business insights
├── largest_companies.pbix      # Power BI dashboard file
└── README.md
```

---

## ⚙️ Tech Stack

| Layer | Tool |
|---|---|
| Web Scraping | Python, BeautifulSoup, Requests |
| Data Cleaning | Python, Pandas |
| Data Analysis | SQL (PostgreSQL-compatible) |
| Visualization | Microsoft Power BI |

---

## 🔄 Pipeline Walkthrough

### 1. Web Scraping (`webscraping.py`)
- Targeted the Wikipedia article: *List of largest companies in the United States by revenue*
- Used `BeautifulSoup` to parse the HTML and locate the `wikitable sortable` class
- Extracted headers and rows dynamically, then exported to `largest_companies.csv`

### 2. Data Cleaning (`largest_companies.py`)
- Standardized all column names to lowercase with underscores
- Renamed `revenue_(usd_millions)` → `revenue_usd_millions` for SQL compatibility
- Stripped commas from revenue and employee columns; cast to numeric types
- Removed `%` from `revenue_growth` and cast to float
- Split the `headquarters` field into separate `city` and `state` columns
- Dropped the original `headquarters` column after extraction

**Final schema:**

| Column | Type | Description |
|---|---|---|
| rank | int | Fortune ranking |
| name | string | Company name |
| industry | string | Primary industry |
| revenue_usd_millions | float | Annual revenue (USD millions) |
| revenue_growth | float | YoY revenue growth (%) |
| employees | int | Total workforce |
| city | string | HQ city |
| state | string | HQ state |

### 3. SQL Analysis (`largest_companies.sql`)
Loaded the cleaned CSV into a relational table and ran targeted queries across several business questions:

- **Top 10 by Revenue** — Walmart leads at $680B, Amazon second at $637B
- **Bottom 10 by Revenue** — Eli Lilly closes the list at $45B
- **Fastest Growing Companies** — NVIDIA grew 114.2% YoY; StoneX Group at 64.1%
- **Industry Company Count** — Financials and healthcare dominate by headcount
- **Average Revenue by Industry** — Retail averaged the highest absolute revenue
- **Top Employers** — Walmart (2.1M), Amazon (1.5M), UPS (372K)
- **Revenue per Employee** — Efficiency metric revealing high-margin vs. labor-heavy models
- **State-wise Distribution** — New York and California lead in number of companies
- **Cities with Most HQs** — New York City, Houston, Atlanta top the list
- **Companies with High Revenue AND High Growth** — Rare overlap: NVIDIA qualifies
- **Top 3 per Industry** — Window function (`ROW_NUMBER OVER PARTITION`) used for ranking within each sector

### 4. Power BI Dashboard (`largest_companies.pbix`)
Built an interactive dashboard with:
- Revenue distribution across industries (bar + treemap)
- Top 10 companies by revenue and by employees
- Geographic heatmap of company HQs by state
- Revenue growth vs. revenue scatter plot (identify outliers like NVIDIA)
- Slicers for state, industry, and revenue band filtering

---

## 📊 Key Findings

- **Walmart** is the undisputed revenue leader at **$680.9B** — nearly 7% more than Amazon
- **NVIDIA** posted the most explosive growth at **+114.2%** YoY, reflecting the AI hardware boom
- **Healthcare** is the most represented sector, with 10+ companies in the top 100
- **New York City** is the corporate HQ capital of America with the most Fortune-100 companies
- **Texas** punches above its weight in petroleum and aerospace representation
- Revenue per employee reveals that **financial companies** generate significantly more revenue per head than retail or food processing

---

## 🚀 How to Run

**1. Scrape the data**
```bash
pip install beautifulsoup4 requests pandas
python webscraping.py
```

**2. Clean the data**
```bash
python largest_companies.py
```

**3. Load into SQL**
- Import `cleaned_largest_companies.csv` into your preferred SQL client (PostgreSQL, MySQL, SQLite)
- Run the DDL at the top of `largest_companies.sql` to create the table
- Execute queries section by section

**4. Open the dashboard**
- Open `largest_companies.pbix` in Power BI Desktop
- Refresh the data source if needed to point to your local CSV path

---

## 💡 What I Learned

- Handling real-world HTML quirks in scraping (inconsistent whitespace, special characters in column names)
- The importance of type casting early in the pipeline — a string `","` in revenue breaks every downstream aggregation
- Window functions like `ROW_NUMBER() OVER (PARTITION BY ...)` are indispensable for intra-group rankings
- Power BI slicers drastically change how stakeholders read the same data

---

## 🔗 Dataset Source

[Wikipedia — List of largest companies in the United States by revenue](https://en.wikipedia.org/wiki/List_of_largest_companies_in_the_United_States_by_revenue)

---

## 👤 Author

Built by a data enthusiast who wanted to understand the real structure of American corporate revenue — from raw HTML to business insight.

Feel free to fork, extend, or use the SQL queries as a template for your own analysis.

---

*If this helped you, drop a ⭐ — it means a lot.*
