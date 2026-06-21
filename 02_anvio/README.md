# Anvi'o Pangenomics Workflow & S. aureus VISA Study Setup

This directory contains the pipeline scripts for reconstructing bacterial genomes and pangenomes using **Anvi'o (v9)**:
1.  **Streptococcus Pangenome Pipeline**: An automated workflow that fetches, formats, annotates, and computes pangenome databases for five species of *Streptococcus*.
2.  **Staphylococcus aureus VISA Setup**: Preparation of environments and data storage requirements to compare Vancomycin-Intermediate (VISA) and Susceptible (VSSA) strains.

---

## 🔬 Streptococcus Pangenomics

We analyzed five distinct species of *Streptococcus* to reconstruct their shared and species-specific gene pools:
*   *S. pneumoniae* (GCF_001457635.1)
*   *S. mutans* (GCF_019048645.1)
*   *S. pyogenes* (GCF_900475035.1)
*   *S. thermophilus* (GCF_903886475.1)
*   *S. agalactiae* (GCF_001552035.1)

### ⚙️ Pipeline Details

The script `run_anvio_pipeline.sh` runs the following sequential steps:
1.  **Genome Download & Extraction**: Downloads `.fna.gz` genomes from NCBI and extracts them.
2.  **FASTA Reformatting**: Simplifies header names using `anvi-script-reformat-fasta` to comply with Anvi'o's naming rules.
3.  **Contigs DB Creation**: Generates contig databases (`fana_*.db`) from the reformatted assemblies.
4.  **Functional & Taxonomic Annotation**:
    *   `anvi-run-hmms`: Identifies single-copy core genes.
    *   `anvi-run-ncbi-cogs`: Assigns NCBI Clusters of Orthologous Groups (COGs) functional categories.
    *   `anvi-scan-trnas`: Identifies tRNA genes.
    *   `anvi-run-scg-taxonomy`: Assigns taxonomy to single-copy genes.
5.  **Genomes Storage & Pangenome Computation**:
    *   Generates a global storage database: `anvi-gen-genomes-storage`
    *   Computes the final pangenome: `anvi-pan-genome` (yielding `fana-PAN.db`)
6.  **Interactive Display**: Launches the interactive visualization server via `anvi-display-pan`.

---

## 🛠️ Setup & Execution

### 1. Install Anvi'o
Run the installation script to create a conda environment with all required system binaries (MCL, Prodigal, DIAMOND, BLAST, HMMER, Muscle, IQ-TREE, and R packages):
```bash
bash install_anvio.sh
conda activate anvio-9
```

### 2. Run the Pangenome Script
Launch the automated pipeline:
```bash
bash run_anvio_pipeline.sh
```

---

## 📁 File Manifest

*   `install_anvio.sh`: Installs the Anvi'o environment and sets up the reference databases (SCG taxonomy, COGs, KEGG).
*   `run_anvio_pipeline.sh`: Streptococcus download, formatting, annotation, and pangenome calculation script.
