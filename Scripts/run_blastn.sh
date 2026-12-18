#!/bin/bash
# Requires: conda activate blast (BLAST+) and curl

set -euo pipefail

# project root = the folder above this script's folder
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# define paths and variables for the script
FASTA="$ROOT/FASTA_Sequences/kara-mokiny_8.fasta"
SUBJECT_ID=MT933737.1   # Pseudomonas phage PASA16 (closest relative in the paper)
OUTDIR="$ROOT/Published_Genome_Analysis/BLASTn/Script_Results"
URL="https://blast.ncbi.nlm.nih.gov/Blast.cgi"

mkdir -p "$OUTDIR"

# record the version of blastn being used
blastn -version > "$OUTDIR/blastn_version.txt"

# submit the genome to NCBI BLAST (blastn, core_nt, megablast, top 100 hits) and read the request ID (RID)
echo "Submitting core_nt search"
SUBMIT=$(curl -s --max-time 120 "$URL" \
    --data-urlencode "CMD=Put" --data-urlencode "PROGRAM=blastn" \
    --data-urlencode "DATABASE=core_nt" --data-urlencode "MEGABLAST=on" \
    --data-urlencode "HITLIST_SIZE=100" --data-urlencode "QUERY@$FASTA")
RID=$(echo "$SUBMIT" | grep -o 'RID = [A-Z0-9-]*' | head -1 | awk '{print $3}' || true)
if [ -z "$RID" ]; then echo "Could not get an RID from NCBI"; exit 1; fi
echo "$RID" > "$OUTDIR/core_nt_RID.txt"
echo "RID: $RID"

# poll once a minute (NCBI asks for no more than that) until the search is READY, up to 45 minutes
STATUS=""
for i in $(seq 1 45); do
    sleep 60
    STATUS=$(curl -s --max-time 60 "$URL?CMD=Get&FORMAT_OBJECT=SearchInfo&RID=$RID" | grep -o 'Status=[A-Z]*' | head -1 | cut -d= -f2 || true)
    echo "[$i min] status: ${STATUS:-no response}"
    if [ "$STATUS" = "READY" ]; then break; fi
    if [ "$STATUS" = "FAILED" ] || [ "$STATUS" = "UNKNOWN" ]; then echo "Search $STATUS"; exit 1; fi
done
if [ "$STATUS" != "READY" ]; then echo "Timed out waiting for $RID"; exit 1; fi

# download the hit table for the finished search
curl -s --max-time 300 "$URL?CMD=Get&RID=$RID&RESULTS_FILE=on&FORMAT_OBJECT=Alignment&FORMAT_TYPE=Text&ALIGNMENT_VIEW=Tabular&DESCRIPTIONS=100&ALIGNMENTS=100" \
    -o "$OUTDIR/kara8_core_nt.tsv"

# download the PASA16 genome (MT933737.1) from NCBI as a FASTA file for the pairwise comparison
echo "Running pairwise search against $SUBJECT_ID"
curl -s "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=nuccore&id=$SUBJECT_ID&rettype=fasta&retmode=text" > "$OUTDIR/${SUBJECT_ID}.fasta"

# compare the genome directly against PASA16, save the aligned blocks as a tab-separated table with query coverage
blastn -query "$FASTA" -subject "$OUTDIR/${SUBJECT_ID}.fasta" \
    -outfmt "6 std qcovs" \
    -out "$OUTDIR/kara8_vs_PASA16.tsv"

# repeat the PASA16 comparison as a readable text alignment (pairwise format)
blastn -query "$FASTA" -subject "$OUTDIR/${SUBJECT_ID}.fasta" \
    -outfmt 0 \
    -out "$OUTDIR/kara8_vs_PASA16_alignment.txt"

echo "Done. Results in $OUTDIR"