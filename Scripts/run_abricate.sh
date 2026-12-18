#!/bin/bash
# Abricate screen of Kara-mokiny 8 against five resistance/virulence databases
# Requires: module load anaconda3/2024.06 && source activate abricate

# Stop if any command fails, a variable is unset, or a pipe breaks
set -euo pipefail

# project root = the folder above this script's folder
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# input genome and folders where results will be written
FASTA="$ROOT/FASTA_Sequences/kara-mokiny_8.fasta"
OUTDIR="$ROOT/Published_Genome_Analysis/Abricate/Results"
LISTDIR="$ROOT/Published_Genome_Analysis/Abricate/List_and_Version"

mkdir -p "$OUTDIR" "$LISTDIR"

# record the Abricate version
abricate --version > "$LISTDIR/abricate_version.txt"

# --list shows which databases are installed: name, number of sequences, nucleotide/protein, and date updated
abricate --list > "$LISTDIR/abricate_db_list.txt"

cd "$OUTDIR"

# loop through each of ncbi, card, resfinder, argannot, vfdb (antibiotic resistance and bacterial virulence gene databases)
for db in ncbi card resfinder argannot vfdb; do
    # show progress for each database
    echo "Running $db"

    # search the genome (FASTA file) against this database and save hits to a tab-separated file
    # if the file is empty (header only), there are no hits
    # --db chooses which database to search the input genome against
    abricate --db "$db" "$FASTA" > "kara8_${db}.tsv"

done

# put the summary in its own subfolder within the results folder
mkdir -p Summary

# combine all results, showing the number of hits for each database
abricate --summary kara8_{ncbi,card,resfinder,argannot,vfdb}.tsv > Summary/kara8_summary.tsv
echo "Done. Summary:"

# show the summary table
cat Summary/kara8_summary.tsv
