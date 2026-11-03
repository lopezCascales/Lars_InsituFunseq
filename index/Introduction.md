SA and SAindex are too big, can't be upload in Github. 

STAR version=2.7.10a
STAR compilation time,server,dir=2022-01-16T16:35:44+00:00 <place not set in Debian package>

Command Line:
/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --runMode genomeGenerate --genomeDir STAR_hg38_mScarlet_EGFP --genomeFastaFiles REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.fa --sjdbGTFfile REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.gtf --sjdbOverhang 249

Initial USER parameters from Command Line:
All USER parameters from Command Line:
runThreadN                    32     ~RE-DEFINED
runMode                       genomeGenerate        ~RE-DEFINED
genomeDir                     STAR_hg38_mScarlet_EGFP     ~RE-DEFINED
genomeFastaFiles              REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.fa        ~RE-DEFINED
sjdbGTFfile                   REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.gtf     ~RE-DEFINED
sjdbOverhang                  249     ~RE-DEFINED
Finished reading parameters from all sources

Final user re-defined parameters-----------------:
runMode                           genomeGenerate   
runThreadN                        32
genomeDir                         STAR_hg38_mScarlet_EGFP
genomeFastaFiles                  REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.fa   
sjdbGTFfile                       REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.gtf
sjdbOverhang                      249

-------------------------------
Final effective command line:
/usr/lib/rna-star/bin/STAR-avx2   --runMode genomeGenerate      --runThreadN 32   --genomeDir STAR_hg38_mScarlet_EGFP   --genomeFastaFiles REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.fa      --sjdbGTFfile REF_hg38_mScarlet_EGFP/hg38_mScarlet_EGFP.gtf   --sjdbOverhang 249
----------------------------------------

Number of fastq files for each mate = 1
ParametersSolo: --soloCellFilterType CellRanger2.2 filtering parameters:  3000 0.99 10
Finished loading and checking parameters
--genomeDir directory exists and will be overwritten: STAR_hg38_mScarlet_EGFP/
