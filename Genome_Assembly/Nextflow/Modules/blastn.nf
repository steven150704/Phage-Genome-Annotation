process BLASTN {
    publishDir "${params.analysis_outdir}/BLASTn/Script_Results", mode: 'copy'

    input:
    path genome

    output:
    path "${params.sample_id}_vs_${params.subject_label}.tsv", emit: table
    path "${params.sample_id}_vs_${params.subject_label}_alignment.txt"
    path "${params.subject_id}.fasta"
    path "blastn_version.txt"

    script:
    def sid   = params.sample_id
    def label = params.subject_label
    def acc   = params.subject_id
    """
    blastn -version > blastn_version.txt

    # download the closest relative from NCBI (PASA16, MT933737.1), as in Scripts/run_blastn.sh
    curl -s "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=nuccore&id=${acc}&rettype=fasta&retmode=text" > ${acc}.fasta
    grep -q '^>' ${acc}.fasta || { echo "Could not download ${acc} from NCBI" >&2; exit 1; }

    # compare the genome directly against PASA16, aligned blocks as a table with query coverage
    blastn -query ${genome} -subject ${acc}.fasta -outfmt "6 std qcovs" -out ${sid}_vs_${label}.tsv

    # same comparison as a readable text alignment (pairwise format)
    blastn -query ${genome} -subject ${acc}.fasta -outfmt 0 -out ${sid}_vs_${label}_alignment.txt
    """
}
