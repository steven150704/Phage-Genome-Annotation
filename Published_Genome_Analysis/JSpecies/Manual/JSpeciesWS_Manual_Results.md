# JSpeciesWS Manual Results

*Kara-mokiny 8 (OP310974.1)*

## Methods

Average nucleotide identity (ANI) was calculated with the JSpecies web server, JSpeciesWS (Richter et al., 2016), on December 12, 2026. The Kara-mokiny 8 genome (GenBank OP310974.1, 66,420 bp) and the genome of *Pseudomonas* phage PASA16 (MT933737.1, 66,127 bp), the closest relative reported in the original publication, were uploaded to the server as FASTA files. A pairwise comparison was run with both ANIb (BLAST-based) and ANIm (MUMmer-based) using the default parameters.

## Results

ANIb gave 97.26% for the Kara-mokiny 8 row of the results matrix and 97.40% for the PASA16 row. ANIb is calculated separately in each direction, so the two values differ slightly. ANIm gave 97.41% in both directions. The ANIb and ANIm values are within 0.2 percentage points of each other, so both methods agree that the two genomes are about 97% identical.

## Comparison with the Paper

The original publication reported an ANI of 97.26% between Kara-mokiny 8 and PASA16. Our ANIb value for the Kara-mokiny 8 row, 97.26%, matches this exactly, which suggests the paper used ANIb. The ANIm value (97.41%) is slightly higher, a small difference between the two alignment methods. Both values are above the 95% ANI cutoff the paper used to identify a new species (Kara-mokiny 13, at 94.29%, fell below it), so Kara-mokiny 8 is not a new species relative to PASA16 and is consistent with the paper's placement in the *Pbunavirus* genus.

ANI was calculated only for the PASA16 pair, so this analysis confirms the reported value but does not rank PASA16 against other phages, such as BCN_23, which ranked first in the BLASTn core_nt search. A scripted ANIb check with pyani gave 97.30% and 97.48% (see the `Automated/` folder).
