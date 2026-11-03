# =============================================================================
# plots_LVR035_UMI.R
# Usar: Rscript plots_LVR035_UMI.R
# Directorio: ~/LabMembers/LARS/LVR035
# Pipeline: UMI extract → cutadapt trim → STAR → UMI dedup → idxstats
# Diseño: s1,s4,s5,s7 = BC5 (U2OS mScarlet) | s2,s3 = BC6 (BLM EGFP)
# =============================================================================

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(tidyr)
  library(ggplot2)
  library(ggrepel)
  library(forcats)
  library(scales)
})

setwd("~/LabMembers/LARS/LVR035")

# =============================================================================
# LOAD & ANNOTATE
# =============================================================================
sample_order <- c("s1","s2","s3","s4","s5","s7","s6","s8","s9")
label_order  <- c("s1","s2","s3","s4","s5","s7","s6*","s8*","s9*")

design <- tribble(
  ~sample, ~expected_bc, ~cell_line,
  "s1",    "BC5",        "U2OS mScarlet",
  "s2",    "BC6",        "BLM EGFP",
  "s3",    "BC6",        "BLM EGFP",
  "s4",    "BC5",        "U2OS mScarlet",
  "s5",    "BC5",        "U2OS mScarlet",
  "s7",    "BC5",        "U2OS mScarlet",
  "s6",    NA_character_,"negative control",
  "s8",    NA_character_,"negative control",
  "s9",    NA_character_,"negative control"
)

make_labels <- function(df) {
  df %>%
    mutate(
      sample = factor(sample, levels = sample_order),
      label  = ifelse(type == "negative_control",
                      paste0(sample, "*"), as.character(sample)),
      label  = factor(label, levels = label_order)
    )
}

idx   <- read_tsv("alignments_LVR035/idxstats_tags_summary_trimmed.tsv",
                  show_col_types = FALSE) %>% make_labels()
bc    <- read_tsv("barcode_counts_LVR035/barcode_summary.tsv",
                  show_col_types = FALSE) %>% make_labels()
trim  <- read_tsv("alignments_LVR035/trimming_summary.tsv",
                  show_col_types = FALSE) %>% make_labels()
bc_tag <- read_tsv("alignments_LVR035/bc_tag_summary.tsv",
                   show_col_types = FALSE) %>%
  left_join(design, by = "sample") %>%
  make_labels() %>%
  mutate(
    total_mScarlet       = BC5_mScarlet + BC6_mScarlet,
    total_EGFP           = BC5_EGFP     + BC6_EGFP,
    correct_mScarlet     = case_when(expected_bc=="BC5" ~ BC5_mScarlet,
                                     expected_bc=="BC6" ~ BC6_mScarlet,
                                     TRUE ~ NA_real_),
    incorrect_mScarlet   = case_when(expected_bc=="BC5" ~ BC6_mScarlet,
                                     expected_bc=="BC6" ~ BC5_mScarlet,
                                     TRUE ~ NA_real_),
    correct_EGFP         = case_when(expected_bc=="BC5" ~ BC5_EGFP,
                                     expected_bc=="BC6" ~ BC6_EGFP,
                                     TRUE ~ NA_real_),
    incorrect_EGFP       = case_when(expected_bc=="BC5" ~ BC6_EGFP,
                                     expected_bc=="BC6" ~ BC5_EGFP,
                                     TRUE ~ NA_real_),
    pct_correct_mScarlet = ifelse(total_mScarlet > 0,
                                  correct_mScarlet/total_mScarlet*100, NA),
    pct_correct_EGFP     = ifelse(total_EGFP > 0,
                                  correct_EGFP/total_EGFP*100, NA),
    snr_mScarlet         = ifelse(!is.na(incorrect_mScarlet) & incorrect_mScarlet > 0,
                                  correct_mScarlet/incorrect_mScarlet, NA),
    snr_EGFP             = ifelse(!is.na(incorrect_EGFP) & incorrect_EGFP > 0,
                                  correct_EGFP/incorrect_EGFP, NA)
  )

cat("Data loaded OK\n")

base_theme <- theme_bw(base_size = 13) +
  theme(axis.text.x    = element_text(angle = 45, hjust = 1),
        legend.position = "top",
        plot.subtitle   = element_text(size = 10, color = "grey40"))

tag_colors  <- c("mScarlet" = "#d62728", "EGFP" = "#2ca02c")
type_colors <- c("real" = "#1f77b4", "negative_control" = "#aec7e8")

# =============================================================================
# FIG 1: Barcode % per sample (R1)
# =============================================================================
fig1_df <- bc %>%
  select(label, type, bc5_pct, bc6_pct) %>%
  pivot_longer(c(bc5_pct, bc6_pct),
               names_to = "barcode", values_to = "pct") %>%
  mutate(barcode = recode(barcode,
    "bc5_pct" = "BC5 mScarlet (U2OS)",
    "bc6_pct" = "BC6 EGFP (BLM)"))

p1 <- ggplot(fig1_df, aes(x = label, y = pct, fill = barcode)) +
  geom_col(position = "dodge") +
  geom_text(aes(label = sprintf("%.1f%%", pct)),
            position = position_dodge(width = 0.9),
            vjust = -0.3, size = 3) +
  scale_fill_manual(values = c(
    "BC5 mScarlet (U2OS)" = "#d62728",
    "BC6 EGFP (BLM)"      = "#2ca02c")) +
  labs(title    = "Barcode specificity — LVR035",
       subtitle = "R1 positions 9–20 | * = negative control",
       x = NULL, y = "% of R1 reads", fill = NULL) +
  base_theme

ggsave("LVR035_Fig1_barcode_pct.svg", p1, width = 9, height = 5)
ggsave("LVR035_Fig1_barcode_pct.png", p1, width = 9, height = 5, dpi = 300)
cat("Fig1 saved\n")

# =============================================================================
# FIG 2: Trimming stats
# =============================================================================
fig2_df <- trim %>%
  select(label, type, reads_passing, too_short) %>%
  pivot_longer(c(reads_passing, too_short),
               names_to = "category", values_to = "n") %>%
  mutate(category = recode(category,
    "reads_passing" = "Passing (≥20bp)",
    "too_short"     = "Too short (<20bp)"))

p2 <- ggplot(fig2_df, aes(x = label, y = n, fill = category)) +
  geom_col(position = "stack") +
  geom_text(data = trim,
            aes(x = label, y = total_reads,
                label = sprintf("%.1f%%", pct_passing)),
            vjust = -0.4, size = 3, inherit.aes = FALSE) +
  scale_fill_manual(values = c(
    "Passing (≥20bp)" = "#1f77b4",
    "Too short (<20bp)" = "#d3d3d3")) +
  scale_y_continuous(labels = comma) +
  labs(title    = "Read fate after polyA/adapter trimming — LVR035",
       subtitle = "cutadapt: -a A{20} -a T{20} --quality-cutoff 20 --min-length 20 | % above bar = passing",
       x = NULL, y = "R2 reads", fill = NULL) +
  base_theme

ggsave("LVR035_Fig2_trimming.svg", p2, width = 9, height = 5)
ggsave("LVR035_Fig2_trimming.png", p2, width = 9, height = 5, dpi = 300)
cat("Fig2 saved\n")

# =============================================================================
# FIG 3: Tag mapped reads after UMI dedup
# =============================================================================
fig3_df <- idx %>%
  mutate(contig = factor(contig, levels = c("mScarlet","EGFP")))

p3 <- ggplot(fig3_df, aes(x = label, y = mapped, fill = contig)) +
  geom_col(position = "dodge") +
  geom_text(aes(label = mapped),
            position = position_dodge(width = 0.9),
            vjust = -0.3, size = 3) +
  scale_fill_manual(values = tag_colors) +
  labs(title    = "Tag reads per sample — LVR035 (UMI deduplicated)",
       subtitle = "STAR alignment to hg38 + mScarlet + EGFP | after UMI dedup | * = negative controls",
       x = NULL, y = "Mapped reads (dedup)", fill = "Tag") +
  base_theme

ggsave("LVR035_Fig3_tags_mapped_dedup.svg", p3, width = 9, height = 5)
ggsave("LVR035_Fig3_tags_mapped_dedup.png", p3, width = 9, height = 5, dpi = 300)
cat("Fig3 saved\n")

# =============================================================================
# FIG 4: Evidence matrix — 6 columns (BC counts + BC x tag paired)
# =============================================================================
heat_df <- bc %>%
  select(sample, label, bc5_count, bc6_count) %>%
  left_join(
    bc_tag %>% select(sample, BC5_mScarlet, BC6_mScarlet,
                      BC5_EGFP, BC6_EGFP),
    by = "sample") %>%
  pivot_longer(-c(sample, label),
               names_to = "metric", values_to = "value") %>%
  mutate(
    metric = recode(metric,
      "bc5_count"    = "BC5\n(R1 total)",
      "bc6_count"    = "BC6\n(R1 total)",
      "BC5_mScarlet" = "BC5 +\nmScarlet",
      "BC6_mScarlet" = "BC6 +\nmScarlet",
      "BC5_EGFP"     = "BC5 +\nEGFP",
      "BC6_EGFP"     = "BC6 +\nEGFP"),
    metric = factor(metric, levels = c(
      "BC5\n(R1 total)", "BC6\n(R1 total)",
      "BC5 +\nmScarlet", "BC6 +\nmScarlet",
      "BC5 +\nEGFP",     "BC6 +\nEGFP")))

p4 <- ggplot(heat_df, aes(x = metric, y = label,
                           fill = log10(value + 1))) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = comma(value)), size = 3.5) +
  geom_vline(xintercept = 2.5, color = "grey30",
             linewidth = 1, linetype = "dashed") +
  scale_fill_gradient(low = "white", high = "#2166ac",
                      name = "log10(n+1)") +
  labs(title    = "Evidence matrix — LVR035",
       subtitle = "Left: R1 barcode totals | Right: paired BC+tag counts (UMI dedup) | * = negative controls",
       x = NULL, y = NULL) +
  theme_bw(base_size = 13) +
  theme(axis.text.x  = element_text(angle = 30, hjust = 1),
        plot.subtitle = element_text(size = 10, color = "grey40"))

ggsave("LVR035_Fig4_evidence_matrix.svg", p4, width = 11, height = 6)
ggsave("LVR035_Fig4_evidence_matrix.png", p4, width = 11, height = 6, dpi = 300)
cat("Fig4 saved\n")

# =============================================================================
# FIG 5: Specificity % correct barcode per tag
# =============================================================================
spec1_df <- bc_tag %>%
  filter(type == "real") %>%
  select(label, cell_line, expected_bc,
         pct_correct_mScarlet, pct_correct_EGFP) %>%
  pivot_longer(c(pct_correct_mScarlet, pct_correct_EGFP),
               names_to = "tag", values_to = "pct_correct") %>%
  mutate(tag = recode(tag,
    "pct_correct_mScarlet" = "mScarlet",
    "pct_correct_EGFP"     = "EGFP"),
    tag = factor(tag, levels = c("mScarlet","EGFP"))) %>%
  filter(!is.na(pct_correct))

p5 <- ggplot(spec1_df, aes(x = label, y = pct_correct, fill = tag)) +
  geom_col(position = "dodge") +
  geom_hline(yintercept = 50, linetype = "dashed",
             color = "grey50", linewidth = 0.7) +
  geom_text(aes(label = sprintf("%.1f%%", pct_correct)),
            position = position_dodge(width = 0.9),
            vjust = -0.3, size = 3.2) +
  annotate("text", x = 0.4, y = 53,
           label = "50% (random)", size = 3,
           color = "grey50", hjust = 0) +
  scale_fill_manual(values = tag_colors) +
  scale_y_continuous(limits = c(0, 115), breaks = seq(0, 100, 25)) +
  labs(title    = "Barcode specificity — % correct barcode per tag (UMI dedup)",
       subtitle = "BC5: s1,s4,s5,s7 | BC6: s2,s3 | dashed = 50% random expectation",
       x = NULL, y = "% reads with correct barcode", fill = "Tag") +
  base_theme

ggsave("LVR035_Fig5_pct_correct.svg", p5, width = 9, height = 5)
ggsave("LVR035_Fig5_pct_correct.png", p5, width = 9, height = 5, dpi = 300)
cat("Fig5 saved\n")

# =============================================================================
# FIG 6: Signal/noise ratio
# =============================================================================
spec2_df <- bc_tag %>%
  filter(type == "real") %>%
  select(label, cell_line, snr_mScarlet, snr_EGFP) %>%
  pivot_longer(c(snr_mScarlet, snr_EGFP),
               names_to = "tag", values_to = "snr") %>%
  mutate(tag = recode(tag,
    "snr_mScarlet" = "mScarlet",
    "snr_EGFP"     = "EGFP"),
    tag = factor(tag, levels = c("mScarlet","EGFP"))) %>%
  filter(!is.na(snr))

p6 <- ggplot(spec2_df, aes(x = label, y = snr, fill = tag)) +
  geom_col(position = "dodge") +
  geom_hline(yintercept = 1, linetype = "dashed",
             color = "grey50", linewidth = 0.7) +
  geom_text(aes(label = sprintf("%.1fx", snr)),
            position = position_dodge(width = 0.9),
            vjust = -0.3, size = 3) +
  annotate("text", x = 0.4, y = 1.1,
           label = "1x (no enrichment)", size = 3,
           color = "grey50", hjust = 0) +
  scale_fill_manual(values = tag_colors) +
  scale_y_continuous(trans  = "log10",
                     breaks = c(0.1, 1, 10, 100),
                     labels = c("0.1x","1x","10x","100x")) +
  labs(title    = "Barcode signal/noise ratio — LVR035 (UMI dedup)",
       subtitle = "SNR = correct BC reads / incorrect BC reads | log10 scale",
       x = NULL, y = "Signal / Noise (log10)", fill = "Tag") +
  base_theme

ggsave("LVR035_Fig6_snr.svg", p6, width = 9, height = 5)
ggsave("LVR035_Fig6_snr.png", p6, width = 9, height = 5, dpi = 300)
cat("Fig6 saved\n")

# =============================================================================
# FIG 7: Specificity heatmap normalized per tag
# =============================================================================
spec3_df <- bc_tag %>%
  filter(type == "real") %>%
  mutate(
    pct_BC5_mScarlet = ifelse(total_mScarlet>0, BC5_mScarlet/total_mScarlet*100, 0),
    pct_BC6_mScarlet = ifelse(total_mScarlet>0, BC6_mScarlet/total_mScarlet*100, 0),
    pct_BC5_EGFP     = ifelse(total_EGFP>0,     BC5_EGFP/total_EGFP*100,         0),
    pct_BC6_EGFP     = ifelse(total_EGFP>0,     BC6_EGFP/total_EGFP*100,         0)
  ) %>%
  select(label, expected_bc,
         pct_BC5_mScarlet, pct_BC6_mScarlet,
         pct_BC5_EGFP,     pct_BC6_EGFP) %>%
  pivot_longer(starts_with("pct_"),
               names_to = "combo", values_to = "pct") %>%
  mutate(
    combo = recode(combo,
      "pct_BC5_mScarlet" = "BC5 +\nmScarlet",
      "pct_BC6_mScarlet" = "BC6 +\nmScarlet",
      "pct_BC5_EGFP"     = "BC5 +\nEGFP",
      "pct_BC6_EGFP"     = "BC6 +\nEGFP"),
    combo = factor(combo, levels = c(
      "BC5 +\nmScarlet","BC6 +\nmScarlet",
      "BC5 +\nEGFP",    "BC6 +\nEGFP")),
    is_expected = case_when(
      expected_bc == "BC5" & combo %in% c("BC5 +\nmScarlet","BC5 +\nEGFP") ~ TRUE,
      expected_bc == "BC6" & combo %in% c("BC6 +\nmScarlet","BC6 +\nEGFP") ~ TRUE,
      TRUE ~ FALSE)
  )

p7 <- ggplot(spec3_df, aes(x = combo, y = label, fill = pct)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label    = sprintf("%.1f%%", pct),
                fontface = ifelse(is_expected, "bold", "plain")),
            size = 3.8) +
  geom_tile(data = filter(spec3_df, is_expected),
            aes(x = combo, y = label),
            fill = NA, color = "#e6550d", linewidth = 1.2) +
  scale_fill_gradient2(
    low = "white", mid = "#bdd7e7", high = "#2166ac",
    midpoint = 50, limits = c(0, 100),
    name = "% of tag reads") +
  geom_vline(xintercept = 2.5, color = "grey30",
             linewidth = 0.8, linetype = "dashed") +
  labs(title    = "Barcode specificity heatmap — normalized per tag (UMI dedup)",
       subtitle = "% = fraction of tag reads with each barcode | orange box = expected | bold = correct",
       x = NULL, y = NULL) +
  theme_bw(base_size = 13) +
  theme(axis.text.x   = element_text(angle = 30, hjust = 1),
        plot.subtitle  = element_text(size = 10, color = "grey40"))

ggsave("LVR035_Fig7_specificity_heatmap.svg", p7, width = 8, height = 5)
ggsave("LVR035_Fig7_specificity_heatmap.png", p7, width = 8, height = 5, dpi = 300)
cat("Fig7 saved\n")

# =============================================================================
# FIG 8: BC+tag grouped barplot
# =============================================================================
fig8_df <- bc_tag %>%
  filter(type == "real") %>%
  select(label, BC5_mScarlet, BC6_mScarlet, BC5_EGFP, BC6_EGFP) %>%
  pivot_longer(-label, names_to = "combo", values_to = "count") %>%
  mutate(
    combo = recode(combo,
      "BC5_mScarlet" = "BC5 + mScarlet",
      "BC6_mScarlet" = "BC6 + mScarlet",
      "BC5_EGFP"     = "BC5 + EGFP",
      "BC6_EGFP"     = "BC6 + EGFP"),
    combo = factor(combo, levels = c(
      "BC5 + mScarlet","BC6 + mScarlet",
      "BC5 + EGFP",    "BC6 + EGFP")))

p8 <- ggplot(fig8_df, aes(x = label, y = count, fill = combo)) +
  geom_col(position = "dodge") +
  geom_text(aes(label = count),
            position = position_dodge(width = 0.9),
            vjust = -0.3, size = 2.8) +
  scale_fill_manual(values = c(
    "BC5 + mScarlet" = "#d62728",
    "BC6 + mScarlet" = "#ff9896",
    "BC5 + EGFP"     = "#2ca02c",
    "BC6 + EGFP"     = "#98df8a")) +
  labs(title    = "Paired barcode + tag reads — LVR035 (UMI dedup)",
       subtitle = "R1 barcode matched to R2 tag alignment | UMI deduplicated",
       x = NULL, y = "Read pairs (dedup)", fill = NULL) +
  base_theme

ggsave("LVR035_Fig8_bc_tag_barplot.svg", p8, width = 11, height = 5)
ggsave("LVR035_Fig8_bc_tag_barplot.png", p8, width = 11, height = 5, dpi = 300)
cat("Fig8 saved\n")

# =============================================================================
# PRINT SUMMARY TABLES
# =============================================================================
cat("\n=== Alignment summary (dedup) ===\n")
idx %>%
  select(sample, type, contig, mapped) %>%
  pivot_wider(names_from = contig, values_from = mapped) %>%
  arrange(sample) %>% print(n = Inf)

cat("\n=== BC x Tag specificity ===\n")
bc_tag %>%
  filter(type == "real") %>%
  select(sample, cell_line, expected_bc,
         BC5_mScarlet, BC6_mScarlet, pct_correct_mScarlet, snr_mScarlet,
         BC5_EGFP,     BC6_EGFP,     pct_correct_EGFP,     snr_EGFP) %>%
  mutate(across(where(is.numeric), ~round(., 2))) %>%
  print(n = Inf)

cat("\nFigures saved (PNG + SVG):\n")
cat("  Fig1: barcode % R1\n")
cat("  Fig2: trimming stats\n")
cat("  Fig3: tag mapped reads (dedup)\n")
cat("  Fig4: evidence matrix 6 columns\n")
cat("  Fig5: % correct barcode per tag\n")
cat("  Fig6: signal/noise ratio\n")
cat("  Fig7: specificity heatmap normalized\n")
cat("  Fig8: BC+tag grouped barplot\n")
