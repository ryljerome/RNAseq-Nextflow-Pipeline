#!/usr/bin/env nextflow

process VERSE {
    label 'process_low'
    container 'ghcr.io/bf528/verse:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(bamfile)
    path(annotation)

    output:
    path('exons/*.exon.txt'), emit: exon

    script:
    sample = bamfile.baseName
    """
    mkdir -p exons
    verse -a ${annotation} -o exons/${sample} ${bamfile} -S
    """


}