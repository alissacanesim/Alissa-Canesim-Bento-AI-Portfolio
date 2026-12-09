
# Final – TableSide: Domain-Specific AI Assistant

## Overview

TableSide is a retrieval-augmented AI assistant designed to support fine-dining servers with accurate, source-grounded information about menu items, allergens, wine pairings, and restaurant service procedures.

This project represents the implementation phase of the assistant designed during the midterm, transforming the original proposal into a functional prototype.

## Core Functionalities

- Menu and ingredient lookup.
- Allergen and dietary screening.
- Wine pairing recommendations.
- Restaurant service guidance.
- Interactive chatbot interface.

## Methodology

- Implemented data cleaning, normalization, categorical encoding, and missing value handling.
- Developed domain-specific features for dishes, allergens, and wines.
- Conducted feature importance analysis and data quality assessments.
- Combined MiniLM embeddings, FAISS vector search, and TF-IDF for hybrid information retrieval.
- Implemented deterministic allergen screening and feature-based wine recommendations.
- Developed an interactive interface using Gradio.
- Evaluated system performance against multiple baseline approaches.

## Results and Evaluation

- Achieved zero false-safe allergen responses in the reported evaluation.
- Evaluated allergen screening across 595 test questions.
- Exceeded the original retrieval Recall@4 target of 90%.
- Improved retrieval performance compared with the dense-only baseline.
- Evaluated wine recommendations against reference pairings.

The evaluation also identified limitations involving misspelled dish names, entity matching, and the absence of real-world user testing.

## Responsible AI Considerations

- Deterministic allergen screening.
- Source-grounded responses with citations.
- Template-based responses to reduce hallucination risks.
- Data de-identification and privacy considerations.
- Mandatory kitchen confirmation for allergy-related questions.
- Human oversight and uncertainty management.

TableSide is an educational prototype and is not intended to replace professional judgment or food safety verification.

## Technologies & Requirements

- Python
- Google Colab
- Pandas and NumPy
- Scikit-learn
- Sentence Transformers (all-MiniLM-L6-v2)
- FAISS
- TF-IDF
- Matplotlib
- Gradio

## Dataset

The project uses a de-identified restaurant knowledge base, representing a fictional restaurant named Saffron Table.

The knowledge base includes menu items, ingredients, allergen information, beverages, wine descriptions, restaurant service procedures, and staff training materials.

## Learning Outcomes

- End-to-end AI system development.
- Data preprocessing and feature engineering.
- Hybrid semantic information retrieval.
- Data quality assessment and validation.
- Model evaluation and baseline comparison.
- AI safety and responsible system design.
- Collaborative project development.

## How to Run

Open the Jupyter Notebook in Google Colab and execute the cells sequentially to reproduce the preprocessing, feature engineering, assistant implementation, and evaluation.

Internet access is required to install dependencies and download the pre-trained embedding model.

## Team

Group 02Red Panda

- Alissa Canesim Bento
- Denae Faith Liong
- Kaito Raymundo
- Sahan Kurt

## Attribution

Collaborative final project completed as part of ITAI 2377 – Data Science for AI and Robotics at Houston City College.
