# Tabula Muris Transcriptomic Analysis

## Overview

This repository contains a complete bulk RNA-seq analysis workflow using publicly available mouse liver transcriptomic data from the Tabula Muris project.

The project follows a standard RNA-seq workflow from raw sequencing reads to biological interpretation, including quality control, alignment, quantification, differential expression analysis, and functional enrichment.

The analyses were originally developed as independent assignments and later integrated into a single reproducible transcriptomics workflow.

---

## Workflow

```text
Raw FASTQ
    ↓
Quality Control (FastQC, MultiQC)
    ↓
Read Trimming (fastp)
    ↓
Alignment & Quantification
    ├── STAR
    ├── HISAT2
    ├── Salmon
    └── featureCounts
    ↓
Differential Expression Analysis
    ├── DESeq2
    └── edgeR
    ↓
Functional Enrichment
    ├── GO
    ├── KEGG
    ├── GSEA
    └── STRING
```

---

## Repository Structure

```text
.
├── 01_data_download_qc/
├── 02_alignment_quantification/
├── 03_differential_expression/
├── 04_functional_analysis/
│
├── data/
├── results/
├── docs/
├── src/
└── logs_htmls/
```

### 01_data_download_qc

Data acquisition and preprocessing:

* Metadata exploration
* SRA data retrieval
* FastQC quality assessment
* MultiQC reports
* Read trimming with fastp

### 02_alignment_quantification

Comparison of RNA-seq quantification strategies:

* STAR
* HISAT2
* Salmon
* featureCounts
* tximport

### 03_differential_expression

Differential expression analyses:

* DESeq2
* edgeR
* PCA
* Volcano plots
* Heatmaps
* Method comparisons

### 04_functional_analysis

Biological interpretation of differentially expressed genes:

* GO enrichment
* KEGG pathways
* GSEA
* STRING interaction networks

---

## Main Objectives

* Evaluate RNA-seq preprocessing strategies.
* Compare alignment and quantification methods.
* Identify differentially expressed genes.
* Explore biological processes associated with transcriptional variation.
* Build a complete and reproducible transcriptomic workflow.

---

## Technologies

* R
* Bash
* DESeq2
* edgeR
* FastQC
* MultiQC
* fastp
* STAR
* HISAT2
* Salmon
* featureCounts
* GSEA
* STRING

---

## Skills Demonstrated

* RNA-seq analysis
* Transcriptomics
* Differential expression
* Functional enrichment
* Statistical genomics
* Data visualization
* Reproducible research
* Bioinformatics workflows

```
```
