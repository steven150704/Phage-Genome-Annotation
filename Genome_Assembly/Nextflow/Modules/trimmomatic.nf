process TRIMMOMATIC {
    publishDir "${params.outdir}/logs", mode: 'copy', pattern: '*.log'

    input:
    tuple val(id), path(r1), path(r2)

    output:
    tuple val(id), path("${id}_1.trimmed.fastq"), path("${id}_2.trimmed.fastq"), emit: reads
    path "${id}_trimmomatic.log"

    script:
    """
    ADAPTERS=\$(dirname \$(dirname \$(which trimmomatic)))/share/trimmomatic/adapters/${params.adapters}

    trimmomatic PE -threads ${task.cpus} -phred33 \\
      ${r1} ${r2} \\
      ${id}_1.trimmed.fastq ${id}_1.unpaired.fastq \\
      ${id}_2.trimmed.fastq ${id}_2.unpaired.fastq \\
      ILLUMINACLIP:\${ADAPTERS}:2:30:10 \\
      HEADCROP:${params.headcrop} \\
      SLIDINGWINDOW:4:${params.trim_quality} \\
      MINLEN:${params.trim_minlen} \\
      2> ${id}_trimmomatic.log
    """
}
