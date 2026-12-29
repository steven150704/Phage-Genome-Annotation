process ABRICATE {
    publishDir "${params.analysis_outdir}/Abricate/Results", mode: 'copy', pattern: '{*.tsv,Summary/*}'
    publishDir "${params.analysis_outdir}/Abricate/List_and_Version", mode: 'copy', pattern: 'abricate_*.txt'

    input:
    path genome

    output:
    path "*_{ncbi,card,resfinder,argannot,vfdb}.tsv"
    path "Summary/${params.sample_id}_summary.tsv", emit: summary
    path "abricate_version.txt"
    path "abricate_db_list.txt"

    script:
    def sid = params.sample_id
    """
    abricate --version > abricate_version.txt
    abricate --list > abricate_db_list.txt

    for db in ncbi card resfinder argannot vfdb; do
        abricate --db \$db ${genome} > ${sid}_\${db}.tsv
    done

    mkdir -p Summary
    abricate --summary ${sid}_{ncbi,card,resfinder,argannot,vfdb}.tsv > Summary/${sid}_summary.tsv
    """
}
