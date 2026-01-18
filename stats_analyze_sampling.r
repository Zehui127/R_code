# Stratified sampling check for cardio_tolerance_moderate significance
# Reuses objects from stats_analyze_new.r

suppressPackageStartupMessages({
  library(dplyr)
  library(survey)
  library(survival)
  library(tibble)
})

base_dir <- Sys.getenv("NHANES_BASE_DIR", "/home/ubuntu/R_code")
source(file.path(base_dir, "stats_analyze_new.r"))

set.seed(123)

stratified_base_df <- df_final %>%
  filter(
    has_metabolic == 1,
    !is.na(permth_int),
    !is.na(death),
    !is.na(PA_active_binary),
    !is.na(cardio_group),
    !is.na(TyG_ABSI),
    !is.na(WTMEC10YR),
    !is.na(strata_cycle),
    !is.na(psu_cycle)
  ) %>%
  mutate(strata_joint = interaction(PA_active_binary, cardio_group, drop = TRUE))

strata_counts <- table(stratified_base_df$strata_joint)
min_per_stratum <- min(strata_counts)
if (!is.finite(min_per_stratum) || min_per_stratum <= 0) {
  stop("Stratified sampling failed: empty stratum detected.")
}

n_per_stratum <- max(10, floor(min_per_stratum * 0.8))

sample_stratified <- function(df, strata_col, n_per) {
  df %>%
    group_by(.data[[strata_col]]) %>%
    group_modify(~ slice_sample(.x, n = min(n_per, nrow(.x)), replace = FALSE)) %>%
    ungroup()
}

extract_p <- function(fit, pattern) {
  coefs <- tryCatch(summary(fit)$coefficients, error = function(e) NULL)
  if (is.null(coefs)) return(NA_real_)
  idx <- grep(pattern, rownames(coefs))
  if (length(idx) == 0) return(NA_real_)
  as.numeric(coefs[idx[1], "Pr(>|z|)"])
}

B <- 200
strat_results <- lapply(seq_len(B), function(i) {
  sampled_df <- sample_stratified(stratified_base_df, "strata_joint", n_per_stratum)
  sampled_design <- svydesign(
    id = ~psu_cycle,
    strata = ~strata_cycle,
    weights = ~WTMEC10YR,
    nest = TRUE,
    data = sampled_df
  )
  fit <- tryCatch(
    svycoxph(
      Surv(permth_int, death) ~ PA_active_binary * cardio_group +
        TyG_ABSI + RIDAGEYR + RIAGENDR + CKD_stage + BMXBMI,
      design = sampled_design
    ),
    error = function(e) NULL
  )
  if (is.null(fit)) {
    return(tibble(p_cardio = NA_real_, p_interaction = NA_real_))
  }
  tibble(
    p_cardio = extract_p(fit, "^cardio_group"),
    p_interaction = extract_p(fit, "PA_active_binary:cardio_group")
  )
}) %>% bind_rows()

valid_cardio <- !is.na(strat_results$p_cardio)
valid_inter <- !is.na(strat_results$p_interaction)

cat("\n===== 分层抽样稳定性检验 (B=", B, ") =====\n", sep = "")
cat("每层抽样数: ", n_per_stratum, " (最小层样本 ", min_per_stratum, ")\n", sep = "")
cat("cardio_group 主效应显著比例 (p<0.05): ",
    round(mean(strat_results$p_cardio[valid_cardio] < 0.05), 3), "\n", sep = "")
cat("交互项显著比例 (p<0.05): ",
    round(mean(strat_results$p_interaction[valid_inter] < 0.05), 3), "\n", sep = "")
cat("cardio_group 主效应中位 p 值: ",
    round(median(strat_results$p_cardio[valid_cardio], na.rm = TRUE), 4), "\n", sep = "")
cat("交互项中位 p 值: ",
    round(median(strat_results$p_interaction[valid_inter], na.rm = TRUE), 4), "\n", sep = "")
