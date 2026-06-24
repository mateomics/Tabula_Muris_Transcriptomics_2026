#!/bin/bash
#$ -cwd
#$ -pe smp 8
#$ -l h_vmem=8G
#$ -o results/aligned/hisat2_$JOB_ID.out
#$ -e results/aligned/hisat2_$JOB_ID.err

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

shift $((OPTIND -1))

SRR=$1

DATA="./data/trimmed"
OUT="./results/aligned/hisat2_${MODE}"
INDEX="/export/space3/users/silvanac/transcriptomica_2026/indexes/mm39.gencode.M36.hisat/mm39.gencode.M36.hisat"

mkdir -p $OUT

LOG="${OUT}/hisat2_log.txt"
echo "Starting job on $(hostname)" > $LOG
echo "HISAT2 alignment" >> $LOG
echo -e "\tMode: $MODE" >> $LOG
echo -e "\tSample: $SRR" >> $LOG
echo "Date: $(date)" >> $LOG

# /usr/bin/time para medir el tiempo y uso de recursos
if [ "$MODE" = "SE" ]; then
  INPUT="-U ${DATA}/${SRR}_1.trimmed.fastq.gz"
else
  INPUT="-1 ${DATA}/${SRR}_1.trimmed.fastq.gz -2 ${DATA}/${SRR}_2.trimmed.fastq.gz"
fi

/usr/bin/time -v hisat2 \
  -x $INDEX \
  $INPUT \
  -p 8 \
  -S ${OUT}/${SRR}.sam \
  --summary-file ${OUT}/${SRR}_summary.txt \
  2>> ${OUT}/${SRR}_time.log
