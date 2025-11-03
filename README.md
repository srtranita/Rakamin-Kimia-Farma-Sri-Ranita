# Rakamin-Kimia-Farma-Sri-Ranita

# 💊 Kimia Farma Big Data Analytics — Business Performance Dashboard (2020–2023)

### 📊 Overview
This project analyzes the **business performance of PT Kimia Farma Tbk**, one of Indonesia’s leading state-owned pharmaceutical companies.  
Using **Google BigQuery** for data integration and **dashboard visualization**, the analysis provides insights into **sales trends, profit growth, branch performance**, and **customer satisfaction** from **2020 to 2023**.

---

## 🏢 About the Company
PT **Kimia Farma Tbk** was established in **1817** and is one of Indonesia’s oldest and largest pharmaceutical companies.  
It focuses on the **production, distribution, and retail** of medicines and health supplements through a nationwide network.  
The company’s **vision** is to become a trusted healthcare provider that contributes to public health, while its **values** include:
- Integrity  
- Quality  
- Innovation  
- Customer Focus  
- Social Responsibility  

---

## 🎯 Project Objectives
Kimia Farma aims to:
1. Optimize business performance through **data-driven decision-making**.  
2. Integrate fragmented datasets into one analytical table.  
3. Develop a **dashboard** to monitor key metrics such as **sales, profit, and customer satisfaction**.  

---

## 🧩 Data Sources
The following datasets were used:
| Dataset | Description |
|----------|--------------|
| `kf_final_transaction` | Records of transactions (sales, discounts, customers). |
| `kf_inventory` | Inventory levels and stock movements per product. |
| `kf_kantor_cabang` | Branch information, location, and operational metrics. |
| `kf_product` | Product details, categories, and pricing. |

---

## 🏗️ Data Processing in BigQuery
1. **Import Datasets**  
   All datasets were imported into a BigQuery project named `FP-Rakamin-KF-SriRanita`, under a dataset called `kimia_farma`.

2. **Create Analytical Table**  
   A new table, `table_analytics`, was built by joining transaction, product, and branch data.  
   The table includes:
   - Transaction details (date, price, discount)
   - Product and branch information
   - Derived metrics: net sales, profit category, transaction ratings, etc.
