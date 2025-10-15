#!/usr/bin/env nextflow

process CONCATENATE {
    label 'process_low'
    container 'ghcr.io/bf528/pandas:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path(exon_folder)

    output:
    path("count_matrix.csv"), emit: csv

    script:
    """
    count_matrix.py -i .
    """
}