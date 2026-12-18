# PHROGs database for Prokka

`all_PHROGS.hmm.gz` (about 370 MB) is not included in this repository because it is over GitHub's 100 MB file limit.

## Source

The file comes from the University of Leicester figshare dataset "Bacteriophage Genome Annotation" (posted 2021-11-05 by Andrew Millard). It is a version of the Prokaryotic Virus Remote Homologous Groups (PHROGs) database reformatted for use with Prokka. The original database is hosted at phrogs.lmge.uca.fr.

The exact PHROGs version is not stated. The file name also differed from the one listed on the dataset page. Treat this as "the file used in this project", not as a specific PHROGs release.

## How it was used

Prokka 1.14.6 listed `all_PHROGS` among its installed HMMs (see `../List_and_Version/prokka_db_list.txt`), and the annotation log shows it searching `db/hmm/all_PHROGS.hmm` (`../Results/Kara8/kara8.log`).

## Setting it up

1. Download `all_PHROGS.hmm.gz` from the figshare dataset above and unzip it: `gunzip all_PHROGS.hmm.gz`
2. Copy `all_PHROGS.hmm` into the `db/hmm/` folder of your Prokka installation.
3. Run `prokka --setupdb` so Prokka indexes it.
4. Check that `prokka --listdb` shows `all_PHROGS` under HMMs.
