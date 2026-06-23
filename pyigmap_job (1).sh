#!/bin/sh

WORKDIR="$HOME/pyigmap"
OUTDIR="//projects/immune_rep_db/malysheva/GSE123658"
SRR_ID="$HOME/gse123658_less4gb.txt"

cd "$WORKDIR"

while read -r SRR; do
    echo "Processing $SRR"
    
    SRR_OUT="$OUTDIR/$SRR"
    mkdir -p "$SRR_OUT"
    
    uv run nextflow main.nf \
        -profile podman \
        --library rnaseq \
        --sample_id "$SRR" \
        --paired \
        --outdir "$SRR_OUT"

    echo "Cleaning work directory after $SRR"
    rm -rf "$WORKDIR/work"

done < "$SRR_ID"