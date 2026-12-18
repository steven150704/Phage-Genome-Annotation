# JSpecies (ANI): Kara-mokiny 8 (OP310974.1)

- **Query:** *Pseudomonas* phage Kara-mokiny 8, GenBank OP310974.1 (66,420 bp)
- **Compared with:** *Pseudomonas* phage PASA16, GenBank MT933737.1 (66,127 bp), the closest relative reported in the paper
- **Input files:** `FASTA_Sequences/kara-mokiny_8.fasta` and `FASTA_Sequences/pasa16.fasta`
- **Measure:** average nucleotide identity (ANI)

The same comparison was run twice: once by hand on the JSpeciesWS web server (`Manual/`) and once from the command line with pyani (`Automated/`).

## The two analyses

**JSpeciesWS (manual)**
Both genomes uploaded to JSpeciesWS, the web server the paper cites, and compared pairwise with ANIb (BLAST-based) and ANIm (MUMmer-based) using the default parameters. ANIb matches the paper's reported value.

**pyani (automated)**
An ANIb comparison of the same two genomes with pyani, run from the command line. This is a cross-check on the web server result, run two ways: typed directly (`Command_Line/`) and through a script (`Script_Results/`). Both gave identical tables.

## Results

| Method | Kara-mokiny 8 row | PASA16 row |
|---|---|---|
| Paper (JSpecies) | 97.26% | |
| JSpeciesWS ANIb | 97.26% | 97.40% |
| JSpeciesWS ANIm | 97.41% | 97.41% |
| pyani ANIb | 97.30% | 97.48% |

## Folder layout

```
Published_Genome_Analysis/JSpecies/
├── Manual/                      Run by hand on the JSpeciesWS web server, 2026-12-12
│   ├── JSpeciesWS_Manual_Results.md   Write-up (methods, results, comparison with the paper)
│   ├── ANIb.csv                 ANIb matrix exported from JSpeciesWS
│   ├── ANIm.csv                 ANIm matrix exported from JSpeciesWS
│   └── Screenshots/             Screenshots of the ANIb and ANIm result matrices
└── Automated/                   Same ANIb comparison with pyani, 2026-12-12
    ├── Command_Line/            pyani command typed directly into the terminal
    │   ├── Pyani_ANIb/          Result tables (.tab) and raw BLAST output (.tar.gz)
    │   ├── Pyani_ANIb.log       Verbose log of the run
    │   └── pyani_version.txt    pyani version used
    └── Script_Results/          Produced by Scripts/run_pyani.sh (same files as Command_Line/)
```

## How the script works

`Scripts/run_pyani.sh`:

1. Saves the installed pyani version to `pyani_version.txt`.
2. Runs pyani's `average_nucleotide_identity.py` on every genome in `FASTA_Sequences/` with the ANIb method, and writes the result tables and a verbose log to `Published_Genome_Analysis/JSpecies/Automated/Script_Results/`.

Run from the project folder with the `pyani` environment active:

```bash
conda activate pyani
bash Scripts/run_pyani.sh
```

Environment file: `Environments/pyani.yml`

## Notes

- ANIb is calculated separately in each direction, so it gives two values per comparison. ANIm gives one value for both directions.
- The JSpeciesWS ANIb value for the Kara-mokiny 8 row (97.26%) matches the paper exactly. The pyani values are about 0.1 to 0.2 percentage points higher, probably because of differences in settings and software versions.
- pyani prints "At least one BLAST run failed" in every run. Both BLAST hit files contained hits and the result tables were complete, so the results are not affected.
- pyani 0.2.13.1 (the version recorded in `pyani_version.txt`) reports itself as 0.3.0-alpha when run with `--version`.
- ANI was calculated only for the PASA16 pair. It confirms the paper's reported value but does not rank PASA16 against other phages, such as BCN_23, which ranked first in the BLASTn core_nt search.
- Each pyani output folder includes `blastn_output.tar.gz`, which holds the raw BLAST hit files behind the tables.
