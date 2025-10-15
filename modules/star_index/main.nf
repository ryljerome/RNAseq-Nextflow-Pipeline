#!/usr/bin/env nextflow

process INDEX {
    label 'process_high'
    container 'ghcr.io/bf528/star:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path genome
    path gtf

    output:
    path "star_index"

    script:
    """
    mkdir -p star_index
    STAR --runMode genomeGenerate --genomeDir star_index --genomeFastaFiles $genome --sjdbGTFfile $gtf --runThreadN $task.cpus
    """

    stub:
    """
    mkdir star
    """

}