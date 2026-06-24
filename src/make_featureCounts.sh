#!/bin/bash
#$ -cwd
#$ -o results/featureCounts/featureCounts_$JOB_ID.out
#$ -e results/featureCounts/featureCounts_$JOB_ID.err

set -euo pipefail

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

BAM_PATH=$1
GTF="./data/gtf/mm39.gencode.M36.PRI.gtf.gz"

LOG="${BAM_PATH}/featureCounts_log.txt"
echo "Starting job on $(hostname)" >> "$LOG"
echo "FeatureCounts" >> "$LOG"
echo -e "\tMode: $MODE" >> "$LOG"
echo -e "\tPath: $BAM_PATH" >> "$LOG"
echo "Date: $(date)" >> "$LOG"

conda activate subread

FLAGS_PE=""
if [ "$MODE" = "PE" ]; then
  # Ambas flags en la misma variable
  FLAGS_PE="-p -B "
fi

# Comando con medición de tiempo y recursos
/usr/bin/time -v featureCounts \
  -o "${BAM_PATH}/counts_per_gene.txt" \
  -T 8 \
  -a "${GTF}" \
  --largestOverlap \
  ${FLAGS_PE}-s 2 \
  "${BAM_PATH}"/*fs.bam \
  2>> "${LOG}"

conda deactivate
