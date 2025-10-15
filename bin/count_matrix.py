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

    df = pd.read_csv(exon_path, delimiter='\t') # convert to dataframe
    for _, row in df.iterrows(): # add to new empty dataframe to capture all files
        gene = row['gene']
        count = row['count']
        concat_df[gene] = concat_df.get(gene, 0) + count # if gene is missing, mark it with a zero and then add current count

concat_df = pd.DataFrame(list(concat_df.items()), columns=['gene', 'count'])
concat_df.to_csv("count_matrix.csv", index=False)


