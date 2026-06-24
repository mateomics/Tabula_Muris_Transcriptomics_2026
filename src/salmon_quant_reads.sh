#!/bin/bash
#$ -cwd
#$ -o results/aligned/salmon_$JOB_ID.out
#$ -e results/aligned/salmon_$JOB_ID.err

# Default single-end
MODE="SE"

# Flag para paired-end
while getopts "p" opt; do # Manejo de flags
  case $opt in
    p)
      MODE="PE"
      ;;
  esac
done

# Elimina argumentos ya procesados por getopts
shift $((OPTIND -1))

SRR=$1

DATA="./data/trimmed"
OUT="./results/aligned/salmon_${MODE}"
INDEX="./data/indexes/mm39.gencode.M36.salmon"

mkdir -p $OUT

LOG="${OUT}/salmon_log.txt"
echo "Starting job on $(hostname)" > $LOG
echo "Salmon pseudoalignment" >> $LOG
echo -e "\tMode: $MODE" >> $LOG
echo -e "\tSample: $SRR" >> $LOG
echo "Date: $(date)" >> $LOG

conda activate salmon

READ1="${DATA}/${SRR}_1.trimmed.fastq.gz"

INPUT="-r ${READ1}"
if [ "$MODE" = "PE" ]; then
  # Ambos argumentos en la misma variable y output "paired"
  READ2="${DATA}/${SRR}_2.trimmed.fastq.gz"
  INPUT="-1 ${READ1} -2 ${READ2}"
fi

# Comando con medición de tiempo y recursos
/usr/bin/time -v salmon quant -i $INDEX \
  -l A \
  ${INPUT} -o \
  ${OUT}/${SRR}_quant \
  2>> ${OUT}/${SRR}_time.log

conda deactivate
