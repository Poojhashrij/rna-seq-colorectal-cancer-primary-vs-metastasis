#!/bin/bash

# STAR Alignment Script
# Reference: GRCh38 + Gencode v45

GENOME_DIR="reference/star_index"
THREADS=8

for SAMPLE in SRR975551 SRR975554 SRR975563 SRR975588 SRR975589 SRR975593
do
  STAR \
    --runThreadN $THREADS \
    --genomeDir $GENOME_DIR \
    --readFilesIn trimmed/${SAMPLE}_1.trim.fastq trimmed/${SAMPLE}_2.trim.fastq \
    --outFileNamePrefix bam/${SAMPLE}_ \
    --outSAMtype BAM SortedByCoordinate
done
