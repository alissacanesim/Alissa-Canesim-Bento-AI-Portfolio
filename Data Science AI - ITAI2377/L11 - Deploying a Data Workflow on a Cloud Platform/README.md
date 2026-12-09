
# L11 – Deploying a Data Workflow on a Cloud Platform

## Overview

This lab simulates a cloud-based data workflow for FreshMart, a fictional grocery chain, focusing on event-driven processing, data quality, cloud security, and cost management.

## Methodology

- Classified cloud service models and analyzed shared responsibility.
- Compared CapEx and OpEx, including on-demand and spot pricing.
- Simulated object storage and event-driven serverless processing.
- Implemented data cleaning, aggregation, and quality validation.
- Designed a quarantine mechanism for invalid data.
- Loaded processed data into a SQLite warehouse.
- Implemented cost forecasting and automated budget alerts.
- Developed and tested a least-privilege access policy.

## Results

| Metric | Result |
|---|---:|
| Service model classification | 6/6 correct |
| Least-privilege access tests | 6/6 passed |
| Simulated monthly cost | $552.03 |
| Budget alert threshold | 80% |
| Alert for $600 budget | Triggered |
| Alert for $5,000 budget | Not triggered |

## Cloud Architecture Design

Designed a conceptual AWS workflow for a startup using:

- Amazon S3
- AWS Lambda
- AWS Glue
- Amazon Athena / Redshift
- Amazon EventBridge Scheduler
- AWS Budgets

The platform selection considered scalability, cost efficiency, security, and existing team expertise.

## Learning Outcomes

- Cloud computing and service models.
- Event-driven data architecture.
- Serverless processing.
- Data quality and quarantine mechanisms.
- Cloud cost optimization.
- Identity and Access Management (IAM).
- Least-privilege security and data governance.

## Technologies & Requirements

- Python
- Google Colab
- Pandas and NumPy
- SQLite and SQL
- Matplotlib
- Python standard libraries

## Dataset

Synthetic FreshMart sales data generated directly within the notebook.

## How to Run

Open the notebook in Google Colab and execute the cells sequentially. No external datasets, cloud accounts, or access credentials are required.

## Files

- [Jupyter Notebook](./L11-Cloud-Data-Workflow.ipynb)

## Attribution

Completed individually as part of ITAI 2377 using an instructor-provided notebook template.

The cloud workflow and pricing models are educational simulations, not actual cloud deployments or commercial pricing estimates.
