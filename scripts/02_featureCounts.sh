#!/bin/bash

# Gene Quantification using featureCounts

THREADS=8
GTF="reference/gencode.v45.annotation.gtf"

featureCounts \
  -T $THREADS \
  -p \
  -a $GTF \
  -o counts/gene_counts.txt \
  bam/*.bam
