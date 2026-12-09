
# Midterm – TableSide: Domain-Specific AI Assistant

## Overview

TableSide is a proposed Retrieval-Augmented Generation (RAG) assistant designed to support fine-dining servers with accurate, source-grounded information during restaurant service.

## Core Functionalities

- Menu and ingredient lookup.
- Allergen and dietary screening.
- Wine and beverage pairing recommendations.
- Steps-of-service coaching.
- TABC alcohol-service guidance.

## Proposed Architecture

The system combines semantic retrieval, structured database queries, feature-based recommendations, and LLM-generated responses.

- Structured data processing and schema validation.
- Text normalization, chunking, and metadata extraction.
- 384-dimensional MiniLM embeddings and FAISS vector indexing.
- SQLite-based allergen lookup.
- Feature-based wine pairing.
- Data quality gates and source-grounded responses.

## My Contribution

- Led the Data Requirements Analysis.
- Researched and identified relevant data sources.
- Defined data types, volume, update frequency, and quality requirements.
- Identified potential data challenges and mitigation strategies.
- Designed the relational data schema and its visual representation.

## Proposed Evaluation Framework

| Metric | Target |
|---|---:|
| Allergen accuracy | 100% |
| Retrieval Recall@4 | 90% |
| Answer faithfulness | 95% |
| Pairing acceptance | 75% |
| Response latency | Under 5 seconds |

These benchmarks represent proposed evaluation targets rather than measured results.

## Responsible AI Considerations

- Deterministic allergen lookup instead of LLM-generated safety answers.
- Mandatory kitchen confirmation for allergy-related questions.
- Hallucination mitigation through source-grounded retrieval.
- Data privacy and human oversight.
- Responsible alcohol-service guidance.

## Proposed Technical Stack

- Python and Google Colab
- Pandas and NumPy
- SQLite
- spaCy and NLTK
- Sentence Transformers (all-MiniLM-L6-v2)
- FAISS
- Scikit-learn
- Gradio

## Learning Outcomes

- Domain-specific AI system design.
- Data requirements analysis and relational modeling.
- Retrieval-Augmented Generation architecture.
- Data quality and governance.
- AI safety and evaluation planning.
- Collaborative project development.

## Files

- [TableSide Project Plan](./Midterm-TableSide-Project-Plan.pdf)

## Team

Group 02Red Panda

- Alissa Canesim Bento
- Denae Faith Liong
- Kaito Raymundo
- Sahan Kurt

## Attribution

Collaborative midterm project completed as part of ITAI 2377.

This document represents the planning and design phase of the proposed AI assistant.
