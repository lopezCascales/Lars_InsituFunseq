# =============================================================================
# compare_specificity_LVR035.R
# Adapta plots_LVR035_UMI.R para comparar las 4 estrategias de trimming
# Misma lógica de especificidad que el script original:
#   correct_mScarlet = BC esperado del sample en mScarlet
#   correct_EGFP     = BC esperado del sample en EGFP
# =============================================================================

suppressPackageStartupMessages({
  library(readr); library(dplyr); library(tidyr)
  library(ggplot2); library(ggrepel)
  library(forcats); library(scales)
})

setwd("~/LabMembers/LARS/LVR035")

# =============================================================================
# CONSTANTS
# =============================================================================
sample_order <- c("s1","s2","s3","s4","s5","s7","s6","s8","s9")
label_order  <- c("s1","s2","s3","s4","s5","s7","s6*","s8*","s9*")

strat_labels <- c(
  "A: Q20+ML20\n(final pipeline)",
  "B: Q30+ML20",
  "C: Q30+ML30",
  "D: Q20+ML30"
)

strat_colors <- c(
  "A: Q20+ML20\n(final pipeline)" = "#1f77b4",
  "B: Q30+ML20"                   = "#ff7f0e",
  "C: Q30+ML30"                   = "#2ca02c",
  "D: Q20+ML30"                   = "#d62728"
)

tag_colors <- c("mScarlet" = "#d62728", "EGFP" = "#2ca02c")

design <- tribble(
  ~sample, ~expected_bc, ~cell_line,
  "s1","BC5","U2OS mScarlet",
  "s2","BC6","BLM EGFP",
  "s3","BC6","BLM EGFP",
  "s4","BC5","U2OS mScarlet",
  "s5","BC5","U2OS mScarlet",
  "s7","BC5","U2OS mScarlet",
  "s6", NA_character_,"negative control",
  "s8", NA_character_,"negative control",
  "s9", NA_character_,"negative control"
)

strategies <- list(
  A = list(dir="strategy_A_Q20_ML20",
           label="A: Q20+ML20\n(final pipeline)", quality=20, minlen=20),
  B = list(dir="strategy_B_Q30_ML20",
           label="B: Q30+ML20", quality=30, minlen=20),
  C = list(dir="strategy_C_Q30_ML30",
           label="C: Q30+ML30", quality=30, minlen=30),
  D = list(dir="strategy_D_Q20_ML30",
           label="D: Q20+ML30", quality=20, minlen=30)
)

make_labels <- function(df) {
  df %>% mutate(
    sample = factor(sample, levels = sample_order),
    label  = ifelse(type == "negative_control",
                    paste0(sample, "*"), as.character(sample)),
    label  = factor(label, levels = label_order)
  )
}

# =============================================================================
# LOAD ALL STRATEGIES — same logic as plots_LVR035_UMI.R
# =============================================================================
load_bc_tag <- function(sid, sinfo) {
  path <- file.path(sinfo$dir, "bc_tag_summary.tsv")
  if (!file.exists(path)) { warning("Not found: ", path); return(NULL) }
  read_tsv(path, show_col_types=FALSE) %>%
    left_join(design, by="sample") %>%
    make_labels() %>%
    mutate(
      strategy_id    = sid,
      strategy_label = sinfo$label,
      quality        = sinfo$quality,
      minlen         = sinfo$minlen,
      # same formulas as original script
      total_mScarlet     = BC5_mScarlet + BC6_mScarlet,
      total_EGFP         = BC5_EGFP     + BC6_EGFP,
      correct_mScarlet   = case_when(expected_bc=="BC5" ~ BC5_mScarlet,
                                     expected_bc=="BC6" ~ BC6_mScarlet,
                                     TRUE ~ NA_real_),
      incorrect_mScarlet = case_when(expected_bc=="BC5" ~ BC6_mScarlet,
                                     expected_bc=="BC6" ~ BC5_mScarlet,
                                     TRUE ~ NA_real_),
      correct_EGFP       = case_when(expected_bc=="BC5" ~ BC5_EGFP,
                                     expected_bc=="BC6" ~ BC6_EGFP,
                                     TRUE ~ NA_real_),
      incorrect_EGFP     = case_when(expected_bc=="BC5" ~ BC6_EGFP,
                                     expected_bc=="BC6" ~ BC5_EGFP,
                                     TRUE ~ NA_real_),
      pct_correct_mScarlet = ifelse(total_mScarlet > 0,
                                    correct_mScarlet/total_mScarlet*100, NA),
      pct_correct_EGFP     = ifelse(total_EGFP > 0,
                                    correct_EGFP/total_EGFP*100, NA),
      snr_mScarlet = ifelse(!is.na(incorrect_mScarlet) & incorrect_mScarlet > 0,
                            correct_mScarlet/incorrect_mScarlet, NA),
      snr_EGFP     = ifelse(!is.na(incorrect_EGFP) & incorrect_EGFP > 0,
                            correct_EGFP/incorrect_EGFP, NA),
      # normalized % per tag (for heatmap Fig7 style)
      pct_BC5_mScarlet = ifelse(total_mScarlet>0, BC5_mScarlet/total_mScarlet*100, 0),
      pct_BC6_mScarlet = ifelse(total_mScarlet>0, BC6_mScarlet/total_mScarlet*100, 0),
      pct_BC5_EGFP     = ifelse(total_EGFP>0,     BC5_EGFP/total_EGFP*100, 0),
      pct_BC6_EGFP     = ifelse(total_EGFP>0,     BC6_EGFP/total_EGFP*100, 0)
    )
}

bc_tag_all <- bind_rows(lapply(names(strategies),
                               function(s) load_bc_tag(s, strategies[[s]]))) %>%
  mutate(strategy_label = factor(strategy_label, levels=strat_labels))

# Strategy A for single-strategy plots (same as original)
bc_tag_A <- bc_tag_all %>% filter(strategy_id == "A")

cat("Data loaded OK\n")
cat("Strategies:", paste(unique(bc_tag_all$strategy_label), collapse=" | "), "\n")
cat("Samples:", paste(levels(bc_tag_all$sample), collapse=" "), "\n\n")

# =============================================================================
# SAVE FUNCTION — PNG, SVG, TIFF, PDF
# =============================================================================
save_all <- function(p, name, w, h) {
  ggsave(paste0(name,".png"),  p, width=w, height=h, dpi=300)
  ggsave(paste0(name,".svg"),  p, width=w, height=h)
  ggsave(paste0(name,".tiff"), p, width=w, height=h, dpi=300, compression="lzw")
  ggsave(paste0(name,".pdf"),  p, width=w, height=h, device=cairo_pdf)
  cat("Saved:", name, "\n")
}

base_theme <- theme_bw(base_size=13) +
  theme(axis.text.x    = element_text(angle=45, hjust=1),
        legend.position = "top",
        plot.subtitle   = element_text(size=10, color="grey40"))

# =============================================================================
# FIG A: BC+tag barplot — Strategy A (same as Fig8 original)
# =============================================================================
figA_df <- bc_tag_A %>%
  filter(type == "real") %>%
  select(label, BC5_mScarlet, BC6_mScarlet, BC5_EGFP, BC6_EGFP) %>%
  pivot_longer(-label, names_to="combo", values_to="count") %>%
  mutate(
    combo = recode(combo,
      "BC5_mScarlet"="BC5 + mScarlet","BC6_mScarlet"="BC6 + mScarlet",
      "BC5_EGFP"    ="BC5 + EGFP",    "BC6_EGFP"    ="BC6 + EGFP"),
    combo = factor(combo, levels=c(
      "BC5 + mScarlet","BC6 + mScarlet","BC5 + EGFP","BC6 + EGFP")))

pA <- ggplot(figA_df, aes(x=label, y=count, fill=combo)) +
  geom_col(position="dodge") +
  geom_text(aes(label=count),
            position=position_dodge(width=0.9),
            vjust=-0.3, size=2.8) +
  scale_fill_manual(values=c(
    "BC5 + mScarlet"="#d62728","BC6 + mScarlet"="#ff9896",
    "BC5 + EGFP"    ="#2ca02c","BC6 + EGFP"    ="#98df8a")) +
  labs(title    = "Paired barcode + tag reads — LVR035 (UMI dedup, Strategy A)",
       subtitle = "R1 barcode matched to R2 tag alignment | BC5: s1,s4,s5,s7 | BC6: s2,s3",
       x=NULL, y="Read pairs (dedup)", fill=NULL) +
  base_theme

save_all(pA, "LVR035_Spec_Fig1_bc_tag_barplot_StratA", 11, 5)

# =============================================================================
# FIG B: % correct BC per tag — Strategy A (same as Fig5 original)
# =============================================================================
figB_df <- bc_tag_A %>%
  filter(type == "real") %>%
  select(label, cell_line, expected_bc,
         pct_correct_mScarlet, pct_correct_EGFP) %>%
  pivot_longer(c(pct_correct_mScarlet, pct_correct_EGFP),
               names_to="tag", values_to="pct_correct") %>%
  mutate(tag = factor(recode(tag,
    "pct_correct_mScarlet"="mScarlet",
    "pct_correct_EGFP"    ="EGFP"),
    levels=c("mScarlet","EGFP"))) %>%
  filter(!is.na(pct_correct))

pB <- ggplot(figB_df, aes(x=label, y=pct_correct, fill=tag)) +
  geom_col(position="dodge") +
  geom_hline(yintercept=50, linetype="dashed", color="grey50", linewidth=0.7) +
  geom_text(aes(label=sprintf("%.1f%%", pct_correct)),
            position=position_dodge(width=0.9),
            vjust=-0.3, size=3.2) +
  annotate("text", x=0.4, y=53, label="50% (random)",
           size=3, color="grey50", hjust=0) +
  scale_fill_manual(values=tag_colors) +
  scale_y_continuous(limits=c(0,115), breaks=seq(0,100,25)) +
  labs(title    = "Barcode specificity — % correct barcode per tag (UMI dedup, Strategy A)",
       subtitle = "BC5: s1,s4,s5,s7 | BC6: s2,s3 | dashed = 50% random expectation",
       x=NULL, y="% reads with correct barcode", fill="Tag") +
  base_theme

save_all(pB, "LVR035_Spec_Fig2_pct_correct_StratA", 9, 5)

# =============================================================================
# FIG C: SNR per tag — Strategy A (same as Fig6 original)
# =============================================================================
figC_df <- bc_tag_A %>%
  filter(type == "real") %>%
  select(label, cell_line, snr_mScarlet, snr_EGFP) %>%
  pivot_longer(c(snr_mScarlet, snr_EGFP),
               names_to="tag", values_to="snr") %>%
  mutate(tag = factor(recode(tag,
    "snr_mScarlet"="mScarlet","snr_EGFP"="EGFP"),
    levels=c("mScarlet","EGFP"))) %>%
  filter(!is.na(snr))

pC <- ggplot(figC_df, aes(x=label, y=snr, fill=tag)) +
  geom_col(position="dodge") +
  geom_hline(yintercept=1, linetype="dashed", color="grey50", linewidth=0.7) +
  geom_text(aes(label=sprintf("%.1fx", snr)),
            position=position_dodge(width=0.9),
            vjust=-0.3, size=3) +
  annotate("text", x=0.4, y=1.1, label="1x (no enrichment)",
           size=3, color="grey50", hjust=0) +
  scale_fill_manual(values=tag_colors) +
  scale_y_continuous(trans="log10",
                     breaks=c(0.1,1,10,100),
                     labels=c("0.1x","1x","10x","100x")) +
  labs(title    = "Barcode signal/noise ratio — LVR035 (UMI dedup, Strategy A)",
       subtitle = "SNR = correct BC reads / incorrect BC reads | log10 scale",
       x=NULL, y="Signal / Noise (log10)", fill="Tag") +
  base_theme

save_all(pC, "LVR035_Spec_Fig3_snr_StratA", 9, 5)

# =============================================================================
# FIG D: Specificity heatmap normalized — Strategy A (same as Fig7 original)
# =============================================================================
figD_df <- bc_tag_A %>%
  filter(type == "real") %>%
  select(label, expected_bc,
         pct_BC5_mScarlet, pct_BC6_mScarlet,
         pct_BC5_EGFP, pct_BC6_EGFP) %>%
  pivot_longer(starts_with("pct_"),
               names_to="combo", values_to="pct") %>%
  mutate(
    combo = recode(combo,
      "pct_BC5_mScarlet"="BC5 +\nmScarlet","pct_BC6_mScarlet"="BC6 +\nmScarlet",
      "pct_BC5_EGFP"    ="BC5 +\nEGFP",    "pct_BC6_EGFP"    ="BC6 +\nEGFP"),
    combo = factor(combo, levels=c(
      "BC5 +\nmScarlet","BC6 +\nmScarlet",
      "BC5 +\nEGFP",    "BC6 +\nEGFP")),
    is_expected = case_when(
      expected_bc=="BC5" & combo %in% c("BC5 +\nmScarlet","BC5 +\nEGFP") ~ TRUE,
      expected_bc=="BC6" & combo %in% c("BC6 +\nmScarlet","BC6 +\nEGFP") ~ TRUE,
      TRUE ~ FALSE)
  )

pD <- ggplot(figD_df, aes(x=combo, y=label, fill=pct)) +
  geom_tile(color="white", linewidth=0.6) +
  geom_text(aes(label    = sprintf("%.1f%%", pct),
                fontface = ifelse(is_expected, "bold", "plain")),
            size=3.8) +
  geom_tile(data=filter(figD_df, is_expected),
            aes(x=combo, y=label),
            fill=NA, color="#e6550d", linewidth=1.2) +
  scale_fill_gradient2(low="white", mid="#bdd7e7", high="#2166ac",
                       midpoint=50, limits=c(0,100),
                       name="% of tag reads") +
  geom_vline(xintercept=2.5, color="grey30",
             linewidth=0.8, linetype="dashed") +
  labs(title    = "Barcode specificity heatmap — normalized per tag (UMI dedup, Strategy A)",
       subtitle = "% = fraction of tag reads with each barcode | orange box = expected | bold = correct",
       x=NULL, y=NULL) +
  theme_bw(base_size=13) +
  theme(axis.text.x  = element_text(angle=30, hjust=1),
        plot.subtitle = element_text(size=10, color="grey40"))

save_all(pD, "LVR035_Spec_Fig4_heatmap_normalized_StratA", 8, 5)

# =============================================================================
# FIG E: % correct BC — ALL 4 STRATEGIES, faceted by tag
# same style as Fig5/FigB but showing all strategies
# =============================================================================
figE_df <- bc_tag_all %>%
  filter(type == "real") %>%
  select(label, strategy_label, expected_bc,
         pct_correct_mScarlet, pct_correct_EGFP) %>%
  pivot_longer(c(pct_correct_mScarlet, pct_correct_EGFP),
               names_to="tag", values_to="pct_correct") %>%
  mutate(tag = factor(recode(tag,
    "pct_correct_mScarlet"="mScarlet",
    "pct_correct_EGFP"    ="EGFP"),
    levels=c("mScarlet","EGFP"))) %>%
  filter(!is.na(pct_correct))

pE <- ggplot(figE_df, aes(x=label, y=pct_correct, fill=strategy_label)) +
  geom_col(position="dodge") +
  geom_hline(yintercept=50, linetype="dashed", color="grey50", linewidth=0.7) +
  geom_text(aes(label=sprintf("%.1f%%", pct_correct)),
            position=position_dodge(width=0.9),
            vjust=-0.4, size=2.3) +
  scale_fill_manual(values=strat_colors, name="Strategy") +
  scale_y_continuous(limits=c(0,120), breaks=seq(0,100,25)) +
  facet_wrap(~tag, ncol=1) +
  labs(title    = "Barcode specificity — % correct barcode per tag × strategy",
       subtitle = "BC5: s1,s4,s5,s7 | BC6: s2,s3 | dashed = 50% random",
       x=NULL, y="% reads with correct barcode") +
  base_theme

save_all(pE, "LVR035_Spec_Fig5_pct_correct_4strategies", 11, 8)

# =============================================================================
# FIG F: SNR — ALL 4 STRATEGIES, faceted by tag
# =============================================================================
figF_df <- bc_tag_all %>%
  filter(type == "real") %>%
  select(label, strategy_label, snr_mScarlet, snr_EGFP) %>%
  pivot_longer(c(snr_mScarlet, snr_EGFP),
               names_to="tag", values_to="snr") %>%
  mutate(tag = factor(recode(tag,
    "snr_mScarlet"="mScarlet","snr_EGFP"="EGFP"),
    levels=c("mScarlet","EGFP"))) %>%
  filter(!is.na(snr))

pF <- ggplot(figF_df, aes(x=label, y=snr, fill=strategy_label)) +
  geom_col(position="dodge") +
  geom_hline(yintercept=1, linetype="dashed", color="grey50", linewidth=0.7) +
  geom_text(aes(label=sprintf("%.1fx", snr)),
            position=position_dodge(width=0.9),
            vjust=-0.4, size=2.2) +
  scale_fill_manual(values=strat_colors, name="Strategy") +
  scale_y_continuous(trans="log10",
                     breaks=c(0.1,1,10,100),
                     labels=c("0.1x","1x","10x","100x")) +
  facet_wrap(~tag, ncol=1) +
  labs(title    = "Barcode signal/noise ratio — LVR035 × 4 strategies",
       subtitle = "SNR = correct BC / incorrect BC | log10 scale | dashed = 1x (no enrichment)",
       x=NULL, y="Signal / Noise (log10)") +
  base_theme

save_all(pF, "LVR035_Spec_Fig6_snr_4strategies", 11, 8)

# =============================================================================
# FIG G: Specificity heatmap normalized — ALL 4 STRATEGIES
# same style as Fig7/FigD but 4 columns of strategies per tag
# =============================================================================
figG_df <- bc_tag_all %>%
  filter(type == "real") %>%
  select(label, strategy_label, expected_bc,
         pct_BC5_mScarlet, pct_BC6_mScarlet,
         pct_BC5_EGFP,     pct_BC6_EGFP) %>%
  pivot_longer(starts_with("pct_"),
               names_to="combo", values_to="pct") %>%
  mutate(
    combo = recode(combo,
      "pct_BC5_mScarlet"="BC5 +\nmScarlet","pct_BC6_mScarlet"="BC6 +\nmScarlet",
      "pct_BC5_EGFP"    ="BC5 +\nEGFP",    "pct_BC6_EGFP"    ="BC6 +\nEGFP"),
    combo = factor(combo, levels=c(
      "BC5 +\nmScarlet","BC6 +\nmScarlet",
      "BC5 +\nEGFP",    "BC6 +\nEGFP")),
    is_expected = case_when(
      expected_bc=="BC5" & combo %in% c("BC5 +\nmScarlet","BC5 +\nEGFP") ~ TRUE,
      expected_bc=="BC6" & combo %in% c("BC6 +\nmScarlet","BC6 +\nEGFP") ~ TRUE,
      TRUE ~ FALSE)
  )

pG <- ggplot(figG_df, aes(x=strategy_label, y=label, fill=pct)) +
  geom_tile(color="white", linewidth=0.5) +
  geom_text(aes(label    = sprintf("%.1f%%", pct),
                fontface = ifelse(is_expected, "bold", "plain")),
            size=3.2) +
  geom_tile(data=filter(figG_df, is_expected),
            aes(x=strategy_label, y=label),
            fill=NA, color="#e6550d", linewidth=1.2) +
  scale_fill_gradient2(low="white", mid="#bdd7e7", high="#2166ac",
                       midpoint=50, limits=c(0,100),
                       name="% of tag reads") +
  facet_wrap(~combo, nrow=1) +
  labs(title    = "Barcode specificity heatmap — normalized per tag × 4 strategies",
       subtitle = "% = fraction of tag reads with each barcode | orange box = expected | bold = correct",
       x=NULL, y=NULL) +
  theme_bw(base_size=12) +
  theme(axis.text.x   = element_text(angle=30, hjust=1),
        strip.background = element_rect(fill="#f5f5f5"),
        strip.text    = element_text(face="bold"),
        plot.subtitle = element_text(size=9, color="grey40"),
        plot.title    = element_text(face="bold", size=13))

save_all(pG, "LVR035_Spec_Fig7_heatmap_4strategies", 14, 6)

# =============================================================================
# FIG H: % correct BC — heatmap style (naranja, 4 strategies × sample × tag)
# same style as image5 in conversation
# =============================================================================
figH_df <- bc_tag_all %>%
  filter(type == "real") %>%
  select(label, strategy_label,
         pct_correct_mScarlet, pct_correct_EGFP) %>%
  pivot_longer(c(pct_correct_mScarlet, pct_correct_EGFP),
               names_to="tag", values_to="pct_correct") %>%
  mutate(tag = factor(recode(tag,
    "pct_correct_mScarlet"="mScarlet",
    "pct_correct_EGFP"    ="EGFP"),
    levels=c("mScarlet","EGFP")),
    label = factor(label, levels=rev(c("s1","s2","s3","s4","s5","s7")))
  ) %>%
  filter(!is.na(pct_correct))

pH <- ggplot(figH_df, aes(x=strategy_label, y=label, fill=pct_correct)) +
  geom_tile(color="white", linewidth=0.5) +
  geom_text(aes(label=sprintf("%.1f%%", pct_correct)), size=3.4) +
  scale_fill_gradient2(low="#f7f7f7", mid="#fdae61", high="#d73027",
                       midpoint=70, limits=c(0,100),
                       name="% correct BC") +
  facet_wrap(~tag, ncol=2) +
  labs(title    = "Barcode specificity — % correct BC per tag × 4 strategies",
       subtitle = "Correct = BC matches expected cell line | BC5: s1,s4,s5,s7 | BC6: s2,s3",
       x=NULL, y=NULL) +
  theme_bw(base_size=12) +
  theme(axis.text.x   = element_text(angle=30, hjust=1),
        strip.background = element_rect(fill="#f5f5f5"),
        strip.text    = element_text(face="bold", size=12),
        plot.title    = element_text(face="bold", size=13),
        plot.subtitle = element_text(size=9, color="grey40"))

save_all(pH, "LVR035_Spec_Fig8_heatmap_orange_4strategies", 11, 6)

# =============================================================================
# PRINT SUMMARY TABLES
# =============================================================================
cat("\n=== BC x Tag specificity — all strategies ===\n")
bc_tag_all %>%
  filter(type == "real") %>%
  select(sample, strategy_label, cell_line, expected_bc,
         BC5_mScarlet, BC6_mScarlet, pct_correct_mScarlet, snr_mScarlet,
         BC5_EGFP,     BC6_EGFP,     pct_correct_EGFP,     snr_EGFP) %>%
  mutate(across(where(is.numeric), ~round(., 2))) %>%
  arrange(sample, strategy_label) %>%
  print(n=Inf)

cat("\n=== Mean specificity per strategy (real samples) ===\n")
bc_tag_all %>%
  filter(type == "real") %>%
  group_by(strategy_label) %>%
  summarise(
    mean_pct_mScarlet = round(mean(pct_correct_mScarlet, na.rm=TRUE), 1),
    mean_pct_EGFP     = round(mean(pct_correct_EGFP,     na.rm=TRUE), 1),
    mean_snr_mScarlet = round(mean(snr_mScarlet, na.rm=TRUE), 1),
    mean_snr_EGFP     = round(mean(snr_EGFP,     na.rm=TRUE), 1),
    .groups="drop"
  ) %>%
  print()

cat("\nFigures saved (PNG, SVG, TIFF, PDF):\n")
cat("  Fig1: BC+tag barplot — Strategy A\n")
cat("  Fig2: % correct BC per tag — Strategy A\n")
cat("  Fig3: SNR per tag — Strategy A\n")
cat("  Fig4: Heatmap normalized — Strategy A\n")
cat("  Fig5: % correct BC — 4 strategies faceted\n")
cat("  Fig6: SNR — 4 strategies faceted\n")
cat("  Fig7: Heatmap normalized — 4 strategies\n")
cat("  Fig8: Heatmap orange % correct — 4 strategies\n")
