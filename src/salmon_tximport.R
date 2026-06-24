#BiocManager::install(c("tximport", "rtracklayer"))

library(tximport)
library(rtracklayer)

gtf <- import("./data/gtf/mm39.gencode.M36.PRI.gtf.gz")

tx2gene <- as.data.frame(gtf)
# Solo el mapeo transcrit-gen de los transcritos
tx2gene <- tx2gene[tx2gene$type == "transcript", c("transcript_id", "gene_id")]
tx2gene <- unique(tx2gene)

# Quitar versión de transcritos para homogenizar con Salmon
tx2gene$transcript_id <- sub("\\..*", "", tx2gene$transcript_id)

# Función en R
run_tximport <- function(base_dir) {

  # Archivos quant.sf recursivamente
  files <- list.files(
    base_dir,
    pattern = "quant.sf",
    full.names = TRUE,
    recursive = TRUE
  )

  # SRR como nombres
  names(files) <- gsub("_quant", "", basename(dirname(files)))

  #Cuantificación de Salmon
  txi <- tximport(
    files,
    type = "salmon",
    tx2gene = tx2gene,
    countsFromAbundance = "lengthScaledTPM",
    ignoreTxVersion = TRUE
  )

  return(txi)
}

# Para SE y PE
txi_pe <- run_tximport("results/aligned/salmon_PE")
txi_se <- run_tximport("results/aligned/salmon_SE")

# Visualización
dim(txi_pe$counts)
head(txi_pe$counts[,1:3])

# Guardado

save_tsv <- function(txi, name) {
  write.table(
    txi$counts,
    name,
    sep = "\t",
    quote = FALSE,
    col.names = NA
  )
}

save_tsv(txi_se, "counts_se.tsv")
save_tsv(txi_pe, "counts_pe.tsv")