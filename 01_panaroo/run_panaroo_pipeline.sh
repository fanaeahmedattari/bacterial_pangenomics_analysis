#!/bin/bash

# Preparation: Create necessary folders
mkdir -p input
mkdir -p processed
mkdir -p results

# Step 1: Extract and Merge Data
# This loop goes through every .zip file in the data folder
for zip in data/*.zip
do
  # Get the name of the file
  name=$(basename "$zip" .zip)
  echo "Processing: $name"

  # Extract the GFF and FASTQ files into the input folder
  unzip -jo "$zip" "*/genomic.gff" -d input
  unzip -jo "$zip" "*_genomic.fna" -d input

  # Merge the files into the processed folder
  # Panaroo needs the sequence (FASTA) at the end of the GFF file
  cat input/genomic.gff > "processed/$name.gff"
  echo "##FASTA" >> "processed/$name.gff"
  cat input/*.fna >> "processed/$name.gff"

  # Delete the temporary files in the input folder
  rm -rf input/*
done

# Step 2: Run Panaroo Analysis
# We use --remove-invalid-genes to avoid errors
panaroo -i processed/*.gff -o results --clean-mode strict --remove-invalid-genes -t 8

# Step 3: Cleanup intermediate folder
rm -rf input
rm -rf processed

echo "Done! Results are in the results folder."
