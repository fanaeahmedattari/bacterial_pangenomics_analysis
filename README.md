# Bacterial Pangenomics Analysis Portfolio

Welcome to the **Bacterial Pangenomics Analysis Portfolio**! This repository showcases three distinct comparative genomics projects analyzing bacterial genome diversity, temporal evolution, and antibiotic resistance pathways using state-of-the-art bioinformatics tools.

---

## 📂 Repository Structure

The portfolio is structured into three main directories, each focusing on a specific analysis:

1. **[01_panaroo](./01_panaroo)**: Pangenome analysis of the *Escherichia* and *Shigella* genera using **Panaroo** to classify core/accessory genomes and resolve gene graphs.
2. **[02_anvio](./02_anvio)**: Pangenome reconstruction of *Streptococcus* species using **Anvi'o** and experimental design setups for *Staphylococcus aureus* Vancomycin-Intermediate (VISA) studies.
3. **[s_aureus_pangenome_study](./s_aureus_pangenome_study)**: A 72-year temporal evolution study (1952–2024) of 18 *Staphylococcus aureus* genomes tracking the transition from MSSA to MRSA, VISA, and XDR phenotypes.

---

## 🛠️ Tech Stack & Bioinformatic Tools

*   **Pangenome Analysis**: [Panaroo](https://github.com/gtonkinhill/panaroo) (v1.3+), [Anvi'o](https://anvio.org/) (v9)
*   **Genome Annotation**: [Prokka](https://github.com/tseemann/prokka)
*   **Sequence Alignment**: [MAFFT](https://mafft.cbrc.jp/alignment/software/)
*   **Clustering**: [CD-HIT](https://github.com/weizhongli/cdhit)
*   **Environment Management**: [Conda](https://docs.conda.io/en/latest/) & [Mamba](https://mamba.readthedocs.io/en/latest/)
*   **Scripting**: Bash (automated pipelines)

---

## 🧬 Project Highlights

### 📊 1. Escherichia & Shigella Panaroo Pangenome
*   **Objective**: Analyze representative genomes across *Escherichia coli*, *Escherichia fergusonii*, *Escherichia albertii*, and *Shigella flexneri* to establish gene conservation boundaries.
*   **Key Results**: Classifies 8,801 total gene clusters into 2,481 core genes and 6,320 accessory/shell genes, detailing gene presence/absence patterns.

### 🧪 2. Streptococcus Anvi'o Pangenomics
*   **Objective**: Perform pangenome profiling on 5 *Streptococcus* species using Anvi'o to analyze evolutionary relationships and gene storage databases.
*   **Key Results**: Set up the database schemas, functional annotations (COGs/HMMs), and taxonomics database using Anvi'o to compile results in `fana-PAN.db`.

### 📅 3. Staphylococcus aureus Pangenome Study
*   **Objective**: Automate the annotation and pangenomic analysis of 18 *S. aureus* genomes spanning a 72-year timeline (1952–2024).
*   **Key Results**: Fully automated bash pipeline that fetches genomes from NCBI, performs de-novo annotation via Prokka, aggregates GFFs, and calculates pangenome metrics using Panaroo in moderate clean mode to capture structural variants across eras.

---

## 🚀 How to Use This Repository

1.  **Prerequisites**: Ensure you have Conda or Mamba installed on a Linux/macOS environment.
2.  **Environment Setup**: Clone the repository and follow the installation instructions in the respective directories:
    *   For Panaroo: Refer to [01_panaroo/README.md](./01_panaroo/README.md) and run `install_panaroo.sh`.
    *   For Anvi'o: Refer to [02_anvio/README.md](./02_anvio/README.md) and run `install_anvio.sh`.
3.  **Run Pipelines**: Execute the analysis scripts in order (e.g., `run_panaroo_pipeline.sh`, `run_anvio_pipeline.sh`, or `s_aureus_temporal_study.sh`).

---

## 👤 Author
*   **Fana e Ahmed Attari**
*   GitHub: [@fanaeahmedattari](https://github.com/fanaeahmedattari)
