#!/usr/bin/env bash
# Author script > Maria Teresa Lopez Cascales
# Associated to project > Lars van Roemburg et al.
# chmod +x ~/compare_strategies_LVR035.sh
# bash ~/compare_strategies_LVR035.sh
# =============================================================================
# compare_strategies_LVR035.sh
# Compares 4 trimming strategies with identical pipeline otherwise
# Strategy A: --quality-cutoff 20 --minimum-length 20  (final pipeline)
# Strategy B: --quality-cutoff 30 --minimum-length 20
# Strategy C: --quality-cutoff 30 --minimum-length 30
# Strategy D: --quality-cutoff 20 --minimum-length 30
# =============================================================================

set -euo pipefail

# ---- Fix ulimit before anything else ----------------------------------------
ulimit -n 65536
echo "ulimit -n = $(ulimit -n)"

# ---- Load config ------------------------------------------------------------
source "${HOME}/LabMembers/LARS/LVR035/config_LVR035.sh"

# ---- Verify environment -----------------------------------------------------
echo "OUTDIR_STAR  = ${OUTDIR_STAR}"
echo "DATADIR      = ${DATADIR}"
echo "OUTDIR_ALIGN = ${OUTDIR_ALIGN}"
ls "${OUTDIR_STAR}/genomeParameters.txt" > /dev/null 2>&1 \
    && echo "STAR index   = OK" \
    || { echo "ERROR: STAR index not found"; exit 1; }

# ---- Constants --------------------------------------------------------------
BC5="GTACTTACCGGC"   # U2OS mScarlet
BC6="CGCTCTGACAAC"   # BLM EGFP

# ---- Strategy definitions ---------------------------------------------------
# Format: "quality_cutoff minimum_length"
declare -A STRATEGIES=(
    [A]="20 20"
    [B]="30 20"
    [C]="30 30"
    [D]="20 30"
)
STRATEGY_ORDER="A B C D"

# =============================================================================
# MAIN LOOP — one pass per strategy
# =============================================================================
for STRAT in ${STRATEGY_ORDER}; do

    # Parse strategy parameters
    Q=$(echo "${STRATEGIES[$STRAT]}"   | awk '{print $1}')
    ML=$(echo "${STRATEGIES[$STRAT]}"  | awk '{print $2}')

    STRAT_DIR="${HOME}/LabMembers/LARS/LVR035/strategy_${STRAT}_Q${Q}_ML${ML}"
    mkdir -p "${STRAT_DIR}"

    echo ""
    echo "================================================================"
    echo " STRATEGY ${STRAT}: --quality-cutoff ${Q} --minimum-length ${ML}"
    echo " Output dir: ${STRAT_DIR}"
    echo "================================================================"

    # ---- Initialize summary files ------------------------------------------
    IDXSTATS_SUMMARY="${STRAT_DIR}/idxstats_tags_summary.tsv"
    echo -e "sample\ttype\tcontig\tlength\tmapped\tunmapped" \
        > "${IDXSTATS_SUMMARY}"

    TRIM_SUMMARY="${STRAT_DIR}/trimming_summary.tsv"
    echo -e "sample\ttype\ttotal_reads\treads_with_adapter\ttoo_short\treads_passing\tpct_passing" \
        > "${TRIM_SUMMARY}"

    BC_TAG_SUMMARY="${STRAT_DIR}/bc_tag_summary.tsv"
    echo -e "sample\ttype\tBC5_mScarlet\tBC6_mScarlet\tBC5_EGFP\tBC6_EGFP" \
        > "${BC_TAG_SUMMARY}"

    MAPPING_SUMMARY="${STRAT_DIR}/mapping_summary.tsv"
    echo -e "sample\ttype\tinput_reads\tuniq_pct\tmulti_pct\ttoo_short_pct\tbefore_dedup\tafter_dedup\tpct_kept" \
        > "${MAPPING_SUMMARY}"

    # Clear any leftover STAR tmp dirs
    rm -rf /tmp/STARtmp_s*

    # ==========================================================================
    # SAMPLE LOOP
    # ==========================================================================
    for s in ${ALL_SAMPLES}; do

        SIDX="${s#s}"
        R1="${DATADIR}/LVR035-${s}_S${SIDX}_L001_R1_001.fastq"
        R2="${DATADIR}/LVR035-${s}_S${SIDX}_L001_R2_001.fastq"
        PREFIX="${STRAT_DIR}/LVR035_${s}_"
        R2_UMI="${STRAT_DIR}/LVR035_${s}_R2_umi.fastq"
        R2_TRIM="${STRAT_DIR}/LVR035_${s}_R2_trimmed.fastq"
        BAM="${PREFIX}Aligned.sortedByCoord.out.bam"
        BAM_DEDUP="${PREFIX}dedup.bam"
        STAR_LOG="${PREFIX}Log.final.out"

        STYPE="real"
        echo "${NEG_CONTROLS}" | grep -qw "${s}" && STYPE="negative_control"

        echo ""
        echo "  ----------------------------------------"
        echo "  [${s}] type=${STYPE}"
        echo "  ----------------------------------------"

        # Check FASTQs exist
        if [[ ! -f "${R1}" || ! -f "${R2}" ]]; then
            echo "    WARNING: FASTQs not found for ${s} — skipping."
            continue
        fi

        # ------------------------------------------------------------------
        # STEP 1: UMI extraction
        # ------------------------------------------------------------------
        echo "    [1/5] UMI extraction..."

        umi_tools extract \
            --bc-pattern=NNNNNNNNXXXXXXXXXXXX \
            --stdin  "${R1}" \
            --stdout /dev/null \
            --read2-in  "${R2}" \
            --read2-out "${R2_UMI}" \
            --log "${PREFIX}umi_extract.log" \
            2>/dev/null

        READS_UMI=$(grep "Reads output" "${PREFIX}umi_extract.log" \
                    | grep -oP '\d+' | tail -1)
        echo "      Reads extracted: ${READS_UMI}"

        # ------------------------------------------------------------------
        # STEP 2: Trimming (strategy-specific parameters)
        # ------------------------------------------------------------------
        echo "    [2/5] Trimming (Q${Q}, ML${ML})..."

        cutadapt \
            -a "A{20}" \
            -a "T{20}" \
            -a AGATCGGAAGAGC \
            --minimum-length "${ML}" \
            --quality-cutoff "${Q}" \
            --cores 8 \
            -o "${R2_TRIM}" \
            "${R2_UMI}" \
            > "${PREFIX}cutadapt.log" 2>&1

        rm -f "${R2_UMI}"

        # Parse trimming stats
        TOTAL=$(grep    "Total reads processed"       "${PREFIX}cutadapt.log" \
                | grep -oP '[\d,]+' | tr -d ',')
        WITH_AD=$(grep  "Reads with adapters"         "${PREFIX}cutadapt.log" \
                | grep -oP '[\d,]+' | head -1 | tr -d ',')
        TOO_SHORT=$(grep "Reads that were too short"  "${PREFIX}cutadapt.log" \
                | grep -oP '[\d,]+' | head -1 | tr -d ',')
        PASSING=$(grep  "Reads written"               "${PREFIX}cutadapt.log" \
                | grep -oP '[\d,]+' | head -1 | tr -d ',')
        PCT_PASS=$(awk "BEGIN{printf \"%.1f\", \
            ${PASSING:-0}/${TOTAL:-1}*100}")

        echo "      total=${TOTAL} | passing=${PASSING} (${PCT_PASS}%) | too_short=${TOO_SHORT}"

        echo -e "${s}\t${STYPE}\t${TOTAL}\t${WITH_AD}\t${TOO_SHORT}\t${PASSING}\t${PCT_PASS}" \
            >> "${TRIM_SUMMARY}"

        # ------------------------------------------------------------------
        # STEP 3: STAR alignment
        # ------------------------------------------------------------------
        echo "    [3/5] STAR alignment..."

        TMPDIR_STAR="/tmp/STARtmp_${s}"
        rm -rf "${TMPDIR_STAR}"

        STAR \
            --runThreadN "${THREADS}" \
            --genomeDir  "${OUTDIR_STAR}" \
            --readFilesIn "${R2_TRIM}" \
            --outSAMtype BAM SortedByCoordinate \
            --outSAMattributes NH HI AS NM MD \
            --outTmpDir "${TMPDIR_STAR}" \
            --chimOutType Junctions WithinBAM SoftClip \
            --chimSegmentMin 12 \
            --chimJunctionOverhangMin 12 \
            --chimScoreMin 1 \
            --outFileNamePrefix "${PREFIX}" \
            2>&1 | tee "${PREFIX}STAR.log"

        # Check BAM was produced
        if [[ ! -f "${BAM}" ]]; then
            echo "    ERROR: BAM not produced for ${s}. Check ${PREFIX}STAR.log"
            rm -rf "${TMPDIR_STAR}" "${R2_TRIM}"
            continue
        fi

        samtools index "${BAM}"
        rm -rf "${TMPDIR_STAR}"
        rm -f "${R2_TRIM}"

        # Parse STAR stats
        UNIQ_N=$(grep   "Uniquely mapped reads number"       "${STAR_LOG}" | grep -oP '\d+')
        UNIQ_PCT=$(grep "Uniquely mapped reads %"            "${STAR_LOG}" | grep -oP '[\d.]+%')
        MULTI_PCT=$(grep "% of reads mapped to multiple"    "${STAR_LOG}" | grep -oP '[\d.]+%')
        SHORT_PCT=$(grep "% of reads unmapped: too short"   "${STAR_LOG}" | grep -oP '[\d.]+%')
        INPUT_N=$(grep  "Number of input reads"             "${STAR_LOG}" | grep -oP '\d+')

        echo "      input=${INPUT_N} | unique=${UNIQ_PCT} | too_short=${SHORT_PCT}"

        # ------------------------------------------------------------------
        # STEP 4: UMI deduplication
        # ------------------------------------------------------------------
        echo "    [4/5] UMI deduplication..."

        umi_tools dedup \
            --stdin="${BAM}" \
            --stdout="${BAM_DEDUP}" \
            --log="${PREFIX}umi_dedup.log" \
            --method=directional \
            2>/dev/null

        samtools index "${BAM_DEDUP}"

        READS_BEFORE=$(samtools view -c "${BAM}")
        READS_AFTER=$(samtools view -c "${BAM_DEDUP}")

        if [[ -n "${READS_BEFORE}" && "${READS_BEFORE}" -gt 0 ]]; then
            PCT_KEPT=$(awk "BEGIN{printf \"%.1f\", \
                ${READS_AFTER}/${READS_BEFORE}*100}")
        else
            PCT_KEPT="NA"
        fi

        echo "      before=${READS_BEFORE} | after=${READS_AFTER} (${PCT_KEPT}% kept)"

        # Write mapping summary
        echo -e "${s}\t${STYPE}\t${INPUT_N}\t${UNIQ_PCT}\t${MULTI_PCT}\t${SHORT_PCT}\t${READS_BEFORE}\t${READS_AFTER}\t${PCT_KEPT}" \
            >> "${MAPPING_SUMMARY}"

        # ------------------------------------------------------------------
        # STEP 5: idxstats (dedup BAM)
        # ------------------------------------------------------------------
        echo "    [5/5] idxstats + BC x tag counting..."

        samtools idxstats "${BAM_DEDUP}" | \
            awk -v s="${s}" -v t="${STYPE}" \
                'BEGIN{OFS="\t"}
                 $1=="mScarlet" || $1=="EGFP" {
                     print s, t, $1, $2, $3, $4
                 }' \
            >> "${IDXSTATS_SUMMARY}"

        TOTAL_MAPPED=$(samtools idxstats "${BAM_DEDUP}" | \
                       awk '$1!="*"{sum+=$3} END{print sum}')
        echo "      Total mapped (dedup): ${TOTAL_MAPPED}"

        # Chimeric junctions for tags
        JUNC="${PREFIX}Chimeric.out.junction"
        if [[ -f "${JUNC}" ]]; then
            for TAG in mScarlet EGFP; do
                HITS=$(grep -w "${TAG}" "${JUNC}" | wc -l || true)
                echo "      Chimeric -> ${TAG}: ${HITS}"
            done
        fi

        # ------------------------------------------------------------------
        # BC x TAG counting from R1 FASTQ
        # ------------------------------------------------------------------
        BC5_SCARLET=0; BC6_SCARLET=0
        BC5_EGFP=0;    BC6_EGFP=0

        for TAG in mScarlet EGFP; do

            # Get read IDs mapping to tag from dedup BAM
            samtools view "${BAM_DEDUP}" "${TAG}" | \
                awk '{print $1}' | sort -u \
                > "${PREFIX}${TAG}_ids.txt"

            N_IDS=$(wc -l < "${PREFIX}${TAG}_ids.txt")
            echo "      ${TAG}: ${N_IDS} read IDs"

            if [[ "${N_IDS}" -gt 0 ]]; then

                # Look up barcodes in original R1 FASTQ
                COUNTS=$(awk \
                    -v ids="${PREFIX}${TAG}_ids.txt" \
                    -v bc5="${BC5}" \
                    -v bc6="${BC6}" '
                    BEGIN {
                        while ((getline line < ids) > 0) {
                            # Strip UMI suffix added by umi_tools
                            sub(/_[ACGTN]+$/, "", line)
                            id[line] = 1
                        }
                        bc5n = 0; bc6n = 0
                    }
                    NR % 4 == 1 {
                        # FASTQ header: @readID space info
                        readid = substr($0, 2)
                        sub(/ .*/, "", readid)
                        getline seq
                        if (readid in id) {
                            # Barcode at positions 9-20 of R1
                            barcode = substr(seq, 9, 12)
                            if (barcode == bc5) bc5n++
                            if (barcode == bc6) bc6n++
                        }
                    }
                    END { print bc5n, bc6n }
                ' "${R1}")

                BC5_C=$(echo "${COUNTS}" | awk '{print $1}')
                BC6_C=$(echo "${COUNTS}" | awk '{print $2}')
                echo "        ${TAG}: BC5=${BC5_C}  BC6=${BC6_C}"

                if [[ "${TAG}" == "mScarlet" ]]; then
                    BC5_SCARLET=${BC5_C}
                    BC6_SCARLET=${BC6_C}
                else
                    BC5_EGFP=${BC5_C}
                    BC6_EGFP=${BC6_C}
                fi
            fi

            rm -f "${PREFIX}${TAG}_ids.txt"

        done

        echo -e "${s}\t${STYPE}\t${BC5_SCARLET}\t${BC6_SCARLET}\t${BC5_EGFP}\t${BC6_EGFP}" \
            >> "${BC_TAG_SUMMARY}"

    done
    # end sample loop

    echo ""
    echo "  Strategy ${STRAT} complete"
    echo "  Trimming  : ${TRIM_SUMMARY}"
    echo "  Mapping   : ${MAPPING_SUMMARY}"
    echo "  idxstats  : ${IDXSTATS_SUMMARY}"
    echo "  BC x tag  : ${BC_TAG_SUMMARY}"

done
# end strategy loop

# =============================================================================
# FINAL SUMMARY
# =============================================================================
echo ""
echo "================================================================"
echo " ALL STRATEGIES COMPLETE"
echo "================================================================"
echo ""

for STRAT in ${STRATEGY_ORDER}; do
    Q=$(echo "${STRATEGIES[$STRAT]}"  | awk '{print $1}')
    ML=$(echo "${STRATEGIES[$STRAT]}" | awk '{print $2}')
    STRAT_DIR="${HOME}/LabMembers/LARS/LVR035/strategy_${STRAT}_Q${Q}_ML${ML}"
    echo "Strategy ${STRAT} (Q${Q} ML${ML}): ${STRAT_DIR}"
    echo "  Trimming  : ${STRAT_DIR}/trimming_summary.tsv"
    echo "  Mapping   : ${STRAT_DIR}/mapping_summary.tsv"
    echo "  idxstats  : ${STRAT_DIR}/idxstats_tags_summary.tsv"
    echo "  BC x tag  : ${STRAT_DIR}/bc_tag_summary.tsv"
    echo ""
done

echo "Next step: Rscript compare_strategies_LVR035.R"
