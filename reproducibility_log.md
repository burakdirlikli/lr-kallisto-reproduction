# Reproducibility Log

## 2026-10-26 — Paper reading and assignment preparation

- Started reading the lr-kallisto paper and reviewed the Deliverable 1 requirements.
- Asked Codex for explanations of technical concepts that were difficult to understand.

## 2026-10-30 — Project setup and preliminary Figure 1 feasibility check

### Project setup
- Used the existing course directory as the project root. Prepared the Deliverable 1 draft and final folders, a report template, README, .gitignore, and source and environment records.

### Preliminary check while considering the whole figure
- Inspected the authors' code and public data records. Matched the inputs for panels d–g. The exact plotting and processing steps for panels b and c could not be identified.
- Recalculated CCC, Pearson and Spearman from the published abundance tables. The values matched those shown in panels d–g at two decimal places, and these panels were considered suitable for the study.
- Asked Codex for explanations while examining and distinguishing the data, and for help with some commands.
- Estimated the compressed FASTQ inputs at approximately 147 GB. Noted possible limitations and problems.

### Next steps at the time
- Decide which panels to include in the reproduction plan, based on the available data and code.
- Initialise the Git repository.

## 2026-10-31 — Target selection and report planning

- Selected Figure 1d–g to investigate agreement between ONT and Illumina transcript abundance estimates. Panel a provided context but is not used in the report. Panels b and c were excluded from the reproduction target because their exact plotting and processing steps could not be identified.
- Planned to run quantification from FASTQ reads, match transcripts, and compare CCC, Pearson and Spearman across the capture conditions and references. Planned a small pilot to estimate runtime and memory needs.
- Reviewed the resources and decided on the report structure and figure placement.

### Next steps at the time
- Draft the English text, verify the paper citation, and prepare and check the two-page PDF.
- Initialise the Git repository.

## 2026-11-01 — Deliverable 1 report

- Completed the English plan, saved it as a PDF: assignments/deliverable-1/final/Dirlikli_Durmuş Burak_Plan.pdf and uploaded it to GRIPS.

### Next steps at the time
- Initialise the Git repository.

## 2026-11-11 — Change of computing environment

- Following the instructor's instruction that the analysis will be carried out on the FIDS workstation, running the analysis on my own computer or on Google Colab was dropped. The pilot's purpose of choosing between my own computer and Google Colab no longer applies; installation and resource testing will be handled on FIDS.

### Next steps at the time
- Initialise the Git repository.

## 2026-11-12 — Deliverable 2 workstation access

- Connected to the university VPN, logged in to the FIDS workstation via SSH and ran `hostname`. The terminal returned `bs200`.

### Next steps at the time
- Initialise the Git repository.

## 2026-11-13 — Documentation corrections

- Updated the README to reflect the current project status before starting version control.
- Corrected `notes/environment.md`: the Deliverable 1 plan assumed my own computer or Google Colab. Following the instructor's instruction of 11 November, the FIDS workstation (`bs200`) was added as the analysis environment.
- Clarified in `notes/sources.md` which of the sources listed in the paper are needed for Figure 1d–g.
- Created `notes/ai-usage.md` to record the use of AI tools in the project.

### Next steps
- Initialise the local Git repository, commit the project files and push `main` to GitHub (planned repository: https://github.com/burakdirlikli/lr-kallisto-reproduction).

## 2026-11-14 — Environment setup and data access check on FIDS

### Workstation and software environment
- Connected to `bs200` via the university VPN and SSH. Checked the CPU, memory, GPU and the available space on `/loctmp` (Debian 12). The values will be recorded in `notes/environment.md`.
- The `kallisto` command was not available on the workstation. Created the micromamba environment `lr-kallisto-fig1`. `kb info` reported `kb_python 0.29.1`, `kallisto 0.51.1` and `bustools 0.44.1`.

### Index build test: error and fix
- Built test indexes from `test.fa`, which contains only a synthetic 1,000-base transcript (`test_tx`). The `k=31` test index was built with the default `kallisto` binary.
- Building `test-k63.idx` with `k=63`, as used in the authors' bulk ONT workflow for Figure 1, failed because the default `kallisto` binary supports `k` up to 31. Deviation from the authors' workflow: they build indexes from a genome FASTA and GTF with `kb ref --opt-off` in Snakemake; for this manual installation test, `kallisto_optoff_k64` was called directly on `test.fa`.
- Ran a `kb count` test with a single synthetic long read. The abundance estimate for `test_tx` was `1`.
- Indexes from the real mm39 and CAST/EiJ references have not been built yet.

### Data access check
- The initial FASTQ HEAD request returned HTTP 403. A curl range request with a two-byte maximum stopped at the HTTP 307 redirect (curl error 63, zero bytes downloaded).
- Python GET requests for bytes 0–1 returned HTTP 206 and the gzip prefix 1f8b for all 13 selected IGVF FASTQs and four Zenodo reference files. This confirmed partial access. Whole-file checksums were not tested.
- Read the GTF headers separately to identify GENCODE M32 (Ensembl 109) for GRCm39 and Liftoff v1.6.3 as the tool used to transfer the CAST/EiJ annotation. The first CAST/EiJ FASTA record was JARCGL010000001.1. A subsequent comparison with the NCBI BioProject record linked it to assembly GCA_029237265.1.
- Asked Codex for help with some commands.

### Next steps for Deliverable 2
- Add the tested environment specification, workstation details, data identifiers and access instructions. Document how to install the software, run the synthetic test and check its output.
- Commit and push the final files, push the deliverable-2 tag and check repository access. Submit the tagged repository URL and the full commit SHA in GRIPS.

### After Deliverable 2
- Before processing the full dataset, check the available space on `bs200`. Use a private directory under `/loctmp` for temporary files and copy the results to persistent project storage after each analysis stage.
- Build indexes from the real mm39 and CAST/EiJ references.
- Measure runtime and memory on a small subset of reads before full quantification.

## 2026-11-15 — Environment specification

- Checked `~/lr-kallisto-environment.yml` on `bs200` and saved the same environment specification as `environment.yml` in the project root.
- Documented the `bs200` hardware and disk space checked on 14 November in `notes/environment.md`, noted that the paper gives no minimum hardware requirements for Figure 1d–g, and linked the environment notes from the README.
- Documented the setup and synthetic long-read test commands in the README, including how to build the k=63 test index and check the result observed on 14 November (estimated abundance of 1 for test_tx).
- Listed the 13 FASTQ accessions and four reference files in `notes/sources.md`. Added download instructions to the README and documented the successful partial access checks from `bs200` on 14 November.
- Recorded the authors' Figure 1 commit and links to the workflow and environment files in `notes/sources.md`, clarified the tested kallisto version, and updated the README directory listing to link to `environment.yml`.

### Deliverable 2 submission
- Submitted Deliverable 2 via GRIPS on 15 November 2026. The `deliverable-2` tag identifies the submitted commit: [`cc0c0f4735578f69125aba701a74e7d30dbc0325`](https://github.com/burakdirlikli/lr-kallisto-reproduction/commit/cc0c0f4735578f69125aba701a74e7d30dbc0325).

## 2026-12-01 — Deliverable 1 feedback and preparation for Deliverable 3

- Reviewed the instructor's feedback on Deliverable 1. The selected Figure 1d–g panels and the CCC, Pearson and Spearman metrics were considered appropriate.
- Kept Figure 1d–g as the reproduction target. Following the feedback, I will also measure running time and explicitly compare the exome-capture and non-capture conditions when discussing the scientific claim.

### Storage and working directories on bs200
- The available space on `bs200` was checked: `/loctmp` had 169 GiB free (421 GiB in total), compared with 297 GiB on 14 November. The 13 selected FASTQ files are about 147 GB compressed (about 137 GiB), so all inputs, indexes and intermediate files cannot be kept comfortably at the same time.
- The home directory is located on the network file system `titannfs-stud2`. `quota -s` showed a user quota of 5120 MB (hard limit 5140 MB), of which 1442 MB was in use. The home directory is therefore only suitable for small results.
- The data will be processed in stages: large files (FASTQ, references, indexes, `kb count` outputs) are stored in `/loctmp/dib56838/lrk/`, and small results, logs and runtime measurements are copied to `~/lrk-results/` after each stage. The non-capture (13H) data will be processed first, starting with panel f (13H, mm39), followed by the exome-capture (13G) data. Raw files will only be deleted after the corresponding results have been checked.
- `/loctmp/dib56838` was created with `chmod 700`. Extended ACL entries inherited from `/loctmp` were found, including default entries that would have given other users access to new files; these were removed with `setfacl -b -k`. The subdirectories `ref/`, `fastq/`, `index/`, `runs/` and `authors/` were created.
- A `tmux` session (`lrk`) was started so that long downloads and runs continue if the SSH connection drops; detaching and reattaching were tested.

### Review of the authors' Figure 1 workflow
- The authors' repository was cloned to `/loctmp/dib56838/lrk/authors/` on `bs200` and checked out at commit `97bd0aa5592304155dafc236de1c123603d33ed3`.
- In `Figures/Figure1/run_fig1.snakefile`, three rules are relevant for Figure 1d–g: `build_ref`, `nanopore_bulk_cell_gene_tcc_mtx` and `illumina_bulk_cells_tcc_mtx`. The remaining rules belong to the single-cell analyses. `rule ALL` requests eight bulk outputs: ONT with k=63 and Illumina with k=31, for subpools 13G and 13H, each against `mm39` and `casteij`. Only the `quant_unfiltered` outputs are requested.
- Index command: `kb ref -i <index> -k <31|63> -g <t2g> -f1 <cdna.fa> <genome>.fa.gz <genome>.gtf.gz --opt-off --tmp <tmp>`. The expected input file names match the reference files in the Zenodo record.
- ONT command: `kb count --overwrite --long --threshold 0.8 -x 'bulk' -k 63 -i <index> -g <t2g> -o <outdir> <fastq> --opt-off --parity single --tcc --matrix-to-directories`.
- Illumina command: the same without `--long` and `--threshold 0.8`, with `-k 31` and only the next1 R1 file as input. R2 files are listed in `config.yaml` but are not used for the bulk quantification.
- No thread count (`-t`) is set in these commands, so the `kb` default is used. The output directory names follow the pattern `b01_<nanopore|next1>_<subpool>_bulk_k<k>_<genome>`.
- `config.yaml` contains the authors' absolute input paths and MD5 checksums. For 13H ONT, the authors used a single combined FASTQ file, whereas the IGVF dataset provides ten separate run files.
- In `Figures/Figure1/comparison.py`, the function `comparison()` is called for Figure 1d–g in lines 315–318 (d: 13G/mm39, e: 13G/CAST/EiJ, f: 13H/mm39, g: 13H/CAST/EiJ). It reads `matrix.abundance.mtx` and `transcripts.txt` from the ONT and Illumina `quant_unfiltered` directories, merges them by transcript ID (outer join, missing values set to 0), scales each vector to sum to one million, and applies log2(x+1). The axis label reads log2(TPM), but the script normalises the estimated counts rather than reading the TPM matrix. CCC is calculated with population variances; Pearson and Spearman correlations are calculated with SciPy. The figure legend shows values rounded to two decimals.
- The script cannot be run unchanged: the input paths refer to the authors' server, lines 320–323 require outputs of other tools (oarfish, bambu, IsoQuant), and lines 325–326 use older directory names. Axis labels and output file names are derived by splitting the input path at underscores, so the authors' output directory names must be kept and the parent path must not contain underscores.
- `envs/kb_python.yaml` is identical to the project's `environment.yml`. No environment is specified for `comparison.py`; the existing `lr-kallisto-fig1` environment provides pandas 3.1.1, numpy 2.5.4, scipy 1.18.1 and matplotlib 3.11.2. `kb info` confirmed kb_python 0.29.1, kallisto 0.51.1 and bustools 0.44.1.
- Deviation: instead of running Snakemake, the commands of the three relevant rules will be run directly with the same parameters, because Snakemake is not installed in the environment, `rule ALL` also requests single-cell outputs that depend on files on the authors' server, and all paths in the configuration would have to be changed.

## 2026-12-02 — Data download, checksum verification and index construction

### Download of the 13H data and the references
- `/loctmp` had 169 GiB free before the download.
- The four reference files (`mm39.fa.gz`, `mm39.gtf.gz`, `casteij.fa.gz`, `casteij.gtf.gz`) were downloaded from Zenodo record 13755772 to `/loctmp/dib56838/lrk/ref/` with `wget -c`.
- The eleven 13H FASTQ files (ten ONT runs and the next1 Illumina R1 file) were downloaded from the IGVF portal to `/loctmp/dib56838/lrk/fastq/` with `wget -c -i urls_13H.txt`, inside the `tmux` session. The download finished after 50 min 17 s (11 files, 48 GB, average 16.2 MB/s). No errors were reported in the `wget` logs.
- The sizes of all 15 files matched the sizes in the IGVF and Zenodo metadata.

### Checksum verification
- The expected MD5 checksums were retrieved from the IGVF API (`md5sum` field of each sequence file) and from the Zenodo API, and written to `md5_expected.txt`. `md5sum -c` reported `OK` for all 15 files (runtime 1 min 11 s). The results were saved to `md5_check.txt` in `~/lrk-results/`.
- The IGVF checksum of the 13H Illumina R1 file (IGVFFI7638IJFU, `00bcecc5012670839b1b1bf9dc79757e`) is identical to the checksum of `B01_13H_R1.fastq.gz` in the authors' `config.yaml`, which confirms that the same file is used.

### Index construction
- GNU time is not installed on `bs200`. To measure runtime and peak memory, GNU time 1.10 was installed from conda-forge into a separate environment (`tools`), so that the analysis environment was not changed.
- The four indexes are built with the authors' `build_ref` command and file names in `/loctmp/dib56838/lrk/index/`, wrapped in `time -v`. No thread count was specified, as in the authors' workflow. The logs are saved as `kbref_<genome>_k<k>.log` in `~/lrk-results/`.
- `mm39`, k=63: completed in 6 min 22 s with a peak memory use of 3,288,176 kB and an average CPU use of 398%. The index file is 187 MB. `kb ref` warned that k=63 differs from the optimal length of 31, but built the index with k=63 as specified; calling the k=64 binary directly, as in the synthetic test, was not necessary.
- `mm39`, k=31: completed in 4 min 47 s with a peak memory use of 2,968,032 kB and an average CPU use of 397%. The index file is 253 MB.
- `casteij`, k=63: completed in 7 min 42 s with a peak memory use of 2,262,508 kB and an average CPU use of 311%. The index file is 174 MB.
- `casteij`, k=31: completed in 6 min 6 s with a peak memory use of 1,866,112 kB and an average CPU use of 299%. The index file is 231 MB. All four `kb ref` runs ended with exit status 0 and were finished by 00:21 on 3 December.

## 2026-12-03 — Combination of the 13H ONT runs and first quantification

### Change of plan
- Because of the remaining time, no separate pilot on a subset of reads was carried out. Instead, the smallest real run (13H Illumina against `mm39`) was used as the first test of the workflow on real data. Its result is also used for panel f.
- The quantifications are run one after another, not in parallel, so that the runtime measurements are not affected by competing jobs.

### Combination of the ten 13H ONT runs
- The authors' configuration uses a single combined 13H ONT FASTQ file. Passing the ten IGVF files separately to `kb count` in bulk mode would treat them as separate samples, so the files were combined into one file.
- The ten gzip-compressed files were concatenated with `cat` in the order of the IGVF run numbers (run 1 to run 10) into `13H_ONT_combined.fastq.gz`, without decompression (42.7 s). The size of the combined file (41,239,060,445 bytes) equals the sum of the ten files.
- The MD5 checksum of the combined file (`a16a2f2bb0104fd3df7b7160d2c4a417`) differs from the checksum given in the authors' `config.yaml` (`fa164a6e35c56ab84d9c004131905ac9`). The authors' combined file could therefore not be reproduced byte for byte. Possible reasons include a different order of the runs, different compression, or a different version of the files before upload to IGVF; the available information does not allow these to be distinguished.

## 2026-12-04

### Quantification of the 13H samples

- Four bulk quantifications were run for subpool 13H with kb count (kb_python 0.29.1, kallisto 0.51.1), using the parameters of the authors' workflow (--opt-off --parity single --tcc --matrix-to-directories; ONT additionally --long --threshold 0.8). The runs were executed sequentially in a tmux session, each wrapped in GNU time -v.
- Output directories were named as in the authors' workflow (b01_<platform>_13H_bulk_k<k>_<genome>), because the authors' comparison script derives labels from these names.
- Illumina (R1, IGVFFI7638IJFU), k31, mm39: 10:15.53 wall time, maximum RSS 2,108,192 kB, 683% CPU, exit status 0. During the first minutes of this run, the concatenation and MD5 computation of the 13H ONT files were running on the same machine, so the wall time may be slightly overestimated.
- ONT (combined file), k63, mm39: 1:02:32 wall time, maximum RSS 2,107,560 kB, 782% CPU, exit status 0.
- Illumina (R1), k31, CAST/EiJ: 9:42.83 wall time, maximum RSS 2,108,080 kB, 713% CPU, exit status 0.
- ONT (combined file), k63, CAST/EiJ: 1:02:02 wall time, maximum RSS 2,107,540 kB, 788% CPU, exit status 0.
- The two CAST/EiJ runs were queued to start automatically after the ONT mm39 run had finished, so no two quantifications overlapped.
- Logs are stored in ~/lrk-results/kbcount_<platform>_13H_k<k>_<genome>.log.

### Disk space management before the 13G download

- Before the 13G download, 76 GB were free on /loctmp. The two 13G FASTQ files (ONT IGVFFI2224QAWI, 83,297,971,550 B; Illumina R1 IGVFFI6880QBPQ, 12,396,120,541 B) require approximately 89 GiB, so the remaining space was insufficient.
- All four 13H quantifications had already completed with exit status 0, so the 13H input files were no longer required for the current analysis.
- Two candidates of equal size (approximately 38.4 GiB) were considered for deletion: the ten original 13H ONT FASTQ files and the combined file 13H_ONT_combined.fastq.gz.
- The combined file was deleted, and the ten original files were retained, for the following reasons:
  - The original files are the primary data as distributed by IGVF, and their MD5 checksums had been verified against the IGVF metadata.
  - The combined file is a derived file. It can be regenerated from the original files by concatenation (runs 1 to 10, approximately 43 s), and its MD5 checksum (a16a2f2bb0104fd3df7b7160d2c4a417) is recorded in this log, so a regenerated file can be verified to be identical.
  - Deleting the original files instead would have required a new download (approximately 45 min) for any later re-run or verification against IGVF checksums.
- After the deletion, 114 GB were free on /loctmp.

### Comparison for panels f and g (13H)

- The authors' comparison function was executed through a wrapper script (code/run_comparison.py). The wrapper executes lines 1-92 of Figures/Figure1/comparison.py (authors' commit 97bd0aa) unchanged, so that comparison() is defined exactly as in the authors' code. The module-level calls at the end of the authors' script, which refer to the authors' local paths and to other tools, are not executed. Only the input paths were adapted.
- The quant_unfiltered directories and the kb JSON summaries of the four 13H runs were copied to ~/lrk-results/runs/ (approximately 73 MB) as a backup, because /loctmp is not permanent storage. The comparison was run on these copies.
- The script was run with the arguments f and g. The full console output was saved to results/figure1/comparison_13H.txt, and the two figures were saved to results/figure1/.
- Panel f (13H, C57BL/6J): CCC 0.9550752009719641, Pearson's r 0.955270977684427, Spearman's rho 0.8652224875467363.
- Panel g (13H, CAST/EiJ): CCC 0.9560101032378132, Pearson's r 0.9562077405164152, Spearman's rho 0.8678453799182153.

## 2026-12-05

### Download and verification of the 13G files

- The two 13G FASTQ files were downloaded from IGVF with wget (list in fastq/urls_13G.txt): the ONT file IGVFFI2224QAWI (83,297,971,550 B) and the Illumina R1 file IGVFFI6880QBPQ (12,396,120,541 B). The download (89 GB) took 1 h 37 min (15.6 MB/s) and finished on 2026-12-04 at 15:10.
- The MD5 checksums were retrieved from the IGVF API and computed locally. For both files, the IGVF checksum, the locally computed checksum and the checksum given in the authors' configuration were identical (ONT 7425dfe4ef2e843d7ea29d648f72a2cd; Illumina R1 d77e8a68d9e8f50554567b230a889797). The 13G files are therefore identical to the files used by the authors; unlike for 13H, no concatenation was required, because the 13G ONT data are provided as a single file.
- A download manifest listing path, size, MD5 checksum and source URL of all 17 input files (13H and 13G FASTQ files and the four reference files) was generated from the recorded checksums and saved as notes/download_manifest.tsv.

### Quantification of the 13G samples

- The four 13G quantifications were started on 2026-12-05 as a single sequential queue in tmux (C57BL/6J first, then CAST/EiJ; Illumina before ONT in each case), with the same parameters as for 13H.
- Illumina (R1), k31, mm39: 11:19.11 wall time, maximum RSS 2,108,824 kB, 661% CPU, exit status 0.
- ONT (IGVFFI2224QAWI), k63, mm39: 1:39:48 wall time, maximum RSS 2,109,324 kB, 788% CPU, exit status 0.
- Illumina (R1), k31, CAST/EiJ: 8:54.04 wall time, maximum RSS 2,108,864 kB, 677% CPU, exit status 0.
- ONT (IGVFFI2224QAWI), k63, CAST/EiJ: 1:24:17 wall time, maximum RSS 2,109,056 kB, 787% CPU, exit status 0.
- With these runs, all eight quantifications required for Figure 1d-g were completed. The quant_unfiltered directories and kb JSON summaries of the 13G runs were copied to ~/lrk-results/runs/ as a backup.

### Comparison for panels d and e (13G)

- The wrapper script code/run_comparison.py was run with the arguments d and e. The full console output was saved to results/figure1/comparison_13G.txt, and the two figures were saved to results/figure1/.
- Panel d (13G, C57BL/6J): CCC 0.9549065357215795, Pearson's r 0.954912633478472, Spearman's rho 0.8853152332283946.
- Panel e (13G, CAST/EiJ): CCC 0.9548449523069933, Pearson's r 0.9548571360002447, Spearman's rho 0.8869794319380914.

### Scripts, run logs and environment

- The commands used for download, checksum verification, index construction and quantification were collected in code/run_quantification.sh in the order in which they were executed. The steps were run manually in tmux and not as a single script.
- The original log files of all index and quantification runs (including the GNU time measurements), the checksum files and the download logs were copied from the workstation to results/logs/. In the download logs, the temporary signed query strings of the redirected Amazon S3 URLs were removed before the files were added to the repository.
- The conda environment used on the workstation (lr-kallisto-fig1) was exported with micromamba env export and saved as environment_lr-kallisto-fig1.yml.


## 2026-12-06

### Comparison with the published values and README update

- The reproduced CCC, Pearson and Spearman values of panels d–g were compared with the values shown in Figure 1d–g of the paper, using the criterion from the Deliverable 1 plan (agreement after rounding to two decimal places). All 12 comparisons matched: 0.95 / 0.95 / 0.89 for panels d and e, and 0.96 / 0.96 / 0.87 for panels f and g.
- Because the paper reports only two decimal places, agreement at higher precision cannot be assessed.
- The "Deliverable 3: Reproduction Results" section was added to README.md, and the "Current status" and "Directory structure" sections were updated. The skipped pilot run and the unresolved MD5 difference of the combined 13H ONT file are listed there as deviations and open questions.