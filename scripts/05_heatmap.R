library(pheatmap)

res <- read.csv("results/deg_results.csv", row.names=1)
top30 <- head(res[order(res$padj), ], 30)
genes <- rownames(top30)

counts <- read.table("counts/gene_counts.txt",
                     header=TRUE, row.names=1, comment.char="#")
counts <- counts[,6:ncol(counts)]

mat <- counts[genes, ]
mat <- log2(mat + 1)

pheatmap(mat,
         scale="row",
         clustering_method="complete",
         main="Top 30 Differentially Expressed Genes")

ggsave("results/heatmap_top30.png")
