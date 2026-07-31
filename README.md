# 📱 Google Play Store Analytics Dashboard

## 📌 Project Overview

An end-to-end data analytics project focused on analyzing Google Play Store applications to uncover insights about app categories, user engagement, ratings, installs, and pricing trends.

The project includes data cleaning, exploratory data analysis, feature engineering, SQL analysis using Google BigQuery, and an interactive dashboard built using Looker Studio.

---

# 🎯 Business Objectives

- Analyze app performance across different categories
- Identify factors influencing app ratings and user engagement
- Understand install trends and application popularity
- Compare free vs paid applications
- Build an interactive dashboard for data-driven insights

---

# 🛠️ Tech Stack

**Programming Language**
- Python

**Data Analysis & Visualization**
- Pandas
- NumPy
- Matplotlib
- Seaborn

**Database & Querying**
- Google BigQuery
- SQL

**Dashboard & Reporting**
- Looker Studio

**Tools**
- Jupyter Notebook
- Git & GitHub

---

# 📂 Project Structure

Google-PlayStore-Analytics
│
├── dashboard
│ ├── Dashboard Screenshots
│
├── notebooks
│ ├── EDA.ipynb
│ ├── data_cleaning.ipynb
│ └── feature_engineering.ipynb
│
├── sql
│ └── bigquery_queries.sql
│
├── requirements.txt
└── README.md


# 🔄 Project Workflow

## 1. Data Collection

The dataset contains Google Play Store application details:

- Application name
- Category
- Rating
- Reviews
- Number of installs
- Size
- Type (Free/Paid)
- Price
- Content rating

---

## 2. Data Cleaning

Performed data preprocessing including:

✔ Removed duplicate records  
✔ Handled missing values  
✔ Converted ratings and installs into numerical format  
✔ Standardized app size units  
✔ Cleaned pricing and categorical columns  

---

## 3. Exploratory Data Analysis

Analyzed:

- App distribution across categories
- Rating patterns
- Most popular applications
- Install trends
- Free vs paid app performance
- Category-wise insights

---

## 4. SQL Analysis

Used Google BigQuery to perform analytical queries and extract meaningful insights from the cleaned dataset.

---

📁 Dataset

The dataset contains Google Play Store application and user review information.

Due to size and repository management practices, raw CSV files are not included. The analysis notebooks contain the complete workflow used for cleaning and processing the data.


# 📊 Dashboard Preview

<img src="screenshots/dashboard_screenshot01.png" width="900">


---

# 📈 Key Insights

- Free applications dominate the Google Play Store ecosystem.
- A few categories contribute significantly to overall installs.
- Applications with higher review counts generally show stronger user engagement.
- App ratings vary across categories and user adoption levels.
- Paid applications represent a smaller portion of the marketplace.

---

# 🔗 Interactive Dashboard

Looker Studio Dashboard:

https://datastudio.google.com/reporting/2e514814-c2da-441e-a209-86c31150bd06

---

# 🚀 How to Run Locally

Clone the repository:

```bash
git clone https://github.com/<username>/Google-PlayStore-Analytics.git
