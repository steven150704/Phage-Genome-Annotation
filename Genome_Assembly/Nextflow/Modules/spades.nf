process SPADES {
    publishDir "${params.outdir}", mode: 'copy'

    input:
    tuple val(id), path(merged), path(unmerged)

    output:
    tuple val(id), path("assembly/contigs.fasta"), emit: contigs
    path "assembly/scaffolds.fasta"
    path "assembly/spades.log"

    script:
    """
    # merged reads always; unmerged pairs only if any survived merging
    INPUT="--merged ${merged}"
    if [ -s ${unmerged} ]; then INPUT="\$INPUT --12 ${unmerged}"; fi

    spades.py \$INPUT -o assembly \\
      -t ${task.cpus} -m ${params.spades_mem} \\
      --only-assembler --careful -k ${params.spades_kmers}
    """
}
