Conda environments used in this project (rebuild with: conda env create -f Environments/<file>.yml)

abricate.yml  Abricate (antibiotic resistance / virulence screen)
prokka.yml    Prokka annotation with PHROGs
blastn.yml    BLAST+ (BLASTn similarity searches)
pyani.yml     pyani ANIb (JSpecies ANIb cross-check)
phage_assembly.yml  SRA Toolkit, FastQC, Trimmomatic, BBMap, SPAdes, QUAST, CheckV (the Nextflow assembly workflow)

Note: abricate.yml and prokka.yml were built on Explorer (linux-64) and do not solve on Apple Silicon Macs (osx-arm64) because of missing Perl packages. blastn.yml works on both.
