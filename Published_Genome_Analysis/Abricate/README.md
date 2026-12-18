# Abricate: Kara-mokiny 8 (OP310974.1)

- **Query:** *Pseudomonas* phage Kara-mokiny 8, GenBank OP310974.1 (66,420 bp)
- **Input file:** `FASTA_Sequences/kara-mokiny_8.fasta`
- **Tool:** Abricate 1.4.0, run on Northeastern's Explorer cluster (screen of 2026-12-03)
- **Purpose:** check the genome for antibiotic resistance and bacterial virulence genes, as the paper did

## The screen

The genome was searched against five of the databases installed with Abricate, with default settings:

| Database | Type | Sequences |
|---|---|---|
| ncbi | resistance (NCBI bacterial AMR reference gene database) | 8,232 |
| card | resistance | 6,052 |
| resfinder | resistance | 3,206 |
| argannot | resistance | 2,224 |
| vfdb | virulence | 4,592 |

Database versions are all dated 2026-Apr-3. The full list of installed databases is in `List_and_Version/abricate_db_list.txt`.

## Results

All five databases returned **0 hits**, so no antibiotic resistance or bacterial virulence genes were found. This matches the paper (0 resistance genes, 0 virulence genes). Each result file contains only the header line, which is how Abricate reports no hits.

## Folder layout

```
Published_Genome_Analysis/Abricate/
├── Results/
│   ├── kara8_ncbi.tsv, kara8_card.tsv, kara8_resfinder.tsv,
│   │   kara8_argannot.tsv, kara8_vfdb.tsv     Hit table for each database (header only)
│   └── Summary/kara8_summary.tsv              Number of hits per database
├── List_and_Version/
│   ├── abricate_version.txt                   Abricate version used
│   └── abricate_db_list.txt                   Installed databases, with sizes and dates
└── Screenshots/                               Terminal screenshot of the run (not in the repository)
```

## How the script works

`Scripts/run_abricate.sh`:

1. Records the Abricate version and the list of installed databases.
2. Loops through the five databases, searches the genome against each one, and saves the hits as a tab-separated file.
3. Combines the five tables into one summary with `abricate --summary`.

Run it on a machine where Abricate is installed (on Explorer: `module load anaconda3/2024.06 && source activate abricate`):

```bash
bash Scripts/run_abricate.sh
```

Environment file: `Environments/abricate.yml`

## Notes

- Abricate looks for known resistance and virulence genes by sequence similarity above its default identity and coverage thresholds, so "0 hits" means no match at those thresholds. Abricate also cannot find resistance caused by point mutations.
- The databases are mostly built from bacterial genes. That is what the paper screened for, and it is the relevant check for a phage that might be used in therapy.
