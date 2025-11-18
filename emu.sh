#!/bin/bash

mkdir -p emu_output

EMU_ABUND_DIR="$PWD/emu_output" 
EMU_DB_DIR="/Users/sravani/Desktop/emu/emu_database"

# Activate mamba environment containing emu
# source ~/mambaforge/bin/activate 16S
source /Users/sravani/miniconda3/bin/activate 
conda activate 16S

# Directory containing the FASTQ files
DIR="$PWD/fastqs"

# Compute emu relative abundances for all fastqs with the EMU database
for f in "$DIR"/*.fastq; do 
    filename="${f%.fastq}"
    echo "$f Start Time: $(date)"
    emu abundance "$f" --db "${EMU_DB_DIR}" --threads 15 --keep-counts --keep-read-assignments --output-dir "${EMU_ABUND_DIR}"
    echo "End Time: $(date)"
done

# Combine all samples into one OTU type table for species counts for the EMU output
for f in *rel-abundance.tsv; do 
    filename="${f%*rel-abundance.tsv}"; 
    echo "$f Start Time: $(date)"; 
    emu combine-outputs --counts --split-tables "${EMU_ABUND_DIR}" species; 
    echo "$(date)"; 
done

# Combine all samples into one OTU type table for various taxonomic levels
for level in species genus phylum; do
    for f in "$EMU_ABUND_DIR"/*rel-abundance.tsv; do 
        filename="${f%*rel-abundance.tsv}"
        echo "$f Start Time: $(date)"
        emu combine-outputs --split-tables "${EMU_ABUND_DIR}" "$level"
        echo "End Time: $(date)"
    done
done

echo "Nice job!"
