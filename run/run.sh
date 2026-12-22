#!/bin/sh
# Compile and run locally with GnuCOBOL: sh run/run.sh
set -e
cd "$(dirname "$0")/.."
mkdir -p build
pad() { tr -d '\r' < "$1" | awk '{printf "%-80s", $0}' > "$2"; }
pad data/sales_north.txt build/NORTHIN
pad data/sales_south.txt build/SOUTHIN
pad data/product_master.txt build/PRODMAST
cobc -x -std=ibm -I copybooks -o build/exam01 cobol/EXAM01.cbl
cd build
export DD_NORTHIN=NORTHIN DD_SOUTHIN=SOUTHIN DD_PRODMAST=PRODMAST
export DD_SORTEDN=SORTEDN DD_SORTEDS=SORTEDS
export DD_MERGED=merged.txt DD_REJECTS=rejects.txt DD_RPTOUT=report.txt
rc=0; ./exam01 || rc=$?
echo "Return code: $rc"
