# NCBI BLASTn Manual Results

*Kara-mokiny 8 (OP310974.1)*

## Methods

Nucleotide similarity searches were performed with NCBI BLASTn (Altschul et al., 1990) through the NCBI web interface on December 3, 2026. The Kara-mokiny 8 genome (GenBank OP310974.1, 66,420 bp) was used as the query. The first search was run against the core nucleotide database (core_nt) using default megablast parameters. A second pairwise search compared the query directly with *Pseudomonas* phage PASA16 (MT933737.1), the closest relative reported in the original publication.

## Results

BLASTn against core_nt returned *Pseudomonas* phages as the top hits. The highest-scoring hit was *Pseudomonas* phage BCN_23 (PZ796999.1), with 97.64% identity, 99% query coverage and an E-value of 0. *Pseudomonas* phage 6959 (OL362269.1; 97.63% identity) and BCN_24 (PZ797001.1; 97.58% identity) followed closely, and the top hits all had similar coverage and identity. Pairwise alignment with PASA16 (MT933737.1) showed 99% query coverage. Individual alignment blocks ranged from 95.9% to 98.4% identity, and the longest block (25,141 bp) was 98.39% identical. A dot plot of the two genomes showed a single continuous diagonal that wraps around, which indicates the same gene order but a different genome start position. This is expected for circular phage genomes.

## Comparison with the Paper

The original publication reported PASA16 as the closest related phage, with an ANI of 97.26%. In our search, PASA16 did not appear among the top 100 core_nt hits, and BCN_23 ranked first. Many of the top hits, including BCN_23, were deposited after the publication date, so the database has grown since the original analysis. PASA16 is still highly similar to Kara-mokiny 8 across nearly the full genome. All of the top hits are *Pseudomonas* phages with very similar identity, so this supports Kara-mokiny 8's placement in the same group of related phages, and the ANI analysis will determine the closest relative.
