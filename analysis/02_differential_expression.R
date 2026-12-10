#!/usr/bin/env Rscript
# Step 2. Differential expression (limma-voom) and pre-ranked GSEA for every comparison.
# Settings: `comparisons` and `differential_expression` in config/study.yml.
# Output (results/differential_expression/):
#   <id>_DEG.csv            all tested genes; logFC = test - reference; Significant and Direction columns
#   gsea/<id>_<collection>.csv   all gene sets; NES > 0 = enriched in the test group
#   deg_summary.csv
here <- dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)))
source(file.path(here, "..", "R", "utils.R"))
source(file.path(REPO_DIR, "R", "differential_expression.R"))
cfg <- load_config()
de <- cfg$differential_expression

counts <- read_counts(cfg)
samples <- read_samples(cfg)
gene_sets <- msigdb_sets(de$gsea$collections)
out <- function(...) result_path(cfg, "differential_expression", ...)

summary <- list()
for (cmp in comparisons(cfg)) {
  s <- comparison_samples(samples, cmp)
  message(sprintf("%s (%s): %d %s vs %d %s ROIs", cmp$id, cmp$label,
                  sum(s$Group == cmp$test), cmp$test, sum(s$Group == cmp$reference), cmp$reference))

  res <- call_degs(run_limma_voom(counts, s, cmp), cmp, de$log2fc_cutoff, de$fdr_cutoff)
  write_table(res, out(paste0(cmp$id, "_DEG.csv")))
  summary[[cmp$id]] <- data.frame(Comparison = cmp$id, Label = cmp$label, Genes_tested = nrow(res),
                                  Up_in_test = sum(res$Significant & res$logFC > 0),
                                  Up_in_reference = sum(res$Significant & res$logFC < 0))

  for (coll in names(gene_sets)) {
    g <- run_gsea(res, gene_sets[[coll]], de$gsea, cfg$seed)
    write_table(g, out("gsea", paste0(cmp$id, "_", coll, ".csv")))
  }
}
summary <- do.call(rbind, summary)
write_table(summary, out("deg_summary.csv"))
print(summary, row.names = FALSE)
