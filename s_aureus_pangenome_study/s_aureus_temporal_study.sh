#!/bin/bash

# Staphylococcus aureus Study - Pangenome Analysis Pipeline
# This script automates the download, annotation, and pangenome analysis 
# of 18 S. aureus genomes.
#
# Optimized Workflow:
# - Simultaneous Download, Decompression, and Renaming
# - Automated Genome Annotation (Prokka)
# - Bulk GFF Collection using Globs
# - Pangenome Analysis (Panaroo)

set -e

# Base directory for the study
cd ~/05_pangenome/temporal_study

# STEP 0: Directory Initialization
echo "Initializing directory structure..."
mkdir -p raw_data fasta_genomes prokka_output gff_genomes panaroo_results logs

# STEP 1: Streamlined Download & Extraction
echo "Downloading and extracting genomes simultaneously..."

# Newman
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/010/465/GCF_000010465.1_ASM1046v1/GCF_000010465.1_ASM1046v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/Newman.fasta

# NCTC8325
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/013/425/GCF_000013425.1_ASM1342v1/GCF_000013425.1_ASM1342v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/NCTC8325.fasta

# COL
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/012/045/GCF_000012045.1_ASM1204v1/GCF_000012045.1_ASM1204v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/COL.fasta

# RF122
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/009/005/GCF_000009005.1_ASM900v1/GCF_000009005.1_ASM900v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/RF122.fasta

# N315
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/009/645/GCF_000009645.1_ASM964v1/GCF_000009645.1_ASM964v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/N315.fasta

# MRSA252
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/011/505/GCF_000011505.1_ASM1150v1/GCF_000011505.1_ASM1150v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/MRSA252.fasta

# Mu50
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/009/665/GCF_000009665.1_ASM966v1/GCF_000009665.1_ASM966v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/Mu50.fasta

# MW2
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/011/265/GCF_000011265.1_ASM1126v1/GCF_000011265.1_ASM1126v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/MW2.fasta

# MSSA476
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/011/525/GCF_000011525.1_ASM1152v1/GCF_000011525.1_ASM1152v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/MSSA476.fasta

# USA300
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/013/465/GCF_000013465.1_ASM1346v1/GCF_000013465.1_ASM1346v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/USA300.fasta

# TCH1516
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/017/085/GCF_000017085.1_ASM1708v1/GCF_000017085.1_ASM1708v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/TCH1516.fasta

# JKD6008
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/145/595/GCF_000145595.1_ASM14559v1/GCF_000145595.1_ASM14559v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/JKD6008.fasta

# HO5096
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/284/535/GCF_000284535.1_ASM28453v1/GCF_000284535.1_ASM28453v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/HO5096.fasta

# M1
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/367/745/GCF_000367745.1_ASM36774v1/GCF_000367745.1_ASM36774v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/M1.fasta

# TW20
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/027/045/GCF_000027045.1_ASM2704v1/GCF_000027045.1_ASM2704v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/TW20.fasta

# KWT2020
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/037/039/295/GCF_037039295.1_ASM3703929v1/GCF_037039295.1_ASM3703929v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/KWT2020.fasta

# JH4322
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/031/326/145/GCF_031326145.1_ASM3132614v1/GCF_031326145.1_ASM3132614v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/JH4322.fasta

# JH9
wget -qO - https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/016/805/GCF_000016805.1_ASM1680v1/GCF_000016805.1_ASM1680v1_cds_from_genomic.fna.gz \
    | gunzip > fasta_genomes/JH9.fasta

# STEP 2: Annotation using Prokka
echo "Running genome annotation with Prokka (4 CPUs each)..."

prokka --outdir prokka_output/Newman --prefix Newman --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/Newman.fasta
prokka --outdir prokka_output/NCTC8325 --prefix NCTC8325 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/NCTC8325.fasta
prokka --outdir prokka_output/COL --prefix COL --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/COL.fasta
prokka --outdir prokka_output/RF122 --prefix RF122 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/RF122.fasta
prokka --outdir prokka_output/N315 --prefix N315 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/N315.fasta
prokka --outdir prokka_output/MRSA252 --prefix MRSA252 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/MRSA252.fasta
prokka --outdir prokka_output/Mu50 --prefix Mu50 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/Mu50.fasta
prokka --outdir prokka_output/MW2 --prefix MW2 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/MW2.fasta
prokka --outdir prokka_output/MSSA476 --prefix MSSA476 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/MSSA476.fasta
prokka --outdir prokka_output/USA300 --prefix USA300 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/USA300.fasta
prokka --outdir prokka_output/TCH1516 --prefix TCH1516 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/TCH1516.fasta
prokka --outdir prokka_output/JKD6008 --prefix JKD6008 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/JKD6008.fasta
prokka --outdir prokka_output/HO5096 --prefix HO5096 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/HO5096.fasta
prokka --outdir prokka_output/M1 --prefix M1 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/M1.fasta
prokka --outdir prokka_output/TW20 --prefix TW20 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/TW20.fasta
prokka --outdir prokka_output/KWT2020 --prefix KWT2020 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/KWT2020.fasta
prokka --outdir prokka_output/JH4322 --prefix JH4322 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/JH4322.fasta
prokka --outdir prokka_output/JH9 --prefix JH9 --genus Staphylococcus --species aureus --cpus 4 --force fasta_genomes/JH9.fasta

# STEP 3: GFF Collection for Pangenome Analysis
echo "Collecting GFF files using glob patterns..."

# Efficiently collect all .gff files from each Prokka output directory
cp prokka_output/*/*.gff gff_genomes/

# STEP 4: Pangenome Analysis using Panaroo
echo "Running Panaroo pangenome analysis..."

# Analyze pangenome diversity using the collected GFF files
panaroo -i gff_genomes/*.gff \
    -o panaroo_results \
    --clean-mode moderate \
    --remove-invalid-genes \
    --merge_paralogs \
    -a core \
    --aligner mafft \
    -t 4

echo "S. aureus Pangenome Pipeline Completed Successfully!"
