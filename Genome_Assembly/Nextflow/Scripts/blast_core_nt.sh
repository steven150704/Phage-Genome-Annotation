#!/bin/bash
# core_nt search through NCBI's BLAST URL API (same steps as Scripts/run_blastn.sh)
# usage: blast_core_nt.sh <query.fasta> <out_table.tsv> <out_rid.txt>
set -euo pipefail

FASTA="$1"; OUT="$2"; RIDFILE="$3"
URL="https://blast.ncbi.nlm.nih.gov/Blast.cgi"

# submit the genome (blastn, core_nt, megablast, top 100 hits) and read the request ID
SUBMIT=$(curl -s --max-time 120 "$URL" \
    --data-urlencode "CMD=Put" --data-urlencode "PROGRAM=blastn" \
    --data-urlencode "DATABASE=core_nt" --data-urlencode "MEGABLAST=on" \
    --data-urlencode "HITLIST_SIZE=100" --data-urlencode "QUERY@$FASTA")
RID=$(echo "$SUBMIT" | grep -o 'RID = [A-Z0-9-]*' | head -1 | awk '{print $3}' || true)
if [ -z "$RID" ]; then echo "Could not get an RID from NCBI" >&2; exit 1; fi
echo "$RID" > "$RIDFILE"

# poll once a minute until READY, up to 45 minutes
STATUS=""
for i in $(seq 1 45); do
    sleep 60
    STATUS=$(curl -s --max-time 60 "$URL?CMD=Get&FORMAT_OBJECT=SearchInfo&RID=$RID" | grep -o 'Status=[A-Z]*' | head -1 | cut -d= -f2 || true)
    if [ "$STATUS" = "READY" ]; then break; fi
    if [ "$STATUS" = "FAILED" ] || [ "$STATUS" = "UNKNOWN" ]; then echo "Search $STATUS" >&2; exit 1; fi
done
if [ "$STATUS" != "READY" ]; then echo "Timed out waiting for $RID" >&2; exit 1; fi

curl -s --max-time 300 "$URL?CMD=Get&RID=$RID&RESULTS_FILE=on&FORMAT_OBJECT=Alignment&FORMAT_TYPE=Text&ALIGNMENT_VIEW=Tabular&DESCRIPTIONS=100&ALIGNMENTS=100" -o "$OUT"
