process PROKKA {
    // the published run's output folder was renamed from kara8 to Kara8
    publishDir "${params.analysis_outdir}/Prokka/Results", mode: 'copy', pattern: "${params.sample_id}",
        saveAs: { name -> name == params.sample_id ? params.sample_id.capitalize() : name }
    publishDir "${params.analysis_outdir}/Prokka/List_and_Version", mode: 'copy', pattern: 'prokka_*.txt'

    input:
    path genome

    output:
    path "${params.sample_id}", emit: dir
    path "prokka_version.txt"
    path "prokka_db_list.txt"

    script:
    def sid = params.sample_id
    """
    prokka --version > prokka_version.txt 2>&1
    prokka --listdb > prokka_db_list.txt 2>&1

    # PHROGs must already be installed in Prokka's db/hmm folder (see Phrogs/README.md)
    if [ "${params.require_phrogs}" = "true" ] && ! grep -q "all_PHROGS" prokka_db_list.txt; then
      echo "ERROR: all_PHROGS is not in Prokka's database. Install it first." >&2
      exit 1
    fi

    prokka --outdir ${sid} --prefix ${sid} --cpus ${task.cpus} ${genome}
    """
}
