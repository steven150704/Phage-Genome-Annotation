process NORMALIZE {
    input:
    tuple val(id), path(reads)

    output:
    tuple val(id), path("${id}.norm.fastq"), emit: reads

    script:
    """
    bbnorm.sh in=${reads} out=${id}.norm.fastq \\
      min=${params.norm_min} target=${params.norm_target}
    """
}
