#!/usr/bin/env python

import argparse
import pandas as pd
# initializing the argparse object
parser = argparse.ArgumentParser()

# creates a delimited file containing the ensembl human ID and its corresponding gene name. 
# should take GTF as input and output a single text file containing the requested information.
parser.add_argument("-i", "--input", help='a GTF file', dest="input", required=True)
parser.add_argument("-o", "--output", help='text file matching gene ID to name', dest="output", required=True)

# this method will run the parser and input the data into the namespace object
args = parser.parse_args()

genes = set()

with open(args.input, 'rt') as f:
    for line in f:
        if line.startswith("#"):
            continue
        line = line.strip().split('\t')
        for i in range(len(line)):
            if line[2] == 'gene':
                attributes = line[8].split(';')
                gene_id = ''
                gene_name = ''
                for at in attributes:
                    at = at.strip()
                    if at.startswith('gene_id'):
                        gene_id = at.replace("gene_id", "").replace('"','').strip()
                    if at.startswith('gene_name'):
                        gene_name = at.replace("gene_name", "").replace('"', "").strip()
                if gene_id and gene_name:
                    genes.add((gene_id, gene_name))
with open(args.output, 'w') as w:
    for gene_id, gene_name in genes:
        w.write(f"{gene_id}, {gene_name}\n")




