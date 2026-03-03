library(DESeq2)

counts <- read.table("counts/gene_counts.txt",
                     header=TRUE,
                     row.names=1,
                     comment.char="#")

counts <- counts[,6:ncol(counts)]

colnames(counts) <- c("SRR975551","SRR975554","SRR975563",
                      "SRR975588","SRR975589","SRR975593")

condition <- factor(c("Primary","Primary","Primary",
                      "Metastasis","Metastasis","Metastasis"))

coldata <- data.frame(row.names=colnames(counts), condition)

dds <- DESeqDataSetFromMatrix(countData=counts,
                              colData=coldata,
                              design=~condition)

dds <- DESeq(dds)

res <- results(dds)
resOrdered <- res[order(res$padj),]

write.csv(as.data.frame(resOrdered),
          file="results/deg_results.csv")
