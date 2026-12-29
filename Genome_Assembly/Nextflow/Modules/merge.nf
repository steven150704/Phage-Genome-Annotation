process MERGE {
    publishDir "${params.outdir}/logs", mode: 'copy', pattern: '*.log'

    input:
    tuple val(id), path(reads)

    output:
    tuple val(id), path("${id}.merged.fastq"), path("${id}.unmerged.fastq"), emit: reads
    path "${id}_bbmerge.log"

    script:
    """
    bbmerge.sh in=${reads} out=${id}.merged.fastq outu=${id}.unmerged.fastq \\
      mininsert=${params.merge_mininsert} minoverlap=${params.merge_minoverlap} \\
      2> ${id}_bbmerge.log
    """
}
