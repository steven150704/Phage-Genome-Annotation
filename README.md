# Phage Genome Annotation: Reproducing Kara-mokiny 8

A reproduction of the annotation of *Pseudomonas aeruginosa* phage **Kara-mokiny 8** (GenBank OP310974.1, 66,420 bp) from Vaitekenas et al. (2022). The paper's values for GC content, CDS, hypothetical proteins, tRNAs, resistance and virulence genes, closest relative and ANI are compared with what I get from the same tools.

This began as a group project for BINF6310 (Introduction to Bioinformatics, Northeastern University). This repository is my own rerun of the whole analysis, with every step run by me, and I extended it by assembling the genome from the paper's raw reads with a Nextflow workflow (see [Assembly from raw reads](#assembly-from-raw-reads)).

## Paper

Vaitekenas A, Tai AS, Ramsay JP, Stick SM, Agudelo-Romero P, Kicic A, WAERP, AREST CF. 2022. Complete genome sequences of four *Pseudomonas aeruginosa* bacteriophages: Kara-mokiny 8, Kara-mokiny 13, Kara-mokiny 16, and Boorn-mokiny 1. *Microbiology Resource Announcements* 11(12). https://doi.org/10.1128/mra.00960-22 (open access, CC BY 4.0; a copy is in `Paper/`).

## Results so far

Every value the paper reports for Kara-mokiny 8 was reproduced from the GenBank sequence, except that the closest relative depends on how it is measured. The assembled-genome column is the same four analyses run on the genome I assembled from the paper's reads.

| Measure | Paper | Published genome (GenBank FASTA) | Assembled genome (from reads) |
|---|---|---|---|
| Genome size (bp) | 66,420 | 66,420 | 66,420 (1 contig) |
| GC content (%) | 55.68 | 55.68 | 55.68 |
| No. of CDS | 91 | 91 | 93 |
| No. of hypothetical proteins | 55 | 55 | 57 |
| No. of tRNAs | 0 | 0 | 0 |
| Antibiotic resistance genes | 0 | 0 | 0 |
| Bacterial virulence genes | 0 | 0 | 0 |
| Closest related phage | PASA16 (MT933737.1) | PASA16 tested directly; BLASTn core_nt ranked BCN_23 first (see note) | PASA16 tested directly (BLASTn best block 98.39%, 99% query coverage); core_nt not run |
| ANI to closest relative (%) | 97.26 | 97.26 (JSpeciesWS ANIb) | 97.33 (pyani ANIb) |

The full table with sources and notes is in [`Comparison_with_Paper.md`](Comparison_with_Paper.md). Three things to know:

- **Closest relative:** a BLASTn search against NCBI core_nt ranks *Pseudomonas* phage BCN_23 (PZ796999.1, 97.64% identity) first, and PASA16 is not in the top 100. Many of the top hits were deposited after the paper was published, so the database has grown. Compared directly with PASA16, the ANI is 97.26%, matching the paper.
- **Assembled genome:** it is 66,420 bp, the same length as the published genome, and pyani ANIb between the two is 100%. Prokka called two more CDS on it (93 vs. 91), both hypothetical proteins; I have not yet worked out why. The ANI differs from the paper's by 0.07 because the paper used JSpeciesWS and the assembled-genome number is pyani ANIb (the published genome gives 97.30 with pyani).
- **ANI covers one pair only:** ANI was calculated only for Kara-mokiny 8 vs. PASA16. It confirms the paper's value but does not rank PASA16 against other phages such as BCN_23.

## Repository layout

```
.
├── Paper/                         The paper (PDF)
├── FASTA_Sequences/               Input genomes: Kara-mokiny 8 (OP310974.1) and PASA16 (MT933737.1)
├── Environments/                  Conda environment files for each tool
├── Scripts/                       Scripts for Abricate, BLASTn, pyani, and GC content
├── Published_Genome_Analysis/     Results from the GenBank FASTA (done)
│   ├── Prokka/                    Annotation with the PHROGs database
│   ├── Abricate/                  Resistance and virulence gene screen
│   ├── BLASTn/                    Similarity searches (core_nt and PASA16 pairwise)
│   └── JSpecies/                  Average nucleotide identity (JSpeciesWS and pyani)
├── Genome_Assembly/               Nextflow workflow and the assembly it produced (reads -> kara8.fasta)
├── Assembled_Genome_Analysis/     Prokka/PHROGs, Abricate, BLASTn and pyani results on that assembly (done)
└── Comparison_with_Paper.md       Paper vs. results, with notes
```

Details for each step:

- [Prokka](Published_Genome_Analysis/Prokka/README.md) (and [PHROGs setup](Published_Genome_Analysis/Prokka/Phrogs/README.md))
- [Abricate](Published_Genome_Analysis/Abricate/README.md)
- [BLASTn](Published_Genome_Analysis/BLASTn/README.md)
- [JSpecies / ANI](Published_Genome_Analysis/JSpecies/README.md)
- [Genome assembly and the Nextflow workflow](Genome_Assembly/README.md)

## Tools

| Step | Tool | Version / notes |
|---|---|---|
| Annotation | Prokka with the PHROGs database | Prokka 1.14.6 |
| Resistance and virulence screen | Abricate | 1.4.0; databases: ncbi, card, resfinder, argannot, vfdb |
| Similarity search | NCBI BLASTn | Run on the NCBI website and with a script (core_nt and PASA16) |
| Average nucleotide identity | JSpeciesWS (ANIb, ANIm) and pyani (ANIb cross-check) | pyani 0.2.13.1 |
| Assembly workflow | Nextflow with SRA Toolkit, FastQC, Trimmomatic, BBMap, SPAdes, QUAST | Nextflow 25.04.6; SPAdes 3.15.4, BBMap 38.18, FastQC 0.11.9, Trimmomatic 0.40, QUAST 5.3.0 |

Where a step was run two ways (by hand and by script), the results agree.

## Rerunning

Conda environments for each tool are in `Environments/` (`conda env create -f Environments/<file>.yml`). The Abricate and Prokka environments were built on Northeastern's Explorer cluster (linux-64) and do not solve on Apple Silicon Macs. Run scripts from anywhere; they find the project folder themselves.

```bash
# GC content
python Scripts/gc_content.py FASTA_Sequences/kara-mokiny_8.fasta

# Abricate (on Explorer: module load anaconda3/2024.06 && source activate abricate)
bash Scripts/run_abricate.sh

# BLASTn: core_nt search and PASA16 comparison (conda activate blast)
bash Scripts/run_blastn.sh

# ANI cross-check with pyani (conda activate pyani)
bash Scripts/run_pyani.sh
```

Prokka was run on the cluster without a script:

```bash
prokka --outdir Kara8 --prefix kara8 --cpus 4 FASTA_Sequences/kara-mokiny_8.fasta
```

The PHROGs database file (about 370 MB) is not in this repository. Set it up first by following the instructions in `Published_Genome_Analysis/Prokka/Phrogs/README.md`.

## Assembly from raw reads

The paper deposited its reads in the NCBI Sequence Read Archive (SRX17294654, BioProject PRJNA862681). I assembled Kara-mokiny 8 from those reads with a Nextflow workflow, then ran the same four analyses on my assembly and compared it with the paper and with the GenBank sequence. The authors describe their steps in the paper and provide the software, versions and parameters in a Docker image ([Phanatic](https://github.com/JoshuaIszatt/Phanatic), v1.0.3 in the paper). The repository has since been archived (read-only), and its latest version is 2.2.4, so the workflow uses the parameters the paper lists and the Phanatic 2.2.4 versions where the paper gives none. See [`Genome_Assembly/README.md`](Genome_Assembly/README.md) for how to run it.

- [x] Download the reads from SRA
- [x] Trim adapters and low-quality bases (paper: Trimmomatic, HEADCROP 15)
- [x] Deduplicate, normalize and merge reads (paper: BBMap)
- [x] Assemble (paper: SPAdes), giving one 66,420 bp contig
- [x] Assess the assembly with Quast
- [ ] Assess the assembly with CheckV (paper: 100% complete, high quality). Skipped so far because it needs a separate database download
- [x] Compare my assembly with OP310974.1 (same length; pyani ANIb 100%)
- [x] Rerun Prokka/PHROGs, Abricate, BLASTn and ANI on the assembly
- [x] Fill in the "Assembled genome" column in the results table above

Paper values to compare against: 187,247 reads used in assembly, 588x post-normalization coverage, CheckV completeness 100%.

## Credits

- The analysis is of the genome reported by Vaitekenas et al. (2022).
- Tools: Prokka (Seemann 2014), PHROGs, Abricate (Seemann), NCBI BLAST (Altschul et al. 1990), JSpeciesWS (Richter et al. 2016), pyani.
- Originally a BINF6310 group project at Northeastern University.