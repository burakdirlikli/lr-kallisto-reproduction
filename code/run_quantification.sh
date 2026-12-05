#!/usr/bin/env bash
# Record of the commands used to reproduce the inputs of Figure 1d-g
# (lr-kallisto, Loving et al. 2025) on the FIDS workstation bs200.
# The steps were run manually one after another (in tmux), not as a single script;
# this file collects them in the order in which they were executed.
# Parameters follow the authors' workflow (pachterlab/LSRRSRLFKOTWMWMP_2024, commit 97bd0aa).
set -euo pipefail

BASE=/loctmp/dib56838/lrk              # layout: ref/ fastq/ index/ runs/
RES=~/lrk-results                      # small results and logs
TIME=~/.local/share/mamba/envs/tools/bin/time   # GNU time 1.10
KB="$HOME/.local/bin/micromamba run -n lr-kallisto-fig1 kb"   # kb_python 0.29.1, kallisto 0.51.1
mkdir -p "$BASE"/{ref,fastq,index,runs} "$RES"

# 1. Download of the references (Zenodo) and the FASTQ files (IGVF)
cd "$BASE/fastq"
wget -c --progress=dot:giga -P ../ref -o "$RES/wget_ref.log" \
  https://zenodo.org/records/13755772/files/mm39.fa.gz \
  https://zenodo.org/records/13755772/files/mm39.gtf.gz \
  https://zenodo.org/records/13755772/files/casteij.fa.gz \
  https://zenodo.org/records/13755772/files/casteij.gtf.gz
wget -c --progress=dot:giga -i urls_13H.txt -o "$RES/wget_13H.log"
wget -c --progress=dot:giga -i urls_13G.txt -o "$RES/wget_13G.log"

# 2. Checksum verification (expected values: notes/download_manifest.tsv)
cd "$BASE"
md5sum -c "$RES/md5_expected.txt" | tee "$RES/md5_check.txt"
md5sum fastq/IGVFFI2224QAWI.fastq.gz fastq/IGVFFI6880QBPQ.fastq.gz | tee "$RES/md5_13G.txt"

# 3. Combination of the ten 13H ONT runs (run 1 to run 10)
cd "$BASE/fastq"
cat IGVFFI7378FTOR.fastq.gz IGVFFI3448XIOT.fastq.gz IGVFFI1864QUQG.fastq.gz \
    IGVFFI5928VRYG.fastq.gz IGVFFI9935UOGM.fastq.gz IGVFFI5938USSN.fastq.gz \
    IGVFFI9066CRFG.fastq.gz IGVFFI7995EHHB.fastq.gz IGVFFI4230BKLF.fastq.gz \
    IGVFFI3766OUJU.fastq.gz > 13H_ONT_combined.fastq.gz
md5sum 13H_ONT_combined.fastq.gz | tee "$RES/md5_13H_ONT_combined.txt"

# 4. Index construction: k63 for ONT, k31 for Illumina, for both references
cd "$BASE/index"
for g in mm39 casteij; do for k in 63 31; do
  mkdir -p ref_${g}_k${k}
  $TIME -v $KB ref -i ref_${g}_k${k}/${g}_kb_k${k}.idx -k $k \
    -g ref_${g}_k${k}/${g}_kb_t2g_k${k}.txt -f1 ref_${g}_k${k}/${g}_kb_k${k}.cdna.fa \
    ../ref/${g}.fa.gz ../ref/${g}.gtf.gz --opt-off --tmp ref_${g}_k${k}/tmp \
    > "$RES/kbref_${g}_k${k}.log" 2>&1
done; done

# 5. Quantification (8 runs, sequential). Illumina: R1 only.
cd "$BASE/runs"
COMMON="count --overwrite -x bulk --opt-off --parity single --tcc --matrix-to-directories"
for sub in 13H 13G; do
  if [ $sub = 13H ]; then ONT=../fastq/13H_ONT_combined.fastq.gz; ILL=../fastq/IGVFFI7638IJFU.fastq.gz
  else                    ONT=../fastq/IGVFFI2224QAWI.fastq.gz;    ILL=../fastq/IGVFFI6880QBPQ.fastq.gz; fi
  for g in mm39 casteij; do
    $TIME -v $KB $COMMON -k 31 -i ../index/ref_${g}_k31/${g}_kb_k31.idx -g ../index/ref_${g}_k31/${g}_kb_t2g_k31.txt \
      -o b01_next1_${sub}_bulk_k31_${g} $ILL > "$RES/kbcount_next1_${sub}_k31_${g}.log" 2>&1
    $TIME -v $KB $COMMON --long --threshold 0.8 -k 63 -i ../index/ref_${g}_k63/${g}_kb_k63.idx -g ../index/ref_${g}_k63/${g}_kb_t2g_k63.txt \
      -o b01_nanopore_${sub}_bulk_k63_${g} $ONT > "$RES/kbcount_nanopore_${sub}_k63_${g}.log" 2>&1
  done
done

# 6. Backup of the outputs needed for the comparison
for d in b01_*; do mkdir -p "$RES/runs/$d"; cp -r $d/quant_unfiltered $d/*.json "$RES/runs/$d/"; done

# 7. Comparison (panels d-g): see code/run_comparison.py