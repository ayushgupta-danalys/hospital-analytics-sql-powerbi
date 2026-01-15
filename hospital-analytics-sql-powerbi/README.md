# 🏥 Hospital Analytics Project

End-to-end hospital data analytics project using SQL and Power BI.

---

## 📌 Overview

This project demonstrates how raw hospital data is cleaned using SQL, transformed into trusted tables, and visualized in Power BI to generate operational and financial insights.

The focus is on **data quality, business rules, and clear reporting**, not just dashboards.

---

## 🧱 Data Pipeline

Raw CSV Data  
→ SQL Cleaning & Validation  
→ Trusted Tables  
→ Power BI Dashboard

Each stage is handled separately to maintain data accuracy.

---

## 📁 Repository Structure

hospital-analytics/
│
├── 01_raw_data/          # Original unclean data
├── 02_sql_cleaning/      # SQL scripts for data cleaning & rules
├── 03_trusted_tables/    # Clean, analytics-ready tables
├── 04_powerbi/           # Power BI dashboard & screenshots
└── README.md

---

## 🧹 SQL Data Cleaning

Data issues handled using SQL:
- Duplicate records
- Invalid age and experience values
- Inconsistent doctor and department names
- Missing or partial payment data
- Date and referential integrity checks

---

## ✅ Trusted Tables

Final trusted tables:
- trusted_patients
- trusted_doctors
- trusted_appointment
- trusted_bill

Only these tables are used for reporting.

---

## 📊 Power BI Dashboard

The Power BI dashboard is built using trusted data only.

### Dashboard Pages:
1. **Overview** – Patients, doctors, appointments, department analysis  
2. **Doctor Performance** – Appointments per doctor  
3. **Billing & Revenue** – Payments, pending amount, payment modes

Key KPIs are created using **DAX measures**, not calculated columns.

---

## 🛠 Tools Used

- SQL  
- Power BI  
- CSV  
- GitHub  

---

## 🎯 Outcome

This project shows a structured, real-world approach to data analytics — from raw data to decision-ready dashboards.
