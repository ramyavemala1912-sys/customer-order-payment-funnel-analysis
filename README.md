# Customer Order & Payment Funnel Analysis
### B2C E-commerce Analytics | MySQL · Power BI

Project Overview: 

This project simulates the role of a Data Analyst at a US-based B2C e-commerce company. The goal is to analyze the customer order and payment funnel — from cart to payment completion — to identify drop-off patterns, payment failure causes, and regional performance trends.

The insights from this analysis are delivered through an automated Power BI dashboard that refreshes daily with no manual intervention.

---

## Business Problem

The business head raised concerns about revenue leakage due to payment failures and wanted answers to:

- Why are customers dropping off at the payment stage?
- Which payment methods are failing the most — and why?
- Are high-value orders more likely to fail?
- Which US regions have the highest failure rates?
- How is overall revenue trending month over month?

---

## 🗂️ Dataset

- **Source:** Simulated B2C e-commerce transaction data (US market)
- **Volume:** 50,000+ transaction records
- **Period:** Jan 2023 – Dec 2023
- **Tool:** MySQL

| Column | Description |
|---|---|
| `transaction_id` | Unique transaction identifier |
| `transaction_date` | Date and time of transaction |
| `customer_id` | Unique customer identifier |
| `customer_state` | US state of the customer |
| `product_category` | Category of product ordered |
| `payment_method` | Credit Card, Debit Card, PayPal, Apple Pay |
| `amount` | Transaction value in USD |
| `transaction_status` | Success / Failed / Pending |
| `failure_reason` | Reason for failure (NULL if successful) |
| `device_type` | Mobile, Desktop, Tablet |
| `is_new_customer` | 1 = New customer, 0 = Returning |

---

## 🔍 SQL Analysis

All queries are in [`analysis.sql`](./analysis.sql). Key analyses include:

1. Overall transaction summary — GMV, AOV, success and failure rates
2. Payment funnel drop-off — breakdown by transaction status
3. Failure rate by payment method — which method fails most
4. Failure reason breakdown — root cause of failures
5. Peak failure hours — time-of-day analysis
6. Failure by amount bucket — small vs medium vs large orders
7. Regional performance — top 10 US states by failure rate
8. Device type analysis — mobile vs desktop vs tablet
9. New vs returning customer failure rate
10. Month-over-Month revenue and failure trend
11. Top product categories by revenue

---

## 🛠️ Tools Used

| Tool | Purpose |
|---|---|
| MySQL | Database design, data storage, SQL analysis |
| Power BI | Dashboard development, KPI visualization |
| Power BI Service | Publishing and automated scheduled refresh |
| GitHub | Version control and project documentation |

---

## 💡 Key Insights

- Credit card failures accounted for the highest failure rate among all payment methods
- Large-value orders (> $200) had significantly higher failure rates than small orders
- Peak failure window was between 11 PM – 2 AM across all regions
- New customers were 2x more likely to experience payment failures than returning customers
- West Coast states (California, Oregon) showed the highest regional failure rates

---

## 📁 Project Structure
customer-order-payment-funnel-analysis/
│
├── schema.sql        # Table creation script
├── analysis.sql      # All KPI and business insight queries
└── README.md         # Project documentation

