#!/bin/bash
#$ -cwd
#$ -pe smp 8
#$ -l h_vmem=64G
#$ -o results/aligned/star_$JOB_ID.out
#$ -e results/aligned/star_$JOB_ID.err

set -x

echo "SRR: $1"
echo "PWD: $(pwd)"

echo "Checking reads:"
ls $READ1
ls $READ2

echo "Checking genome:"
ls $GENOME_DIR

# Default single-end
MODE="SE"

# Flag para paired-end
while getopts "p" opt; do
  case $opt in
    p)
      MODE="PE"
      ;;
  esac
done

shift $((OPTIND -1)) # Elimina argumentos ya procesados por getopts

SRR=$1

DATA="./data/trimmed"
OUT="./results/aligned/star_${MODE}"
INDEX="/export/space3/users/silvanac/transcriptomica_2026/indexes/mm39.gencode.M36.star"

mkdir -p $OUT

LOG="${OUT}/star_log.txt"
echo "Starting job on $(hostname)" > $LOG
echo "STAR alignment" >> $LOG
echo -e "\tMode: $MODE" >> $LOG
echo -e "\tSample: $SRR" >> $LOG
echo "Date: $(date)" >> $LOG

conda activate star

# /usr/bin/time para medir el tiempo y uso de recursos
INPUT="${DATA}/${SRR}_1.trimmed.fastq.gz"
if [ "$MODE" = "PE" ]; then
  INPUT="${INPUT} ${DATA}/${SRR}_2.trimmed.fastq.gz"
fi

/usr/bin/time -v STAR \
  --genomeDir $INDEX \
  --readFilesIn ${INPUT} \
  --readFilesCommand zcat \
  --runThreadN 8 \
  --outFileNamePrefix ${OUT}/${SRR}_ \
  --outSAMtype BAM SortedByCoordinate \
  --outSAMunmapped Within \
  2>> ${OUT}/${SRR}_time.log

conda deactivate
