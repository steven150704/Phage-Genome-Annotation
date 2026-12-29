process DEDUPE {
    input:
    tuple val(id), path(r1), path(r2)

    output:
    tuple val(id), path("${id}.dedupe.fastq"), emit: reads

    script:
    """
    reformat.sh in1=${r1} in2=${r2} out=${id}.interleaved.fastq

    dedupe.sh in=${id}.interleaved.fastq out=${id}.dedupe.fastq \\
      ac=f s=${params.dedupe_subs} e=${params.dedupe_edits} minidentity=${params.dedupe_minidentity}
    """
}
