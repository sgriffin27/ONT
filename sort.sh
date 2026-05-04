#!/bin/bash

# Check for input argument
if [ $# -ne 1 ]; then
    echo "Usage: $0 <input_bam_directory>"
    exit 1
fi

INPUT_DIR="$1"
SORTED_DIR="${INPUT_DIR}/sorted_bams"
OUTPUT_BAM="barcode3.bam"

# Create directory for sorted BAMs
mkdir -p "$SORTED_DIR"

ml SAMtools/1.18-GCC-12.3.0

# Sort each BAM file
for f in "$INPUT_DIR"/*.bam; do
    base=$(basename "$f" .bam)
    samtools sort "$f" -o "${SORTED_DIR}/${base}.sorted.bam"
done

# Merge sorted BAMs
samtools merge -o "$OUTPUT_BAM" "$SORTED_DIR"/*.sorted.bam

samtools index "$OUTPUT_BAM"
