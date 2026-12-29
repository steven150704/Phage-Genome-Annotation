process QUAST {
    publishDir "${params.outdir}", mode: 'copy'

    input:
    tuple val(id), path(contigs)

    output:
    path "quast"

    script:
    def ref = params.reference ? "-r ${file(params.reference)}" : ''
    """
    quast.py ${contigs} -o quast --threads ${task.cpus} ${ref}
    """
}
