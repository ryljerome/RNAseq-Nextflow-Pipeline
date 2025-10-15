#!/usr/bin/env nextflow

include {FASTQC} from './modules/fastqc'
include {PARSE_GTF} from './modules/geneIDs'
include {INDEX} from './modules/star_index'
include {ALIGN} from './modules/star_align'
include {MULTIQC} from './modules/multiqc'
include {VERSE} from './modules/verse'
include {CONCATENATE} from './modules/concatenate'


workflow {

    // week 1
    align_ch = Channel.fromFilePairs(params.reads) 

    fastqc_ch = align_ch.transpose()
    FASTQC(fastqc_ch)

    PARSE_GTF(params.gtf)

    INDEX(params.genome, params.gtf)
    
    // week 2
    ALIGN(INDEX.out, align_ch)

    //single channel that contains a list with all of the output files from FASTQC and STAR logs for every sample
    multiqc_ch = FASTQC.out.zip
    .map { sample, file -> file }    // extract just the zip file paths
    .mix(ALIGN.out.log)               // combine with STAR logs
    .collect()  
 
    MULTIQC(multiqc_ch)

    VERSE(ALIGN.out.bam, params.gtf)

    VERSE.out.exon
    .collect() // send all 6 files in one list
    .set { exon_folder }

    CONCATENATE(exon_folder)

    // week 3
    
}
    
