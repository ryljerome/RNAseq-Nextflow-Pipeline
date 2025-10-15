#!/usr/bin/env nextflow

process ALIGN {
    label 'process_high'
    container 'ghcr.io/bf528/star:latest'
    publishDir params.outdir, mode:'copy'

    input:
    path star_index
    tuple val(sample), path(reads)

    output:
    path "star_align/${sample}_Aligned.sortedByCoord.out.bam", emit: bam
    path "star_align/${sample}_Log.final.out", emit: log

    script:
    """
    mkdir -p star_align
    STAR --runThreadN $task.cpus --genomeDir $star_index --readFilesIn ${reads[0]} ${reads[1]} --readFilesCommand zcat --outFileNamePrefix star_align/${sample}_ --outSAMtype BAM SortedByCoordinate 2> star_align/${sample}_Log.final.out  
    """

    stub:
    """
    mkdir -p star_align
    """

}