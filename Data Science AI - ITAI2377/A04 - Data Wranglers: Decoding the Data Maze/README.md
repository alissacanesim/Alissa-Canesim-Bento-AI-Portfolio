
# A04 – Data Wranglers: Decoding the Data Maze

## Overview

This collaborative project focused on designing a data preprocessing strategy for a deep learning model intended to predict customer churn in a streaming service.

## Methodology

Our team identified five major data quality issues in structured customer profiles and proposed corresponding preprocessing techniques:

| Data Quality Issue | Proposed Technique |
|---|---|
| Missing and placeholder ages | Group-wise median imputation and missingness indicators |
| Inconsistent location strings | Data standardization and categorical encoding |
| Inconsistent subscription and payment labels | Controlled vocabulary, ordinal and one-hot encoding |
| Duplicate customer accounts | Entity resolution and deduplication |
| Invalid values and contradictory dates | Rule-based validation, winsorization, and scaling |

The preprocessing strategy was refined through a stress test focused on preventing data leakage.

## Results

Our team designed a five-stage preprocessing pipeline:

1. Validate data.
2. Deduplicate records.
3. Split the dataset.
4. Fit preprocessing transformations on training data only.
5. Apply transformations to validation and test data.

The proposed pipeline aims to improve data reliability, model robustness, training efficiency, and evaluation integrity.

## Learning Outcomes

- Data quality assessment.
- Data preprocessing and feature engineering.
- Missing value and outlier handling.
- Data leakage prevention.
- Technical communication and collaborative problem-solving.

## Tools and Requirements

This project focused on conceptual preprocessing design rather than code implementation. No model was trained, and no external dataset or programming dependencies were required.

## Files

- [Written Report](./A04-Written-Report.docx)
- [Interactive Presentation](./A04-Presentation.html)
- [Triage Room Activity](./A04-Triage-Room.docx)

## Attribution

Completed collaboratively by Team 02Red Panda as part of ITAI 2377, using instructor-provided materials.
