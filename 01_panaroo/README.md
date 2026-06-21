# Panaroo Pangenome Analysis (Escherichia & Shigella)

This subproject performs a high-stringency pangenome analysis on 6 representative genomes from the *Escherichia* and *Shigella* genera. Using **Panaroo**, we construct a clean, structural pangenome graph, identifying core and accessory gene clusters while filtering out assembly contaminants.

---

## 🧬 Genomes Under Analysis

We analyzed the following 6 strains:

1.  **Escherichia coli K-12 MG1655** (GCF_000005845.2) - Lab reference strain.
2.  **Escherichia coli O157:H7 EDL933** (GCF_000732965.1) - Enterohemorphic pathogen.
3.  **Escherichia fergusonii ATCC 35469** (GCF_000026225.1) - Closely related species.
4.  **Escherichia fergusonii ECD227** (GCF_000191665.1) - Avian isolate.
5.  **Escherichia albertii KF1** (GCF_000512125.1) - Diarrheagenic emerging pathogen.
6.  **Shigella flexneri 2a str. 301** (GCF_000006925.2) - Dysentery agent.

---

## 📈 Pangenome Summary Statistics

The analysis yielded the following results (saved in [results/summary_statistics.txt](./results/summary_statistics.txt)):

| Gene Category | Conservation Threshold | Gene Count | Percentage |
| :--- | :--- | :--- | :--- |
| **Core Genes** | 99% <= strains <= 100% | **2,481** | ~28.2% |
| **Soft Core Genes** | 95% <= strains < 99% | **0** | 0% |
| **Shell Genes** | 15% <= strains < 95% | **6,320** | ~71.8% |
| **Cloud Genes** | 0% <= strains < 15% | **0** | 0% |
| **Total Pangenome** | 0% <= strains <= 100% | **8,801** | **100%** |

---

## 🛠️ Pipeline & Execution Guide

### 1. Installation
Run the automated script to build the Conda environment and install all dependencies:
```bash
bash install_panaroo.sh
conda activate panaroo
```
This script installs:
*   Python 3.9
*   Panaroo >= 1.3
*   MAFFT (sequence alignment)
*   CD-HIT (sequence clustering)

### 2. Running the Pipeline
Run the main script to prepare GFFs and run Panaroo:
```bash
bash run_panaroo_pipeline.sh
```

#### What the script does:
1.  **Extracts Genomes**: Unzips the raw GFF and FNA (fasta) files from the `data/` folder.
2.  **Appends Sequences**: Appends the raw FASTA sequence at the end of the GFF file under a `##FASTA` header (required format for Panaroo).
3.  **Runs Panaroo**: Executes the pangenome estimation in strict clean mode with the following command:
    ```bash
    panaroo -i processed/*.gff -o results --clean-mode strict --remove-invalid-genes -t 8
    ```
4.  **Cleanup**: Deletes intermediate raw files, keeping only the final output in the `results/` folder.

---

## 📁 File Manifest

*   `install_panaroo.sh`: Conda environment build script.
*   `run_panaroo_pipeline.sh`: GFF formatting and Panaroo execution pipeline.
*   `results/`:
    *   `summary_statistics.txt`: Output summary containing gene categories counts.
    *   `gene_presence_absence.rtab`: R-compatible binary presence (1) / absence (0) table of genes across genomes.
