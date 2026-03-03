library(ggplot2)

res <- read.csv("results/deg_results.csv", row.names=1)
res <- res[!is.na(res$padj),]

res$significance <- "Not Significant"
res$significance[res$padj < 0.05 & res$log2FoldChange > 1] <- "Upregulated"
res$significance[res$padj < 0.05 & res$log2FoldChange < -1] <- "Downregulated"

p <- ggplot(res, aes(x=log2FoldChange,
                     y=-log10(padj),
                     color=significance)) +
  geom_point(alpha=0.6, size=1.2) +
  scale_color_manual(values=c("blue","grey","red")) +
  theme_minimal() +
  labs(title="Volcano Plot: Primary vs Metastasis",
       x="Log2 Fold Change",
       y="-Log10 Adjusted P-value")

ggsave("results/volcano_plot.png", plot=p, width=7, height=6)
