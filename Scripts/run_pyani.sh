#!/bin/bash
# Scripted ANIb for Kara-mokiny 8 vs PASA16 using pyani
# Run with the pyani conda environment active (works from any folder):
#   conda activate pyani
#   bash Scripts/run_pyani.sh
# pyani may print a warning that a BLAST run failed. Both hit files were checked
# and contained hits, so the results are complete (I first saw this warning on the initial run).

# move to the project root, wherever the script is called from
cd "$(dirname "${BASH_SOURCE[0]}")/.."

DIR=Published_Genome_Analysis/JSpecies/Automated/Script_Results
OUT=$DIR/Pyani_ANIb

mkdir -p "$DIR"
conda list pyani > "$DIR/pyani_version.txt"

# average_nucleotide_identity.py is the script installed with pyani
average_nucleotide_identity.py -i FASTA_Sequences -o "$OUT" -m ANIb -f -v -l "$OUT.log"
