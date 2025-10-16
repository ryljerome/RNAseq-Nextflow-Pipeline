#!/usr/bin/env python

import pandas as pd
import argparse
import os

parser = argparse.ArgumentParser()
parser.add_argument("-i", "--input", help='exon files directory', dest="input", required=True)
args = parser.parse_args()

concat_df = {}

for exon_file in os.listdir(args.input): # loop through files in results/exons folder
    if not exon_file.endswith('.exon.txt'):
        continue
    
    exon_path = os.path.join(args.input, exon_file) # need this to join the file name AND the exons folder i.e. exons/*txt

    group = exon_file.replace('_Aligned.sortedByCoord.out.exon.txt', '') # extract name

    df = pd.read_csv(exon_path, delimiter='\t') # convert to dataframe
    for _, row in df.iterrows(): # add to new empty dataframe to capture all files
        gene = row['gene']
        count = row['count']

        if gene not in concat_df:
            concat_df[gene] = {}

        concat_df[gene][group] = count # add new group column and its count

matrix_df = pd.DataFrame.from_dict(concat_df, orient='index')
matrix_df.index.name = 'gene' # make the genes the index
matrix_df = matrix_df.reset_index() # make index normal column
matrix_df.to_csv("count_matrix.csv", index=False) # make csv

