# 🏦 End-to-End Credit Risk & Customer Segmentation Analysis
### *A FinTech Case Study using SQL, Excel & Power BI*

![Power BI Dashboard](C:\Users\siddh\Desktop\Credit Risk Dataset/dashboard_screenshot.png)
<img width="1401" height="807" alt="image" src="https://github.com/user-attachments/assets/70bd0d6e-6ff6-4e9e-91ff-6a5b464cd7ff" />

*(Snapshot of the Interactive Dashboard built for this project)*

---

## 📖 Project Overview
In the domain of **FinTech and Digital Lending**, the primary challenge is minimizing **default risk** while maximizing **loan approvals**. This project simulates a real-world data analysis workflow to solve this "Balancing Act."

Using a dataset of **32,581 loan records**, I performed an end-to-end analysis to identify high-risk borrower segments and recommend data-driven credit policy changes.

**🎯 Role Simulated:** FinTech Data Analyst  
**📂 Domain:** Banking / Financial Services  
**🛠️ Tools:** PostgreSQL, Power BI, Excel, PowerPoint  

---

## 📊 Key Business Insights & Recommendations
Through SQL-based exploratory analysis, the following patterns were uncovered:

1.  **The "Silent Killer" (Affordability Risk):**
    * Borrowers with a **Loan-to-Income Ratio > 0.4** had a default rate of **42%**, compared to the portfolio average of **21%**.
    * *Recommendation:* Implement hard caps on DTI ratios for low-income brackets.

2.  **History Repeats Itself:**
    * Applicants with a **prior default on file** were **3x more likely** to default again.
    * *Recommendation:* Introduce a "cooling-off" period for previously defaulted applicants.

3.  **The "Gold" Segment:**
    * **High Income (> $70k)** + **Home Owners** + **No History of Default** represented the safest and most profitable segment.
    * *Recommendation:* Target this group with pre-approved, low-interest premium loan products.

---

## 🛠️ Technical Workflow

### 1. Data Ingestion & Cleaning (SQL)
* Loaded raw data into **PostgreSQL**.
* Handled missing values (NULLs) in employment length and interest rates.
* Filtered out data anomalies (e.g., ages > 100).
* *See the SQL scripts in the `SQL_Scripts/` folder.*

### 2. Analysis & Exploration (SQL)
* Solved **15+ Business Questions** using complex queries.
* Used **CASE statements** to create risk buckets (Low/Medium/High Risk).
* Performed **Window Functions** for ranking and segmentation.

### 3. Visualization (Power BI)
* Designed a custom **"FinTech Professional"** theme.
* Created dynamic KPIs for **Total Volume**, **Default Rate**, and **Avg. Interest**.
* Visualized risk distribution by **Grade**, **Purpose**, and **Income**.

---

## 📂 Repository Structure

| Folder | Description |
| :--- | :--- |
| `SQL_Scripts/` | Contains all `.sql` files used for cleaning and analysis. |
| `PowerBI_Dashboard/` | The `.pbix` file and high-res screenshots of the dashboard. |
| `Presentation/` | A PDF version of the Executive Presentation slides. |
| `Dataset/` | Link to the raw dataset source. |

---

## 🚀 How to Use This Repo
1.  **SQL:** Run the scripts in `SQL_Scripts/` to recreate the database structure.
2.  **Power BI:** Open `Credit_Risk_Dashboard.pbix` to explore the interactive visuals.
3.  **Presentation:** View the PDF in `Presentation/` for the business summary.

---

## 👤 Author
**Siddhesh Salve** *Aspiring Data Analyst | SQL & Power BI Enthusiast* [LinkedIn Profile](https://www.linkedin.com/in/siddhesh-salve77/) | [Email](mailto:siddhesh.salve77@gmail.com)
