# Bulk-rna-seq-colorectal-cancer-primary-vs-RNA-Seq Differential Gene Expression Analysis of Primary and Metastatic Colorectal Cancer (Homo sapiens)
📌 Project Overview

This project presents a complete end-to-end RNA-Seq analysis workflow for identifying differentially expressed genes (DEGs) between primary and metastatic colorectal cancer (CRC) samples.

The analysis was performed using publicly available SRA datasets and executed on AWS (Ubuntu 24.04) with a reproducible bioinformatics pipeline.

🧪 Study Design

Organism: Homo sapiens
Study Type: Gene expression profiling by RNA-Seq
Comparison: Primary Tumor vs Metastatic Tumor

📂 Sample Groups

Primary Tumor (n = 3)

SRR975551

SRR975554

SRR975563

Metastatic Tumor (n = 3)

SRR975588

SRR975589

SRR975593

⚙️ Bioinformatics Workflow
1️⃣ Quality Control

FastQC

MultiQC

2️⃣ Read Trimming

fastp

3️⃣ Genome Alignment

STAR v2.7

Reference genome: GRCh38

Annotation: Gencode v45

Average unique mapping rate: ~94%

4️⃣ Gene Quantification

featureCounts (Subread)

5️⃣ Differential Expression Analysis

DESeq2

Significance threshold:

Adjusted p-value (FDR) < 0.05

|log2FoldChange| ≥ 1

6️⃣ Visualization

Volcano Plot

Heatmap (Top 30 DEGs)

📊 Key Results

Clear transcriptomic separation between primary and metastatic CRC samples.

Numerous significantly upregulated and downregulated genes.

Strong evidence of transcriptional reprogramming during metastatic progression.

High alignment quality ensures robust downstream analysis.

📈 Visualizations
🔬 Volcano Plot

🔥 Heatmap of Top 30 Differentially Expressed Genes

📂 Repository Structure
rna-seq-colorectal-cancer-primary-vs-metastasis/
│
├── scripts/
│   ├── 01_star_alignment.sh
│   ├── 02_featureCounts.sh
│   ├── 03_deseq2_analysis.R
│   ├── 04_volcano_plot.R
│   ├── 05_heatmap.R
│
├── counts/
│   ├── gene_counts.txt
│   ├── gene_counts.txt.summary
│
├── results/
│   ├── deg_results.csv
│   ├── volcano_plot.png
│   ├── heatmap_top30.png
│
└── README.md
🚀 Tools & Technologies Used

Ubuntu 24.04 (AWS EC2)

FastQC

MultiQC

fastp

STAR

Subread (featureCounts)

R / DESeq2

ggplot2

pheatmap

Git & GitHub

🔬 Reproducibility

All scripts required to reproduce the analysis are provided in the scripts/ directory.

Large raw sequencing files (FASTQ/BAM) are intentionally excluded from this repository.

💡 Future Directions

Gene Ontology (GO) enrichment analysis

KEGG pathway enrichment

Alternative splicing analysis (rMATS)

Integration with therapeutic target discovery studies

👩‍💻 Author

Poojhashri J
Bioinformatics | RNA-Seq Analysis | Cancer Genomics metastasis
