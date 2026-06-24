#!/bin/bash

DATA="./data/trimmed"

for file in ${DATA}/SRR*_1.trimmed.fastq.gz; do
  srr=$(basename "$file" _1.trimmed.fastq.gz)

  echo "Submitting $srr"

  # STAR
  qsub ./src/star_align.sh $srr
  qsub ./src/star_align.sh -p $srr

  # HISAT2
  qsub ./src/hisat2_align.sh $srr
  qsub ./src/hisat2_align.sh -p $srr

done
