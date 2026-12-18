# Comparison with the Paper

*Kara-mokiny 8 (OP310974.1), Vaitekenas et al. (2022), Table 1*

Every value reported in the paper for Kara-mokiny 8 was reproduced, except that the closest relative differs depending on how it is measured (see the notes).

| Measure | Paper | This project | Match | Source |
|---|---|---|---|---|
| Genome size (bp) | 66,420 | 66,420 | Yes | `FASTA_Sequences/kara-mokiny_8.fasta` |
| GC content (%) | 55.68 | 55.68 | Yes | `Scripts/gc_content.py` |
| No. of CDS | 91 | 91 | Yes | Prokka with PHROGs (`Published_Genome_Analysis/Prokka/Results/Kara8/kara8.txt`) |
| No. of hypothetical proteins | 55 | 55 | Yes | Prokka (`kara8.tsv`) |
| No. of tRNAs | 0 | 0 | Yes | Prokka (`kara8.tsv`) |
| No. of antibiotic resistance genes | 0 | 0 | Yes | Abricate (`Published_Genome_Analysis/Abricate/Results/`) |
| No. of bacterial virulence genes | 0 | 0 | Yes | Abricate (`Published_Genome_Analysis/Abricate/Results/`) |
| Closest related phage | PASA16 (MT933737.1) | PASA16 tested directly; BLASTn core_nt ranked BCN_23 (PZ796999.1) first | Partly | `Published_Genome_Analysis/BLASTn/`, `Published_Genome_Analysis/JSpecies/` |
| ANI (%) | 97.26 | 97.26 (JSpeciesWS ANIb) | Yes | `Published_Genome_Analysis/JSpecies/Manual/` |

## Notes

- **CDS and hypothetical proteins:** Prokka predicted 91 CDS. Of these, 55 are annotated exactly as "hypothetical protein". Two further CDS are labeled "unknown function" and "putative protein" and were not counted as hypothetical. 88 of the 91 CDS have a PHROGs match.
- **tRNAs:** Prokka predicted no tRNAs (the feature table contains only CDS), matching the paper's 0.
- **Abricate:** the genome was searched against five databases (ncbi, card, resfinder, argannot, vfdb) with Abricate 1.4.0. All five returned 0 hits, so no antibiotic resistance or virulence genes were found.
- **Closest related phage:** the paper names PASA16 as the closest relative. Our BLASTn core_nt search ranked *Pseudomonas* phage BCN_23 (PZ796999.1, 97.64% identity) first, and PASA16 did not appear in the top 100 hits. Many of the top hits were deposited after the paper was published, so the database has grown. Against PASA16 directly, BLASTn showed 99% query coverage, and the ANI is 97.26%, matching the paper. ANI was calculated only for the PASA16 pair, so this project does not rank PASA16 against BCN_23.
- **ANI:** JSpeciesWS ANIb gives 97.26% for the Kara-mokiny 8 row, matching the paper exactly. ANIm gives 97.41%, and a pyani ANIb cross-check gives 97.30%.
