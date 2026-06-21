# download genomes from ncbi
mkdir -p ./01_pangenome
cd ./01_pangenome
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/001/457/635/GCF_001457635.1_NCTC7465/GCF_001457635.1_NCTC7465_genomic.fna.gz \
    -O s_pneumoniae.fna.gz
gunzip s_pneumoniae.fna.gz
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/019/048/645/GCF_019048645.1_ASM1904864v1/GCF_019048645.1_ASM1904864v1_genomic.fna.gz \
    -O s_mutans.fna.gz
gunzip s_mutans.fna.gz
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/900/475/035/GCF_900475035.1_41965_F01/GCF_900475035.1_41965_F01_genomic.fna.gz \
    -O s_pyogenes.fna.gz
gunzip s_pyogenes.fna.gz
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/903/886/475/GCF_903886475.1_Streptococcus_thermophilus_CIRM_65/GCF_903886475.1_Streptococcus_thermophilus_CIRM_65_genomic.fna.gz \
    -O s_thermophilus.fna.gz
gunzip s_thermophilus.fna.gz
wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/001/552/035/GCF_001552035.1_ASM155203v1/GCF_001552035.1_ASM155203v1_genomic.fna.gz \
    -O s_agalatiae.fna.gz
gunzip s_agalatiae.fna.gz

# rename all genomes to .fasta
for file in *.fna; do mv "$file" "${file%.fna}.fasta"; done
# create genomes.txt file
ls *fasta | awk 'BEGIN{FS="."}{print $1}' > genomes.txt



# reformat fasta file into anvio needed files
for g in `cat genomes.txt`
do
    echo
    echo "Working on $g ..."
    echo
    anvi-script-reformat-fasta ${g}.fasta \
                               --simplify-names \
                               -o ${g}_new.fasta
done

# create contigs databases 
for g in `cat genomes.txt`
do
    echo
    echo "Working on $g ..."
    echo
    anvi-gen-contigs-database -f ${g}_new.fasta \
                              -o fana_${g}.db \
                              --num-threads 10 \
                              -n fana_${g}
done




# annotate contigs databases
for g in *.db
do
    anvi-run-hmms -c $g --num-threads 4
    anvi-run-ncbi-cogs -c $g --num-threads 4
    anvi-scan-trnas -c $g --num-threads 4
    anvi-run-scg-taxonomy -c $g --num-threads 4
done


# display statistics of contigs databases
anvi-display-contigs-stats *db

# create external genome file
anvi-script-gen-genomes-file --input-dir . \
                             -o external-genomes.txt
# check genome completeness and redundancy
anvi-estimate-genome-completeness -e external-genomes.txt



# computing pangenome
anvi-gen-genomes-storage -e external-genomes.txt \
                         -o fana-GENOMES.db

anvi-pan-genome -g fana-GENOMES.db \
                --project-name fana \
                --num-threads 10

# display pangenome
anvi-display-pan -p fana/fana-PAN.db \
                    -g fana-GENOMES.db