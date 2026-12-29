process PICK_GENOME {
    // SPAdes can leave small stray contigs; the four analyses expect one phage genome,
    // so keep the longest contig (at least params.min_contig bp)
    publishDir "${params.outdir}/assembly", mode: 'copy'

    input:
    tuple val(id), path(contigs)

    output:
    path "${params.sample_id}.fasta", emit: genome

    script:
    """
    python3 - <<'PY'
    import sys
    seqs, name = {}, None
    for line in open("${contigs}"):
        line = line.strip()
        if line.startswith(">"):
            name = line[1:]
            seqs[name] = []
        elif name:
            seqs[name].append(line)
    seqs = {n: "".join(s) for n, s in seqs.items()}
    for n, s in sorted(seqs.items(), key=lambda x: -len(x[1])):
        print(n, len(s), "bp", file=sys.stderr)
    name, seq = max(seqs.items(), key=lambda x: len(x[1]))
    if len(seq) < ${params.min_contig}:
        sys.exit("Longest contig is %d bp, below min_contig=${params.min_contig}" % len(seq))
    with open("${params.sample_id}.fasta", "w") as out:
        out.write(">" + name + "\\n")
        for i in range(0, len(seq), 80):
            out.write(seq[i:i + 80] + "\\n")
    PY
    """
}
