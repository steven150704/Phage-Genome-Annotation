# Genome Assembly (Nextflow)

Reproduces the reads-to-assembly steps of Vaitekenas et al. 2022 for Kara-mokiny 8 (SRA experiment SRX17294654, BioProject PRJNA862681), then runs the four analyses from `Published_Genome_Analysis/` on the assembled genome. It ran end to end on Explorer: one 66,420 bp contig, with the analysis results in `Assembled_Genome_Analysis/` (compared with the paper in the root README). The paper ran the assembly steps in the Phanatic Docker image (v1.0.3); this is a Nextflow version with the same steps and the parameters the paper lists.

```
SRA download -> FastQC -> Trimmomatic -> FastQC -> dedupe -> normalize -> merge -> SPAdes -> QUAST + CheckV
                                                                                       |
                                                           PICK_GENOME (longest contig)
                                                                                       |
                                              Prokka (PHROGs) | Abricate | BLASTn | pyani
```

## Setup (once, on Explorer)

```bash
# build the environments on a compute node (srun), not the login node, which kills the solve
module load miniconda3/25.9.1
conda env create -f Environments/phage_assembly.yml      # assembly tools
conda env create -f Environments/blastn.yml              # environment name: blast
conda env create -f Environments/pyani.yml
# prokka and abricate environments: Environments/prokka.yml, abricate.yml
# Nextflow: a conda environment named nextflow (Nextflow 25.04.6; the cluster's Nextflow module needs a Java module that is missing)
# optional, only for CheckV: checkv download_database ~/Databases/    # inside the phage-assembly env
```

Prokka must already have PHROGs installed (`Published_Genome_Analysis/Prokka/Phrogs/README.md`). The pipeline stops with an error if `all_PHROGS` is not in `prokka --listdb`.

## Run (from the repo root)

```bash
# smoke test: first 100,000 reads, no CheckV
# (the test profile runs on the machine you are on, so use an interactive session with 4 CPUs)
nextflow run Genome_Assembly/Nextflow/main.nf -profile test --skip_checkv true

# full run: reads -> assembly -> analysis (the run here skipped CheckV; it took about 15 minutes)
nextflow run Genome_Assembly/Nextflow/main.nf -profile slurm --skip_checkv true \
  --reference FASTA_Sequences/kara-mokiny_8.fasta

# with CheckV: add --checkv_db ~/Databases/checkv-db-v1.5 and drop --skip_checkv

# analysis only, on any genome (for example to check the pipeline against the published results)
nextflow run Genome_Assembly/Nextflow/main.nf -profile slurm \
  --fasta FASTA_Sequences/kara-mokiny_8.fasta --analysis_outdir Published_Genome_Analysis_check
```

Reads already on disk can be used instead of SRA with `--reads 'path/*_{1,2}.fastq'`. Add `--blast_core_nt true` for the NCBI core_nt search (slow, needs internet).

## Output

-