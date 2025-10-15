#!/usr/bin/env nextflow

process PARSE_GTF {
    label 'process_low'
    container 'ghcr.io/bf528/pandas:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(GTF)

    output:
    path('gene_ids.txt')

    script:
    """
    geneIDs.py -i ${GTF} -o gene_ids.txt
    """
}