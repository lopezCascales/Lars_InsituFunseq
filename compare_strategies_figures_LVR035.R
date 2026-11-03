
# compare_strategies_figures_LVR035.R
# Author script > Maria Teresa Lopez Cascales
# Associated to project > Lars van Roemburg et al.
# Rscript compare_strategies_figures_LVR035.R
# Directorio: ~/LabMembers/LARS/LVR035

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(tidyr)
  library(ggplot2)
  library(forcats)
})

setwd("~/LabMembers/LARS/LVR035")

sample_order <- c("s1","s2","s3","s4","s5","s7","s6","s8","s9")
label_order  <- c("s1","s2","s3","s4","s5","s7","s6*","s8*","s9*")

design <- tribble(
  ~sample, ~expected_bc, ~type,
  "s1", "BC5", "real", "s2", "BC6", "real",
  "s3", "BC6", "real", "s4", "BC5", "real",
  "s5", "BC5", "real", "s7", "BC5", "real",
  "s6", NA,    "negative_control",
  "s8", NA,    "negative_control",
  "s9", NA,    "negative_control"
)

strategies <- list(
  A = list(dir = "strategy_A_Q20_ML20", label = "Q20 + ML20\n(final pipeline)"),
  B = list(dir = "strategy_B_Q30_ML20", label = "Q30 + ML20"),
  C = list(dir = "strategy_C_Q30_ML30", label = "Q30 + ML30"),
  D = list(dir = "strategy_D_Q20_ML30", label = "Q20 + ML30")
)

# Load all strategies
load_strategy <- function(strat_id, strat_info) {
  trim <- read_tsv(file.path(strat_info$dir, "trimming_summary.tsv"),
                   show_col_types = FALSE) %>%
    mutate(strategy = strat_id, strategy_label = strat_info$label)
  idx  <- read_tsv(file.path(strat_info$dir, "idxstats_tags_summary.tsv"),
                   show_col_types = FALSE) %>%
    mutate(strategy = strat_id, strategy_label = strat_info$label)
  bc_tag <- read_tsv(file.path(strat_info$dir, "bc_tag_summary.tsv"),
                     show_col_types = FALSE) %>%
    mutate(strategy = strat_id, strategy_label = strat_info$label)
  list(trim = trim, idx = idx, bc_tag = bc_tag)
}

all_data <- lapply(names(strategies), function(s) load_strategy(s, strategies[[s]]))
names(all_data) <- names(strategies)

trim_all   <- bind_rows(lapply(all_data, `[[`, "trim"))
idx_all    <- bind_rows(lapply(all_data, `[[`, "idx"))
bc_tag_all <- bind_rows(lapply(all_data, `[[`, "bc_tag"))

# Factor ordering
strat_levels <- c("A","B","C","D")
strat_labels <- c("Q20 + ML20\n(final pipeline)",
                  "Q30 + ML20", "Q30 + ML30", "Q20 + ML30")

trim_all <- trim_all %>%
  mutate(
    sample = factor(sample, levels = sample_order),
    label  = ifelse(type == "negative_control",
                    paste0(sample, "*"), as.character(sample)),
    label  = factor(label, levels = label_order),
    strategy_label = factor(strategy_label, levels = strat_labels)
  )

idx_all <- idx_all %>%
  mutate(
    sample = factor(sample, levels = sample_order),
    label  = ifelse(type == "negative_control",
                    paste0(sample, "*"), as.character(sample)),
    label  = factor(label, levels = label_order),
    strategy_label = factor(strategy_label, levels = strat_labels)
  )

bc_tag_all <- bc_tag_all %>%
  left_join(design, by = c("sample","type")) %>%
  mutate(
    sample = factor(sample, levels = sample_order),
    label  = ifelse(type == "negative_control",
                    paste0(sample, "*"), as.character(sample)),
    label  = factor(label, levels = label_order),
    strategy_label = factor(strategy_label, levels = strat_labels),
    total_mScarlet = BC5_mScarlet + BC6_mScarlet,
    total_EGFP     = BC5_EGFP     + BC6_EGFP,
    correct_mScarlet = case_when(
      expected_bc == "BC5" ~ BC5_mScarlet,
      expected_bc == "BC6" ~ BC6_mScarlet,
      TRUE ~ NA_real_),
    correct_EGFP = case_when(
      expected_bc == "BC5" ~ BC5_EGFP,
      expected_bc == "BC6" ~ BC6_EGFP,
      TRUE ~ NA_real_),
    pct_correct_mScarlet = ifelse(total_mScarlet > 0,
                                  correct_mScarlet/total_mScarlet*100, NA),
    pct_correct_EGFP     = ifelse(total_EGFP > 0,
                                  correct_EGFP/total_EGFP*100, NA)
  )

base_theme <- theme_bw(base_size = 12) +
  theme(legend.position  = "top",
        strip.background = element_rect(fill = "#f0f0f0"),
        plot.subtitle    = element_text(size = 10, color = "grey40"))

# =============================================================================
# FIG 1: Reads passing trimming per strategy
# =============================================================================
p1 <- ggplot(trim_all %>% filter(type == "real"),
             aes(x = strategy_label, y = pct_passing, fill = strategy_label)) +
  geom_boxplot(alpha = 0.7, outlier.shape = NA) +
  geom_jitter(aes(label = sample), width = 0.15, size = 2.5) +
  geom_text(aes(label = sample), hjust = -0.3, size = 2.5) +
  scale_fill_brewer(palette = "Set2", guide = "none") +
  labs(title    = "% reads passing trimming — strategy comparison",
       subtitle = "Real samples only | each point = one sample",
       x = NULL, y = "% reads passing") +
  base_theme +
  theme(axis.text.x = element_text(angle = 0, hjust = 0.5))

ggsave("LVR035_Compare_Fig1_pct_passing.svg", p1, width = 9, height = 5)
ggsave("LVR035_Compare_Fig1_pct_passing.png", p1, width = 9, height = 5, dpi = 300)
cat("Fig1 saved\n")

# =============================================================================
# FIG 2: Total mapped reads per strategy (dedup) — mScarlet + EGFP
# =============================================================================
p2 <- ggplot(idx_all %>% filter(type == "real"),
             aes(x = strategy_label, y = mapped, fill = contig)) +
  geom_boxplot(alpha = 0.7, outlier.shape = NA,
               position = position_dodge(width = 0.8)) +
  geom_point(position = position_dodge(width = 0.8),
             size = 2, alpha = 0.8) +
  scale_fill_manual(values = c("mScarlet" = "#d62728", "EGFP" = "#2ca02c")) +
  labs(title    = "Tag mapped reads per strategy — LVR035 (UMI dedup)",
       subtitle = "Real samples only | mScarlet + EGFP",
       x = NULL, y = "Mapped reads (dedup)", fill = "Tag") +
  base_theme +
  theme(axis.text.x = element_text(angle = 0, hjust = 0.5))

ggsave("LVR035_Compare_Fig2_tag_mapped.svg", p2, width = 9, height = 5)
ggsave("LVR035_Compare_Fig2_tag_mapped.png", p2, width = 9, height = 5, dpi = 300)
cat("Fig2 saved\n")

# =============================================================================
# FIG 3: % reads passing per sample per strategy — heatmap
# =============================================================================
p3 <- ggplot(trim_all,
             aes(x = strategy_label, y = label, fill = pct_passing)) +
  geom_tile(color = "white", linewidth = 0.5) +
  geom_text(aes(label = sprintf("%.1f%%", pct_passing)), size = 3.5) +
  scale_fill_gradient(low = "white", high = "#2166ac",
                      name = "% passing") +
  labs(title    = "% reads passing trimming — all samples × all strategies",
       subtitle = "* = negative controls",
       x = NULL, y = NULL) +
  theme_bw(base_size = 12) +
  theme(axis.text.x  = element_text(angle = 30, hjust = 1),
        plot.subtitle = element_text(size = 10, color = "grey40"))

ggsave("LVR035_Compare_Fig3_trim_heatmap.svg", p3, width = 9, height = 6)
ggsave("LVR035_Compare_Fig3_trim_heatmap.png", p3, width = 9, height = 6, dpi = 300)
cat("Fig3 saved\n")

# =============================================================================
# FIG 4: mScarlet mapped reads per sample per strategy
# =============================================================================
p4 <- idx_all %>%
  filter(contig == "mScarlet") %>%
  ggplot(aes(x = label, y = mapped, fill = strategy_label)) +
  geom_col(position = "dodge") +
  geom_text(aes(label = mapped),
            position = position_dodge(width = 0.9),
            vjust = -0.3, size = 2.5) +
  scale_fill_brewer(palette = "Set2", name = "Strategy") +
  labs(title    = "mScarlet mapped reads per strategy — LVR035",
       subtitle = "UMI deduplicated | * = negative controls",
       x = NULL, y = "Mapped reads (dedup)") +
  base_theme +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("LVR035_Compare_Fig4_mScarlet_by_strategy.svg", p4, width = 11, height = 5)
ggsave("LVR035_Compare_Fig4_mScarlet_by_strategy.png", p4, width = 11, height = 5, dpi = 300)
cat("Fig4 saved\n")

# =============================================================================
# FIG 5: EGFP mapped reads per sample per strategy
# =============================================================================
p5 <- idx_all %>%
  filter(contig == "EGFP") %>%
  ggplot(aes(x = label, y = mapped, fill = strategy_label)) +
  geom_col(position = "dodge") +
  geom_text(aes(label = mapped),
            position = position_dodge(width = 0.9),
            vjust = -0.3, size = 2.5) +
  scale_fill_brewer(palette = "Set2", name = "Strategy") +
  labs(title    = "EGFP mapped reads per strategy — LVR035",
       subtitle = "UMI deduplicated | * = negative controls",
       x = NULL, y = "Mapped reads (dedup)") +
  base_theme +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("LVR035_Compare_Fig5_EGFP_by_strategy.svg", p5, width = 11, height = 5)
ggsave("LVR035_Compare_Fig5_EGFP_by_strategy.png", p5, width = 11, height = 5, dpi = 300)
cat("Fig5 saved\n")

# =============================================================================
# FIG 6: Specificity % correct per strategy — faceted by tag
# =============================================================================
spec_df <- bc_tag_all %>%
  filter(type == "real") %>%
  select(label, strategy_label, pct_correct_mScarlet, pct_correct_EGFP) %>%
  pivot_longer(c(pct_correct_mScarlet, pct_correct_EGFP),
               names_to = "tag", values_to = "pct_correct") %>%
  mutate(tag = recode(tag,
    "pct_correct_mScarlet" = "mScarlet",
    "pct_correct_EGFP"     = "EGFP")) %>%
  filter(!is.na(pct_correct))

p6 <- ggplot(spec_df, aes(x = strategy_label, y = pct_correct,
                           fill = strategy_label)) +
  geom_boxplot(alpha = 0.7, outlier.shape = NA) +
  geom_jitter(width = 0.1, size = 2.5) +
  geom_hline(yintercept = 50, linetype = "dashed",
             color = "grey50", linewidth = 0.7) +
  facet_wrap(~tag) +
  scale_fill_brewer(palette = "Set2", guide = "none") +
  scale_y_continuous(limits = c(0, 110), breaks = seq(0, 100, 25)) +
  labs(title    = "Barcode specificity % correct — strategy comparison",
       subtitle = "dashed = 50% random | real samples only",
       x = NULL, y = "% reads with correct barcode") +
  base_theme +
  theme(axis.text.x = element_text(angle = 30, hjust = 1))

ggsave("LVR035_Compare_Fig6_specificity.svg", p6, width = 10, height = 5)
ggsave("LVR035_Compare_Fig6_specificity.png", p6, width = 10, height = 5, dpi = 300)
cat("Fig6 saved\n")

# =============================================================================
# SUMMARY TABLE
# =============================================================================
cat("\n=== Strategy comparison summary (real samples, mean across samples) ===\n")
trim_all %>%
  filter(type == "real") %>%
  group_by(strategy_label) %>%
  summarise(
    mean_pct_passing = round(mean(pct_passing), 1),
    mean_too_short   = round(mean(too_short), 0),
    .groups = "drop"
  ) %>%
  print()

cat("\n=== Mean tag reads per strategy (real samples) ===\n")
idx_all %>%
  filter(type == "real") %>%
  group_by(strategy_label, contig) %>%
  summarise(mean_mapped = round(mean(mapped), 1), .groups = "drop") %>%
  pivot_wider(names_from = contig, values_from = mean_mapped) %>%
  print()

cat("\n=== Mean specificity % correct per strategy (real samples) ===\n")
bc_tag_all %>%
  filter(type == "real") %>%
  group_by(strategy_label) %>%
  summarise(
    mean_pct_mScarlet = round(mean(pct_correct_mScarlet, na.rm = TRUE), 1),
    mean_pct_EGFP     = round(mean(pct_correct_EGFP,     na.rm = TRUE), 1),
    .groups = "drop"
  ) %>%
  print()

cat("\nAll figures saved to ~/LabMembers/LARS/LVR035/\n")
