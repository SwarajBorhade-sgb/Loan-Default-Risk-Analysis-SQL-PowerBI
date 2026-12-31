# 🏦 Loan Default Risk Analysis | SQL & Power BI

An end-to-end **Credit Risk & Loan Default Analysis** project combining **MySQL** for risk segmentation and **Power BI** for interactive executive reporting. The dashboard evaluates **601 loan applications** and **146 defaults (24% default rate)** to identify key risk drivers across borrower profiles and loan characteristics.

---

## 📸 Dashboard Preview
![Loan Default Risk Analysis Dashboard](<img width="1377" height="776" alt="Screenshot 2027-01-01 010824" src="https://github.com/user-attachments/assets/22df4f8c-298f-4c0c-866b-ad64481ab348" />
)

*(Upload a high-res screenshot of your final Power BI page as `dashboard/dashboard_preview.png` so it renders here automatically.)*

---

## 📌 Business Objectives
This analysis answers core credit underwriting and portfolio risk questions:
1. **Overall Default Risk:** What is the overall loan default rate across the portfolio, and how does it vary by credit score bucket (`520–599`, `600–649`, `650–699`, `700–749`, `750+`)?
2. **Debt-to-Income (DTI) Impact:** How strongly does a borrower's DTI ratio correlate with default probability?
3. **Loan Purpose & Size:** Which loan purposes carry the highest default rates, and does the average loan amount differ meaningfully between defaulted and non-defaulted loans?
4. **Employment Risk:** How do employment status and tenure (`<2 years`, `2–5 years`, `6–10 years`, `10+ years`) affect repayment risk?

---

## 📊 Key Metrics (Portfolio Snapshot)
| Metric | Value |
| :--- | :--- |
| **Total Loans** | 601 |
| **Total Defaults** | 146 |
| **Overall Default Rate** | 24% |
| **Average Credit Score** | 704.95 |
| **Average Loan Amount** | $22.15K |
| **Average Annual Income** | $64.47K |

---

## 💡 Key Business Insights
* **Credit Score:** The highest default risk is concentrated in the **520–599** credit score bucket.
* **DTI Ratio:** There is a strong positive relationship between Debt-to-Income ratio and default risk. Default rates spike sharply above 40%—**a 40% DTI cutoff is recommended** for tighter underwriting review.
* **Loan Purpose:** **Wedding** loans carry the highest default rate (**~32%**), followed by Home Improvement and Auto Loans.
* **Loan Amount:** Average loan amount shows minimal difference between defaulted and non-defaulted loans, indicating borrower capacity (DTI & credit score) matters more than ticket size alone.
* **Employment Status:** **Part-Time** and **Self-Employed** borrowers exhibit higher default rates compared to Full-Time and Contract workers.

---

## 🛠️ Tools & Technical Approach
* **SQL (MySQL):** Data exploration, `JOIN`s between `loan_applications` and `borrower_profiles`, `CASE` statements for bucketing credit scores, DTI ratios, and employment tenure, and aggregations for default rate percentages.
* **Power BI Desktop:** Star-schema data modeling (`borrower_id` relationship), Power Query conditional columns for dynamic bucketing, DAX measures, interactive `Employment Status` button slicer, and executive KPI card layout.

---

## 📁 Project Files
* **`sql/loan_default_risk_analysis_Sql.sql`** – Complete MySQL queries answering all risk analysis questions.
* **`dashboard/Loan_Default_Risk_Analysis.pbix`** – Interactive Power BI Desktop report.
* **`data/loan_applications.csv` & `data/borrower_profiles.csv`** – Source datasets.
* **`data/Overall default.csv`** – Exported summary table.

---

## 🚀 How to Use
1. Clone this repository or download the `.pbix` file.
2. Open `dashboard/Loan_Default_Risk_Analysis.pbix` in **Power BI Desktop**.
3. Use the **Employment Status** slicer on the left panel to dynamically filter all KPI cards and risk charts across the portfolio.
4. Click **Clear all slicers** to reset back to the full 601-loan portfolio view.

---

## 👤 Author
**Swaraj Borhade**  
Data Analyst | BFSI & Financial Services  
[GitHub](https://github.com/SwarajBorhade-sgb) • [LinkedIn](https://www.linkedin.com/in/swaraj-borhade-921a411a4/)
