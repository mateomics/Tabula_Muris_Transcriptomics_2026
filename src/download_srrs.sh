#!/bin/bash
#$ -cwd

mkdir -p ../data/raw;

LOG="../data/raw/download_log.txt"
echo "Starting job on $(hostname)" > $LOG
echo "Date: $(date)" >> $LOG

conda activate sra-tools

for srr in $(cat ../data/muris_SRRs.csv); do
    echo "Downloading $srr at $(date)" >> $LOG
    fasterq-dump $srr --split-files --threads 8 -O ../data/raw
done

conda deactivate

echo "Job finished at $(date)" >> $LOG