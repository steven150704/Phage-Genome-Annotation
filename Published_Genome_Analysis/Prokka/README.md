# Prokka with PHROGs: Kara-mokiny 8 (OP310974.1)

- **Query:** *Pseudomonas* phage Kara-mokiny 8, GenBank OP310974.1 (66,420 bp)
- **Input file:** `FASTA_Sequences/kara-mokiny_8.fasta`
- **Tool:** Prokka 1.14.6, run on Northeastern's Explorer cluster (2026-12-08, 4 CPUs)
- **Database:** PHROGs (Prokaryotic Virus Remote Homologous Groups), set up as a Prokka HMM database. See [`Phrogs/README.md`](Phrogs/README.md).
- **Purpose:** predict the genes and assign functions, to compare CDS, hypothetical protein and tRNA counts with the paper

## Command

Prokka was run once from the command line, without a script. The output folder was later renamed from `kara8` to `Kara8`.

```bash
prokka --outdir kara8 --prefix kara8 --cpus 4 FASTA_Sequences/kara-mokiny_8.fasta
```

Prokka finds the PHROGs HMM automatically once it is installed in its database folder, because `all_PHROGS` appears in its list of HMMs (`List_and_Version/prokka_db_list.txt`).

## Results

| Measure | Paper | This project |
|---|---|---|
| CDS | 91 | 91 |
| Hypothetical proteins | 55 | 55 |
| tRNAs | 0 | 0 |

- 55 CDS are annotated exactly as "hypothetical protein". Two more CDS are labeled "unknown function" and "putative protein" and were not counted as hypothetical.
- 88 of the 91 CDS have a PHROGs match.
- The feature table contains only CDS, so Prokka predicted no tRNAs.

## Folder layout

```
Published_Genome_Analysis/Prokka/
├── Results/Kara8/                  Prokka output (prefix kara8)
│   ├── kara8.gff, .gbk, .tbl, .sqn   Annotation in GFF3, GenBank, feature table and Sequin formats
│   ├── kara8.fna, .ffn, .faa, .fsa   Genome, CDS nucleotide, CDS protein, and submission FASTA
│   ├── kara8.tsv                     Feature table: locus tag, type, length, product
│   ├── kara8.txt                     Summary counts
│   └── kara8.log, .err               Run log and warnings
├── List_and_Version/
│   ├── prokka_version.txt            Prokka version used
│   └── prokka_db_list.txt            Installed databases (kingdoms, genera, HMMs, CMs)
└── Phrogs/
    └── README.md                     Where the PHROGs file came from and how to set it up
```

## Notes

- The `organism` line in `kara8.txt` says "Genus species strain" because no organism name was given to Prokka.
- Prokka is designed for bacteria, so it was used with the PHROGs HMMs to give phage-specific functions. The paper used the same combination.
- The PHROGs file is not in the repository (about 370 MB). Set it up using `Phrogs/README.md` before rerunning.
