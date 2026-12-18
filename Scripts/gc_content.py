#!/usr/bin/env python3
"""Calculate the length and GC content of a FASTA file."""
import sys

fasta_path = sys.argv[1]

total = 0   # all bases
gc = 0      # G and C bases
records = 0 # number of sequences

with open(fasta_path) as f:
    for line in f:
        line = line.strip()
        if line.startswith(">"):
            records += 1          # header line: count the sequence, skip it
            continue
        line = line.upper()
        total += len(line)
        gc += line.count("G") + line.count("C")

print(f"Sequences: {records}")
print(f"Length: {total} bp")
print(f"GC content: {100 * gc / total:.2f}%")
