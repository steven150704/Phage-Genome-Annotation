process DOWNLOAD {
    input:
    val accession

    output:
    tuple val(accession), path("${accession}_1.fastq"), path("${accession}_2.fastq"), emit: reads

    script:
    def dump = params.max_spots
        ? "fastq-dump \$RUN -X ${params.max_spots} --split-files -O ."
        : "fasterq-dump \$RUN -O . --split-files --threads ${task.cpus}"
    """
    # SRX/ERX/DRX (experiment) accessions are looked up on ENA to get the run (SRR) accession
    RUN=${accession}
    case ${accession} in
      *RX*)
        RUN=\$(curl -fsSL "https://www.ebi.ac.uk/ena/portal/api/filereport?accession=${accession}&result=read_run&fields=run_accession&format=tsv" | tail -n +2)
        if [ \$(echo "\$RUN" | wc -w) -ne 1 ]; then
          echo "Expected exactly one run for ${accession}, got: \$RUN" >&2
          exit 1
        fi
        ;;
    esac

    ${dump}

    # name the files after the accession that was requested
    if [ "\$RUN" != "${accession}" ]; then
      mv \${RUN}_1.fastq ${accession}_1.fastq
      mv \${RUN}_2.fastq ${accession}_2.fastq
    fi
    """
}
