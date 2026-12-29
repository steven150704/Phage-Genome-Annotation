process BLAST_CORE_NT {
    // optional (--blast_core_nt true): the NCBI core_nt search from Scripts/run_blastn.sh
    // submits to NCBI's web API and waits up to 45 minutes
    publishDir "${params.analysis_outdir}/BLASTn/Script_Results", mode: 'copy'
    time '1h'

    input:
    path genome

    output:
    path "${params.sample_id}_core_nt.tsv", emit: table
    path "core_nt_RID.txt"

    script:
    """
    ${projectDir}/Scripts/blast_core_nt.sh ${genome} ${params.sample_id}_core_nt.tsv core_nt_RID.txt
    """
}
