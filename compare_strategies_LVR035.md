
### SUMMARY RESULTS

Interpretación de cada paso del pipeline

Step 1 — UMI extraction: Idéntico en todas las estrategias (mismo patrón NNNNNNNNXXXXXXXXXXXX). Los reads extraídos son exactamente los mismos en todos los samples para todas las estrategias porque este paso no depende de los parámetros de calidad. s1=329,378; s2=239,134; s3=395,741; s4=302,214; s5=235,343; s6=1,166; s7=327,537; s8=36,538; s9=194.

Step 2 — Trimming: Aquí están las diferencias reales. La tabla completa de reads passing:

|Sample	Input	|A (Q20,ML20)	|B (Q30,ML20)|	C (Q30,ML30)|	D (Q20,ML30)|
|---|---|---|---|---|
|s1	329,378	|246,990 (75.0%)	|213,809 (64.9%)	|195,345 (59.3%)	|232,271 (70.5%)|
|s2	239,134	|150,662 (63.0%)	|129,834 (54.3%)	|110,729 (46.3%)	|133,784 (55.9%)|
|s3	395,741	|312,453 (79.0%)	|269,344 (68.1%)	|252,282 (63.7%)	|299,544 (75.7%)|
|s4	302,214	|244,311 (80.8%)	|217,048 (71.8%)	|205,176 (67.9%)	|235,328 (77.9%)|
|s5	235,343	|177,055 (75.2%)	|154,585 (65.7%)	|141,287 (60.0%)	|166,375 (70.7%)|
|s6*	1,166	|759 (65.1%)	|644 (55.2%)	|572 (49.1%)	|698 (59.9%)|
|s7	327,537	|258,194 (78.8%)	|224,804 (68.6%)	|209,758 (64.0%)	|246,803 (75.4%)|
|s8*	36,538	|16,349 (44.7%)	|14,508 (39.7%)	|11,028 (30.2%)	|13,053 (35.7%)|
|s9*	194	|95 (49.0%)	|75 (38.7%)	|54 (27.8%)	|76 (39.2%)|

Step 3 — STAR alignment (unique mapping %):

|Sample	|A (Q20,ML20)	|B (Q30,ML20)	|C (Q30,ML30)	|D (Q20,ML30)|
|---|---|---|---|---|
|s1 |24.20%	|28.74%	|28.95%	|24.01%|
|s2	|21.87%	|26.24%	|25.98%	|21.08%|
|s3	|27.61%	|32.97%	|33.35%	|27.62%|
|s4	|25.89%	|30.18%	|30.33%	|25.83%|
|s5	|24.92%	|29.38%	|29.58%	|24.76%|
|s7	|26.99%	|31.96%	|32.25%	|26.94%|

Step 4 — UMI dedup (reads kept after dedup):

|Sample	|A before→after	|B before→after	|C before→after	|D before→after|
|---|---|---|---|---|
|s1	|107,353→87,865 (81.8%)	|118,598→93,330 (78.7%)	|79,557→74,233 (93.3%)	|76,892→71,579 (93.1%)|
|s2	|77,880→59,151 (76.0%)	|84,518→62,753 (74.2%)	|43,457→41,720 (96.0%)	|42,213→40,374 (95.6%)|
|s3	|134,600→109,871 (81.6%)	|147,744→116,076 (78.6%)	|107,749→99,327 (92.2%)	|104,249→95,715 (91.8%)|
|s4	|98,386→83,597 (85.0%)	|109,711→90,409 (82.4%)	|82,441→77,050 (93.5%)	|77,702→72,261 (93.0%)|
|s5	|78,135→65,832 (84.3%)	|85,916→69,805 (81.2%)	|57,737→54,240 (93.9%)	|55,799→52,281 (93.7%)|
|s7	|110,886→92,351 (83.3%)	|121,982→97,284 (79.8%)	|87,529→81,757 (93.4%)	|84,935→79,051 (93.1%)|

Step 5 — BC x tag counts (UMI dedup):

**BC5+mSc / BC6+mSc / BC5+EGFP / BC6+EGFP**

|Sample	|Expected	|A	|B	|C	|D|
|---|---|---|---|---|---|
|s1	|BC5	|128/11/8/68	|123/10/8/65	|122/9/8/64	|127/10/8/67|
|s2	|BC6	|20/26/30/2	|21/24/28/2	|21/24/28/2	|20/26/30/2|
|s3	|BC6	|11/98/131/9	|11/93/126/9	|11/93/125/9	|11/98/130/9|
|s4	|BC5	|108/0/54/22	|110/0/52/22	|110/0/50/21	|108/0/52/21|
|s5	|BC5	|93/2/4/47	|90/2/4/48	|88/2/4/48	|92/2/4/47|
|s7	|BC5	|108/12/7/98	|109/12/7/99	|107/12/7/99	|108/11/7/98|



================================================================

bash compare_strategies_LVR035.sh
ulimit -n = 65536
OUTDIR_STAR  = /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP
DATADIR      = /home/lopez_cascales/LabMembers/LARS/LVR035/fastq
OUTDIR_ALIGN = /home/lopez_cascales/LabMembers/LARS/LVR035/alignments_LVR035
STAR index   = OK

================================================================
## STRATEGY A: --quality-cutoff 20 --minimum-length 20
## Output dir: strategy_A_Q20_ML20
================================================================

  ----------------------------------------
  [s1] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 329378
    [2/5] Trimming (Q20, ML20)...
      total=329378 | passing=246990 (75,0%) | too_short=82388
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s1_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s1 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s1_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:30:59 ..... started STAR run
Aug 12 19:30:59 ..... loading genome
Aug 12 19:31:03 ..... started mapping
Aug 12 19:31:22 ..... finished mapping
Aug 12 19:31:22 ..... started sorting BAM
Aug 12 19:31:23 ..... finished successfully
      input=246990 | unique=24.20% | too_short=70.61%
    [4/5] UMI deduplication...
      before=107353 | after=87865 (81,8% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 87865
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 8
      mScarlet: 150 read IDs
        mScarlet: BC5=128  BC6=11
      EGFP: 90 read IDs
        EGFP: BC5=8  BC6=68

  ----------------------------------------
  [s2] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 239134
    [2/5] Trimming (Q20, ML20)...
      total=239134 | passing=150662 (63,0%) | too_short=88472
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s2_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s2 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s2_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:31:32 ..... started STAR run
Aug 12 19:31:32 ..... loading genome
Aug 12 19:31:37 ..... started mapping
Aug 12 19:31:54 ..... finished mapping
Aug 12 19:31:55 ..... started sorting BAM
Aug 12 19:31:56 ..... finished successfully
      input=150662 | unique=21.87% | too_short=70.68%
    [4/5] UMI deduplication...
      before=77880 | after=59151 (76,0% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 59151
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 9
      mScarlet: 52 read IDs
        mScarlet: BC5=20  BC6=26
      EGFP: 41 read IDs
        EGFP: BC5=30  BC6=2

  ----------------------------------------
  [s3] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 395741
    [2/5] Trimming (Q20, ML20)...
      total=395741 | passing=312453 (79,0%) | too_short=83288
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s3_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s3 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s3_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:32:05 ..... started STAR run
Aug 12 19:32:05 ..... loading genome
Aug 12 19:32:10 ..... started mapping
Aug 12 19:32:28 ..... finished mapping
Aug 12 19:32:29 ..... started sorting BAM
Aug 12 19:32:30 ..... finished successfully
      input=312453 | unique=27.61% | too_short=67.38%
    [4/5] UMI deduplication...
      before=134600 | after=109871 (81,6% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 109871
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 21
      mScarlet: 123 read IDs
        mScarlet: BC5=11  BC6=98
      EGFP: 170 read IDs
        EGFP: BC5=131  BC6=9

  ----------------------------------------
  [s4] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 302214
    [2/5] Trimming (Q20, ML20)...
      total=302214 | passing=244311 (80,8%) | too_short=57903
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s4_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s4 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s4_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:32:42 ..... started STAR run
Aug 12 19:32:42 ..... loading genome
Aug 12 19:32:47 ..... started mapping
Aug 12 19:33:07 ..... finished mapping
Aug 12 19:33:08 ..... started sorting BAM
Aug 12 19:33:09 ..... finished successfully
      input=244311 | unique=25.89% | too_short=69.53%
    [4/5] UMI deduplication...
      before=98386 | after=83597 (85,0% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 83597
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 9
      mScarlet: 119 read IDs
        mScarlet: BC5=108  BC6=0
      EGFP: 84 read IDs
        EGFP: BC5=54  BC6=22

  ----------------------------------------
  [s5] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 235343
    [2/5] Trimming (Q20, ML20)...
      total=235343 | passing=177055 (75,2%) | too_short=58288
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s5_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s5 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s5_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:33:17 ..... started STAR run
Aug 12 19:33:17 ..... loading genome
Aug 12 19:33:22 ..... started mapping
Aug 12 19:33:40 ..... finished mapping
Aug 12 19:33:41 ..... started sorting BAM
Aug 12 19:33:42 ..... finished successfully
      input=177055 | unique=24.92% | too_short=69.81%
    [4/5] UMI deduplication...
      before=78135 | after=65832 (84,3% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 65832
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 14
      mScarlet: 100 read IDs
        mScarlet: BC5=93  BC6=2
      EGFP: 59 read IDs
        EGFP: BC5=4  BC6=47

  ----------------------------------------
  [s6] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 1166
    [2/5] Trimming (Q20, ML20)...
      total=1166 | passing=759 (65,1%) | too_short=407
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s6_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s6 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s6_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:33:46 ..... started STAR run
Aug 12 19:33:46 ..... loading genome
Aug 12 19:33:52 ..... started mapping
Aug 12 19:33:54 ..... finished mapping
Aug 12 19:33:54 ..... started sorting BAM
Aug 12 19:33:55 ..... finished successfully
      input=759 | unique=24.11% | too_short=68.38%
    [4/5] UMI deduplication...
      before=406 | after=374 (92,1% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 374
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  ----------------------------------------
  [s7] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 327537
    [2/5] Trimming (Q20, ML20)...
      total=327537 | passing=258194 (78,8%) | too_short=69343
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s7_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s7 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s7_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:34:00 ..... started STAR run
Aug 12 19:34:00 ..... loading genome
Aug 12 19:34:05 ..... started mapping
Aug 12 19:34:24 ..... finished mapping
Aug 12 19:34:24 ..... started sorting BAM
Aug 12 19:34:25 ..... finished successfully
      input=258194 | unique=26.99% | too_short=67.96%
    [4/5] UMI deduplication...
      before=110886 | after=92351 (83,3% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 92351
      Chimeric -> mScarlet: 3
      Chimeric -> EGFP: 15
      mScarlet: 143 read IDs
        mScarlet: BC5=108  BC6=12
      EGFP: 117 read IDs
        EGFP: BC5=7  BC6=98

  ----------------------------------------
  [s8] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 36538
    [2/5] Trimming (Q20, ML20)...
      total=36538 | passing=16349 (44,7%) | too_short=20189
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s8_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s8 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s8_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:34:33 ..... started STAR run
Aug 12 19:34:33 ..... loading genome
Aug 12 19:34:38 ..... started mapping
Aug 12 19:34:43 ..... finished mapping
Aug 12 19:34:43 ..... started sorting BAM
Aug 12 19:34:43 ..... finished successfully
      input=16349 | unique=9.04% | too_short=80.24%
    [4/5] UMI deduplication...
      before=9269 | after=7448 (80,4% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 7448
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  ----------------------------------------
  [s9] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 194
    [2/5] Trimming (Q20, ML20)...
      total=194 | passing=95 (49,0%) | too_short=99
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s9_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s9 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/LVR035_s9_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:34:45 ..... started STAR run
Aug 12 19:34:45 ..... loading genome
Aug 12 19:34:50 ..... started mapping
Aug 12 19:34:51 ..... finished mapping
Aug 12 19:34:52 ..... started sorting BAM
Aug 12 19:34:52 ..... finished successfully
      input=95 | unique=9.47% | too_short=73.68%
    [4/5] UMI deduplication...
      before=77 | after=68 (88,3% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 68
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  Strategy A complete
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/bc_tag_summary.tsv

================================================================
## STRATEGY B: --quality-cutoff 30 --minimum-length 20
## Output dir: /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20
================================================================

  ----------------------------------------
  [s1] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 329378
    [2/5] Trimming (Q30, ML20)...
      total=329378 | passing=213809 (64,9%) | too_short=115569
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s1_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s1 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s1_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:34:57 ..... started STAR run
Aug 12 19:34:57 ..... loading genome
Aug 12 19:35:02 ..... started mapping
Aug 12 19:35:19 ..... finished mapping
Aug 12 19:35:19 ..... started sorting BAM
Aug 12 19:35:20 ..... finished successfully
      input=213809 | unique=28.74% | too_short=64.10%
    [4/5] UMI deduplication...
      before=118598 | after=93330 (78,7% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 93330
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 8
      mScarlet: 144 read IDs
        mScarlet: BC5=123  BC6=10
      EGFP: 86 read IDs
        EGFP: BC5=8  BC6=65

  ----------------------------------------
  [s2] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 239134
    [2/5] Trimming (Q30, ML20)...
      total=239134 | passing=129834 (54,3%) | too_short=109300
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s2_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s2 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s2_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:35:32 ..... started STAR run
Aug 12 19:35:32 ..... loading genome
Aug 12 19:35:37 ..... started mapping
Aug 12 19:35:53 ..... finished mapping
Aug 12 19:35:53 ..... started sorting BAM
Aug 12 19:35:54 ..... finished successfully
      input=129834 | unique=26.24% | too_short=63.98%
    [4/5] UMI deduplication...
      before=84518 | after=62753 (74,2% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 62753
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 10
      mScarlet: 51 read IDs
        mScarlet: BC5=21  BC6=24
      EGFP: 39 read IDs
        EGFP: BC5=28  BC6=2

  ----------------------------------------
  [s3] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 395741
    [2/5] Trimming (Q30, ML20)...
      total=395741 | passing=269344 (68,1%) | too_short=126397
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s3_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s3 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s3_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:36:05 ..... started STAR run
Aug 12 19:36:05 ..... loading genome
Aug 12 19:36:10 ..... started mapping
Aug 12 19:36:28 ..... finished mapping
Aug 12 19:36:28 ..... started sorting BAM
Aug 12 19:36:29 ..... finished successfully
      input=269344 | unique=32.97% | too_short=60.05%
    [4/5] UMI deduplication...
      before=147744 | after=116076 (78,6% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 116076
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 19
      mScarlet: 117 read IDs
        mScarlet: BC5=11  BC6=93
      EGFP: 165 read IDs
        EGFP: BC5=126  BC6=9

  ----------------------------------------
  [s4] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 302214
    [2/5] Trimming (Q30, ML20)...
      total=302214 | passing=217048 (71,8%) | too_short=85166
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s4_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s4 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s4_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:36:47 ..... started STAR run
Aug 12 19:36:47 ..... loading genome
Aug 12 19:36:52 ..... started mapping
Aug 12 19:37:10 ..... finished mapping
Aug 12 19:37:10 ..... started sorting BAM
Aug 12 19:37:11 ..... finished successfully
      input=217048 | unique=30.18% | too_short=63.53%
    [4/5] UMI deduplication...
      before=109711 | after=90409 (82,4% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 90409
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 9
      mScarlet: 122 read IDs
        mScarlet: BC5=110  BC6=0
      EGFP: 82 read IDs
        EGFP: BC5=52  BC6=22

  ----------------------------------------
  [s5] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 235343
    [2/5] Trimming (Q30, ML20)...
      total=235343 | passing=154585 (65,7%) | too_short=80758
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s5_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s5 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s5_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:37:21 ..... started STAR run
Aug 12 19:37:21 ..... loading genome
Aug 12 19:37:26 ..... started mapping
Aug 12 19:37:42 ..... finished mapping
Aug 12 19:37:43 ..... started sorting BAM
Aug 12 19:37:43 ..... finished successfully
      input=154585 | unique=29.38% | too_short=63.45%
    [4/5] UMI deduplication...
      before=85916 | after=69805 (81,2% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 69805
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 15
      mScarlet: 97 read IDs
        mScarlet: BC5=90  BC6=2
      EGFP: 59 read IDs
        EGFP: BC5=4  BC6=48

  ----------------------------------------
  [s6] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 1166
    [2/5] Trimming (Q30, ML20)...
      total=1166 | passing=644 (55,2%) | too_short=522
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s6_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s6 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s6_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:37:49 ..... started STAR run
Aug 12 19:37:49 ..... loading genome
Aug 12 19:37:54 ..... started mapping
Aug 12 19:37:55 ..... finished mapping
Aug 12 19:37:56 ..... started sorting BAM
Aug 12 19:37:56 ..... finished successfully
      input=644 | unique=29.35% | too_short=61.02%
    [4/5] UMI deduplication...
      before=418 | after=388 (92,8% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 388
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  ----------------------------------------
  [s7] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 327537
    [2/5] Trimming (Q30, ML20)...
      total=327537 | passing=224804 (68,6%) | too_short=102733
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s7_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s7 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s7_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:38:01 ..... started STAR run
Aug 12 19:38:01 ..... loading genome
Aug 12 19:38:06 ..... started mapping
Aug 12 19:38:22 ..... finished mapping
Aug 12 19:38:23 ..... started sorting BAM
Aug 12 19:38:24 ..... finished successfully
      input=224804 | unique=31.96% | too_short=61.10%
    [4/5] UMI deduplication...
      before=121982 | after=97284 (79,8% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 97284
      Chimeric -> mScarlet: 2
      Chimeric -> EGFP: 15
      mScarlet: 142 read IDs
        mScarlet: BC5=109  BC6=12
      EGFP: 118 read IDs
        EGFP: BC5=7  BC6=99

  ----------------------------------------
  [s8] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 36538
    [2/5] Trimming (Q30, ML20)...
      total=36538 | passing=14508 (39,7%) | too_short=22030
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s8_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s8 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s8_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:38:34 ..... started STAR run
Aug 12 19:38:34 ..... loading genome
Aug 12 19:38:39 ..... started mapping
Aug 12 19:38:42 ..... finished mapping
Aug 12 19:38:43 ..... started sorting BAM
Aug 12 19:38:43 ..... finished successfully
      input=14508 | unique=11.37% | too_short=75.39%
    [4/5] UMI deduplication...
      before=10278 | after=8293 (80,7% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 8293
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 1 read IDs
        EGFP: BC5=1  BC6=0

  ----------------------------------------
  [s9] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 194
    [2/5] Trimming (Q30, ML20)...
      total=194 | passing=75 (38,7%) | too_short=119
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s9_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s9 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/LVR035_s9_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:38:45 ..... started STAR run
Aug 12 19:38:45 ..... loading genome
Aug 12 19:38:50 ..... started mapping
Aug 12 19:38:51 ..... finished mapping
Aug 12 19:38:51 ..... started sorting BAM
Aug 12 19:38:52 ..... finished successfully
      input=75 | unique=13.33% | too_short=61.33%
    [4/5] UMI deduplication...
      before=90 | after=78 (86,7% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 78
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  Strategy B complete
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/bc_tag_summary.tsv

================================================================
## STRATEGY C: --quality-cutoff 30 --minimum-length 30
## Output dir: /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30
================================================================

  ----------------------------------------
  [s1] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 329378
    [2/5] Trimming (Q30, ML30)...
      total=329378 | passing=195345 (59,3%) | too_short=134033
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s1_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s1 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s1_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:38:57 ..... started STAR run
Aug 12 19:38:57 ..... loading genome
Aug 12 19:39:01 ..... started mapping
Aug 12 19:39:18 ..... finished mapping
Aug 12 19:39:19 ..... started sorting BAM
Aug 12 19:39:20 ..... finished successfully
      input=195345 | unique=28.95% | too_short=68.39%
    [4/5] UMI deduplication...
      before=79557 | after=74233 (93,3% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 74233
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 8
      mScarlet: 142 read IDs
        mScarlet: BC5=122  BC6=9
      EGFP: 85 read IDs
        EGFP: BC5=8  BC6=64

  ----------------------------------------
  [s2] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 239134
    [2/5] Trimming (Q30, ML30)...
      total=239134 | passing=110729 (46,3%) | too_short=128405
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s2_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s2 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s2_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:39:27 ..... started STAR run
Aug 12 19:39:27 ..... loading genome
Aug 12 19:39:31 ..... started mapping
Aug 12 19:39:48 ..... finished mapping
Aug 12 19:39:48 ..... started sorting BAM
Aug 12 19:39:49 ..... finished successfully
      input=110729 | unique=25.98% | too_short=71.47%
    [4/5] UMI deduplication...
      before=43457 | after=41720 (96,0% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 41720
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 10
      mScarlet: 51 read IDs
        mScarlet: BC5=21  BC6=24
      EGFP: 39 read IDs
        EGFP: BC5=28  BC6=2

  ----------------------------------------
  [s3] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 395741
    [2/5] Trimming (Q30, ML30)...
      total=395741 | passing=252282 (63,7%) | too_short=143459
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s3_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s3 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s3_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:39:56 ..... started STAR run
Aug 12 19:39:56 ..... loading genome
Aug 12 19:40:00 ..... started mapping
Aug 12 19:40:18 ..... finished mapping
Aug 12 19:40:19 ..... started sorting BAM
Aug 12 19:40:19 ..... finished successfully
      input=252282 | unique=33.35% | too_short=63.61%
    [4/5] UMI deduplication...
      before=107749 | after=99327 (92,2% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 99327
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 19
      mScarlet: 116 read IDs
        mScarlet: BC5=11  BC6=93
      EGFP: 163 read IDs
        EGFP: BC5=125  BC6=9

  ----------------------------------------
  [s4] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 302214
    [2/5] Trimming (Q30, ML30)...
      total=302214 | passing=205176 (67,9%) | too_short=97038
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s4_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s4 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s4_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:40:28 ..... started STAR run
Aug 12 19:40:28 ..... loading genome
Aug 12 19:40:33 ..... started mapping
Aug 12 19:40:51 ..... finished mapping
Aug 12 19:40:51 ..... started sorting BAM
Aug 12 19:40:52 ..... finished successfully
      input=205176 | unique=30.33% | too_short=66.69%
    [4/5] UMI deduplication...
      before=82441 | after=77050 (93,5% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 77050
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 9
      mScarlet: 122 read IDs
        mScarlet: BC5=110  BC6=0
      EGFP: 79 read IDs
        EGFP: BC5=50  BC6=21

  ----------------------------------------
  [s5] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 235343
    [2/5] Trimming (Q30, ML30)...
      total=235343 | passing=141287 (60,0%) | too_short=94056
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s5_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s5 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s5_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:40:59 ..... started STAR run
Aug 12 19:40:59 ..... loading genome
Aug 12 19:41:04 ..... started mapping
Aug 12 19:41:20 ..... finished mapping
Aug 12 19:41:21 ..... started sorting BAM
Aug 12 19:41:22 ..... finished successfully
      input=141287 | unique=29.58% | too_short=67.67%
    [4/5] UMI deduplication...
      before=57737 | after=54240 (93,9% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 54240
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 15
      mScarlet: 95 read IDs
        mScarlet: BC5=88  BC6=2
      EGFP: 58 read IDs
        EGFP: BC5=4  BC6=48

  ----------------------------------------
  [s6] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 1166
    [2/5] Trimming (Q30, ML30)...
      total=1166 | passing=572 (49,1%) | too_short=594
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s6_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s6 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s6_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:41:26 ..... started STAR run
Aug 12 19:41:26 ..... loading genome
Aug 12 19:41:30 ..... started mapping
Aug 12 19:41:31 ..... finished mapping
Aug 12 19:41:32 ..... started sorting BAM
Aug 12 19:41:33 ..... finished successfully
      input=572 | unique=29.55% | too_short=67.48%
    [4/5] UMI deduplication...
      before=244 | after=220 (90,2% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 220
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  ----------------------------------------
  [s7] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 327537
    [2/5] Trimming (Q30, ML30)...
      total=327537 | passing=209758 (64,0%) | too_short=117779
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s7_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s7 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s7_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:41:37 ..... started STAR run
Aug 12 19:41:37 ..... loading genome
Aug 12 19:41:42 ..... started mapping
Aug 12 19:41:59 ..... finished mapping
Aug 12 19:41:59 ..... started sorting BAM
Aug 12 19:42:00 ..... finished successfully
      input=209758 | unique=32.25% | too_short=64.78%
    [4/5] UMI deduplication...
      before=87529 | after=81757 (93,4% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 81757
      Chimeric -> mScarlet: 2
      Chimeric -> EGFP: 15
      mScarlet: 140 read IDs
        mScarlet: BC5=107  BC6=12
      EGFP: 118 read IDs
        EGFP: BC5=7  BC6=99

  ----------------------------------------
  [s8] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 36538
    [2/5] Trimming (Q30, ML30)...
      total=36538 | passing=11028 (30,2%) | too_short=25510
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s8_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s8 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s8_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:42:05 ..... started STAR run
Aug 12 19:42:05 ..... loading genome
Aug 12 19:42:10 ..... started mapping
Aug 12 19:42:13 ..... finished mapping
Aug 12 19:42:14 ..... started sorting BAM
Aug 12 19:42:14 ..... finished successfully
      input=11028 | unique=6.32% | too_short=91.66%
    [4/5] UMI deduplication...
      before=3131 | after=3006 (96,0% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 3006
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 1 read IDs
        EGFP: BC5=1  BC6=0

  ----------------------------------------
  [s9] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 194
    [2/5] Trimming (Q30, ML30)...
      total=194 | passing=54 (27,8%) | too_short=140
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s9_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s9 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/LVR035_s9_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:42:16 ..... started STAR run
Aug 12 19:42:16 ..... loading genome
Aug 12 19:42:21 ..... started mapping
Aug 12 19:42:22 ..... finished mapping
Aug 12 19:42:23 ..... started sorting BAM
Aug 12 19:42:23 ..... finished successfully
      input=54 | unique=12.96% | too_short=81.48%
    [4/5] UMI deduplication...
      before=29 | after=27 (93,1% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 27
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  Strategy C complete
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/bc_tag_summary.tsv

================================================================
## STRATEGY D: --quality-cutoff 20 --minimum-length 30
## Output dir: /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30
================================================================

  ----------------------------------------
  [s1] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 329378
    [2/5] Trimming (Q20, ML30)...
      total=329378 | passing=232271 (70,5%) | too_short=97107
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s1_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s1 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s1_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:42:27 ..... started STAR run
Aug 12 19:42:27 ..... loading genome
Aug 12 19:42:32 ..... started mapping
Aug 12 19:42:50 ..... finished mapping
Aug 12 19:42:51 ..... started sorting BAM
Aug 12 19:42:52 ..... finished successfully
      input=232271 | unique=24.01% | too_short=73.86%
    [4/5] UMI deduplication...
      before=76892 | after=71579 (93,1% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 71579
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 8
      mScarlet: 148 read IDs
        mScarlet: BC5=127  BC6=10
      EGFP: 89 read IDs
        EGFP: BC5=8  BC6=67

  ----------------------------------------
  [s2] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 239134
    [2/5] Trimming (Q20, ML30)...
      total=239134 | passing=133784 (55,9%) | too_short=105350
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s2_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s2 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s2_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:42:59 ..... started STAR run
Aug 12 19:42:59 ..... loading genome
Aug 12 19:43:03 ..... started mapping
Aug 12 19:43:21 ..... finished mapping
Aug 12 19:43:22 ..... started sorting BAM
Aug 12 19:43:22 ..... finished successfully
      input=133784 | unique=21.08% | too_short=76.89%
    [4/5] UMI deduplication...
      before=42213 | after=40374 (95,6% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 40374
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 9
      mScarlet: 52 read IDs
        mScarlet: BC5=20  BC6=26
      EGFP: 41 read IDs
        EGFP: BC5=30  BC6=2

  ----------------------------------------
  [s3] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 395741
    [2/5] Trimming (Q20, ML30)...
      total=395741 | passing=299544 (75,7%) | too_short=96197
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s3_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s3 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s3_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:43:30 ..... started STAR run
Aug 12 19:43:30 ..... loading genome
Aug 12 19:43:35 ..... started mapping
Aug 12 19:43:54 ..... finished mapping
Aug 12 19:43:54 ..... started sorting BAM
Aug 12 19:43:55 ..... finished successfully
      input=299544 | unique=27.62% | too_short=69.96%
    [4/5] UMI deduplication...
      before=104249 | after=95715 (91,8% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 95715
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 21
      mScarlet: 122 read IDs
        mScarlet: BC5=11  BC6=98
      EGFP: 168 read IDs
        EGFP: BC5=130  BC6=9

  ----------------------------------------
  [s4] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 302214
    [2/5] Trimming (Q20, ML30)...
      total=302214 | passing=235328 (77,9%) | too_short=66886
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s4_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s4 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s4_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:44:04 ..... started STAR run
Aug 12 19:44:04 ..... loading genome
Aug 12 19:44:09 ..... started mapping
Aug 12 19:44:29 ..... finished mapping
Aug 12 19:44:30 ..... started sorting BAM
Aug 12 19:44:31 ..... finished successfully
      input=235328 | unique=25.83% | too_short=71.84%
    [4/5] UMI deduplication...
      before=77702 | after=72261 (93,0% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 72261
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 9
      mScarlet: 119 read IDs
        mScarlet: BC5=108  BC6=0
      EGFP: 81 read IDs
        EGFP: BC5=52  BC6=21

  ----------------------------------------
  [s5] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 235343
    [2/5] Trimming (Q20, ML30)...
      total=235343 | passing=166375 (70,7%) | too_short=68968
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s5_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s5 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s5_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:44:38 ..... started STAR run
Aug 12 19:44:38 ..... loading genome
Aug 12 19:44:42 ..... started mapping
Aug 12 19:45:01 ..... finished mapping
Aug 12 19:45:02 ..... started sorting BAM
Aug 12 19:45:03 ..... finished successfully
      input=166375 | unique=24.76% | too_short=73.03%
    [4/5] UMI deduplication...
      before=55799 | after=52281 (93,7% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 52281
      Chimeric -> mScarlet: 1
      Chimeric -> EGFP: 14
      mScarlet: 99 read IDs
        mScarlet: BC5=92  BC6=2
      EGFP: 58 read IDs
        EGFP: BC5=4  BC6=47

  ----------------------------------------
  [s6] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 1166
    [2/5] Trimming (Q20, ML30)...
      total=1166 | passing=698 (59,9%) | too_short=468
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s6_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s6 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s6_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:45:06 ..... started STAR run
Aug 12 19:45:06 ..... loading genome
Aug 12 19:45:11 ..... started mapping
Aug 12 19:45:13 ..... finished mapping
Aug 12 19:45:13 ..... started sorting BAM
Aug 12 19:45:14 ..... finished successfully
      input=698 | unique=23.93% | too_short=73.64%
    [4/5] UMI deduplication...
      before=248 | after=225 (90,7% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 225
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  ----------------------------------------
  [s7] type=real
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 327537
    [2/5] Trimming (Q20, ML30)...
      total=327537 | passing=246803 (75,4%) | too_short=80734
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s7_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s7 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s7_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:45:19 ..... started STAR run
Aug 12 19:45:19 ..... loading genome
Aug 12 19:45:23 ..... started mapping
Aug 12 19:45:43 ..... finished mapping
Aug 12 19:45:43 ..... started sorting BAM
Aug 12 19:45:44 ..... finished successfully
      input=246803 | unique=26.94% | too_short=70.62%
    [4/5] UMI deduplication...
      before=84935 | after=79051 (93,1% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 79051
      Chimeric -> mScarlet: 3
      Chimeric -> EGFP: 15
      mScarlet: 142 read IDs
        mScarlet: BC5=108  BC6=11
      EGFP: 117 read IDs
        EGFP: BC5=7  BC6=98

  ----------------------------------------
  [s8] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 36538
    [2/5] Trimming (Q20, ML30)...
      total=36538 | passing=13053 (35,7%) | too_short=23485
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s8_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s8 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s8_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:45:50 ..... started STAR run
Aug 12 19:45:50 ..... loading genome
Aug 12 19:45:55 ..... started mapping
Aug 12 19:45:59 ..... finished mapping
Aug 12 19:45:59 ..... started sorting BAM
Aug 12 19:46:00 ..... finished successfully
      input=13053 | unique=4.17% | too_short=94.58%
    [4/5] UMI deduplication...
      before=2665 | after=2563 (96,2% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 2563
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  ----------------------------------------
  [s9] type=negative_control
  ----------------------------------------
    [1/5] UMI extraction...
      Reads extracted: 194
    [2/5] Trimming (Q20, ML30)...
      total=194 | passing=76 (39,2%) | too_short=118
    [3/5] STAR alignment...
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir /home/lopez_cascales/LabMembers/LARS/LVR035/STAR_hg38_mScarlet_EGFP --readFilesIn /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s9_R2_trimmed.fastq --outSAMtype BAM SortedByCoordinate --outSAMattributes NH HI AS NM MD --outTmpDir /tmp/STARtmp_s9 --chimOutType Junctions WithinBAM SoftClip --chimSegmentMin 12 --chimJunctionOverhangMin 12 --chimScoreMin 1 --outFileNamePrefix /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/LVR035_s9_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Aug 12 19:46:02 ..... started STAR run
Aug 12 19:46:02 ..... loading genome
Aug 12 19:46:07 ..... started mapping
Aug 12 19:46:08 ..... finished mapping
Aug 12 19:46:09 ..... started sorting BAM
Aug 12 19:46:09 ..... finished successfully
      input=76 | unique=6.58% | too_short=90.79%
    [4/5] UMI deduplication...
      before=21 | after=19 (90,5% kept)
    [5/5] idxstats + BC x tag counting...
      Total mapped (dedup): 19
      Chimeric -> mScarlet: 0
      Chimeric -> EGFP: 0
      mScarlet: 0 read IDs
      EGFP: 0 read IDs

  Strategy D complete
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/bc_tag_summary.tsv

================================================================
 ALL STRATEGIES COMPLETE
================================================================

Strategy A (Q20 ML20): /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_A_Q20_ML20/bc_tag_summary.tsv

Strategy B (Q30 ML20): /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_B_Q30_ML20/bc_tag_summary.tsv

Strategy C (Q30 ML30): /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_C_Q30_ML30/bc_tag_summary.tsv

Strategy D (Q20 ML30): /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30
  Trimming  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/trimming_summary.tsv
  Mapping   : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/mapping_summary.tsv
  idxstats  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/idxstats_tags_summary.tsv
  BC x tag  : /home/lopez_cascales/LabMembers/LARS/LVR035/strategy_D_Q20_ML30/bc_tag_summary.tsv

Next step: Rscript compare_strategies_figures_LVR035.R
