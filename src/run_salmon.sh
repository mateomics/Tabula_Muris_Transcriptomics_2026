#!/bin/bash

DATA="./data/trimmed"

for file in ${DATA}/SRR*_1.trimmed.fastq.gz; do
  srr=$(basename "$file" _1.trimmed.fastq.gz)

  echo "Submitting $srr"

  # Salmon
  qsub ./src/salmon_quant_reads.sh $srr # SE
  qsub ./src/salmon_quant_reads.sh -p $srr # PE

done
