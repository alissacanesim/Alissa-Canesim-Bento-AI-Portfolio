
# L08 – Predicting Video Game Sales Success with Machine Learning

## Overview

This lab explores an end-to-end machine learning workflow using a Decision Tree classifier to predict whether a video game will exceed one million units in global sales.

## Methodology

- Explored a dataset containing 16,598 video game sales records.
- Handled missing values and encoded categorical variables.
- Applied feature engineering and analyzed class imbalance.
- Trained a Decision Tree classifier using an 80/20 stratified train-test split.
- Performed five-fold cross-validation and hyperparameter tuning using GridSearchCV.
- Evaluated model performance through confusion matrices, ROC curves, and feature importance.

## Results

| Metric | Initial Model | Tuned Model |
|---|---:|---:|
| Accuracy | 99.97% | 99.91% |
| Precision | 99.76% | 99.51% |
| Recall | 100% | 99.76% |
| F1 Score | 99.88% | 99.64% |
| ROC-AUC | 0.9998 | 1.0000 |

Cross-validation produced a mean accuracy of 93.35%, with a standard deviation of 10.31%.

## Limitations and Critical Analysis

The near-perfect test results were largely explained by target leakage. Total Regional Sales accounted for approximately 99.80% of the tuned model's feature importance, nearly reconstructing the target-defining variable.

A reliable pre-release prediction model would require removing sales-related features and incorporating information available before launch.

## Learning Outcomes

- Supervised machine learning and binary classification.
- Data preprocessing and feature engineering.
- Model validation and hyperparameter optimization.
- Class imbalance and evaluation metrics.
- Target leakage detection and model interpretability.

## Technologies & Requirements

- Python
- Google Colab
- Pandas and NumPy
- Scikit-learn
- Matplotlib and Seaborn
- Requests

## Dataset

[Video Game Sales Dataset – Kaggle](https://www.kaggle.com/datasets/gregorut/videogamesales)

## How to Run

Open the Jupyter Notebook in Google Colab and execute all cells sequentially. The dataset is downloaded automatically.

## Files

- [Jupyter Notebook](./L08-Video-Game-Sales-Prediction.ipynb)
- [Reflective Journal](./L08-Reflective-Journal.pdf)

## Attribution

Completed individually as part of ITAI 2377 using an instructor-provided notebook template.
