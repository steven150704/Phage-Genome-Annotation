process PYANI {
    publishDir "${params.analysis_outdir}/JSpecies/Automated/Script_Results", mode: 'copy'

    input:
    path genome
    path subject
    path reference

    output:
    path "Pyani_ANIb", emit: dir
    path "Pyani_ANIb.log"
    path "pyani_version.txt"

    script:
    def label   = genome.baseName
    def add_ref = reference ? "cp ${reference} genomes/${label}_published.fasta" : ''
    """
    # version as recorded by Scripts/run_pyani.sh (conda list); falls back to pip list, then --version
    (conda list pyani 2>/dev/null || pip list 2>/dev/null | grep -i pyani) > pyani_version.txt || true
    [ -s pyani_version.txt ] || average_nucleotide_identity.py --version > pyani_version.txt 2>&1 || true

    mkdir genomes
    cp ${genome} genomes/${label}.fasta
    cp ${subject} genomes/${subject.baseName}.fasta
    ${add_ref}

    # pyani prints a "BLAST run failed" warning even when the hit files are complete
    # (see Published_Genome_Analysis/JSpecies/README.md), so check for the result table instead
    average_nucleotide_identity.py -i genomes -o Pyani_ANIb -m ANIb -f -v -l Pyani_ANIb.log || true
    test -s Pyani_ANIb/ANIb_percentage_identity.tab
    """
}
