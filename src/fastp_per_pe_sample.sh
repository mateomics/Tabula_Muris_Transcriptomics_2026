#!/bin/bash
#$ -cwd
#$ -o data/trimmed/fastp_$JOB_ID.out
#$ -e data/trimmed/fastp_$JOB_ID.err

RAW_PATH="./data/raw"
TRIMMED_PATH="./data/trimmed"

mkdir -p $TRIMMED_PATH

LOG="${TRIMMED_PATH}/fastp_log.txt"
echo "Starting job on $(hostname)" > $LOG
echo "Date: $(date)" >> $LOG

conda activate fastp

for file in ${RAW_PATH}/SRR*_1.fastq.gz; do
  srr=$(basename "$file" _1.fastq.gz) # Solo el SRR

  # Paired End
  fastp \
    -i ${RAW_PATH}/${srr}_1.fastq.gz \
    -I ${RAW_PATH}/${srr}_2.fastq.gz \
    -o ${TRIMMED_PATH}/${srr}_1.trimmed.fastq.gz \
    -O ${TRIMMED_PATH}/${srr}_2.trimmed.fastq.gz \
    --detect_adapter_for_pe \
    --trim_poly_g \
    --cut_tail \
    --thread 8 \
    --json ${TRIMMED_PATH}/${srr}.json \
    --html ${TRIMMED_PATH}/${srr}.html
done

conda deactivate

echo "Job finished at $(date)" >> $LOG
