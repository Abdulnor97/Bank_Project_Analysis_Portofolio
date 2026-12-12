# Bank Transactions Analysis | SQL & Power BI

## Project Overview

How does a bank's daily activity change over time? Which branches handle the most money? And are some borrowers more likely to struggle with loan repayments?

This project explores these questions using a dataset of **5 million banking transactions** covering 2023–2025.

The goal was to turn a large collection of banking records into useful insights that help explain customer activity, branch performance, and lending risks.

The analysis was carried out using PostgreSQL, SQL, and Power BI.

> **Note:** This is a synthetic dataset created for learning and portfolio purposes. It does not contain real customer or banking information.

## Dataset at a Glance

The project includes five connected datasets:

| Dataset | Records |
|---|---:|
| Transactions | 5,000,000 |
| Accounts | 130,000 |
| Customers | 100,000 |
| Loans | 20,000 |
| Branches | 20 |

## Tools Used

- **PostgreSQL:** Database management and querying.
- **SQL:** Data cleaning, analysis, and answering business questions.
- **pgAdmin:** Managing and querying the PostgreSQL database.
- **VS Code:** Writing and organising SQL scripts and project files.
- **Power BI:** Creating visualisations and interactive dashboards.
- **GitHub:** Documenting and showcasing the project.

---

## What Did the Data Reveal?

### 1. Banking Activity Over Time

**Business Question:** How do deposits and withdrawals change month by month?

The first analysis explored how transaction activity changed throughout the three years, including the amount deposited and withdrawn each month.

[View SQL Query](./Bank_Project_Portofolio/project_sql/1_monthly_transaction_trends.sql)

![Monthly Transaction Trends](./Bank_Project_Portofolio/Images/1_monthly_trends.png)

**Key Findings:**

- Monthly transaction volume increased from 72,541 in January 2023 to 209,119 in December 2025.
- Total deposits were approximately **$205.8 million**.
- Total withdrawals were approximately **$198.2 million**.
- December recorded the highest transaction activity.

**What this tells us:** Banking activity grew considerably during the period, showing an increase in the use of banking services.

### 2. Branch Performance

**Business Question:** Which branches have the most transactions and money?

This analysis compared branches based on the number of successful transactions and the total amount of money they handled.

[View SQL Query](./Bank_Project_Portofolio/project_sql/2_top_branches.sql)

![Top Branches](./Bank_Project_Portofolio/Images/2_top_branches.png)

**Key Findings:**

- The four highest-ranking branches by transaction value were all located in Mogadishu.
- Mogadishu accounted for approximately **41%** of the total money moved.
- Hargeisa accounted for approximately **20%**.

**What this tells us:** Banking activity was concentrated in Mogadishu, with Hargeisa also representing a significant share.

### 3. Customer Transaction Channels

**Business Question:** Which channels do customers use, and is it changing?

Customers can access banking services through different channels. This analysis examined which channels were used most and how usage changed from year to year.

[View SQL Query](./Bank_Project_Portofolio/project_sql/3_channel_usage.sql)

![Channel Usage](./Bank_Project_Portofolio/Images/3_channel_usage.png)

**Key Findings:**

- Mobile App transactions represented approximately **51%** of channel activity.
- The overall channel mix remained relatively stable across the years.
- Approximately **1%** of transactions had a missing channel value.

**What this tells us:** Mobile banking was the most widely used channel in the dataset, highlighting the importance of digital banking services.

### 4. Loan Default Risk

**Business Question:** Which borrowers are more likely to default?

This analysis compared loan repayment outcomes across customer income groups to understand whether income levels were associated with different default rates.

[View SQL Query](./Bank_Project_Portofolio/project_sql/5_loan_default_risk.sql)

![Loan Default Risk](./Bank_Project_Portofolio/Images/5_loan_default_risk.png)

**Key Findings:**

- Customers earning below $300 per month had a default rate of **19.3%**.
- The $300–$599 income group had a default rate of **6.9%**.
- Customers with unknown income information had a default rate of **13.2%**.
- The overall loan default rate was approximately **10.7%**.

**What this tells us:** The lowest-income group had the highest observed default rate. Income information may therefore be useful when assessing lending risk.

### 5. Top Deposit Customers by Branch

**Business Question:** Who are the top three depositors in each branch?

This analysis identified the three customers with the highest successful deposit totals in each branch.

[View SQL Query](./Bank_Project_Portofolio/project_sql/4_top_customers.sql)

The results covered **20 branches and 60 customer rankings**.

**Selected Findings:**

| Branch             | Customer ID | Total Deposits |
|:-------------------|------------:|---------------:|
| Hargeisa Branch 2  | 29846       | $183,816.97    |
| Mogadishu Branch 3 | 47568       | $150,114.30    |
| Garowe Branch 1    | 68759       | $131,620.70    |
| Mogadishu Branch 4 | 43430       | $86,817.39     |

**What this tells us:** Deposit activity varied across branches, and identifying high-value depositors can help a bank better understand its customer relationships.

---

## Final Thoughts

This project demonstrates how banking data can be used to answer practical business questions.

The analysis highlighted several important patterns:

- 📈 Transaction activity grew over the three-year period.
- 🏦 Mogadishu branches handled a substantial share of the total transaction value.
- 📱 Mobile App was the leading transaction channel.
- 💳 Lower-income borrowers showed a higher observed loan default rate.
- 👥 A small group of customers ranked among the highest depositors in their respective branches.

The project helped me strengthen my SQL skills, practise analysing large datasets, and communicate findings in a way that supports better business understanding.

## Project Structure

```text
Bank_Project_Portofolio/
│
├── README.md
│
├── SQL/
│   ├── Q1_monthly_transactions.sql
│   ├── Q2_top_branches.sql
│   ├── Q3_channel_usage.sql
│   ├── Q4_top_depositors.sql
│   └── Q5_loan_default_risk.sql
│
└── Images/
    ├── 1_monthly_trends.png
    ├── 2_top_branches.png
    ├── 3_channel_usage.png
    └── 5_loan_default_risk.png
```
