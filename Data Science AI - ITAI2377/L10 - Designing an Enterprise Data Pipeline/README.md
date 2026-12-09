
# L10 – Designing an Enterprise Data Pipeline

## Overview

This lab simulates an enterprise data pipeline for FreshMart, a fictional grocery chain that retrains a demand forecasting model daily.

The project covers the complete data lifecycle, from ingestion and storage to model training, validation, and deployment orchestration.

## Methodology

- Implemented batch and incremental data ingestion using watermarks.
- Simulated a data lake and a SQLite data warehouse.
- Applied SQL-based data cleaning through an ELT workflow.
- Enforced data contracts with completeness, uniqueness, and range checks.
- Created point-in-time correct features to prevent target leakage.
- Trained a Linear Regression model using a time-based split.
- Registered model metadata and a data snapshot identifier.
- Implemented DAG orchestration with task dependencies, retries, and a deployment gate.

## Results

| Metric | Result |
|---|---:|
| Full ingestion | 726 rows |
| Incremental ingestion | 24 rows |
| Cleaned dataset | 712 rows |
| Feature records | 628 |
| Training records | 437 |
| Testing records | 191 |
| Test MAE | 5.60 units |
| MAE with target leakage | 0.00 units |

The data contract successfully rejected invalid raw data and approved the cleaned dataset. The leakage experiment demonstrated how improper feature engineering can produce misleading evaluation results.

## Enterprise Pipeline Design

Designed a conceptual real-time fraud detection pipeline for banking transactions, incorporating:

- Streaming ingestion and Change Data Capture (CDC).
- Lakehouse architecture and feature stores.
- Real-time feature processing and online inference.
- Workflow orchestration and automated retraining.
- Data contracts, latency monitoring, and drift alerts.

## Learning Outcomes

- Enterprise data pipeline architecture.
- ETL and ELT workflows.
- Data quality and governance.
- Point-in-time correctness and leakage prevention.
- Model registry and data versioning.
- Workflow orchestration and deployment validation.
- Production AI monitoring.

## Technologies & Requirements

- Python
- Google Colab
- Pandas and NumPy
- SQLite and SQL
- Scikit-learn
- Matplotlib
- Graphlib
- Hashlib

## Dataset

Synthetic FreshMart order and weather data generated directly within the notebook. No external dataset is required.

## How to Run

Open the notebook in Google Colab and execute the cells sequentially. The datasets, warehouse, feature table, and model registry are generated automatically.

## Files

- [Jupyter Notebook](./L10-Enterprise-Data-Pipeline.ipynb)

## Attribution

Completed individually as part of ITAI 2377 using an instructor-provided notebook template.
