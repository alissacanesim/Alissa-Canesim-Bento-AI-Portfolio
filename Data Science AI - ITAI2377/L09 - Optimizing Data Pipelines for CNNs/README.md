
# L09 – Optimizing Data Pipelines for CNNs

## Overview

This lab explores efficient data pipelines, architecture-specific preprocessing techniques, and data quality challenges in machine learning systems.

## Methodology

- Split the dataset into training, validation, and test sets.
- Optimized input pipelines using caching, shuffling, batching, and prefetching.
- Trained two CNN models with and without image augmentation.
- Analyzed class imbalance and computed balanced class weights.
- Implemented text tokenization, padding, masking, and overlapping chunks.
- Evaluated annotation quality using Cohen's kappa.
- Investigated the impact of label noise on classification accuracy.
- Implemented a brightness-based data drift alert.

## Results

| Experiment | Result |
|---|---|
| Naive pipeline – second pass | 0.65 seconds |
| Optimized pipeline – second pass | 0.25 seconds |
| Validation accuracy without augmentation | 66.97% |
| Validation accuracy with augmentation | 61.89% |
| Raw labeler agreement | 80% |
| Cohen's kappa | 0.68 |
| Test accuracy on normal images | 62.36% |
| Test accuracy on darker images | 28.00% |

## Key Findings

- Pipeline optimization reduced second-pass processing time by approximately 61.5%.
- Image augmentation did not improve validation accuracy in this training run.
- Increasing label noise reduced classification performance.
- Changes in image brightness significantly affected model accuracy, demonstrating the importance of production monitoring.

## Learning Outcomes

- Efficient data pipeline design.
- CNN training and image augmentation.
- Class imbalance management.
- Natural language preprocessing.
- Annotation quality assessment.
- Data drift detection and monitoring.
- Critical evaluation of model performance.

## Technologies & Requirements

- Python
- Google Colab
- TensorFlow/Keras
- TensorFlow Datasets
- NumPy
- Scikit-learn
- Matplotlib

## Datasets

- [TensorFlow Flowers](https://www.tensorflow.org/datasets/catalog/tf_flowers): 3,670 images across five flower categories.
- Scikit-learn Digits: handwritten digit images used for label noise experiments.
- Synthetic text and annotation samples defined within the notebook.

## How to Run

Open the notebook in Google Colab and execute the cells sequentially. The required datasets are loaded automatically.

## Files

- [Jupyter Notebook](./L09-Optimizing-Data-Pipelines-for-CNNs.ipynb)

## Attribution

Completed individually as part of ITAI 2377 using an instructor-provided notebook template. AI assistance is documented in the notebook.
