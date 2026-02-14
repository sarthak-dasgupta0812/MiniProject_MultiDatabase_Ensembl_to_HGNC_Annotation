# MiniProject_MultiDatabase_Ensembl_to_HGNC_Annotation
R based bioinformatics pipeline for converting Ensembl Gene IDs to HGNC symbols using biomaRt, org.Hs.eg.db, and EnsDb.Hsapiens.v86. Performed cross database validation, achieved consistent 1:1 mappings for majority of genes, identified unmapped or deprecated IDs, and generated reproducible annotation tables for downstream transcriptomic analyses.


### Overview

This mini project implements a reproducible R based gene annotation workflow to convert Ensembl Gene IDs into official HGNC gene symbols using multiple annotation sources. The pipeline integrates both online and offline databases to improve mapping accuracy and ensure reproducibility in transcriptomic analyses.

---

## Objective

To generate a validated gene level annotation table by cross referencing Ensembl Gene IDs across independent annotation resources and identifying inconsistencies or deprecated entries.

---

## Tools and Packages

* biomaRt
* AnnotationDbi
* org.Hs.eg.db
* EnsDb.Hsapiens.v86
* tidyverse

---

## Technical Workflow

### 1. Data Input

Imported Ensembl Gene IDs from CSV into a structured dataframe for standardized processing.

### 2. Annotation Mapping

Performed gene ID conversion using:

* **biomaRt getBM()** for online Ensembl queries
* **mapIds()** with org.Hs.eg.db
* **mapIds()** with EnsDb.Hsapiens.v86

Generated structured two column mapping tables linking Ensembl IDs to HGNC symbols.

### 3. Cross Validation

Compared outputs across databases to confirm concordant 1:1 mappings.
Validated genes such as PDK4, CD79A, PHOX2B, BRCA2, and ALK showed consistent mapping.
Flagged unmapped or deprecated IDs as NA to prevent annotation errors.

---

## Results

* Majority of queried Ensembl IDs successfully mapped
* High concordance across online and offline databases
* Detection of unmapped or invalid IDs
* Produced a validated annotation table for downstream differential expression and pathway analysis

---

## Outcome

This workflow strengthens genomic reproducibility by reducing annotation loss, improving gene identity accuracy, and ensuring version aware transcriptomic analysis pipelines.

