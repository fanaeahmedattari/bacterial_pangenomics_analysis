# Staphylococcus aureus Pangenome Study (1952-2024)

This project reconstructs the 72-year evolutionary trajectory of *Staphylococcus aureus* lineages (1952–2024) tracking the molecular timeline of drug resistance (MSSA ──→ MRSA ──→ VISA ──→ XDR). Using an automated bash pipeline, we process 18 representative genomes using **Prokka** for de-novo annotation and **Panaroo** for longitudinal pangenome analysis.

---

## 📅 Analysis Timeline & Strains

We study the evolution of resistance across 5 clinical eras:

1.  **Pre-Antibiotic & Early MRSA (1950s–1960s)**: Baseline strains including `Newman` (MSSA), `NCTC 8325` (Reference), and `COL` (first historical MRSA).
2.  **HA-MRSA Hospital Spread (1970s–1980s)**: Global clinical strains including `N315` and epidemic clones (`85/2082`, `EMRSA-16`).
3.  **Vancomycin Resistance & CA-MRSA (1990s–2000s)**: Evolving resistance strains including `Mu50` (first VISA), `MRSA252`, and community-acquired hyper-virulent clones (`USA300`, `MW2`).
4.  **Modern Multi-Drug Resistance (2010s)**: Extensively drug-resistant clones like `JKD6008` (XDR).
5.  **Contemporary Strains (2020s)**: Evolving healthcare-associated variants (`KWT 2020`).

---

## ⚙️ Automated Pipeline Workflow

The bash script `s_aureus_temporal_study.sh` automates the entire analysis:

```
 [NCBI Genomes] ──→ [Download & gunzip] ──→ [Prokka Annotation] ──→ [GFF Collection] ──→ [Panaroo Pangenome]
```

### 1. Data Retrieval
Genomes are downloaded directly from NCBI RefSeq/GenBank FTP server as `.cds_from_genomic.fna.gz` streams, decompressed, and saved as FASTA files in `fasta_genomes/` without writing large intermediate archive files to disk.

### 2. Parallel Annotation
Runs Prokka de-novo annotation across all 18 fasta files:
```bash
prokka --outdir prokka_output/Newman --prefix Newman --cpus 4 --force fasta_genomes/Newman.fasta
```
This ensures uniform GFF formatting, which is critical to avoid artificial inflation of accessory genes caused by mismatched annotator settings.

### 3. GFF Aggregation & Panaroo Run
Collects the generated GFF files using glob patterns and moves them to `gff_genomes/`. Panaroo is run in **moderate clean mode**:
```bash
panaroo -i gff_genomes/*.gff \
    -o panaroo_results \
    --clean-mode moderate \
    --remove-invalid-genes \
    --merge_paralogs \
    -a core \
    --aligner mafft \
    -t 4
```
*Note: Moderate clean mode is selected to preserve accessory elements (plasmids, phage vectors, insertion sequences) that carry resistance genes, which might be rejected under strict filtering.*

---

## 📁 File Manifest

*   `s_aureus_temporal_study.sh`: Unified pipeline script orchestrating downloads, annotations, and pangenomics.
