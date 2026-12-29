include { DOWNLOAD }                 from './Modules/download'
include { FASTQC as FASTQC_RAW }     from './Modules/fastqc'
include { TRIMMOMATIC }              from './Modules/trimmomatic'
include { FASTQC as FASTQC_TRIMMED } from './Modules/fastqc'
include { DEDUPE }                   from './Modules/dedupe'
include { NORMALIZE }                from './Modules/normalize'
include { MERGE }                    from './Modules/merge'
include { SPADES }                   from './Modules/spades'
include { QUAST }                    from './Modules/quast'
include { CHECKV }                   from './Modules/checkv'
include { PICK_GENOME }              from './Modules/pick_genome'
include { PROKKA }                   from './Modules/prokka'
include { ABRICATE }                 from './Modules/abricate'
include { BLASTN }                   from './Modules/blastn'
include { BLAST_CORE_NT }            from './Modules/blast_core_nt'
include { PYANI }                    from './Modules/pyani'

workflow {
    if (params.fasta) {
        // analysis only: run Prokka, Abricate, BLASTn and pyani on a genome you already have
        genome_ch = Channel.fromPath(params.fasta, checkIfExists: true)
    } else {
        // reads -> assembly -> the same four analyses on the assembled genome
        if (!params.skip_checkv && !params.checkv_db)
            error "CheckV needs a database: pass --checkv_db <path> (or --skip_checkv true)"

        if (params.reads) {
            reads_ch = Channel
                .fromFilePairs(params.reads, checkIfExists: true)
                .map { id, files -> tuple(id, files[0], files[1]) }
        } else {
            DOWNLOAD(params.accession)
            reads_ch = DOWNLOAD.out.reads
        }

        FASTQC_RAW(reads_ch)
        TRIMMOMATIC(reads_ch)
        FASTQC_TRIMMED(TRIMMOMATIC.out.reads)
        DEDUPE(TRIMMOMATIC.out.reads)
        NORMALIZE(DEDUPE.out.reads)
        MERGE(NORMALIZE.out.reads)
        SPADES(MERGE.out.reads)
        QUAST(SPADES.out.contigs)

        if (!params.skip_checkv)
            CHECKV(SPADES.out.contigs, file(params.checkv_db))

        PICK_GENOME(SPADES.out.contigs)
        genome_ch = PICK_GENOME.out.genome
    }

    if (!params.skip_analysis) {
        subject_ch   = Channel.value(file(params.subject, checkIfExists: true))
        reference_ch = params.reference ? Channel.value(file(params.reference, checkIfExists: true)) : Channel.value([])

        PROKKA(genome_ch)
        ABRICATE(genome_ch)
        BLASTN(genome_ch)
        PYANI(genome_ch, subject_ch, reference_ch)

        if (params.blast_core_nt) {
            BLAST_CORE_NT(genome_ch)
        }

    }
}
