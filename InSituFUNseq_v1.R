This folder contain 
	STAR alignment files, 
	Processed files with the script bellow. 
	Index files and genome (fasta files) > hg38, HaloTag and mScarlet

################################################


SCRIPT ANALYSIS LARS


################################################

# 1) CUSTOM REFERENCE GENOME

That’s it — now the plasmid is literally an extra contig/chromosome.

cat Galaxy5-[Homo_sapiens.GRCh38.dna.primary_assembly.fa].fasta Galaxy5-[NLS_HaloTag.fa].fasta > hg38_plus_plasmidHALOTag.fa
(base) lopez_cascales@BM-581122AEE16D:~/LabMembers/LARS$ cat Galaxy5-[Homo_sapiens.GRCh38.dna.primary_assembly.fa].fasta Galaxy5-[mScarlet.fa].fasta > hg38_plus_plasmidScarlet.fa
(base) lopez_cascales@BM-581122AEE16D:~/LabMembers/LARS$ cat Galaxy5-[Homo_sapiens.GRCh38.dna.primary_assembly.fa].fasta Galaxy5-[mScarlet.fa].fasta Galaxy5-[NLS_HaloTag.fa].fasta > hg38_plus_plasmidScarlet_Halotag.fa

cat Galaxy5-[mScarlet.fa].fasta Galaxy5-[NLS_HaloTag.fa].fasta > tagOnly.fa
grep "^>" tagOnly.fa
samtools tagOnly.fa

samtools faidx hg38_plus_plasmidHALOTag.fa
samtools faidx hg38_plus_plasmidScarlet.fa
samtools faidx hg38_plus_plasmidScarlet_Halotag.fa
################################################

# 2A) Build index

bowtie2-build hg38_plus_plasmidHALOTag.fa hg38_plus_HALOTAG -n 64

  Output files: "hg38_plus_HALOTAG.*.bt2"
  Line rate: 6 (line is 64 bytes)
  Lines per side: 1 (side is 64 bytes)
  Offset rate: 4 (one in 16)
  FTable chars: 10
  Strings: unpacked
  Max bucket size: 4294967294
  Max bucket size, sqrt multiplier: default
  Max bucket size, len divisor: 4
  Difference-cover sample period: 1024
  Endianness: little
  Actual local endianness: little
  Sanity checking: disabled
  Assertions: disabled
  Random seed: 0
  Sizeofs: void*:8, int:4, long:8, size_t:8
Input files DNA, FASTA:
  hg38_plus_plasmidHALOTag.fa
Building a SMALL index
Reading reference sizes
Warning: Encountered reference sequence with only gaps
  Time reading reference sizes: 00:00:02
Calculating joined length
Writing header
Reserving space for joined string
Joining reference sequences
  Time to join reference sequences: 00:00:02
bmax according to bmax setting: 4294967294
Using parameters --bmax 3221225471 --dcv 1024
  Doing ahead-of-time memory usage test
  Passed!  Constructing with these parameters: --bmax 3221225471 --dcv 1024
Constructing suffix-array element generator
Building DifferenceCoverSample
  Building sPrime
  Building sPrimeOrder
  V-Sorting samples
  V-Sorting samples time: 00:00:07
  Allocating rank array
  Ranking v-sort output
  Ranking v-sort output time: 00:00:03
  Invoking Larsson-Sadakane on ranks
  Invoking Larsson-Sadakane on ranks time: 00:00:03
  Sanity-checking and returning
Skipping building samples since text length 631416803 is less than bucket size: 3221225471
Converting suffix-array elements to index image
Allocating ftab, absorbFtab
Entering Ebwt loop
Getting block 1 of 1
  No samples; assembling all-inclusive block
  Sorting block of length 631416803 for bucket 1
  (Using difference cover)
  Sorting block time: 00:01:59
Returning block of 631416804 for bucket 1
Exited Ebwt loop
fchr[A]: 0
fchr[C]: 184603343
fchr[G]: 315294321
fchr[T]: 446290621
fchr[$]: 631416803
Exiting Ebwt::buildToDisk()
Returning from initFromVector
Wrote 214670531 bytes to primary EBWT file: hg38_plus_HALOTAG.1.bt2
Wrote 157854208 bytes to secondary EBWT file: hg38_plus_HALOTAG.2.bt2
Re-opening _in1 and _in2 as input streams
Returning from Ebwt constructor
Headers:
    len: 631416803
    bwtLen: 631416804
    sz: 157854201
    bwtSz: 157854201
    lineRate: 6
    offRate: 4
    offMask: 0xfffffff0
    ftabChars: 10
    eftabLen: 20
    eftabSz: 80
    ftabLen: 1048577
    ftabSz: 4194308
    offsLen: 39463551
    offsSz: 157854204
    lineSz: 64
    sideSz: 64
    sideBwtSz: 48
    sideBwtLen: 192
    numSides: 3288630
    numLines: 3288630
    ebwtTotLen: 210472320
    ebwtTotSz: 210472320
    color: 0
    reverse: 0
Total time for call to driver() for forward index: 00:03:36
Reading reference sizes
Warning: Encountered reference sequence with only gaps
  Time reading reference sizes: 00:00:03
Calculating joined length
Writing header
Reserving space for joined string
Joining reference sequences
  Time to join reference sequences: 00:00:01
  Time to reverse reference sequence: 00:00:01
bmax according to bmax setting: 4294967294
Using parameters --bmax 3221225471 --dcv 1024
  Doing ahead-of-time memory usage test
  Passed!  Constructing with these parameters: --bmax 3221225471 --dcv 1024
Constructing suffix-array element generator
Building DifferenceCoverSample
  Building sPrime
  Building sPrimeOrder
  V-Sorting samples
  V-Sorting samples time: 00:00:07
  Allocating rank array
  Ranking v-sort output
  Ranking v-sort output time: 00:00:03
  Invoking Larsson-Sadakane on ranks
  Invoking Larsson-Sadakane on ranks time: 00:00:03
  Sanity-checking and returning
Skipping building samples since text length 631416803 is less than bucket size: 3221225471
Converting suffix-array elements to index image
Allocating ftab, absorbFtab
Entering Ebwt loop
Getting block 1 of 1
  No samples; assembling all-inclusive block
  Sorting block of length 631416803 for bucket 1
  (Using difference cover)
  Sorting block time: 00:02:00
Returning block of 631416804 for bucket 1
Exited Ebwt loop
fchr[A]: 0
fchr[C]: 184603343
fchr[G]: 315294321
fchr[T]: 446290621
fchr[$]: 631416803
Exiting Ebwt::buildToDisk()
Returning from initFromVector
Wrote 214670531 bytes to primary EBWT file: hg38_plus_HALOTAG.rev.1.bt2
Wrote 157854208 bytes to secondary EBWT file: hg38_plus_HALOTAG.rev.2.bt2
Re-opening _in1 and _in2 as input streams
Returning from Ebwt constructor
Headers:
    len: 631416803
    bwtLen: 631416804
    sz: 157854201
    bwtSz: 157854201
    lineRate: 6
    offRate: 4
    offMask: 0xfffffff0
    ftabChars: 10
    eftabLen: 20
    eftabSz: 80
    ftabLen: 1048577
    ftabSz: 4194308
    offsLen: 39463551
    offsSz: 157854204
    lineSz: 64
    sideSz: 64
    sideBwtSz: 48
    sideBwtLen: 192
    numSides: 3288630
    numLines: 3288630
    ebwtTotLen: 210472320
    ebwtTotSz: 210472320
    color: 0
    reverse: 1
Total time for backward call to driver() for mirror index: 00:03:36


bowtie2-build hg38_plus_plasmidScarlet.fa hg38_plus_SCARLET -n 64
bowtie2-build hg38_plus_plasmidScarlet_Halotag.fa hg38_plus_SCARLET_HALOTAG -n 64



bowtie2-build Galaxy5-[NLS_HaloTag.fa].fasta HALOTAG -n 64
bowtie2-build Galaxy5-[mScarlet.fa].fasta SCARLET -n 64
bowtie2-build Galaxy5-[Homo_sapiens.GRCh38.dna.primary_assembly.fa].fasta hg38 -n 64


2B) ALIGNMENT and creating BAMfiles

bowtie2 -x hg38_plus_HALOTAG \
  -1 sample_R1.fastq.gz -2 sample_R2.fastq.gz \
  -S sample.hg38_plus_HALOTAG.sam


samtools view -bS sample.hg38plasmid.sam | samtools sort -o sample.hg38plasmid.bam
samtools index sample.hg38plasmid.bam



mkdir -p STAR_HALOTAG
STAR --runThreadN 64 --runMode genomeGenerate \
  --genomeDir STAR_HALOTAG \
  --genomeFastaFiles Galaxy5-[NLS_HaloTag.fa].fasta
  
  
Jan 21 15:32:50 ..... started STAR run
Jan 21 15:32:50 ... starting to generate Genome files
!!!!! WARNING: --genomeSAindexNbases 14 is too large for the genome size=1271, which may cause seg-fault at the mapping step. Re-run genome generation with recommended --genomeSAindexNbases 4
Jan 21 15:32:50 ... starting to sort Suffix Array. This may take a long time...
Jan 21 15:32:50 ... sorting Suffix Array chunks and saving them to disk...
Jan 21 15:32:50 ... loading chunks from disk, packing SA...
Jan 21 15:32:50 ... finished generating suffix array
Jan 21 15:32:50 ... generating Suffix Array index
Jan 21 15:32:53 ... completed Suffix Array index
Jan 21 15:32:53 ... writing Genome to disk ...
Jan 21 15:32:53 ... writing Suffix Array to disk ...
Jan 21 15:32:53 ... writing SAindex to disk
Jan 21 15:32:54 ..... finished successfully


STAR --runThreadN 32 \
  --genomeDir STAR_HALOTAG \
  --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix HALOTAG_
 
samtools index HALOTAG_Aligned.sortedByCoord.out.bam  
samtools idxstats HALOTAG_Aligned.sortedByCoord.out.bam

 samtools idxstats HALOTAG_Aligned.sortedByCoord.out.bam
samtools: /home/lopez_cascales/miniconda3/bin/../lib/libtinfow.so.6: no version information available (required by samtools)
samtools: /home/lopez_cascales/miniconda3/bin/../lib/libncursesw.so.6: no version information available (required by samtools)
samtools: /home/lopez_cascales/miniconda3/bin/../lib/libncursesw.so.6: no version information available (required by samtools)
[E::idx_find_and_load] Could not retrieve index file for 'HALOTAG_Aligned.sortedByCoord.out.bam'
samtools idxstats: fail to load index for "HALOTAG_Aligned.sortedByCoord.out.bam", reverting to slow method
NLS_HaloTag	1271	0	0
*	0	0	0

 Search for a short HaloTag chunk directly in the reads (no aligner involved)

Try this (uses a 32-mer from the start of your HaloTag):

zcat LVR032_s5_S5_R1_001.fastq.gz | head -n 400000 | grep -i "ATGGCAGAAATCGGTACTGGCTTTCCATTCGAC"
zcat LVR032_s5_S5_R2_001.fastq.gz | head -n 400000 | grep -i "ATGGCAGAAATCGGTACTGGCTTTCCATTCGAC"

  
  
  mkdir -p STAR_SCARLET
STAR --runThreadN 64 --runMode genomeGenerate \
  --genomeDir STAR_SCARLET \
  --genomeFastaFiles Galaxy5-[mScarlet.fa].fasta
 
   mkdir -p STAR_SCARLET2
 STAR --runThreadN 8 \
  --runMode genomeGenerate \
  --genomeDir STAR_SCARLET2 \
  --genomeFastaFiles Galaxy5-[mScarlet.fa].fasta
   
Jan 21 15:33:31 ..... started STAR run
Jan 21 15:33:31 ... starting to generate Genome files
!!!!! WARNING: --genomeSAindexNbases 14 is too large for the genome size=1220, which may cause seg-fault at the mapping step. Re-run genome generation with recommended --genomeSAindexNbases 4
Jan 21 15:33:31 ... starting to sort Suffix Array. This may take a long time...
Jan 21 15:33:31 ... sorting Suffix Array chunks and saving them to disk...
Jan 21 15:33:31 ... loading chunks from disk, packing SA...
Jan 21 15:33:31 ... finished generating suffix array
Jan 21 15:33:31 ... generating Suffix Array index
Jan 21 15:33:35 ... completed Suffix Array index
Jan 21 15:33:35 ... writing Genome to disk ...
Jan 21 15:33:35 ... writing Suffix Array to disk ...
Jan 21 15:33:35 ... writing SAindex to disk
Jan 21 15:33:36 ..... finished successfully

  
ulimit -n 300000
(base) lopez_cascales@BM-581122AEE16D:~/LabMembers/LARS$ STAR --runThreadN 32   --genomeDir STAR_SCARLET2   --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz   --readFilesCommand zcat   --outSAMtype BAM SortedByCoordinate   --outFileNamePrefix SCARLET_
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --genomeDir STAR_SCARLET2 --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz --readFilesCommand zcat --outSAMtype BAM SortedByCoordinate --outFileNamePrefix SCARLET_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Jan 21 16:11:21 ..... started STAR run
Jan 21 16:11:21 ..... loading genome
Jan 21 16:11:22 ..... started mapping
Jan 21 16:11:27 ..... finished mapping
Jan 21 16:11:27 ..... started sorting BAM
Jan 21 16:11:27 ..... finished successfully

samtools index SCARLET_Aligned.sortedByCoord.out.bam  
samtools idxstats SCARLET_Aligned.sortedByCoord.out.bam

samtools idxstats SCARLET_Aligned.sortedByCoord.out.bam
samtools: /home/lopez_cascales/miniconda3/bin/../lib/libtinfow.so.6: no version information available (required by samtools)
samtools: /home/lopez_cascales/miniconda3/bin/../lib/libncursesw.so.6: no version information available (required by samtools)
samtools: /home/lopez_cascales/miniconda3/bin/../lib/libncursesw.so.6: no version information available (required by samtools)
mScarlet	1220	24	0
*	0	0	0

  
###################################################################
#### Check if plasmid has reads

### 1) ALIGN ONLY TO HALOTAG and SCARLET
## SUMMARY

LVR032_s5_S5

HaloTag (NLS_HaloTag, 1271 bp)
NLS_HaloTag   1271   0   0

# 0 reads mapped
# Interpretation: HaloTag is not detectable in this dataset
# HaloTag is absent in this sample

mScarlet (1220 bp)
mScarlet   1220   24   0

24 reads mapped
Interpretation: mScarlet is present, but at very low abundance

This indicates:
very low expression
or a small fraction of plasmid-positive cells
or minor plasmid contamination

The STAR alignment for mScarlet completed successfully, confirming that the pipeline is working correctly.
The complete absence of HaloTag reads is therefore biological or construct-related, not a technical alignment issue.
The low number of mScarlet reads suggests weak or residual plasmid signal, not robust expression.


# Inspect alignment quality of mScarlet reads
samtools view SCARLET_Aligned.sortedByCoord.out.bam mScarlet | head

# From samtools view:
# Reads map uniquely to mScarlet
# NH:i:1 for many reads → unique mapping
# MAPQ = 255 → STAR is very confident
# Reasonable CIGAR strings:
# Examples: 27M, 96M2D124M, 64M2D148M
# Soft clipping (S) at the ends is normal for plasmid / UTR / fusion boundaries
# Low mismatch counts:
# nM:i:1–4  very few mismatches
# Conclusion: these are not random or spurious mappings.
# They are genuine mScarlet-derived reads.


# Key CIGAR operations:

# 	M = aligned bases (match in the sense of alignment; may include mismatches)
# 	D = deletion in the read relative to the reference
# 	S = soft clipping (bases in the read that are not aligned, but are still kept in the read),
		# Soft-clipped bases are bases in the read that:are present in the FASTQ but do not align to the reference
		# Why is soft clipping expected for plasmids / UTRs / fusion constructs?

		# Soft clipping typically occurs when:
		# 1) Reads span a sequence boundary
		# For example:
			# mScarlet coding sequence → UTR
			# mScarlet → plasmid backbone
			# host gene → fluorescent tag
			# The aligner keeps the matching part and soft-clips the rest.

# Examples from your data
# 27M
# 27 bases of the read align directly to the reference.
# Short, but valid alignment.

# 96M2D124M
# 96 aligned bases
# followed by a 2-base deletion relative to the reference
# then 124 more aligned bases
# This is common when:
# there are small sequence differences between your FASTA and the actual plasmid
# or the aligner optimizes the alignment across minor indels

# 64M2D148M
# Same principle: long, continuous alignment with a small internal deletion.
# Indicates high-quality alignment, not noise.

M07024:406:000000000-GTKYM:1:1102:13585:12494	99	mScarlet	601	255	3S27M	=	601	222	CGTGACATCACCTCCCACAACGAGGACTAC	CCBBBBFFFFFFGGGGGGGGGGGGGGHHHH	NH:i:1	HI:i:1	AS:i:233	nM:i:3
M07024:406:000000000-GTKYM:1:1102:13585:12494	147	mScarlet	601	255	30S96M2D124M	=	601	-222	AGAACGTCAGAGGGGAATAAGAGACAGCGTGACATCACCCCCCACAACGAGGACTACACCGGGGTGGAACAGTACGAACGCGCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTA	;.9..:;/..;.:///;/;///B;..9;///F99.9-99-.9...9.?FF///;/.-;--9.FB///B/99E9.9E;-99-.9-EEFCBAGGEFF9ADA@CGGGGHFBHGGGDGHHFEHGHHFFEHHFHGHFHFDHFHHGGFCGCDGFFFCHGGGGGHHGGFAHHHGHHFHGFEGGGHFHGHHHHGGHFGFGGGGGGGGGCGGHHHGHHHHHHHHHGHGHHGHHGHHGEGEGGGGGGGFFFFFFFABBBB	NH:i:1	HI:i:1	AS:i:233	nM:i:3
M07024:406:000000000-GTKYM:1:1103:7848:22778	99	mScarlet	601	255	3S27M	=	601	191	CGTGACATCACCTCCCACAACGAGGACTAC	CCCCDCFFFFFFGGGGGGGFGGGGGGHHHH	NH:i:1	HI:i:1	AS:i:206	nM:i:1
M07024:406:000000000-GTKYM:1:1103:7848:22778	147	mScarlet	601	255	61S96M2D93M	=	601	-191	CGGGGAGACCACCACGATGATGGTGTCGTCGGCAGCGTAAGATGTGTATAAGAGACAGCGTGACATCACCCCCCACAACGAGGACTACACCGTGGTGGAACAGTACGAACGCTCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCC	-.;////9.;...;/9//;:..9-9-@9-CFA.AA9;//9/F9FFB/F9FFFFFFBFFDB/BBB9.;BB9-FDDAFEEFFFFFFFFAA.;AE?FFGFBGF99?B?GGEC?@A;.-EAGGGGGGCGCEEGGCFGGGGHHHGGGGGGHHHHHGHHGHHGHFHGGHHGHHGHFGGGGGHHHHHGGHGGGGGHHHHHHHHHHHGHHHHHGGGHHHGHHHHHHHHGGGGGGGGGGGGGGGGGGFF?CFFFBABAB	NH:i:1	HI:i:1	AS:i:206	nM:i:1
M07024:406:000000000-GTKYM:1:2102:10856:6020	163	mScarlet	605	092M2D149M9S	=	950	351	TCACCTCCCACAACGAGGACTACACCGTGGTGGAACAGTACAAACGCTCCGAGGGACGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACATAAAAAGANA	BCCCBFFCCFFCGGGGGGGGGGHHGHGFEEFFGHHHHHHHHHHHHGGGGGGGGGCDGGGGGGHHHHHHGGGGGGGGHHGHGGGGGEHHHHDGHHHHDHHHHHHHHFHHHHGGGG?HHHHHHHHGDGGCFGFHHHHHHHGHHHHHGGGHHHHGGGGGGGGGFGGGGGGGG?GGGGGEFFFFFBFFFFFFFEFFFFFFFFFFFFBFFFFFFFFFFFFFEFFFFBBBFBFFF/;FFFFFFFFFFFFEFF..#9	NH:i:5	HI:i:1	AS:i:233	nM:i:3
M07024:406:000000000-GTKYM:1:2102:10856:6020	419	mScarlet	605	092M2D149M9S	=	1079	480	TCACCTCCCACAACGAGGACTACACCGTGGTGGAACAGTACAAACGCTCCGAGGGACGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACATAAAAAGANA	BCCCBFFCCFFCGGGGGGGGGGHHGHGFEEFFGHHHHHHHHHHHHGGGGGGGGGCDGGGGGGHHHHHHGGGGGGGGHHGHGGGGGEHHHHDGHHHHDHHHHHHHHFHHHHGGGG?HHHHHHHHGDGGCFGFHHHHHHHGHHHHHGGGHHHHGGGGGGGGGFGGGGGGGG?GGGGGEFFFFFBFFFFFFFEFFFFFFFFFFFFBFFFFFFFFFFFFFEFFFFBBBFBFFF/;FFFFFFFFFFFFEFF..#9	NH:i:5	HI:i:2	AS:i:233	nM:i:3
M07024:406:000000000-GTKYM:1:2102:10856:6020	419	mScarlet	605	092M2D149M9S	=	1187	588	TCACCTCCCACAACGAGGACTACACCGTGGTGGAACAGTACAAACGCTCCGAGGGACGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACATAAAAAGANA	BCCCBFFCCFFCGGGGGGGGGGHHGHGFEEFFGHHHHHHHHHHHHGGGGGGGGGCDGGGGGGHHHHHHGGGGGGGGHHGHGGGGGEHHHHDGHHHHDHHHHHHHHFHHHHGGGG?HHHHHHHHGDGGCFGFHHHHHHHGHHHHHGGGHHHHGGGGGGGGGFGGGGGGGG?GGGGGEFFFFFBFFFFFFFEFFFFFFFFFFFFBFFFFFFFFFFFFFEFFFFBBBFBFFF/;FFFFFFFFFFFFEFF..#9	NH:i:5	HI:i:3	AS:i:233	nM:i:3
M07024:406:000000000-GTKYM:1:2102:10856:6020	419	mScarlet	605	092M2D149M9S	=	1077	477	TCACCTCCCACAACGAGGACTACACCGTGGTGGAACAGTACAAACGCTCCGAGGGACGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACATAAAAAGANA	BCCCBFFCCFFCGGGGGGGGGGHHGHGFEEFFGHHHHHHHHHHHHGGGGGGGGGCDGGGGGGHHHHHHGGGGGGGGHHGHGGGGGEHHHHDGHHHHDHHHHHHHHFHHHHGGGG?HHHHHHHHGDGGCFGFHHHHHHHGHHHHHGGGHHHHGGGGGGGGGFGGGGGGGG?GGGGGEFFFFFBFFFFFFFEFFFFFFFFFFFFBFFFFFFFFFFFFFEFFFFBBBFBFFF/;FFFFFFFFFFFFEFF..#9	NH:i:5	HI:i:4	AS:i:232	nM:i:3
M07024:406:000000000-GTKYM:1:2102:10856:6020	419	mScarlet	605	092M2D149M9S	=	1085	487	TCACCTCCCACAACGAGGACTACACCGTGGTGGAACAGTACAAACGCTCCGAGGGACGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACATAAAAAGANA	BCCCBFFCCFFCGGGGGGGGGGHHGHGFEEFFGHHHHHHHHHHHHGGGGGGGGGCDGGGGGGHHHHHHGGGGGGGGHHGHGGGGGEHHHHDGHHHHDHHHHHHHHFHHHHGGGG?HHHHHHHHGDGGCFGFHHHHHHHGHHHHHGGGHHHHGGGGGGGGGFGGGGGGGG?GGGGGEFFFFFBFFFFFFFEFFFFFFFFFFFFBFFFFFFFFFFFFFEFFFFBBBFBFFF/;FFFFFFFFFFFFEFF..#9	NH:i:5	HI:i:5	AS:i:232	nM:i:4
M07024:406:000000000-GTKYM:1:1103:22386:14939	163	mScarlet	633	064M2D148M38S	=	950	323	GGTGGAACAGTACGAACGCGCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGTCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACAAAAAAAAAAAATAAAAAAAAAAAAAATTTTCGAGCCTA	A1>>AADFFFFDGGGGG?E0EGAEGEEEGGGGAEHFFFGHGGCGGGGGHHFHGGGGGCGFFFHHGHHHGHHHHHHHHFHHHBCCGGCHHHHHHHHHHGGGHHHHHHHHHFGHFHHHHGGHHHGHFFFGHHHG0CFHGGGCG?CAFFFGGFFF009FFGE.B/9;CFGGFBBBFEFFFFFFFFFFFFFB/B//9/B9/9BFFFFF;9BFF/B99AA99@-9-;--//B//-9-->=-@-9:FF:---9-//	NH:i:5	HI:i:1	AS:i:204	nM:i:3




samtools depth -r mScarlet SCARLET_Aligned.sortedByCoord.out.bam

mScarlet	601	4
mScarlet	602	4
mScarlet	603	4
mScarlet	604	4
mScarlet	605	5
mScarlet	606	5
mScarlet	607	5
mScarlet	608	5
mScarlet	609	5
mScarlet	610	5
mScarlet	611	5
mScarlet	612	5
mScarlet	613	5
mScarlet	614	5
mScarlet	615	5
mScarlet	616	5
mScarlet	617	5
mScarlet	618	5
mScarlet	619	5
mScarlet	620	5
mScarlet	621	5
mScarlet	622	5
mScarlet	623	5
mScarlet	624	5
mScarlet	625	5
mScarlet	626	5
mScarlet	627	5
mScarlet	628	3
mScarlet	629	3
mScarlet	630	3
mScarlet	631	3
mScarlet	632	3
mScarlet	633	4
mScarlet	634	4
mScarlet	635	4
mScarlet	636	4
mScarlet	637	4
mScarlet	638	4
mScarlet	639	4
mScarlet	640	4
mScarlet	641	4
mScarlet	642	4
mScarlet	643	4
mScarlet	644	4
mScarlet	645	4
mScarlet	646	4
mScarlet	647	4
mScarlet	648	4
mScarlet	649	4
mScarlet	650	4
mScarlet	651	4
mScarlet	652	4
mScarlet	653	4
mScarlet	654	4
mScarlet	655	4
mScarlet	656	4
mScarlet	657	4
mScarlet	658	4
mScarlet	659	4
mScarlet	660	4
mScarlet	661	4
mScarlet	662	4
mScarlet	663	4
mScarlet	664	4
mScarlet	665	4
mScarlet	666	4
mScarlet	667	4
mScarlet	668	4
mScarlet	669	4
mScarlet	670	4
mScarlet	671	4
mScarlet	672	4
mScarlet	673	4
mScarlet	674	4
mScarlet	675	4
mScarlet	676	4
mScarlet	677	4
mScarlet	678	4
mScarlet	679	4
mScarlet	680	4
mScarlet	681	4
mScarlet	682	4
mScarlet	683	4
mScarlet	684	4
mScarlet	685	4
mScarlet	686	4
mScarlet	687	4
mScarlet	688	4
mScarlet	689	4
mScarlet	690	4
mScarlet	691	4
mScarlet	692	4
mScarlet	693	4
mScarlet	694	4
mScarlet	695	4
mScarlet	696	4
mScarlet	697	0
mScarlet	698	0
mScarlet	699	4
mScarlet	700	4
mScarlet	701	4
mScarlet	702	4
mScarlet	703	4
mScarlet	704	4
mScarlet	705	4
mScarlet	706	4
mScarlet	707	4
mScarlet	708	4
mScarlet	709	4
mScarlet	710	4
mScarlet	711	4
mScarlet	712	4
mScarlet	713	4
mScarlet	714	4
mScarlet	715	4
mScarlet	716	4
mScarlet	717	4
mScarlet	718	4
mScarlet	719	4
mScarlet	720	4
mScarlet	721	4
mScarlet	722	4
mScarlet	723	4
mScarlet	724	4
mScarlet	725	4
mScarlet	726	4
mScarlet	727	4
mScarlet	728	4
mScarlet	729	4
mScarlet	730	4
mScarlet	731	4
mScarlet	732	4
mScarlet	733	4
mScarlet	734	4
mScarlet	735	4
mScarlet	736	4
mScarlet	737	4
mScarlet	738	4
mScarlet	739	4
mScarlet	740	4
mScarlet	741	4
mScarlet	742	4
mScarlet	743	4
mScarlet	744	4
mScarlet	745	4
mScarlet	746	4
mScarlet	747	4
mScarlet	748	4
mScarlet	749	4
mScarlet	750	4
mScarlet	751	4
mScarlet	752	4
mScarlet	753	4
mScarlet	754	4
mScarlet	755	4
mScarlet	756	4
mScarlet	757	4
mScarlet	758	4
mScarlet	759	4
mScarlet	760	4
mScarlet	761	4
mScarlet	762	4
mScarlet	763	4
mScarlet	764	4
mScarlet	765	4
mScarlet	766	4
mScarlet	767	4
mScarlet	768	4
mScarlet	769	4
mScarlet	770	4
mScarlet	771	4
mScarlet	772	4
mScarlet	773	4
mScarlet	774	4
mScarlet	775	4
mScarlet	776	4
mScarlet	777	4
mScarlet	778	4
mScarlet	779	4
mScarlet	780	4
mScarlet	781	4
mScarlet	782	4
mScarlet	783	4
mScarlet	784	4
mScarlet	785	4
mScarlet	786	4
mScarlet	787	4
mScarlet	788	4
mScarlet	789	4
mScarlet	790	4
mScarlet	791	4
mScarlet	792	3
mScarlet	793	3
mScarlet	794	3
mScarlet	795	3
mScarlet	796	3
mScarlet	797	3
mScarlet	798	3
mScarlet	799	3
mScarlet	800	3
mScarlet	801	3
mScarlet	802	3
mScarlet	803	3
mScarlet	804	3
mScarlet	805	3
mScarlet	806	3
mScarlet	807	3
mScarlet	808	3
mScarlet	809	3
mScarlet	810	3
mScarlet	811	3
mScarlet	812	3
mScarlet	813	3
mScarlet	814	3
mScarlet	815	3
mScarlet	816	3
mScarlet	817	3
mScarlet	818	3
mScarlet	819	3
mScarlet	820	3
mScarlet	821	3
mScarlet	822	3
mScarlet	823	2
mScarlet	824	2
mScarlet	825	2
mScarlet	826	2
mScarlet	827	2
mScarlet	828	2
mScarlet	829	2
mScarlet	830	2
mScarlet	831	2
mScarlet	832	2
mScarlet	833	2
mScarlet	834	2
mScarlet	835	2
mScarlet	836	2
mScarlet	837	2
mScarlet	838	2
mScarlet	839	2
mScarlet	840	2
mScarlet	841	2
mScarlet	842	2
mScarlet	843	2
mScarlet	844	2
mScarlet	845	2
mScarlet	846	2
mScarlet	847	1
mScarlet	950	2
mScarlet	951	2
mScarlet	952	2
mScarlet	953	2
mScarlet	954	2
mScarlet	955	2


#################################################
grep "^>" hg38_plus_plasmidScarlet_Halotag.fa | head

 grep "^>" hg38_plus_plasmidScarlet_Halotag.fa | head
>1 dna:chromosome chromosome:GRCh38:1:1:248956422:1 REF
>10 dna:chromosome chromosome:GRCh38:10:1:133797422:1 REF
>11 dna:chromosome chromosome:GRCh38:11:1:135086622:1 REF
>12 dna:chromosome chromosome:GRCh38:12:1:133275309:1 REF
>13 dna:chromosome chromosome:GRCh38:13:1:114364328:1 REF
>mScarlet
>NLS_HaloTag


grep "^>" hg38_plus_plasmidScarlet_Halotag.fa | head
>1 dna:chromosome chromosome:GRCh38:1:1:248956422:1 REF
>10 dna:chromosome chromosome:GRCh38:10:1:133797422:1 REF
>11 dna:chromosome chromosome:GRCh38:11:1:135086622:1 REF
>12 dna:chromosome chromosome:GRCh38:12:1:133275309:1 REF
>13 dna:chromosome chromosome:GRCh38:13:1:114364328:1 REF
>mScarlet
>NLS_HaloTag
>1 dna:chromosome chromosome:GRCh38:1:1:248956422:1 REF
>10 dna:chromosome chromosome:GRCh38:10:1:133797422:1 REF
>11 dna:chromosome chromosome:GRCh38:11:1:135086622:1 REF
>12 dna:chromosome chromosome:GRCh38:12:1:133275309:1 REF
>13 dna:chromosome chromosome:GRCh38:13:1:114364328:1 REF
>mScarlet
>NLS_HaloTag
dna:chromosome: command not found
dna:chromosome: command not found
dna:chromosome: command not found
dna:chromosome: command not found
dna:chromosome: command not found


# >1 dna:chromosome chromosome:GRCh38:1:1:248956422:1 REF
# That means the contig name is literally 1 (the first “word”), not chr1.

awk 'BEGIN{FS="\t"} $0 !~ /^#/ {print $1; exit}' "Galaxy4-[Homo_sapiens.GRCh38.109.gtf].gtf"
# 1
# Perfect — that means your hg38 FASTA contig naming matches your hg38 GTF (1, 2, … not chr1).
 awk 'BEGIN{FS="\t"} $0 !~ /^#/ {print $1; exit}' "Galaxy4-[mScarlet gtf file.gtf.txt].gff"
mScarlet
(base) lopez_cascales@BM-581122AEE16D:~/LabMembers/LARS$ awk 'BEGIN{FS="\t"} $0 !~ /^#/ {print $1; exit}' "Galaxy4-[NLS_HaloTag gtf file.gtf.txt].gff"
NLS_HaloTag


cat "Galaxy4-[Homo_sapiens.GRCh38.109.gtf].gtf" \
    "Galaxy4-[mScarlet gtf file.gtf.txt].gff" \
    "Galaxy4-[NLS_HaloTag gtf file.gtf.txt].gff" \
  > hg38_plus_tags.gtf
  

ls -1 Galaxy4-*Scarlet*
ls -1 Galaxy4-*HaloTag*
ls -1 Galaxy4-*GRCh38.109*gtf*


mkdir -p STAR_hg38_tags

STAR --runThreadN 16 --runMode genomeGenerate \
  --genomeDir STAR_hg38_tags \
  --genomeFastaFiles hg38_plus_plasmidScarlet_Halotag.fa \
  --sjdbGTFfile hg38_plus_tags.gtf \
  --sjdbOverhang 100
  --genomeSAindexNbases 13
  
  
  
# Align with chimeric (fusion) detection ON
# This is the key step to test host gene → fluorescent tag.

mkdir -p STARtmp
chmod 777 STARtmp
ls -ld STARtmp
# drwxrwxrwx 2 lopez_cascales lopez_cascales 4096 jan 21 17:18 STARtmp


STAR --runThreadN 16 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_
  
  
 
head -n 20 TAGS_Chimeric.out.junction
1	91387469	-	1	91387509	-	-1	0	0M07024:406:000000000-GTKYM:1:2102:2274:18560	91387470	30M	913872676S242M2S
12	57766600	+	1	632019	+	0	0	0	M07024:406:000000000-GTKYM:1:2102:24805:21782	57766586	14M16S	632020	14S16M47p4S246M
1	245011358	+	1	91387540	-	0	0	1M07024:406:000000000-GTKYM:1:1102:19395:4951	245011342	16M14S	913872676S240M4S19p14M16S
1	91387469	-	1	91387507	-	-1	0	0M07024:406:000000000-GTKYM:1:1102:23784:11222	91387470	30M	913872676S240M4S
1	169132633	-	1	169132668	-	-1	0	0M07024:406:000000000-GTKYM:1:2103:9977:4348	169132634	30M	169132427	241M9S
1	91387469	-	1	91387505	-	-1	0	0M07024:406:000000000-GTKYM:1:2102:15502:2006	91387470	30M	913872675S238M7S
1	91387469	-	1	91387505	-	-1	0	0M07024:406:000000000-GTKYM:1:1101:16525:22309	91387470	30M	913872676S238M6S
1	245011358	+	1	91387540	-	0	0	1M07024:406:000000000-GTKYM:1:2103:28250:12941	245011342	16M14S	91387286249M-9p14M16S
12	57766600	+	1	632019	+	0	0	0	M07024:406:000000000-GTKYM:1:1103:2949:18844	57766586	14M16S	632020	14S16M17p4S246M

# In STAR’s Chimeric.out.junction, the first 6 columns are:
# Chromosome/contig of segment 1
# Position of segment 1
# Strand of segment 1
# Chromosome/contig of segment 2
# Position of segment 2
# Strand of segment 2

# So in that line:

# Column 1 = 1
# Column 2 = 91387469
3 Column 3 = -
# Column 4 = 1
# Column 5 = 91387509
# Column 6 = -
# It’s 1 ↔ 1 (same human chromosome).
 #  So STAR is reporting chimeras between human chromosomes, not human↔tag.
  
grep -w "mScarlet" TAGS_Chimeric.out.junction | head -n 20

# If you had host gene → mScarlet fusion junctions, you’d expect to see mScarlet in column 1 or column 4, like:
# 1 ... mScarlet ...
# or
# mScarlet ... 1 ...
# you got NO HITS, meaning mScarlet never appears in those “chr/contig” columns (or anywhere in the line).


grep -w "NLS_HaloTag" TAGS_Chimeric.out.junction | head -n 20
#  Same for NLS_HaloTag. NO HITS

# Look at your head output: the first 6 columns are basically:
# chr_donor pos strand chr_acceptor pos strand
# Your lines are things like:
# 1 ... 1 ... (chr1 ↔ chr1)
# 12 ... 1 ... (chr12 ↔ chr1)
# So STAR is detecting genome↔genome chimeras (same-chromosome or inter-chromosomal). In bulk RNA-seq these can happen from:
# mapping artifacts in repetitive regions
# library artifacts (template switching)
# real structural variation / translocations (less common unless cancer etc.)
# but they are not tag fusions.



awk '{print $1"\n"$4}' TAGS_Chimeric.out.junction | sort | uniq -c | sort -nr | head -n 20
     16 1
      2 12
      
      
#     So across all chimeric junction records:
# the only contigs appearing are 1 and 12 (human chromosomes)
# mScarlet never appears
# NLS_HaloTag never appears
      

# So why did you see mScarlet reads earlier?

# Because mScarlet can be present as simple mapped reads without producing detectable chimeric junctions, especially when:
# the number of tag reads is very low (you had ~24)
# the fusion breakpoint is not covered by reads
# or the tag reads come from plasmid/backbone region and don’t span the host–tag boundary
# Chimeric junction evidence is harder to get than “some reads map to the tag”.

# How many mScarlet reads in this combined alignment?
samtools idxstats TAGS_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"

reverting to slow method
mScarlet	1220	6	0
NLS_HaloTag	1271	0	0

Are the mScarlet reads mostly soft-clipped (suggesting boundary)?

samtools view TAGS_Aligned.sortedByCoord.out.bam mScarlet | awk '$6 ~ /S/' | wc -l
samtools view: Random alignment retrieval only works for indexed SAM.gz, BAM or CRAM files.
0


samtools view TAGS_Aligned.sortedByCoord.out.bam mScarlet | wc -l
samtools view: Random alignment retrieval only works for indexed SAM.gz, BAM or CRAM files.
0

# If your experiment truly expects genetic host→tag fusions
# You probably need one of these to see it convincingly:
# much deeper sequencing, or
# targeted PCR / amplicon across the expected junction, or
# the exact full construct sequence (including host gene region + linker + tag + UTR/backbone) as reference
# Because right now, the data says: no convincing genetic fusion signal


samtools index TAGS_Aligned.sortedByCoord.out.bam
samtools view TAGS_Aligned.sortedByCoord.out.bam mScarlet

M07024:406:000000000-GTKYM:1:1102:13585:12494	99	mScarlet	601	255	3S27M	=	601	222	CGTGACATCACCTCCCACAACGAGGACTAC	CCBBBBFFFFFFGGGGGGGGGGGGGGHHHH	NH:i:1	HI:i:1	AS:i:233	nM:i:3	NM:i:0
M07024:406:000000000-GTKYM:1:1102:13585:12494	147	mScarlet	601	255	30S96M2D124M	=	601	-222	AGAACGTCAGAGGGGAATAAGAGACAGCGTGACATCACCCCCCACAACGAGGACTACACCGGGGTGGAACAGTACGAACGCGCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTA	;.9..:;/..;.:///;/;///B;..9;///F99.9-99-.9...9.?FF///;/.-;--9.FB///B/99E9.9E;-99-.9-EEFCBAGGEFF9ADA@CGGGGHFBHGGGDGHHFEHGHHFFEHHFHGHFHFDHFHHGGFCGCDGFFFCHGGGGGHHGGFAHHHGHHFHGFEGGGHFHGHHHHGGHFGFGGGGGGGGGCGGHHHGHHHHHHHHHGHGHHGHHGHHGEGEGGGGGGGFFFFFFFABBBB	NH:i:1	HI:i:1	AS:i:233	nM:i:3	NM:i:5
M07024:406:000000000-GTKYM:1:1103:7848:22778	99	mScarlet	601	255	3S27M	=	601	191	CGTGACATCACCTCCCACAACGAGGACTAC	CCCCDCFFFFFFGGGGGGGFGGGGGGHHHH	NH:i:1	HI:i:1	AS:i:206	nM:i:1	NM:i:0
M07024:406:000000000-GTKYM:1:1103:7848:22778	147	mScarlet	601	255	61S96M2D93M	=	601	-191	CGGGGAGACCACCACGATGATGGTGTCGTCGGCAGCGTAAGATGTGTATAAGAGACAGCGTGACATCACCCCCCACAACGAGGACTACACCGTGGTGGAACAGTACGAACGCTCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCC	-.;////9.;...;/9//;:..9-9-@9-CFA.AA9;//9/F9FFB/F9FFFFFFBFFDB/BBB9.;BB9-FDDAFEEFFFFFFFFAA.;AE?FFGFBGF99?B?GGEC?@A;.-EAGGGGGGCGCEEGGCFGGGGHHHGGGGGGHHHHHGHHGHHGHFHGGHHGHHGHFGGGGGHHHHHGGHGGGGGHHHHHHHHHHHGHHHHHGGGHHHGHHHHHHHHGGGGGGGGGGGGGGGGGGFF?CFFFBABAB	NH:i:1	HI:i:1	AS:i:206	nM:i:1	NM:i:3
M07024:406:000000000-GTKYM:1:2102:10856:6020	137	mScarlet	605	255	92M2D149M9S	*	0	0	TCACCTCCCACAACGAGGACTACACCGTGGTGGAACAGTACAAACGCTCCGAGGGACGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACATAAAAAGANA	BCCCBFFCCFFCGGGGGGGGGGHHGHGFEEFFGHHHHHHHHHHHHGGGGGGGGGCDGGGGGGHHHHHHGGGGGGGGHHGHGGGGGEHHHHDGHHHHDHHHHHHHHFHHHHGGGG?HHHHHHHHGDGGCFGFHHHHHHHGHHHHHGGGHHHHGGGGGGGGGFGGGGGGGG?GGGGGEFFFFFBFFFFFFFEFFFFFFFFFFFFBFFFFFFFFFFFFFEFFFFBBBFBFFF/;FFFFFFFFFFFFEFF..#9	NH:i:1	HI:i:1	AS:i:227	nM:i:3	NM:i:5
M07024:406:000000000-GTKYM:1:1103:22386:14939	137	mScarlet	633	255	64M2D148M38S	*	0	0	GGTGGAACAGTACGAACGCGCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGTCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCACAAAAAAAAAAAATAAAAAAAAAAAAAATTTTCGAGCCTA	A1>>AADFFFFDGGGGG?E0EGAEGEEEGGGGAEHFFFGHGGCGGGGGHHFHGGGGGCGFFFHHGHHHGHHHHHHHHFHHHBCCGGCHHHHHHHHHHGGGHHHHHHHHHFGHFHHHHGGHHHGHFFFGHHHG0CFHGGGCG?CAFFFGGFFF009FFGE.B/9;CFGGFBBBFEFFFFFFFFFFFFFB/B//9/B9/9BFFFFF;9BFF/B99AA99@-9-;--//B//-9-->=-@-9:FF:---9-//	NH:i:1	HI:i:1	AS:i:198	nM:i:3	NM:i:5






####################################################################################################

STAR --runThreadN 32   --genomeDir STAR_SCARLET2   --readFilesIn LVR032_s6_S6_R1_001.fastq.gz LVR032_s6_S6_R2_001.fastq.gz   --readFilesCommand zcat   --outSAMtype BAM SortedByCoordinate   --outFileNamePrefix SCARLET_s6

samtools index SCARLET_s6Aligned.sortedByCoord.out.bam  
samtools idxstats SCARLET_s6Aligned.sortedByCoord.out.bam

STAR --runThreadN 16 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s6_S6_R1_001.fastq.gz LVR032_s6_S6_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s6


head -n 20 TAGS_s6Chimeric.out.junction
 head -n 20 TAGS_s6Chimeric.out.junction
1	91387297	-	1	193735129	-	0	0	0M07024:406:000000000-GTKYM:1:1101:8116:21794	91387298	19S228M3S25p30M193735112	2S17M231S
10	25110212	-	10	27111388	+	-1	0	0M07024:406:000000000-GTKYM:1:2101:3604:11830	25110213	27M3S	271113899S241M
1	207930353	+	1	632019	+	0	0	1	M07024:406:000000000-GTKYM:1:1102:10525:12716	207930339	14M16S	632020	14S16M12p4S246M
1	91387297	-	1	193735129	-	0	0	0M07024:406:000000000-GTKYM:1:1102:19560:21036	91387298	19S192M1D36M3S24p30M	193735112	2S17M231S
1	91387297	-	1	193735129	-	0	0	0M07024:406:000000000-GTKYM:1:1102:9266:22654	91387298	19S228M3S25p30M193735112	2S17M231S
1	91387297	-	1	193735129	-	0	0	0M07024:406:000000000-GTKYM:1:2102:18732:14251	91387298	26S221M3S32p30M193735112	9S17M224S
10	12456822	+	1	632019	+	0	0	0	M07024:406:000000000-GTKYM:1:1103:17707:3802	12456808	14M16S	632020	14S16M140p250M
10	70068378	-	1	91560961	-	0	0	0M07024:406:000000000-GTKYM:1:1103:28052:13738	70068379	15S15M	91387269250M173427p15M15S
12	29220037	+	12	112405853	+	-1	0	0M07024:406:000000000-GTKYM:1:1103:22038:22480	29220022	15M15S	112405854	4S184M256N49M404N13M
1	207930353	+	1	632019	+	0	0	1	M07024:406:000000000-GTKYM:1:1103:21131:23194	207930339	14M16S	632020	14S16M8p3S247M

awk '{print $1"\n"$4}' TAGS_s6Chimeric.out.junction | sort | uniq -c | sort -nr | head -n 100

     14 1
      4 10
      2 12

samtools idxstats TAGS_s6Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
samtools idxstats: fail to load index for "TAGS_s6Aligned.sortedByCoord.out.bam", reverting to slow method
mScarlet	1220	6	0
NLS_HaloTag	1271	0	0



      
Are the mScarlet reads mostly soft-clipped (suggesting boundary)?

samtools view TAGS_s6Aligned.sortedByCoord.out.bam mScarlet | awk '$6 ~ /S/' | wc -l
samtools view: Random alignment retrieval only works for indexed SAM.gz, BAM or CRAM files.
0


samtools view TAGS_s6Aligned.sortedByCoord.out.bam mScarlet | wc -l
samtools view: Random alignment retrieval only works for indexed SAM.gz, BAM or CRAM files.
0

# If your experiment truly expects genetic host→tag fusions
# You probably need one of these to see it convincingly:
# much deeper sequencing, or
# targeted PCR / amplicon across the expected junction, or
# the exact full construct sequence (including host gene region + linker + tag + UTR/backbone) as reference
# Because right now, the data says: no convincing genetic fusion signal


samtools index TAGS_s6Aligned.sortedByCoord.out.bam
samtools view TAGS_s6Aligned.sortedByCoord.out.bam mScarlet
M07024:406:000000000-GTKYM:1:2101:19556:12469	163	mScarlet	248	255	165M2D79M6S	=	635	402	ACTATAAGCAGTCCTTCCCCGAGGGCTTCAAGTGGGAGCGCGTGATGATCTTCGAGGACGGCGGCGCCGTGACCGTGACCCAGGACACCTCCCTGGAGGACGGCACCCTGATCTACAAGGTGAAGCTCCGCGGCACCAACTTCCCTCCTGACGGCCCCGTAATGCAAGAAGACAATGGGCTGGGTAGCGTCCACCGAGCGGTTGTACCCCGAGGACGGCGTGCTGAAGGGCGACATTAAGATGGACTTTC	BCCCCFFFFFFFGGGGGGGGGGGGGGGHHHHHHHHHHGGGGGGGGHHFHGHHHHGHGGHGGGFFGGGGGGGGGHGFEGGHHGHGHHHHGGHHGHHHFHGGHGDGCFGGHHBGFGFH0:CGHHH0GGHEHGGGGGFGGFGFGGFGGGFFFFFFABFFFFFFAFFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFAFFFAA@DFFFFFFF@CD;ECFFFDFFFFF0BFFE=>DFFFFBFEFFF/;::0:	NH:i:1	HI:i:1	AS:i:247	nM:i:2	NM:i:4
M07024:406:000000000-GTKYM:1:2101:8939:20234	137	mScarlet	335	255	244M6S	*	0	0	CCTCCCTGGAGGACGGCACCCTGATCTACAAGGTGAAGCTCCGCGGCACCAACTTCCCTCCTGACGGCCCCGTAATGCAGAAGAAGACAATGGGCTGGGAAGCGTCCACCGAGCGGTTGTACCCCGAGGACGGCGTGCTGAAGGGCGACATTAAGATAGCCCTGCGCCTGAAGGACGGCGGCCGCTACCTGGCGGACTTCAAGACCACCTACAAGGCCAAGAAGCCCGTGCAGATGCCCGGCGCACTTGT	BBBBBBFFAFFBGGGGGGGGGGHHHHHHHHHHHHHHHHGGHHGGGEFGGGHHGHHHHHHHGHHHHGGGGGGGGGGGHHHHFGHHHHHHHBGDEGFHGDGFHGHGGGGGHHGGGGGCDGGGHHFHHGGGGGHFCGGFGGGGGGGGFGGGGGGGGBFGGEFFFFFFFCCDFFF/BBFFAAFBFFFFFFFAFFF?FFF;BFFFFFFFFF.EFFBF/9B99AEAA.B/BAF--.A.B:B/9BF.-9-9-99/9/	NH:i:1	HI:i:1	AS:i:240	nM:i:1	NM:i:1
M07024:406:000000000-GTKYM:1:1101:22276:8845	137	mScarlet	485	255	212M2D34M4S	*	0	0	TTAACATGGCCCTGCGCCTGAAGGACGGCGGCCGCTACCTGGCGGACTTCAAGACCACCTACAAGGCCAAGAAGCCCGTGCAGATGCCCGGCGCCTACAACGTCGACCGCAAGTTGGACATCACCCCCCACAACGAGGACTACACCGTGGTGGAACAGTACGAACGCTCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACCTTC	AAA>AF5C4CCACGFGGGGGGGFHHHGGGGGGGEGGGGHHHGFGCGGCHHHGFFFHHHGHEHGGHHFEGGECGHHHHGCG/FFFDHFHH/CCDGCDGGHHHGGECCGGCGCG-;BFHFHGHHFGEG?@BGGGGGGGGGBFFFFFFFBAEB9AD?FFFBFFFDAEBBDAFFD;=9=DFBBB<DFFFFFFD=B?;;BB?9/B-=-@DB//BF//.BFFFFF/FBFBF9FFFFABEA9B/BBFFFB..9;A//	NH:i:1	HI:i:1	AS:i:234	nM:i:2	NM:i:4
M07024:406:000000000-GTKYM:1:2102:14277:13117	137	mScarlet	634	255	63M2D148M39S	*	0	0	GTGGAACAGTACGAACGCTCCGAGGGCCGCCACTCCACCGGCGGCATGGACGAGCTGTATAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGCTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCGCAAAAAAAAAAAAAAAAAAAAAAAATAATTTTTTCTTCGNA	AAAAAFFFBFFFCGGGEGEEGCEEECE?EEGEFGHBGBFF?CC?EGGHCCBE/>E/EBFGHGFBGHEEHFHHFGHF2G2GGDFEDGFHHGHFHFGGFDG1?<FGFHHHH1=1<CF1FEHHHHFHFFGFHGHEHGGGDGG.@.;;GBCGBF9F09BFFB./:/9CFFGBFF/9CCFF0BFGFBBBFF/9B/9//99F//:./;;/:/;FADE.9.EFF--99--9=;=B;D-9;-.////9BF-////.#.	NH:i:1	HI:i:1	AS:i:199	nM:i:2	NM:i:4
M07024:406:000000000-GTKYM:1:2101:19556:12469	83	mScarlet	635	255	15M15S	=	248	-402	TGGAACAGTACGAACTTCCGTGGCTTGCGA	EA2GDBGF0AECGCEA1GDFFAADAAAAAA	NH:i:1	HI:i:1	AS:i:247	nM:i:2	NM:i:0
M07024:406:000000000-GTKYM:1:1101:5479:14675	137	mScarlet	642	255	55M2D148M47S	*	0	0	GTACGAACGCTCCGAGGGCCGCCACTCCACCGGCGGCATGGGCGAGCTGTACAAGATCGATGATCTAGAGCTCGCTGATCAGCCTCGACTGTGCCTTCTAGTTGCCAGCCATCTGTTGTTTGCCCCTCCCCCGTGCCTTCCTTGACCCTGGAAGGTGCCACTCCCACTGTCCTTTCCTAATAAAATGAGGAAATTGCATCGCAAAAAAAAAAAAAAAAAAAAAAAATTTTCGGGTTACGCATTTTTATCC	BBBBBBB@AABBGGGGGGGGGGGGGHHHHFHGGGGGGGFHCEHGGGCFHHHHHHHHHHHCEHHHFHGFD?GFHGFGDFHHHGHEHFD?FGDDHHFFHHFHBHGHHFHHGGFGHHFGHFFGHGHHFGHGGGGFGGDCHHHHHHHHGGFGFFEFFFGBFGFFGGGGGGGGFFFGGGGGGFFBFFF/FBBFFFFFFFFFFFFFFFFFCFFFFDCFFFA;DCCFCFFFA=9FFF/--.::AF.;.;.;//.B/9	NH:i:1	HI:i:1	AS:i:193	nM:i:1	NM:i:3

###################################################################################################3

cat Galaxy5-[mScarlet.fa].fasta Galaxy5-[NLS_HaloTag.fa].fasta > tagOnly.fa
(base) lopez_cascales@BM-581122AEE16D:~/LabMembers/LARS$ grep "^>" tagOnly.fa
>mScarlet
>NLS_HaloTag

mkdir -p STAR_tagOnly
STAR --runThreadN 32 \
  --runMode genomeGenerate \
  --genomeDir STAR_tagOnly \
  --genomeFastaFiles tagOnly.fa
	/usr/lib/rna-star/bin/STAR-avx2 --runThreadN 32 --runMode genomeGenerate --genomeDir STAR_tagOnly --genomeFastaFiles tagOnly.fa
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Jan 22 13:00:34 ..... started STAR run
Jan 22 13:00:34 ... starting to generate Genome files
!!!!! WARNING: --genomeSAindexNbases 14 is too large for the genome size=2491, which may cause seg-fault at the mapping step. Re-run genome generation with recommended --genomeSAindexNbases 4
Jan 22 13:00:34 ... starting to sort Suffix Array. This may take a long time...
Jan 22 13:00:34 ... sorting Suffix Array chunks and saving them to disk...
Jan 22 13:00:34 ... loading chunks from disk, packing SA...
Jan 22 13:00:34 ... finished generating suffix array
Jan 22 13:00:34 ... generating Suffix Array index
Jan 22 13:00:37 ... completed Suffix Array index
Jan 22 13:00:37 ... writing Genome to disk ...
Jan 22 13:00:37 ... writing Suffix Array to disk ...
Jan 22 13:00:37 ... writing SAindex to disk
Jan 22 13:00:38 ..... finished successfully

 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s5_
	/usr/lib/rna-star/bin/STAR-avx2 --genomeDir STAR_tagOnly --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz --readFilesCommand zcat --outSAMtype BAM SortedByCoordinate --outFileNamePrefix tagOnly_s5_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Jan 22 13:01:06 ..... started STAR run
Jan 22 13:01:06 ..... loading genome
Jan 22 13:01:07 ..... started mapping


samtools index tagOnly_s5_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s5_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	12	0
NLS_HaloTag	1271	0	0
*	0	0	0

# mScarlet is present in sample s5 (12 reads map to mScarlet when only tags are available).
# HaloTag is not detected (0).

Signal A) Chimeric junction reads (best)


rm -rf STARtmp_s5

STAR --runThreadN 16 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s5_
  
samtools index TAGS_s5_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s5_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	6	0
NLS_HaloTag	1271	0	0

# Look for host↔tag fusion junctions (direct breakpoint)
grep -w "mScarlet" TAGS_s5_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s5_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s5_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s5_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s5_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s5_mscarlet_ids.txt
wc -l s5_mscarlet_ids.txt
4 s5_mscarlet_ids.txt


# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s5.nameSorted.bam TAGS_s5_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s5.nameSorted.bam TAGS_s5_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s5.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s5_mscarlet_ids.txt - \
 > s5_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s5_mscarlet_pairs.sam | head -n 100
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s5_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:1102:13585:12494 mScarlet 601 3S27M
M07024:406:000000000-GTKYM:1:1102:13585:12494 mScarlet 601 30S96M2D124M
M07024:406:000000000-GTKYM:1:1103:7848:22778 mScarlet 601 3S27M
M07024:406:000000000-GTKYM:1:1103:7848:22778 mScarlet 601 61S96M2D93M
M07024:406:000000000-GTKYM:1:1103:22386:14939 mScarlet 633 64M2D148M38S
M07024:406:000000000-GTKYM:1:2102:10856:6020 mScarlet 605 92M2D149M9S


# same read ID appears twice:

# one line has $3 == mScarlet
# the other has $3 == 1/2/…/X (human chromosome)
# Then the human $3:$4 is a candidate insertion neighborhood.

# To list unique human mapping positions paired with mScarlet:  
 # That’s your “where”, even without chimeric junctions.
 
# Reality check (super important)

# With only 12 tag-only reads, the chance of capturing a true breakpoint is low unless:
# the insert is abundant
# or the library is specifically enriched for junctions

# So outcomes:

# If you find human↔mScarlet junctions or discordant pairs → you can report site(s) and rough counts.
# If you don’t → you can only say “mScarlet sequence detected at very low level; no evidence of integration/fusion in bulk data.” 
 
Signal B) Discordant read pairs (mate on tag, mate on human)

##########################################################################################



 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s6_S6_R1_001.fastq.gz LVR032_s6_S6_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s6_
	/usr/lib/rna-star/bin/STAR-avx2 --genomeDir STAR_tagOnly --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz --readFilesCommand zcat --outSAMtype BAM SortedByCoordinate --outFileNamePrefix tagOnly_s5_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Jan 22 13:01:06 ..... started STAR run
Jan 22 13:01:06 ..... loading genome
Jan 22 13:01:07 ..... started mapping


samtools index tagOnly_s6_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s6_Aligned.sortedByCoord.out.bam

mScarlet	1220	9	0
NLS_HaloTag	1271	0	0
*	0	0	0


Signal A) Chimeric junction reads (best)


rm -rf STARtmp_s6

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s6_S6_R1_001.fastq.gz LVR032_s6_S6_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s6_
  
samtools index TAGS_s6_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s6_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	6	0
NLS_HaloTag	1271	0	0

# Look for host↔tag fusion junctions (direct breakpoint)
grep -w "mScarlet" TAGS_s6_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s6_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s6_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s6_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s6_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s6_mscarlet_ids.txt
wc -l s6_mscarlet_ids.txt
5 s6_mscarlet_ids.txt



# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s6.nameSorted.bam TAGS_s6_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s6.nameSorted.bam TAGS_s6_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s6.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s6_mscarlet_ids.txt - \
 > s6_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s6_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:1101:5479:14675 mScarlet 642 55M2D148M47S
M07024:406:000000000-GTKYM:1:1101:22276:8845 mScarlet 485 212M2D34M4S
M07024:406:000000000-GTKYM:1:2101:8939:20234 mScarlet 335 244M6S
M07024:406:000000000-GTKYM:1:2101:19556:12469 mScarlet 635 15M15S
M07024:406:000000000-GTKYM:1:2101:19556:12469 mScarlet 248 165M2D79M6S
M07024:406:000000000-GTKYM:1:2102:14277:13117 mScarlet 634 63M2D148M39S


# same read ID appears twice:

# one line has $3 == mScarlet
# the other has $3 == 1/2/…/X (human chromosome)
# Then the human $3:$4 is a candidate insertion neighborhood.

# To list unique human mapping positions paired with mScarlet:  
 # That’s your “where”, even without chimeric junctions.
 
# Reality check (super important)

# With only 12 tag-only reads, the chance of capturing a true breakpoint is low unless:
# the insert is abundant
# or the library is specifically enriched for junctions

# So outcomes:

# If you find human↔mScarlet junctions or discordant pairs → you can report site(s) and rough counts.
# If you don’t → you can only say “mScarlet sequence detected at very low level; no evidence of integration/fusion in bulk data.” 

##############################################################################################



 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s7_S7_R1_001.fastq.gz LVR032_s7_S7_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s7_
	/usr/lib/rna-star/bin/STAR-avx2 --genomeDir STAR_tagOnly --readFilesIn LVR032_s5_S5_R1_001.fastq.gz LVR032_s5_S5_R2_001.fastq.gz --readFilesCommand zcat --outSAMtype BAM SortedByCoordinate --outFileNamePrefix tagOnly_s5_
	STAR version: 2.7.10a   compiled: 2022-01-16T16:35:44+00:00 <place not set in Debian package>
Jan 22 13:01:06 ..... started STAR run
Jan 22 13:01:06 ..... loading genome
Jan 22 13:01:07 ..... started mapping


samtools index tagOnly_s7_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s7_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	0	0
NLS_HaloTag	1271	0	0
*	0	0	0



Signal A) Chimeric junction reads (best)


rm -rf STARtmp_s7

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s7_S7_R1_001.fastq.gz LVR032_s7_S7_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s7_
  
samtools index TAGS_s7_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s7_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	0	0
NLS_HaloTag	1271	0	0

# Look for host↔tag fusion junctions (direct breakpoint)
grep -w "mScarlet" TAGS_s6_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s7_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s7_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s7_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s7_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s7_mscarlet_ids.txt
wc -l s7_mscarlet_ids.txt
0 s7_mscarlet_ids.txt


# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s7.nameSorted.bam TAGS_s7_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s7.nameSorted.bam TAGS_s7_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s7.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s7_mscarlet_ids.txt - \
 > s7_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s7_mscarlet_pairs.sam | head -n 100


###########################################################################################################


 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s8_S8_R1_001.fastq.gz LVR032_s8_S8_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s8_



samtools index tagOnly_s8_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s8_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	0	0
NLS_HaloTag	1271	0	0
*	0	0	0

###########################################################################################################

 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s9_S9_R1_001.fastq.gz LVR032_s9_S9_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s9_



samtools index tagOnly_s9_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s9_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	8	0
NLS_HaloTag	1271	0	0
*	0	0	0


rm -rf STARtmp_s9

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s9_S9_R1_001.fastq.gz LVR032_s9_S9_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s9_
  
samtools index TAGS_s9_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s9_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	4	0
NLS_HaloTag	1271	0	0


grep -w "mScarlet" TAGS_s9_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s9_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s9_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s9_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s9_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s9_mscarlet_ids.txt
wc -l s9_mscarlet_ids.txt
3 s9_mscarlet_ids.txt


# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s9.nameSorted.bam TAGS_s9_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s9.nameSorted.bam TAGS_s9_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s9.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s9_mscarlet_ids.txt - \
 > s9_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s9_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:2101:17916:24160 mScarlet 631 66M2D145M39S
M07024:406:000000000-GTKYM:1:2102:3532:13981 mScarlet 595 12S18M
M07024:406:000000000-GTKYM:1:2102:3532:13981 mScarlet 595 36S102M2D100M12S
M07024:406:000000000-GTKYM:1:2102:22923:6709 mScarlet 531 166M2D80M4S

###################################################################################################################


 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s10_S10_R1_001.fastq.gz LVR032_s10_S10_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s10_



samtools index tagOnly_s10_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s10_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	4	0
NLS_HaloTag	1271	0	0
*	0	0	0


rm -rf STARtmp_s10

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s10_S10_R1_001.fastq.gz LVR032_s10_S10_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s10_
  
samtools index TAGS_s10_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s10_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	2	0
NLS_HaloTag	1271	0	0


grep -w "mScarlet" TAGS_s10_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s10_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s10_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s10_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s10_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s10_mscarlet_ids.txt
wc -l s10_mscarlet_ids.txt
2 s10_mscarlet_ids.txt


# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s10.nameSorted.bam TAGS_s10_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s10.nameSorted.bam TAGS_sv_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s10.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s10_mscarlet_ids.txt - \
 > s10_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s10_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:1101:11056:20518 mScarlet 642 55M2D148M47S
M07024:406:000000000-GTKYM:1:1103:9655:26789 mScarlet 640 57M2D145M48S

########################################################################################################


 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s11_S11_R1_001.fastq.gz LVR032_s11_S11_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s11_



samtools index tagOnly_s11_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s11_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	52	0
NLS_HaloTag	1271	0	0
*	0	0	0


rm -rf STARtmp_s11

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s11_S11_R1_001.fastq.gz LVR032_s11_S11_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s11_
  
samtools index TAGS_s11_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s11_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	18	0
NLS_HaloTag	1271	0	0



grep -w "mScarlet" TAGS_s11_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s11_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s11_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s11_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s11_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s11_mscarlet_ids.txt
wc -l s11_mscarlet_ids.txt
17 s11_mscarlet_ids.txt


# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s11.nameSorted.bam TAGS_s11_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s11.nameSorted.bam TAGS_sv_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s11.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s11_mscarlet_ids.txt - \
 > s11_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s11_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:1101:14372:13004 mScarlet 542 155M2D91M4S
M07024:406:000000000-GTKYM:1:1101:18158:20240 mScarlet 642 55M2D147M48S
M07024:406:000000000-GTKYM:1:1102:18266:17032 mScarlet 633 64M2D148M38S
M07024:406:000000000-GTKYM:1:1102:20315:7696 mScarlet 632 65M2D90M1I58M36S
M07024:406:000000000-GTKYM:1:1102:20315:7696 mScarlet 632 65M2D91M1I57M36S
M07024:406:000000000-GTKYM:1:1102:24247:19942 mScarlet 473 29S217M4S
M07024:406:000000000-GTKYM:1:1103:15104:20690 mScarlet 426 223M27S
M07024:406:000000000-GTKYM:1:1103:20711:23027 mScarlet 640 57M2D148M45S
M07024:406:000000000-GTKYM:1:1103:22046:4148 mScarlet 626 71M2D140M39S
M07024:406:000000000-GTKYM:1:1103:22544:12068 mScarlet 621 76M2D143M31S
M07024:406:000000000-GTKYM:1:1103:24554:7793 mScarlet 542 155M2D95M
M07024:406:000000000-GTKYM:1:2101:19811:8845 mScarlet 338 244M6S
M07024:406:000000000-GTKYM:1:2102:11096:13274 mScarlet 621 76M2D143M31S
M07024:406:000000000-GTKYM:1:2102:13086:15102 mScarlet 590 8S107M2D90M1I40M4S
M07024:406:000000000-GTKYM:1:2102:24518:18472 mScarlet 611 86M2D93M1I55M15S
M07024:406:000000000-GTKYM:1:2102:25130:16159 mScarlet 633 64M2D148M38S
M07024:406:000000000-GTKYM:1:2103:22642:17004 mScarlet 642 55M2D148M47S
M07024:406:000000000-GTKYM:1:2103:24341:18702 mScarlet 552 145M2D101M4S

###########################################################################################



 STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s12_S12_R1_001.fastq.gz LVR032_s12_S12_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s12_



samtools index tagOnly_s12_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s12_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	33	0
NLS_HaloTag	1271	0	0
*	0	0	0



rm -rf STARtmp_s12

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s12_S12_R1_001.fastq.gz LVR032_s12_S12_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s12_
  
samtools index TAGS_s12_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s12_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	14	0
NLS_HaloTag	1271	0	0



grep -w "mScarlet" TAGS_s12_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s12_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s12_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s12_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s12_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s12_mscarlet_ids.txt
wc -l s12_mscarlet_ids.txt
14 s12_mscarlet_ids.txt


# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s12.nameSorted.bam TAGS_s12_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s12.nameSorted.bam TAGS_s12_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s12.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s12_mscarlet_ids.txt - \
 > s12_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s12_mscarlet_pairs.sam | head -n 100

M07024:406:000000000-GTKYM:1:1101:9432:6263 mScarlet 542 32M1D122M2D92M4S
M07024:406:000000000-GTKYM:1:1101:15543:13059 mScarlet 550 147M2D77M26S
M07024:406:000000000-GTKYM:1:1101:17157:4359 mScarlet 542 155M2D91M4S
M07024:406:000000000-GTKYM:1:1101:19225:14783 mScarlet 621 29M1D46M2D79M1D18M1D47M31S
M07024:406:000000000-GTKYM:1:1102:12502:16209 mScarlet 519 3S178M2D65M4S
M07024:406:000000000-GTKYM:1:1102:22045:5460 mScarlet 633 64M2D144M42S
M07024:406:000000000-GTKYM:1:1103:26280:12380 mScarlet 451 39S204M7S
M07024:406:000000000-GTKYM:1:2101:7445:5937 mScarlet 482 153M1I62M2D28M6S
M07024:406:000000000-GTKYM:1:2101:13361:19615 mScarlet 516 181M2D63M6S
M07024:406:000000000-GTKYM:1:2102:5898:23016 mScarlet 414 246M4S
M07024:406:000000000-GTKYM:1:2102:12843:2544 mScarlet 409 250M
M07024:406:000000000-GTKYM:1:2102:13746:23332 mScarlet 556 4S140M2D67M1I32M6S
M07024:406:000000000-GTKYM:1:2103:18675:4297 mScarlet 611 86M2D41M1I107M15S
M07024:406:000000000-GTKYM:1:2103:21951:9656 mScarlet 619 80M4D123M1I21M25S

###################################################################################

STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s13_S13_R1_001.fastq.gz LVR032_s13_S13_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s13_



samtools index tagOnly_s13_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s13_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	8	0
NLS_HaloTag	1271	0	0
*	0	0	0



rm -rf STARtmp_s13

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s13_S13_R1_001.fastq.gz LVR032_s13_S13_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s13_
  
samtools index TAGS_s13_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s13_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	8	0
NLS_HaloTag	1271	0	0


grep -w "mScarlet" TAGS_s13_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s13_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s13_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s13_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s13_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s13_mscarlet_ids.txt
wc -l s13_mscarlet_ids.txt
8 s13_mscarlet_ids.txt



# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s13.nameSorted.bam TAGS_s13_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s13.nameSorted.bam TAGS_s13_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s13.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s13_mscarlet_ids.txt - \
 > s13_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s13_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:1101:18982:11027 mScarlet 629 68M2D129M53S
M07024:406:000000000-GTKYM:1:1102:7722:15287 mScarlet 616 81M2D147M22S
M07024:406:000000000-GTKYM:1:1103:1981:15164 mScarlet 619 78M2D126M1D20M26S
M07024:406:000000000-GTKYM:1:1103:15598:8181 mScarlet 621 76M2D133M41S
M07024:406:000000000-GTKYM:1:2101:13584:6976 mScarlet 642 55M2D147M48S
M07024:406:000000000-GTKYM:1:2102:8294:21959 mScarlet 632 65M2D133M52S
M07024:406:000000000-GTKYM:1:2102:19116:16174 mScarlet 626 71M2D147M32S
M07024:406:000000000-GTKYM:1:2102:25131:8078 mScarlet 634 63M2D147M40S

##############################################################################################



STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s14_S14_R1_001.fastq.gz LVR032_s14_S14_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s14_



samtools index tagOnly_s14_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s14_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	11	0
NLS_HaloTag	1271	0	0
*	0	0	0




rm -rf STARtmp_s14

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s14_S14_R1_001.fastq.gz LVR032_s14_S14_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s14_
  
samtools index TAGS_s14_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s14_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	7	0
NLS_HaloTag	1271	0	0


grep -w "mScarlet" TAGS_s14_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s14_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s14_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s14_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s14_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s14_mscarlet_ids.txt
wc -l s14_mscarlet_ids.txt
7 s14_mscarlet_ids.txt



# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s14.nameSorted.bam TAGS_s14_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s14.nameSorted.bam TAGS_s14_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s14.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s14_mscarlet_ids.txt - \
 > s14_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s14_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:1101:7867:10694 mScarlet 41 5S219M26S
M07024:406:000000000-GTKYM:1:1102:16010:10186 mScarlet 625 5S72M2D148M25S
M07024:406:000000000-GTKYM:1:1103:25505:16603 mScarlet 475 4S219M5D23M4S
M07024:406:000000000-GTKYM:1:2101:4710:11168 mScarlet 351 31S211M8S
M07024:406:000000000-GTKYM:1:2101:24886:5924 mScarlet 633 64M2D148M38S
M07024:406:000000000-GTKYM:1:2102:1883:13522 mScarlet 621 76M2D143M31S
M07024:406:000000000-GTKYM:1:2103:19813:17436 mScarlet 394 246M4S
############################################################



STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s1_S1_R1_001.fastq.gz LVR032_s1_S1_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s1_



samtools index tagOnly_s1_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s1_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	0	0
NLS_HaloTag	1271	0	0
*	0	0	0


############################################################

STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s2_S2_R1_001.fastq.gz LVR032_s2_S2_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s2_



samtools index tagOnly_s2_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s2_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	5	0
NLS_HaloTag	1271	0	0
*	0	0	0

rm -rf STARtmp_s2

STAR --runThreadN 32 \
  --genomeDir STAR_hg38_tags \
  --readFilesIn LVR032_s2_S2_R1_001.fastq.gz LVR032_s2_S2_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outTmpDir ./STARtmp_s5 \
  --chimOutType Junctions WithinBAM SoftClip \
  --chimSegmentMin 12 \
  --chimJunctionOverhangMin 12 \
  --chimScoreMin 1 \
  --outFileNamePrefix TAGS_s2_
  
samtools index TAGS_s2_Aligned.sortedByCoord.out.bam

# how many reads still map to tags in the combined alignment?
samtools idxstats TAGS_s2_Aligned.sortedByCoord.out.bam | egrep "mScarlet|NLS_HaloTag"
n information available (required by samtools)
mScarlet	1220	3	0
NLS_HaloTag	1271	0	0


grep -w "mScarlet" TAGS_s3_Chimeric.out.junction | head -n 50
grep -w "NLS_HaloTag" TAGS_s3_Chimeric.out.junction | head -n 50

# To extract just breakpoint coordinates:
grep -w "mScarlet" TAGS_s3_Chimeric.out.junction \
 | awk '{print $1":"$2" <-> "$4":"$5}' | sort -u
 
 # To estimate “how many insertion sites”
# Count unique human breakpoints:
grep -w "mScarlet" TAGS_s3_Chimeric.out.junction \
 | awk '{print $1":"$2}' | sort -u | wc -l
0
 
 # (You can also count unique pairs $1:$2 + $4:$5.)
#  If no chimeric junctions appear: check discordant read pairs (mate human + mate tag)
# This can reveal integration even if STAR doesn’t call a chimera.

# Collect read IDs mapping to mScarlet in combined BAM
samtools view TAGS_s2_Aligned.sortedByCoord.out.bam mScarlet | awk '{print $1}' | sort -u > s2_mscarlet_ids.txt
wc -l s2_mscarlet_ids.txt
3 s2_mscarlet_ids.txt



# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s2.nameSorted.bam TAGS_s2_Aligned.sortedByCoord.out.bam

# Name-sort BAM so we can fetch both mates
samtools sort -n -o TAGS_s2.nameSorted.bam TAGS_s2_Aligned.sortedByCoord.out.bam

# Pull full pairs for those read IDs
samtools view -h TAGS_s2.nameSorted.bam \
 | awk 'NR==FNR{a[$1]=1;next} /^@/ || a[$1]' s2_mscarlet_ids.txt - \
 > s2_mscarlet_pairs.sam
 
# See where each mate maps
awk '$1 !~ /^@/ {print $1,$3,$4,$6}' s2_mscarlet_pairs.sam | head -n 100
M07024:406:000000000-GTKYM:1:1102:22319:16982 mScarlet 414 42M1D135M2D69M4S
M07024:406:000000000-GTKYM:1:2102:26445:10267 mScarlet 642 55M2D148M47S
M07024:406:000000000-GTKYM:1:2103:8612:23647 mScarlet 559 138M2D76M36S



#############################################################


STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s3_S3_R1_001.fastq.gz LVR032_s3_S3_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s3_



samtools index tagOnly_s3_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s3_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	0	0
NLS_HaloTag	1271	0	0
*	0	0	0


#############################################################



STAR --genomeDir STAR_tagOnly \
  --readFilesIn LVR032_s4_S4_R1_001.fastq.gz LVR032_s4_S4_R2_001.fastq.gz \
  --readFilesCommand zcat \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix tagOnly_s4_



samtools index tagOnly_s4_Aligned.sortedByCoord.out.bam
samtools idxstats tagOnly_s4_Aligned.sortedByCoord.out.bam

n information available (required by samtools)
mScarlet	1220	0	0
NLS_HaloTag	1271	0	0
*	0	0	0





#######################################################


# summarize_tags.R
# Run: Rscript summarize_tags.R

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
  library(ggplot2)
  library(readr)
  library(stringr)
})

# ---- helpers ----
idxstats_counts <- function(bam, contigs = c("mScarlet", "NLS_HaloTag")) {
  if (!file.exists(bam)) {
    return(tibble(contig = contigs, mapped = NA_integer_))
  }
  cmd <- sprintf("samtools idxstats %s", shQuote(bam))
  x <- tryCatch(system(cmd, intern = TRUE), error = function(e) character())
  if (length(x) == 0) {
    return(tibble(contig = contigs, mapped = NA_integer_))
  }
  # idxstats format: contig  length  mapped  unmapped
  df <- read_tsv(paste(x, collapse = "\n"),
                 col_names = c("contig", "length", "mapped", "unmapped"),
                 show_col_types = FALSE)
  out <- df %>%
    filter(contig %in% contigs) %>%
    select(contig, mapped)
  # ensure all contigs present
  tibble(contig = contigs) %>%
    left_join(out, by = "contig")
}

chim_hits <- function(junc_file, patterns = c("mScarlet", "NLS_HaloTag")) {
  if (!file.exists(junc_file)) {
    return(tibble(pattern = patterns, hits = NA_integer_))
  }
  lines <- readLines(junc_file, warn = FALSE)
  tibble(
    pattern = patterns,
    hits = vapply(patterns, function(p) sum(grepl(paste0("\\b", p, "\\b"), lines)), integer(1))
  )
}

# ---- find samples from filenames ----
tagOnly_bams <- list.files(pattern = "^tagOnly_s\\d+_Aligned\\.sortedByCoord\\.out\\.bam$")
tags_bams    <- list.files(pattern = "^TAGS_s\\d+_Aligned\\.sortedByCoord\\.out\\.bam$")
junc_files   <- list.files(pattern = "^TAGS_s\\d+_Chimeric\\.out\\.junction$")

get_s <- function(x) str_match(x, "s(\\d+)_")[,2]

samples <- sort(unique(c(get_s(tagOnly_bams), get_s(tags_bams), get_s(junc_files))))
if (length(samples) == 0) {
  stop("No samples found (expected tagOnly_sX_Aligned...bam / TAGS_sX_Aligned...bam).")
}

# ---- build summary table ----
res <- lapply(samples, function(s) {
  bam_tagOnly <- sprintf("tagOnly_s%s_Aligned.sortedByCoord.out.bam", s)
  bam_tags    <- sprintf("TAGS_s%s_Aligned.sortedByCoord.out.bam", s)
  junc        <- sprintf("TAGS_s%s_Chimeric.out.junction", s)

  a <- idxstats_counts(bam_tagOnly) %>% mutate(sample = paste0("s", s), dataset = "tagOnly")
  b <- idxstats_counts(bam_tags)    %>% mutate(sample = paste0("s", s), dataset = "hg38+tags")

  c <- chim_hits(junc) %>%
    transmute(sample = paste0("s", s), dataset = "chimeric", contig = pattern, mapped = hits)

  bind_rows(a, b, c)
}) %>% bind_rows()

# wide table for convenience
wide <- res %>%
  mutate(contig = recode(contig, "NLS_HaloTag" = "HaloTag")) %>%
  select(sample, dataset, contig, mapped) %>%
  pivot_wider(names_from = c(dataset, contig), values_from = mapped)

write_csv(wide, "tag_summary_table.csv")
message("Wrote: tag_summary_table.csv")

# ---- Figure A: barplot of tag counts (tagOnly vs hg38+tags) ----
plot_df <- res %>%
  filter(dataset %in% c("tagOnly", "hg38+tags")) %>%
  mutate(contig = recode(contig, "NLS_HaloTag" = "HaloTag")) %>%
  mutate(sample = factor(sample, levels = paste0("s", sort(as.integer(str_remove(samples, "^0+"))))))

p1 <- ggplot(plot_df, aes(x = sample, y = mapped, fill = dataset)) +
  geom_col(position = "dodge") +
  facet_wrap(~contig, scales = "free_y", ncol = 1) +
  labs(title = "Tag reads per sample",
       subtitle = "tagOnly vs hg38+tags alignment (samtools idxstats)",
       x = "Sample", y = "Mapped reads") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("FigureA_tag_counts_barplot.png", p1, width = 10, height = 6, dpi = 300)
message("Wrote: FigureA_tag_counts_barplot.png")

# ---- Figure B: heatmap-style evidence matrix ----
heat_df <- res %>%
  mutate(contig = recode(contig, "NLS_HaloTag" = "HaloTag")) %>%
  mutate(metric = case_when(
    dataset == "tagOnly"   ~ "tagOnly_mapped",
    dataset == "hg38+tags" ~ "hg38+tags_mapped",
    dataset == "chimeric"  ~ "chimeric_hits",
    TRUE ~ dataset
  )) %>%
  mutate(cell = paste(metric, contig, sep = "_")) %>%
  select(sample, cell, mapped) %>%
  mutate(sample = factor(sample, levels = paste0("s", sort(as.integer(samples)))))

p2 <- ggplot(heat_df, aes(x = cell, y = sample, fill = mapped)) +
  geom_tile(color = "grey80") +
  labs(title = "Evidence matrix: tag presence vs fusion evidence",
       subtitle = "chimeric_hits = lines in TAGS_sX_Chimeric.out.junction containing tag name",
       x = NULL, y = NULL) +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("FigureB_evidence_heatmap.png", p2, width = 12, height = 6, dpi = 300)
message("Wrote: FigureB_evidence_heatmap.png")

#####################################################################################

# If you want to show where on the tag your reads land (full-length vs fragment), add a coverage plot for the strongest samples (s11, s12):
# coverage plot for the strongest samples
samtools depth -a tagOnly_s11_Aligned.sortedByCoord.out.bam \
  | awk '$1=="mScarlet"' > s11_mScarlet_depth.txt
samtools depth -a tagOnly_s12_Aligned.sortedByCoord.out.bam \
  | awk '$1=="mScarlet"' > s12_mScarlet_depth.txt
  
  
  
  suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(ggplot2)
  library(stringr)
})

# Put your files here
files <- c(
  "s11_mScarlet_depth.txt",
  "s12_mScarlet_depth.txt"
)

read_depth <- function(f) {
  # depth format: contig pos depth
  df <- read_tsv(f, col_names = c("contig", "pos", "depth"), show_col_types = FALSE)
  df %>%
    mutate(sample = str_replace(basename(f), "_mScarlet_depth\\.txt$", "")) %>%
    select(sample, pos, depth)
}

df <- bind_rows(lapply(files, read_depth))

p <- ggplot(df, aes(x = pos, y = depth)) +
  geom_line() +
  facet_wrap(~ sample, ncol = 1, scales = "free_y") +
  labs(
    title = "mScarlet coverage across tag coordinates",
    x = "Position on mScarlet (bp)",
    y = "Read depth"
  ) +
  theme_bw()

ggsave("mScarlet_coverage_by_sample.png", p, width = 10, height = 6, dpi = 300)
print(p)

##################################################


EE specifity

samtools view -f 64 tagOnly_s11_Aligned.sortedByCoord.out.bam mScarlet \
| awk '{print $4, length($10)}' > s11_R1.pos

# R2
samtools view -f 128 tagOnly_s11_Aligned.sortedByCoord.out.bam mScarlet \
| awk '{print $4, length($10)}' > s11_R2.pos



library(dplyr)
library(ggplot2)

# Load
r1 <- read.table("s11_R1.pos", col.names = c("pos", "len"))
r2 <- read.table("s11_R2.pos", col.names = c("pos", "len"))

# Expand to base-level coverage
expand_reads <- function(df, read_type){
  df %>%
    rowwise() %>%
    do(data.frame(
      pos = .$pos:(.$pos + .$len - 1),
      type = read_type
    ))
}

cov_r1 <- expand_reads(r1, "R1")
cov_r2 <- expand_reads(r2, "R2")

coverage <- bind_rows(cov_r1, cov_r2) %>%
  count(pos, type)
  
 
 ggplot(coverage, aes(x = pos, y = n, color = type)) +
  geom_line() +
  scale_color_manual(values = c("R1" = "steelblue", "R2" = "firebrick")) +
  labs(
    title = "mScarlet coverage by read mate (R1 vs R2)",
    x = "Position on mScarlet (bp)",
    y = "Read depth",
    color = "Read"
  ) +
  theme_bw() 
  #######################################################################
