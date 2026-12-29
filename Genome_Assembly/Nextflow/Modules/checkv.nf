process CHECKV {
    publishDir "${params.outdir}", mode: 'copy'

    input:
    tuple val(id), path(contigs)
    path db

    output:
    path "checkv/quality_summary.tsv"

    script:
    """
    checkv end_to_end ${contigs} checkv -d ${db} -t ${task.cpus}
    """
}
