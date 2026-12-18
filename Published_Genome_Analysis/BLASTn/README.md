# BLASTn: Kara-mokiny 8 (OP310974.1)

- **Query:** *Pseudomonas* phage Kara-mokiny 8, GenBank OP310974.1 (66,420 bp)
- **Input file:** `FASTA_Sequences/kara-mokiny_8.fasta`
- **Program:** BLASTn (default megablast settings)

The same two searches were run twice: once by hand on the NCBI website (`Manual/`) and once with a script (`Script_Results/`).

## The two searches

**core_nt**
The genome searched against NCBI's core nucleotide database (core_nt) to find known sequences similar to it. This is the broad search. Top hits were *Pseudomonas* phages, for example BCN_23 (PZ796999.1, 97.64% identity) and phage 6959 (OL362269.1, 97.63% identity).

**PASA16 pairwise**
The genome compared directly against *Pseudomonas* phage PASA16 (MT933737.1), the closest relative reported in the original paper. This is the targeted search. It shows how closely the two genomes match along their whole length.

## Folder layout

```
Published_Genome_Analysis/BLASTn/
├── Manual/                      Run by hand on the NCBI website, 2026-12-03
│   ├── NCBI_BLASTn_Manual_Results.md     Write-up (methods, results, comparison with the paper)
│   ├── Screenshots/             Graphic summary and dot plot for the PASA16 comparison
│   ├── Core_NT/                 core_nt search (RID H3S7S50A016): alignment text + hit table (.csv)
│   └── PASA16_pairwise/         PASA16 comparison (RID H3SSG11T114): alignment text + hit table (.csv)
└── Script_Results/              Produced by Scripts/run_blastn.sh, 2026-12-12
    ├── kara8_core_nt.tsv                 core_nt hit table
    ├── kara8_vs_PASA16.tsv               PASA16 comparison, aligned blocks as a table
    ├── kara8_vs_PASA16_alignment.txt     PASA16 comparison, readable text alignment
    ├── MT933737.1.fasta                  PASA16 genome downloaded from NCBI
    ├── core_nt_RID.txt                   NCBI request ID of the core_nt search
    └── blastn_version.txt                BLAST+ version used for the local comparison
```

## How the script works

`Scripts/run_blastn.sh`:

1. Submits the genome to NCBI's BLAST URL API (`curl`), searching core_nt with megablast and a top-100 hit limit. It checks the status once a minute until the search is ready (gives up after 45 minutes) and downloads the table.
2. Downloads PASA16 (MT933737.1) from NCBI and compares the genome against it locally with `blastn` (no database needed).

Run from the project folder with the `blast` environment active:

```bash
conda activate blast
bash Scripts/run_blastn.sh
```

Environment file: `Environments/blastn.yml`

## Notes

- The scripted core_nt table includes the query's own record (OP310974.1) as the first hit at 100% identity. Skip those rows when looking for the closest relative.
- Results from the manual and scripted runs agree (for example, PZ796999.1 at 97.637% over 58,652 bp).
- The scripted run uses NCBI's web API rather than `blastn -remote`, which hung without producing output.
