
# L05 – Data Preprocessing for Generative AI

## Overview

This lab explores text preprocessing and semantic representations for generative AI applications through a comparative analysis of GloVe and BERT embeddings.

## Methodology

- Loaded, cleaned, and explored 1,623 BBC News articles across five categories.
- Applied text cleaning, tokenization, stop-word removal, and lemmatization.
- Generated 100-dimensional GloVe and 768-dimensional BERT embeddings.
- Created a balanced sample of 25 articles for comparative analysis.
- Applied L2 normalization and cosine similarity.
- Evaluated embedding quality using category separation, Silhouette Score, and nearest-neighbor accuracy.

## Results

| Metric | GloVe | BERT |
|---|---:|---:|
| Embedding dimensions | 100 | 768 |
| Nearest-neighbor accuracy | 84% | 96% |

GloVe achieved a higher Silhouette Score of 0.2889, while BERT demonstrated stronger category separation and nearest-neighbor performance.

These findings highlight the importance of model-specific preprocessing and using multiple evaluation metrics.

## Learning Outcomes

- Natural language preprocessing.
- Static and contextual word embeddings.
- Semantic similarity and embedding evaluation.
- Balanced data sampling.
- Bias awareness and ethical considerations in NLP.
- Applications in semantic search and retrieval-augmented generation (RAG).

## Technologies & Requirements

- Python
- Google Colab
- Pandas and NumPy
- NLTK
- Gensim
- Hugging Face Transformers
- PyTorch
- Scikit-learn
- Matplotlib and Seaborn

## Dataset

BBC News dataset, accessed through the [course dataset repository](https://github.com/patitimoner/itai2377-datasets).

Pre-trained models:
- GloVe: glove-wiki-gigaword-100
- BERT: bert-base-uncased

## How to Run

Open the Jupyter Notebook in Google Colab and execute the cells sequentially. Internet access is required to download the dataset, dependencies, and pre-trained models.

## Files

- [Jupyter Notebook](./L05-Data-Preprocessing-for-Generative-AI.ipynb)
- [Reflective Journal](./L05-Reflective-Journal.pdf)

## Attribution

Completed individually as part of ITAI 2377 using an instructor-provided notebook template and pre-trained embedding models.
