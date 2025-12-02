#  Star Designs Analytics Warehouse (dbt + Snowflake)

Welcome to the **Star Designs Modern Data Warehouse Project.**  
This repository powers the transformation logic using **dbt** to turn raw source data into trusted, analytics-ready tables for reporting and insights.

Star Designs is a rapidly growing creative e-commerce brand selling handcrafted décor, fashion accessories, and digital design resources. As the business scales, high-quality data is required to improve customer understanding, product performance insights, and marketing ROI.

This dbt project applies a reproducible analytics engineering workflow with version control, testing, documentation, and lineage tracking.

---

##  Project Goals

This data warehouse is designed to:

- Consolidate data from multiple operational systems
- Enable reliable decision-making from a single source of truth
- Support customer insight, product analysis, and sentiment reporting
- Capture historical changes through snapshots
- Prepare data for future BI dashboards, ML models, and automation

---

##  Data Sources

| Source | Description |
|--------|------------|
| Customers | Customer profiles including demographics and signup metadata |
| Orders | Sales transactions with timestamps and payment information |
| Products | Product catalog with pricing, category, and stock |
| Reviews | Post-purchase ratings and feedback |
| Social Media | Mentions, engagement metrics, and sentiment labels |
| Web Activity *(future)* | Page views, add-to-cart events, product interest behavior |

---

##  Key Business Questions Supported

| Theme | Examples |
|-------|----------|
| Customer Value & Segmentation | Which customers drive repeat purchases and the highest revenue? |
| Product Performance & Profitability | Which products sell well? Which have many reviews but low visibility? |
| Purchase Funnel Behavior | Does product browsing activity predict likelihood of purchase? |
| Marketing & Sentiment Influence | Do spikes in engagement correlate with higher traffic or sales? |

---

##  Data Modeling Approach

This dbt project follows a **Kimball-style star schema** using layered transformation:

| Layer | Purpose |
|-------|---------|
| `staging/` | Cleans and standardizes raw source tables |
| `marts/` | Creates business-ready facts and dimensions |
| `snapshots/` | Tracks historical changes over time |
| `seeds/` | Loads CSV-based reference data |
| `macros/` | Reusable helper functions |

---

##  Folder Structure

