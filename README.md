# 🛒 E-Commerce Toy Store Funnel Analysis | Product Analytics Case Study


### 📖 1. Executive Summary

This project analyzes the customer purchase journey for a toy store e-commerce business to identify where customers abandon the buying process and quantify the business impact of conversion loss.

Using **MySQL** and **Microsoft Excel**, I transformed raw behavioral data into business KPIs and an executive dashboard that helps stakeholders monitor funnel performance, identify revenue opportunities, and prioritize optimization efforts.

---

## 🎯 2. Business Objectives

* 📊 Analyze the complete customer purchase funnel.
* 📈 Measure conversion rates at each funnel stage.
* 🚧 Identify the largest customer drop-off points.
* 💰 Estimate revenue lost due to abandoned purchases.
* 💡 Provide data-driven recommendations to improve conversions.

---

## 🛠️ 3. Tech Stack & Skills

### 💻 Tech Stack

* 🐬 MySQL Server 8.0.43
* 🗄️ MySQL Workbench
* 📊 Microsoft Excel

### 🚀 Technical Skills

* SQL Data Analysis
* Common Table Expressions (CTEs)
* Window Functions
* High-Speed Bulk Data Loading (`LOAD DATA LOCAL INFILE`)
* Data Cleaning & Validation
* KPI Development
* Business Analytics
* Microsoft Excel Pivot Tables
* Pivot Charts
* Dashboard Design
* KPI Tracking
* Executive Reporting

---

## ⚙️ 4. Environment Setup

### 📥 Clone Repository

```bash
cd Desktop
git clone https://github.com/yourusername/ecommerce-funnel-analysis.git
```

Or download the ZIP file and extract it to your Desktop.

---

### 🔧 Enable Local File Import

Run in MySQL:

```sql
-- 1. Open MySQL Workbench and connect to your local MySQL Server 8.0.43 instance.
-- 2. Open a new query tab and execute:
SET GLOBAL local_infile = 1;

-- 3. Disconnect from the server instance and edit your connection settings in Workbench to enable OPT_LOCAL_INFILE=1 in the Advanced/SSL flags, or simply restart MySQL Workbench to apply the changes.
```

Restart MySQL Workbench after running the command.

---

### ▶️ Open and Run the Setup Script

* 📂 Open **MySQL Workbench**.
* 📄 Open the `setup_schema.sql` script from the **SQL_Scripts** folder.
* ✏️ Replace each `LOAD DATA LOCAL INFILE` file path with the location of your dataset.
* ▶️ Execute the script to create the database and import the data.

---

### 🪟 Windows File Path Example

```sql
LOAD DATA LOCAL INFILE 'C:/Users/YourName/Desktop/Dataset/sessions.csv'
INTO TABLE website_sessions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
```

---

### 🍎 macOS File Path Example

```sql
LOAD DATA LOCAL INFILE '/Users/YourName/Desktop/Dataset/sessions.csv'
INTO TABLE website_sessions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
```

Repeat the same process for the remaining dataset files.

---

## 🗂️ 5. Dataset Details

### 📑 Dataset Overview

| 📌 Item                    | 📋 Details                                                                              |
| -------------------------- | --------------------------------------------------------------------------------------- |
| 🏢 Industry                | E-commerce                                                                              |
| 👥 Total Customer Sessions | **472,871**                                                                             |
| 📁 Data Files              | Website_sessions, Website_pageviews, Orders, Products, Order_items, Order_items_refunds |
| 🗄️ Database               | MySQL                                                                                   |

### 📥 Dataset Source

The original dataset is publicly available and can be downloaded from:

- **Maven Analytics:** https://mavenanalytics.io/data-playground/toy-store-e-commerce-database


### 🧹 Data Cleaning

* ✅ Removed duplicate records.
* ✅ Validated data types and relationships.
* ✅ Standardized date formats.
* ✅ Checked for missing values.
* ✅ Verified primary and foreign key consistency.

---

## 📊 6. Excel Dashboard View

### 📸 Executive Dashboard

> 🖼️ Dashboard Screenshot

![Executive Dashboard](Dashboard/dashboard_overview.png)

### 📈 Dashboard KPIs

* 📍 Landing Sessions
* 🛍️ Purchase Sessions
* 📊 Overall Conversion Rate
* 📉 Stage Conversion Rate
* 🚪 Funnel Drop-Off
* 📅 Monthly Trend
* 💵 Revenue Opportunity

---

## 📈 7. Core Findings, Recommendations & Expected Outcomes

### 🔍 Core Findings

* 📊 Analyzed **472,871** customer sessions.
* 📈 Overall funnel conversion rate was **6.83%**.
* 🚧 The largest customer loss occurred between **Landing Page → Products**.
* 🛒 **Product Detail → Cart** recorded the weakest engaged-customer conversion.
* 💳 Nearly **50%** of checkout users abandoned before purchasing.
* 💰 Checkout abandonment represents an estimated **$1.93M** revenue opportunity.
* 📈 Funnel performance improved from **3.19%** to **8.70%** over the analysis period.

---

### 💼 Business Recommendations

* 🎯 Improve landing page engagement.
* 🛍️ Optimize product pages with stronger content and CTAs.
* ⚡ Simplify the checkout process.
* 👤 Enable guest checkout.
* 💳 Reduce payment friction.
* 📧 Launch abandoned cart recovery campaigns.
* 🧪 Monitor KPIs and perform A/B testing regularly.

---

### 🚀 Expected Outcomes

* 📈 Higher funnel conversion rates.
* 🛒 Increased completed purchases.
* 📉 Reduced checkout abandonment.
* 😊 Improved customer experience.
* 💹 Better marketing ROI.
* 💰 Increased online revenue through data-driven optimization.

---

## 👨‍💻 Author

### **Raj Thakare**

### 🎯 Target Roles

* 📊 Data Analyst
* 📦 Product Analyst
* 📈 Business Analyst

### 💼 Core Skills

🐬 SQL • 🗄️ MySQL • 📊 Microsoft Excel • 📈 Dashboard Development • 🛍️ Product Analytics • 📉 Business Intelligence
