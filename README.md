# Governed Clinical Outcomes Pipeline 🏥🛡️

## 📌 Project Overview
This project demonstrates an end-to-end clinical intelligence architecture. I have engineered a pipeline that moves raw healthcare data from a **PostgreSQL database** into a **Power BI Executive Dashboard**, specifically designed to monitor hospital readmission rates.

The core of this project is **Data Governance**. In a landscape governed by GDPR and the European Health Data Space (EHDS), I have implemented security measures to ensure that sensitive patient information is protected while still providing actionable insights for hospital leadership.

---

## 🛠️ The Technology Stack
* **Database Layer:** PostgreSQL (Data Storage & Secure Views)
* **Logic Layer:** SQL (Data Transformation & Masking)
* **Analytics Layer:** Power BI Desktop (DAX, UI/UX Design, RLS)
* **Security Layer:** Row-Level Security (RLS) & PII Anonymization

---

## 🏗️ Data Architecture & Governance
To mimic a real-world regulated environment, I built a two-tier data access model:

### 1. The PostgreSQL Secure View
Instead of connecting Power BI directly to raw patient tables (which contain names and full IDs), I created a **Governed View**. 
* **Purpose:** This masks Personally Identifiable Information (PII).
* **Benefit:** It ensures the "Principle of Least Privilege"—only the data needed for analysis is imported into the BI tool.

### 2. Row-Level Security (RLS)
I implemented a **Regional Auditor** security role. 
* When this role is active, the dashboard automatically filters all metrics based on the user's assigned geographic postcode.
* This proves the system can be deployed across multiple hospital regions without data "leakage" between jurisdictions.
