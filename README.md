### Index

STAR_hg38_mScarlet_EGFP

### Content 


#### compare_strategies_LVR035.sh

Compares 4 trimming strategies with identical pipeline otherwise

Strategy A: --quality-cutoff 20 --minimum-length 20  

Strategy B: --quality-cutoff 30 --minimum-length 20

Strategy C: --quality-cutoff 30 --minimum-length 30

Strategy D: --quality-cutoff 20 --minimum-length 30

#### compare_strategies_figures_LVR035.R

Rscript compare_strategies_figures_LVR035.R


### Biological and Technical Interpretation

#### Regarding trimming (Step 2)
Strategy A (Q20+ML20) is the most permissive and recovers the highest number of reads across all samples. 
Strategy C (Q30+ML30) is the strictest and loses up to 40.7% more reads compared to A (s1: 246,990 vs. 195,345). 
The minimum length has a greater impact than the quality cutoff on the reads from s8 (negative control), 
which drops from 44.7% (A) to 30.2% (C), 
suggesting that s8 contains many very short reads—consistent with it being a nearly empty well.

#### Regarding the mapping % (Step 3)
Counterintuitively, the strategies with higher quality cutoffs (B and C, Q30) have a higher percentage
of unique mappings (~29–33%) than those with Q20 (A and D, ~24–27%). This is explained by the fact that 
Q30 removes more low-quality bases from the 3’ end, producing shorter but higher-quality reads that STAR
aligns with fewer mismatches. However, this does not necessarily translate to more total mapped reads 
because fewer reads are fed into the aligner.

#### Regarding deduplication (Step 4)
Strategies C and D (ML30) retain a much higher percentage of reads after deduplication (~93%) 
compared to A and B (~78–85%). This is because longer reads (≥30 bp) have greater diversity in mapping positions,
reducing the probability that two reads will be classified as PCR duplicates at the same genomic position.
With ML20, there are more short reads that map exactly to the same positions → more duplicates detected → greater removal.

#### Regarding specificity (BC × tag)
The BC × tag counts are remarkably stable across the four strategies for the expected pairs. 
For example, BC5+mScarlet in s1 varies only from 122 to 128 across strategies. 
This confirms that the specificity analysis is robust to trimming parameters. 
Unexpected patterns (BC5+EGFP in s3, BC6+EGFP in s1/s5/s7) remain consistent across all strategies,
indicating that they are not processing artifacts but rather a genuine biological signal.
