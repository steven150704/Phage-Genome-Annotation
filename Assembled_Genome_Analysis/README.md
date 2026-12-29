# Assembled Genome Analysis

The same four analyses as in `Published_Genome_Analysis/` (Prokka with PHROGs, Abricate, BLASTn, pyani), run on the Kara-mokiny 8 genome that I assembled from the paper's reads (SRX17294654) instead of on the GenBank sequence.

These results were produced by the Nextflow workflow in `Genome_Assembly/Nextflow/`, run on Northeastern's Explorer cluster. How to run it and which settings it used are in [`Genome_Assembly/README.md`](../Genome_Assembly/README.md). The assembled genome itself is `Genome_Assembly/Results/assembly/kara8.fasta`.

The folder layout matches `Published_Genome_Analysis/`: `Prokka/`, `Abricate/`, `BLASTn/` and `JSpecies/` (pyani ANIb only; JSpeciesWS is web-only and was run by hand on the published genome).

## Results

One 66,420 bp contig, GC 55.68%, 93 CDS (57 hypothetical), 0 tRNAs, 0 resistance and 0 virulence hits, BLASTn best block 98.39% identity to PASA16 (99% query coverage), pyani ANIb 97.33% to PASA16 and 100% to the published genome.

The paper's values and the published-genome results are side by side with these in the "Assembled genome" section of [`Comparison_with_Paper.md`](../Comparison_with_Paper.md). The BLASTn core_nt search and CheckV were not run on the assembly.
