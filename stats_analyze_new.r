required_packages <- c(
  "haven",
  "dplyr",
  "readxl",
  "writexl",
  "cmprsk",
  "ordinal",
  "VGAM",
  "broom",
  "ggplot2",
  "survey",
  "survival",
  "jtools"
)

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org")
  }
  library(pkg, character.only = TRUE)
}
options(survey.lonely.psu = "adjust")
rm(list = ls())
base_dir <- Sys.getenv("NHANES_BASE_DIR", "/home/ubuntu/R_code")
folder_path <- file.path(base_dir, "2015-2016")
xpt_files <- list.files(folder_path, pattern = "\\.xpt$", full.names = TRUE)
all_data <- xpt_files %>%
  lapply(read_xpt) %>%
  Reduce(function(x, y) full_join(x, y, by = "SEQN"), .)
data_20152016 <- all_data[c(
  "SEQN",
  "RIDAGEYR", "RIAGENDR", "RIDRETH1","RIDRETH3", "LBXSCR", "PAQ605", "PAQ610",
  "PAD615", "PAQ620", "PAQ625", "PAD630", "PAQ635", "PAQ640",
  "PAD645", "PAQ650", "PAQ655", "PAD660", "PAQ665", "PAQ670",
  "PAD675","PFQ051","PFQ059","PFQ061B", "PFQ061C","PFQ063A", "PFQ063B", "PFQ063C", "PFQ063D",
  "PFQ063E", "MCQ160C", "MCQ160B","MCQ160D","MCQ160F","MCQ160E","DIQ010","BMXBMI","BPQ020","BPQ030","URDACT","LBXGLU","LBXGH",
  "BPXSY1","BPXDI1","BPQ050A","BPQ040A","LBDGLTSI","DIQ070","DIQ050","WTMEC2YR",
  "SMQ020","SMQ040","ALQ101","ALQ130","BMXWAIST","BMXWT","BMXHT","LBXSTR","SDMVPSU","SDMVSTRA","LBXHGB","LBXWBCSI"
)]

folder_path <- file.path(base_dir, "2013-2014")
xpt_files <- list.files(folder_path, pattern = "\\.xpt$", full.names = TRUE)
all_data <- xpt_files %>%
  lapply(read_xpt) %>%
  Reduce(function(x, y) full_join(x, y, by = "SEQN"), .)
data_20132014 <- all_data[c(
  "SEQN",
  "RIDAGEYR", "RIAGENDR", "RIDRETH1","RIDRETH3", "LBXSCR", "PAQ605", "PAQ610",
  "PAD615", "PAQ620", "PAQ625", "PAD630", "PAQ635", "PAQ640",
  "PAD645", "PAQ650", "PAQ655", "PAD660", "PAQ665", "PAQ670",
  "PAD675","PFQ051","PFQ059", "PFQ061B","PFQ061C", "PFQ063A", "PFQ063B", "PFQ063C", "PFQ063D",
  "PFQ063E", "MCQ160C", "MCQ160B","MCQ160D","MCQ160F","MCQ160E","DIQ010","BMXBMI","BPQ020","BPQ030","URDACT","LBXGLU","LBXGH",
  "BPXSY1","BPXDI1","BPQ050A","BPQ040A","LBDGLTSI","DIQ070","DIQ050","WTMEC2YR","SMQ020",
  "SMQ040","ALQ101","ALQ130","BMXWAIST","BMXWT","BMXHT","LBXSTR","SDMVPSU","SDMVSTRA","LBXHGB","LBXWBCSI"
)]

folder_path <- file.path(base_dir, "2011-2012")
xpt_files <- list.files(folder_path, pattern = "\\.xpt$", full.names = TRUE)
all_data <- xpt_files %>%
  lapply(read_xpt) %>%
  Reduce(function(x, y) full_join(x, y, by = "SEQN"), .)
data_20112012 <- all_data[c(
  "SEQN",
  "RIDAGEYR", "RIAGENDR", "RIDRETH1", "RIDRETH3","LBXSCR", "PAQ605", "PAQ610",
  "PAD615", "PAQ620", "PAQ625", "PAD630", "PAQ635", "PAQ640",
  "PAD645", "PAQ650", "PAQ655", "PAD660", "PAQ665", "PAQ670",
  "PAD675", "PFQ051","PFQ059","PFQ061B","PFQ061C", "PFQ063A", "PFQ063B", "PFQ063C", "PFQ063D",
  "PFQ063E", "MCQ160C", "MCQ160B","MCQ160D","MCQ160F","MCQ160E","DIQ010","BMXBMI","BPQ020","BPQ030","URDACT","LBXGLU","LBXGH",
  "BPXSY1","BPXDI1","BPQ050A","BPQ040A","LBDGLTSI","DIQ070","DIQ050","WTMEC2YR",
  "SMQ020","SMQ040","ALQ101","ALQ130","BMXWAIST","BMXWT","BMXHT","LBXSTR","SDMVPSU","SDMVSTRA",
  "LBXHGB","LBXWBCSI"
)]

folder_path <- file.path(base_dir, "2009-2010")
xpt_files <- list.files(folder_path, pattern = "\\.xpt$", full.names = TRUE)
all_data <- xpt_files %>%
  lapply(read_xpt) %>%
  Reduce(function(x, y) full_join(x, y, by = "SEQN"), .)
data_20092010 <- all_data[c(
  "SEQN",
  "RIDAGEYR", "RIAGENDR", "RIDRETH1", "LBXSCR", "PAQ605", "PAQ610",
  "PAD615", "PAQ620", "PAQ625", "PAD630", "PAQ635", "PAQ640",
  "PAD645", "PAQ650", "PAQ655", "PAD660", "PAQ665", "PAQ670",
  "PAD675", "PFQ051","PFQ059","PFQ061B", "PFQ061C","PFQ063A", "PFQ063B", "PFQ063C", "PFQ063D",
  "PFQ063E","MCQ160C", "MCQ160B","MCQ160D","MCQ160F","MCQ160E","DIQ010","BMXBMI","BPQ020","BPQ030","URDACT",
  "LBXGLU","LBXGH","BPXSY1","BPXDI1","BPQ050A","BPQ040A","LBDGLTSI","DIQ070",
  "DIQ050","WTMEC2YR","SMQ020","SMQ040","ALQ101","ALQ130","BMXWAIST",
  "BMXWT","BMXHT","LBXSTR","SDMVPSU","SDMVSTRA","LBXHGB","LBXWBCSI"
)]


folder_path <- file.path(base_dir, "2007-2008")
xpt_files <- list.files(folder_path, pattern = "\\.xpt$", full.names = TRUE)
all_data <- xpt_files %>%
  lapply(read_xpt) %>%
  Reduce(function(x, y) full_join(x, y, by = "SEQN"), .)
data_20072008<-c()
data_20072008 <- all_data[c(
  "SEQN",
  "RIDAGEYR", "RIAGENDR", "RIDRETH1", "LBXSCR", "PAQ605", "PAQ610",
  "PAD615", "PAQ620", "PAQ625", "PAD630", "PAQ635", "PAQ640",
  "PAD645", "PAQ650", "PAQ655", "PAD660", "PAQ665", "PAQ670",
  "PAD675","PFQ051", "PFQ059","PFQ061B", "PFQ061C","PFQ063A", "PFQ063B", "PFQ063C", "PFQ063D",
  "PFQ063E", "MCQ160C", "MCQ160B","DIQ010","BMXBMI","BPQ020","BPQ030","URXUMA",
  "URXUCR","LBXGLU","LBXGH","BPXSY1","BPXDI1","BPQ050A","BPQ040A","LBDGLTSI",
  "DID070","DIQ050","MCQ160F","WTMEC2YR","SMQ020","SMQ040","ALQ101","ALQ130",
  "BMXWAIST","BMXWT","BMXHT","LBXSTR","SDMVPSU","SDMVSTRA","LBXHGB","LBXWBCSI"
)]

data_20072008 <- data_20072008 %>%
  mutate(
    URDACT = (URXUMA / URXUCR) * 100
  )

data_list <- list(
  "2007-2008" = data_20072008,
  "2009-2010" = data_20092010,
  "2011-2012" = data_20112012,
  "2013-2014" = data_20132014,
  "2015-2016" = data_20152016
)

combined_data <- lapply(names(data_list), function(period) {
  data_list[[period]] %>% mutate(Period = period)  # 添加周期列
}) %>% bind_rows()

combined_data <- combined_data %>%
  mutate(DIQ070 = coalesce(as.numeric(DIQ070), as.numeric(DID070))) %>%
  dplyr::select(-any_of("DID070"))

combined_data <- lapply(names(data_list), function(period) {
  data_list[[period]] %>%
    mutate(
      Period = period,
      across(any_of(c("WTMEC2YR", "SDMVPSU", "SDMVSTRA")), as.numeric)
    )
}) %>% bind_rows()

egfr_ckdepi <- function(scr, age, sex, race_black = 0) {
  k <- ifelse(sex == 1, 0.9, 0.7)          # male 0.9 , female 0.7
  a <- ifelse(sex == 1, -0.302, -0.241)    # male -0.302 , female -0.241
  scr_ratio <- scr / k
  term <- ifelse(scr_ratio <= 1,
                 scr_ratio ^ a,            # scr ≤ k
                 scr_ratio ^ (-1.200))     # scr > k
  egfr <- 142 * term * (0.9938 ^ age) * ifelse(sex == 2, 1.012, 1)
  return(round(egfr, 1))
}
data <- combined_data %>%
  mutate(
    race_ckdepi = 0,
    egfr = egfr_ckdepi(LBXSCR, RIDAGEYR, RIAGENDR, race_ckdepi),
    proteinuria_grade_num = case_when(
      URDACT < 30 ~ 1,
      URDACT >= 30 & URDACT < 300 ~ 2,
      URDACT >= 300 ~ 3,
      TRUE ~ NA_real_
    )
  )
data <- data %>%
  mutate(
    CKD_stage_num = case_when(
      egfr >= 60 & proteinuria_grade_num == 1 ~ 0,
      egfr >= 90 & proteinuria_grade_num >= 2 ~ 1,
      (egfr >= 60 & egfr < 90) & proteinuria_grade_num >= 2 ~ 2,
      egfr >= 30 & egfr < 60 ~ 3,
      egfr >= 15 & egfr < 30 ~ 4,
      egfr < 15 ~ 5,
      TRUE ~ NA_real_
    ),
    CKD_stage = ordered(CKD_stage_num)
  )
data <- data %>%
  mutate(
    PA_MET_vig_work  = if_else(PAQ605 == 1, PAQ610 * PAD615 * 8.0, 0, missing = NA_real_),
    PA_MET_mod_work  = if_else(PAQ620 == 1, PAQ625 * PAD630 * 4.0, 0, missing = NA_real_),
    PA_MET_transport = if_else(PAQ635 == 1, PAQ640 * PAD645 * 4.0, 0, missing = NA_real_),
    PA_MET_vig_rec   = if_else(PAQ650 == 1, PAQ655 * PAD660 * 8.0, 0, missing = NA_real_),
    PA_MET_mod_rec   = if_else(PAQ665 == 1, PAQ670 * PAD675 * 4.0, 0, missing = NA_real_)
  ) %>%
  mutate(
    PA_total_MET = rowSums(cbind(PA_MET_vig_work, PA_MET_mod_work, PA_MET_transport,
                                 + PA_MET_vig_rec, PA_MET_mod_rec), na.rm = TRUE),
    all_pa_missing = is.na(PAQ605) & is.na(PAQ620) & is.na(PAQ635) & is.na(PAQ650) & is.na(PAQ665),
    PA_total_MET = if_else(all_pa_missing, NA_real_, PA_total_MET)
  )

data <- data %>%
  mutate(
  PA_category_num = case_when(
    RIDAGEYR < 65  & PA_total_MET == 0       ~ 0,
    RIDAGEYR < 65  & PA_total_MET <  500     ~ 1,
    RIDAGEYR < 65  & PA_total_MET <  3000    ~ 2,
    RIDAGEYR < 65  & PA_total_MET >= 3000    ~ 3,
    RIDAGEYR >= 65 & PA_total_MET == 0       ~ 0,
    RIDAGEYR >= 65 & PA_total_MET <  500     ~ 1,
    RIDAGEYR >= 65 & PA_total_MET <  1500    ~ 2,
    RIDAGEYR >= 65 & PA_total_MET >= 1500    ~ 3,
    TRUE ~ NA_real_
  ),
  PA_category = ordered(PA_category_num,
                        levels = c(0, 1, 2, 3),
                        labels = c("Sedentary", "Low", "Moderate", "High"))
)
data <- data %>%
  mutate(
    DIQ050_clean = if_else(DIQ050 %in% c(1, 2), DIQ050, NA_real_),
    DIQ070_clean = if_else(DIQ070 %in% c(1, 2), DIQ070, NA_real_),
    BPQ050A_clean = if_else(BPQ050A %in% c(1, 2), BPQ050A, NA_real_),
    MCQ160F_clean = if_else(MCQ160F %in% c(1, 2), MCQ160F, NA_real_),
    diabetes = case_when(
      LBXGH >= 6.5 ~ 1,
      LBDGLTSI >= 7.0 ~ 1,
      DIQ050_clean == 1 ~ 1,
      DIQ070_clean == 1 ~ 1,
      (!is.na(LBXGH) & LBXGH < 6.5) &
        (is.na(LBDGLTSI) | LBDGLTSI < 7.0) &
        (is.na(DIQ050_clean) | DIQ050_clean == 2) &
        (is.na(DIQ070_clean) | DIQ070_clean == 2) ~ 0,
      (!is.na(LBDGLTSI) & LBDGLTSI < 7.0) &
        (is.na(LBXGH) | LBXGH < 6.5) &
        (is.na(DIQ050_clean) | DIQ050_clean == 2) &
        (is.na(DIQ070_clean) | DIQ070_clean == 2) ~ 0,
      (is.na(LBXGH) & is.na(LBDGLTSI)) &
        (!is.na(DIQ050_clean) & DIQ050_clean == 2) &
        (!is.na(DIQ070_clean) & DIQ070_clean == 2) ~ 0,
      TRUE ~ NA_real_
    ),
    hypertension = case_when(
      BPXSY1 >= 130 ~ 1,
      BPXDI1 >= 80 ~ 1,
      BPQ050A_clean == 1 ~ 1,
      (!is.na(BPXSY1) & BPXSY1 < 130) &
        (!is.na(BPXDI1) & BPXDI1 < 80) &
        (!is.na(BPQ050A_clean) & BPQ050A_clean == 2) ~ 0,
      (!is.na(BPXSY1) & BPXSY1 < 130) &
        (!is.na(BPXDI1) & BPXDI1 < 80) &
        is.na(BPQ050A_clean) ~ 0,
      (is.na(BPXSY1) | is.na(BPXDI1)) &
        (!is.na(BPQ050A_clean) & BPQ050A_clean == 2) ~ 0,
      TRUE ~ NA_real_
    )
  ) %>%
  dplyr::select(-ends_with("_clean"))

data <- data %>%
  mutate(
    MCQ160C_clean = if_else(MCQ160C %in% c(1, 2), MCQ160C, NA_real_),
    MCQ160B_clean = if_else(MCQ160B %in% c(1, 2), MCQ160B, NA_real_),
    MCQ160F_clean = if_else(MCQ160F %in% c(1, 2), MCQ160F, NA_real_),
    mobility_difficulty_level = case_when(
      PFQ061C %in% c(3, 4) | PFQ061B %in% c(3, 4) ~ "重度困难",
      PFQ061C == 2 | PFQ061B == 2 ~ "中度困难",
      PFQ051 == 1 | PFQ059 == 1 ~ "轻度困难",
      TRUE ~ "无困难"
    ),
    mobility_difficulty_binary = ifelse(mobility_difficulty_level != "无困难", 1, 0),
    has_mobility_difficulty = ifelse(
      !is.na(PFQ063A) | !is.na(PFQ063B) | !is.na(PFQ063C) |
        !is.na(PFQ063D) | !is.na(PFQ063E), 1, 0
    ),
    cardio_caused_mobility = case_when(
      PFQ063A %in% c(19, 20, 21, 25) ~ 1,
      PFQ063B %in% c(19, 20, 21, 25) ~ 1,
      PFQ063C %in% c(19, 20, 21, 25) ~ 1,
      PFQ063D %in% c(19, 20, 21, 25) ~ 1,
      PFQ063E %in% c(19, 20, 21, 25) ~ 1,
      TRUE ~ 0
    ),
    cardio_tolerance_strict = case_when(
      MCQ160C_clean == 1 | MCQ160B_clean == 1 | MCQ160F_clean == 1 ~ 1,
      MCQ160C_clean == 2 & MCQ160B_clean == 2 & MCQ160F_clean == 2 ~ 0,
      TRUE ~ NA_real_
    ),
    cardio_tolerance_moderate = case_when(
      MCQ160C_clean == 1 | MCQ160B_clean == 1 | MCQ160F_clean == 1 ~ 1,
      (has_mobility_difficulty == 1) & (cardio_caused_mobility == 1) ~ 1,
      MCQ160C_clean == 2 & MCQ160B_clean == 2 & MCQ160F_clean == 2 &
        !(has_mobility_difficulty == 1 & cardio_caused_mobility == 1) ~ 0,
      TRUE ~ NA_real_
    )
  )
data <- data %>%
  mutate(
    # 吸烟状态清洗
    smoking_status = case_when(
      SMQ020 == 2 ~ "Never",
      SMQ020 == 1 & SMQ040 == 3 ~ "Former",
      SMQ020 == 1 & (SMQ040 == 1 | SMQ040 == 2) ~ "Current",
      TRUE ~ NA_character_
    ),
    # 饮酒状态清洗
    alcohol_status = case_when(
      ALQ101 == 2 | ALQ130 == 0 ~ "Non-drinker",
      RIAGENDR == 1 & ALQ130 <= 2 ~ "Moderate",
      RIAGENDR == 2 & ALQ130 <= 1 ~ "Moderate",
      RIAGENDR == 1 & ALQ130 > 2 ~ "Heavy",
      RIAGENDR == 2 & ALQ130 > 1 ~ "Heavy",
      TRUE ~ NA_character_
    )
  )
data <- data %>%
  mutate(
    keep_flag = 1,
    delete_reason = "保留",
    original_id = row_number()
  )
data_with_flags <- data %>%
  mutate(
    ckd_data_complete = !is.na(egfr) & !is.na(proteinuria_grade_num),
    covariates_complete = !is.na(smoking_status) & !is.na(alcohol_status) &
      !is.na(diabetes) & !is.na(hypertension) & !is.na(BMXBMI),
    final_keep_flag = ifelse(RIDAGEYR > 20 & ckd_data_complete & covariates_complete, 1, 0)
  )
df_for_model <- data_with_flags %>%
  filter(final_keep_flag == 1) %>%
  mutate(
    cycle_factor = as.factor(Period),
    CKD_stage_factor = as.factor(CKD_stage_num)
  )
df_for_model <- df_for_model %>%
  mutate(
    cardio_group = factor(cardio_tolerance_moderate,
                          levels = c(0, 1),
                          labels = c("Good_Tolerance", "Poor_Tolerance"))
  )


# 1. 加载死亡数据（已确认列名正确）
mortality_path <- file.path(base_dir, "NHANES_2007_2016_死亡数据.csv")
NHANES_2007_2016 <- read.csv(mortality_path, fileEncoding = "UTF-8")

# 2. 预处理死亡数据（语法严格对齐，无格式错误）
mortality_data_clean <- NHANES_2007_2016 %>%
  dplyr::rename(SEQN = seqn) %>%
  dplyr::mutate(SEQN = as.integer(SEQN)) %>%
  dplyr::select(
    SEQN,
    mortstat,
    ucod_leading,
    diabetes,
    hyperten,
    eligstat,
    permth_int,
    permth_exm
  )

cat("✅ 死亡数据预处理完成！列名：\n")
colnames(mortality_data_clean)
cat("\n前3行数据：\n")

# 确保主数据的SEQN也是整数（避免匹配失败）
df_for_model <- df_for_model %>%
  mutate(SEQN = as.integer(SEQN))

# 左连接：主数据 + 死亡数据（按SEQN匹配）
df_for_model_with_death <- df_for_model %>%
  left_join(
    mortality_data_clean,
    by = "SEQN",          # 按唯一ID匹配
    keep = FALSE          # 不保留重复的SEQN列
  )

# 查看合并后的数据维度（新增死亡变量列数）
cat("合并前列数：", ncol(df_for_model), "\n")
cat("合并后列数：", ncol(df_for_model_with_death), "\n")
head(mortality_data_clean, 3)

# 1. 计算匹配率（主样本中能匹配到死亡数据的比例）
match_count <- sum(!is.na(df_for_model_with_death$mortstat))
total_count <- nrow(df_for_model_with_death)
match_rate <- match_count / total_count
cat("===== 合并质量验证 =====\n")
cat("主分析样本总数：", total_count, "\n")
cat("匹配到死亡数据的样本数：", match_count, "\n")
cat("匹配率：", round(match_rate * 100, 2), "%\n")
# 2. 检查死亡状态分布（验证数据合理性）
cat("\n===== 死亡状态分布 =====\n")
death_dist <- table(df_for_model_with_death$mortstat, useNA = "always")
print(death_dist)
# 3. 检查重名列（主数据和死亡数据都有diabetes/hyperten，合并后会自动加.x/.y后缀）
cat("\n===== 重名列检查（需区分暴露/结局）=====\n")



df_for_model_with_death <- df_for_model_with_death %>%
  rename(
    # 糖尿病相关：区分暴露（主数据）和结局（死亡数据）
    diabetes_exposure = diabetes.x,    # 研究对象是否有糖尿病（暴露）
    diabetes_death_cause = diabetes.y, # 死亡是否与糖尿病相关（结局）
    # 高血压相关：区分暴露（主数据）和结局（死亡数据）
    hypertension_exposure = hypertension, # 研究对象是否有高血压（暴露）
    hypertension_death_cause = hyperten   # 死亡是否与高血压相关（结局）
  )

# 跳过重复的抽样变量提取，直接处理df_for_model_with_death中的已有变量
df_for_model_with_death <- df_for_model_with_death %>%
  # 1. 权重标准化：5个2年周期 → 10年合并权重（除以周期数5）
  mutate(WTMEC10YR = WTMEC2YR / 5) %>%
  # 2. 组合周期+抽样变量（解决不同周期编码重复问题）
  mutate(
    strata_cycle = factor(paste(Period, SDMVSTRA, sep = "_")),  # 周期+分层
    psu_cycle = factor(paste(Period, SDMVPSU, sep = "_"))       # 周期+聚类
  ) %>%
  # 3. 过滤无效样本（无权重/无抽样变量/无死亡结局的样本）
  filter(
    !is.na(WTMEC10YR),
    WTMEC10YR > 0,
    !is.na(strata_cycle),
    !is.na(psu_cycle),
    !is.na(mortstat)  # 剔除21个无死亡状态的样本
  ) %>%
  # 4. 清洗死亡结局变量（方便后续分析）
  mutate(
    death = ifelse(mortstat == 1, 1, 0),  # 死亡=1，存活=0
    death_factor = factor(death, levels = c(0,1), labels = c("存活", "死亡"))
  )


# 在现有 df_for_model_with_death 基础上构建指数
df_final_analysis <- df_for_model_with_death %>%
  mutate(
    # 1. TyG 指数计算 (单位换算：TG * 88.5, GLU * 18)
    TG_mgdl = LBXSTR ,
    GLU_mgdl = LBXGLU ,
    TyG = log(TG_mgdl * GLU_mgdl / 2),

    # 2. ABSI 计算 (注意单位：身高和腰围换算成米)
    WC_m = BMXWAIST / 100,
    Height_m = BMXHT / 100,
    ABSI = WC_m / (BMXBMI^(2/3) * Height_m^(1/2)),

    # 3. 联合指数 (连续型暴露/修饰因子)
    TyG_ABSI = TyG * ABSI,

    # 4. 将 PA 转化为 MET 连续值（可选，用于看单位 MET 的风险改变）
    # 或者继续用你已有的 PA_total_MET
    PA_MET_continuous = PA_total_MET / 1000 # 以每 1000 MET-min 为单位，系数更好看
  ) %>%
  # 剔除指数计算中有缺失值的样本
  filter(!is.na(TyG_ABSI))

cat("✅ TyG-ABSI 指数构建完成。样本量：", nrow(df_final_analysis), "\n")


nhanes_cox_design_bin <- svydesign(id=~psu_cycle,
                                   strata=~strata_cycle,
                                   weights=~WTMEC10YR,
                                   nest=TRUE,
                                   data=df_final_analysis)


# 核心修正：使用你数据中真实的变量名 (diabetes_exposure, hypertension_exposure)
df_final <- df_final_analysis %>%
  mutate(
    # 1. 定义子集：有糖尿病或高血压的人
    has_metabolic = ifelse(diabetes_exposure == 1 | hypertension_exposure == 1, 1, 0),
    TyG_high = as.numeric(TyG_ABSI > median(TyG_ABSI, na.rm = TRUE)),
    PA_active = as.numeric(PA_category != "Sedentary"),
    Joint4 = factor(
      case_when(
        TyG_high == 0 & PA_active == 1 ~ "LowRisk_Active",
        TyG_high == 0 & PA_active == 0 ~ "LowRisk_Inactive",
        TyG_high == 1 & PA_active == 1 ~ "HighRisk_Active",
        TyG_high == 1 & PA_active == 0 ~ "HighRisk_Inactive"
      ),
      levels = c("LowRisk_Active", "LowRisk_Inactive", "HighRisk_Active", "HighRisk_Inactive")
    )
  )

# 检查一下 Joint4 是否生成成功
table(df_final$Joint4)
# 过滤掉缺失值，并锁定 has_metabolic == 1 的高危人群
nhanes_km_design <- svydesign(
  id      = ~psu_cycle,
  strata  = ~strata_cycle,
  weights = ~WTMEC10YR,
  nest    = TRUE,
  data    = df_final %>% filter(has_metabolic == 1, !is.na(death), !is.na(Joint4))
)

cat("✅ 设计对象已更新，分析样本量：", nrow(nhanes_km_design), "\n")


#交互作用
library(survey)
library(survival)
nhanes_interaction_design <- svydesign(
  id      = ~psu_cycle,
  strata  = ~strata_cycle,
  weights = ~WTMEC10YR,
  nest    = TRUE,
  data    = df_final %>%
    filter(
      has_metabolic == 1,          # 你的目标人群：代谢性疾病患者
      !is.na(death),
      !is.na(PA_active),           # 确保体力活动变量不缺失
      !is.na(cardio_tolerance_moderate), # 确保心血管耐受性变量不缺失
      !is.na(CKD_stage_num),       # 确保CKD分期不缺失
      !is.na(TyG_ABSI)             # 确保 TyG_ABSI 不缺失
    )
)
cox_interaction <- svycoxph(
  Surv(permth_int, death) ~ PA_category * cardio_group + TyG_ABSI +
    RIDAGEYR + RIAGENDR + CKD_stage + diabetes_exposure + hypertension_exposure +
    smoking_status + alcohol_status,
  design = nhanes_interaction_design
)
summary(cox_interaction)
survey::regTermTest(cox_interaction, ~PA_category, method = "Wald")

# 交互作用：PA_active × cardio_tolerance_moderate × CKD_stage
cox_interaction_ckd <- svycoxph(
  Surv(permth_int, death) ~ PA_active * cardio_tolerance_moderate * CKD_stage +
    TyG_ABSI + RIDAGEYR + RIAGENDR + diabetes_exposure + hypertension_exposure +
    smoking_status + alcohol_status,
  design = nhanes_interaction_design
)
summary(cox_interaction_ckd)
survey::regTermTest(cox_interaction_ckd, ~ PA_active, method = "Wald")
survey::regTermTest(cox_interaction_ckd, ~ cardio_tolerance_moderate, method = "Wald")
survey::regTermTest(cox_interaction_ckd, ~ CKD_stage, method = "Wald")
survey::regTermTest(cox_interaction_ckd, ~ PA_active:cardio_tolerance_moderate:CKD_stage, method = "Wald")

#交互作用弥补分析
table(df_final$cardio_group, df_final$PA_active, useNA = "always")
with(df_final %>% filter(has_metabolic == 1, death == 1),
     table(cardio_group, PA_active))


#由于样本量不均匀进行修正：
df_final$PA_active_binary <- ifelse(df_final$PA_category == "Sedentary", 0, 1)

#使用二分类变量重新拟合交互模型（模型需简洁以突出核心）
nhanes_design_binary <- svydesign(
  id = ~psu_cycle, strata = ~strata_cycle, weights = ~WTMEC10YR, nest = TRUE,
  data = df_final %>% filter(has_metabolic == 1,
                             !is.na(death),
                             !is.na(PA_active_binary),
                             !is.na(cardio_group),
                             !is.na(TyG_ABSI))
)

cox_interaction_correct <- svycoxph(
  Surv(permth_int, death) ~ PA_active_binary * cardio_group +
    TyG_ABSI + RIDAGEYR + RIAGENDR + CKD_stage + BMXBMI,
  design = nhanes_design_binary
)
summary(cox_interaction_correct)

#敏感性分析
fit_sensitivity <- svycoxph(Surv(permth_int, death) ~ PA_category + RIDAGEYR + RIAGENDR + smoking_status+alcohol_status+ CKD_stage + diabetes_exposure + hypertension_exposure+BMXBMI ,
                            design = nhanes_interaction_design)
summary(fit_sensitivity)



colnames(df_final)
# 心血管耐受性的稳健性
nhanes_design <- svydesign(
  id = ~psu_cycle, strata = ~strata_cycle, weights = ~WTMEC10YR, nest = TRUE,
  data = df_final %>% filter(has_metabolic == 1,
                             !is.na(cardio_group),
                             !is.na(LBXHGB),
                             !is.na(LBXWBCSI),
                             !is.na(LBXSTR),
                             !is.na(LBXGH),
                             !is.na(BPXSY1),
                             )
)
svyglm(LBXWBCSI ~ cardio_tolerance_moderate,
       design = nhanes_design, family = gaussian()) %>% summary
svyglm(LBXGH ~ cardio_tolerance_moderate,
       design = nhanes_design, family = gaussian()) %>% summary
svyglm(LBXSTR  ~ cardio_tolerance_moderate,
       design = nhanes_design, family = gaussian()) %>% summary
svyglm(LBXHGB  ~ cardio_tolerance_moderate,
       design = nhanes_design, family = gaussian()) %>% summary
svyglm(BPXSY1  ~ cardio_tolerance_moderate,
       design = nhanes_design, family = gaussian()) %>% summary
colnames(df_final)[grep("ucod", colnames(df_final), ignore.case = TRUE)]
df_final <- df_final %>%
  mutate(
    is_cvd_death = ifelse(death == 1 & ucod_leading %in% c(1, 3), 1, 0),
    status_num = case_when(
      death == 0                      ~ 0,
      death == 1 & is_cvd_death == 1  ~ 1,
      death == 1 & is_cvd_death == 0  ~ 2,
      TRUE~ NA_real_
    ),
    status = factor(status_num,
                           levels = c(0, 1, 2),
                           labels = c("alive", "cvd", "other"))
  )

crr_df <- df_final %>%
  mutate(
    smoking_status = factor(smoking_status),
    RIAGENDR = factor(RIAGENDR),
    diabetes_exposure = as.numeric(diabetes_exposure),
    hypertension_exposure = as.numeric(hypertension_exposure),
    cardio_tolerance_moderate = as.numeric(cardio_tolerance_moderate)
  ) %>%
  filter(!is.na(permth_int), !is.na(status_num))

crr_model_frame <- model.frame(
  ~ cardio_tolerance_moderate + RIDAGEYR + RIAGENDR + smoking_status +
    diabetes_exposure + hypertension_exposure,
  data = crr_df,
  na.action = na.pass
)

crr_covariates <- model.matrix(
  ~ cardio_tolerance_moderate + RIDAGEYR + RIAGENDR + smoking_status +
    diabetes_exposure + hypertension_exposure,
  data = crr_model_frame
)[, -1, drop = FALSE]

crr_complete <- complete.cases(crr_model_frame) &
  is.finite(crr_df$permth_int) & !is.na(crr_df$status_num)

crr_cvd <- cmprsk::crr(
  ftime = crr_df$permth_int[crr_complete],
  fstatus = crr_df$status_num[crr_complete],
  cov1 = crr_covariates[crr_complete, , drop = FALSE],
  failcode = 1,
  cencode = 0
)
crr_cvd




# 中介分析
svyglm(LBXHGB ~ PA_category +
         RIDAGEYR + RIAGENDR +
         smoking_status + alcohol_status +
         CKD_stage + diabetes_exposure + hypertension_exposure +
         BMXBMI,
       design = nhanes_design) %>%
  summary()
svyglm(BPXSY1 ~ PA_category +
         RIDAGEYR + RIAGENDR +
         smoking_status + alcohol_status +
         CKD_stage + diabetes_exposure + hypertension_exposure +
         BMXBMI,
       design = nhanes_design) %>%
  summary()
svyglm(LBXSTR ~ PA_category +
         RIDAGEYR + RIAGENDR +
         smoking_status + alcohol_status +
         CKD_stage + diabetes_exposure + hypertension_exposure +
         BMXBMI,
       design = nhanes_design) %>%
  summary()
svyglm(LBXGH ~ PA_category +
         RIDAGEYR + RIAGENDR +
         smoking_status + alcohol_status +
         CKD_stage + diabetes_exposure + hypertension_exposure +
         BMXBMI,
       design = nhanes_design) %>%
  summary()
svyglm(LBXWBCSI ~ PA_category +
         RIDAGEYR + RIAGENDR +
         smoking_status + alcohol_status +
         CKD_stage + diabetes_exposure + hypertension_exposure +
         BMXBMI,
       design = nhanes_design) %>%
  summary()




cox_base <- svycoxph(Surv(permth_int, death) ~ PA_category +
                       RIDAGEYR + RIAGENDR +
                       smoking_status + alcohol_status +
                       CKD_stage +
                       diabetes_exposure + hypertension_exposure +
                       BMXBMI,
                     design = nhanes_design)
cox_with_physio <- svycoxph(Surv(permth_int, death) ~ PA_category +
                              LBXHGB + BPXSY1 + LBXSTR + LBXGH + LBXWBCSI +
                              RIDAGEYR + RIAGENDR +
                              smoking_status + alcohol_status +
                              CKD_stage +
                              diabetes_exposure + hypertension_exposure +
                              BMXBMI,
                            design = nhanes_design)
summary(cox_base)
summary(cox_with_physio)


#新主线
df_final <- df_final %>%
  mutate(
    metabolic_risk = ifelse(TyG_ABSI > median(TyG_ABSI, na.rm = TRUE), "High_Metabolic", "Low_Metabolic"),
    tolerance_group = ifelse(cardio_tolerance_moderate == 1, "Poor_Tolerance", "Good_Tolerance"),
    risk_tolerance_quadrant = paste(metabolic_risk, tolerance_group, sep = "_"),
    risk_tolerance_quadrant = factor(risk_tolerance_quadrant)
  )
table(df_final$risk_tolerance_quadrant)


cox_3way_interaction <- svycoxph(
  Surv(permth_int, death) ~
    PA_total_MET * TyG_ABSI * cardio_tolerance_moderate +
    RIDAGEYR + RIAGENDR + smoking_status+ alcohol_status + CKD_stage+diabetes_exposure + hypertension_exposure,
  design = nhanes_design
)


summary(cox_3way_interaction)

#心血管耐受性和TyG_ABSI的共线性检验
library(survey)
library(jtools)
svycor(~ TyG_ABSI + cardio_tolerance_moderate, design = nhanes_design)


with(subset(df_final),
     table(PA_active_binary, death))

# ======================================================
# Targeted association analysis for mortality outcomes
# Variables: TyG_ABSI, PA_active, cardio_tolerance_moderate, death
# ======================================================
analysis_df <- df_final %>%
  filter(
    has_metabolic == 1,
    !is.na(permth_int),
    !is.na(death),
    !is.na(TyG_ABSI),
    !is.na(PA_active),
    !is.na(cardio_tolerance_moderate),
    !is.na(WTMEC10YR),
    !is.na(strata_cycle),
    !is.na(psu_cycle)
  ) %>%
  mutate(
    TyG_ABSI_z = as.numeric(scale(TyG_ABSI)),
    TyG_ABSI_log = if_else(TyG_ABSI > 0, log(TyG_ABSI), NA_real_),
    TyG_ABSI_q = ntile(TyG_ABSI, 4) %>% factor(labels = c("Q1", "Q2", "Q3", "Q4")),
    TyG_ABSI_winsor = {
      q <- quantile(TyG_ABSI, probs = c(0.01, 0.99), na.rm = TRUE)
      pmax(pmin(TyG_ABSI, q[[2]]), q[[1]])
    },
    cardio_tolerance_level = case_when(
      cardio_tolerance_moderate == 0 ~ "Good",
      cardio_tolerance_moderate == 1 & has_mobility_difficulty == 0 ~ "Moderate",
      cardio_tolerance_moderate == 1 & has_mobility_difficulty == 1 ~ "Poor",
      TRUE ~ NA_character_
    ) %>% factor(levels = c("Good", "Moderate", "Poor"))
  ) %>%
  mutate(
    strata_cycle = factor(strata_cycle),
    psu_cycle = factor(psu_cycle)
  ) %>%
  mutate(
    strata_cycle = droplevels(strata_cycle),
    psu_cycle = droplevels(psu_cycle)
  )

options(survey.lonely.psu = "adjust")

safe_svyglm <- function(formula, design, ...) {
  model_data <- model.frame(formula, data = design$variables, na.action = na.omit)
  if (nrow(model_data) < 30) {
    message("Skipping model (n < 30): ", deparse(formula))
    return(NULL)
  }
  outcome <- model_data[[1]]
  if (length(unique(outcome)) < 2) {
    message("Skipping model (no outcome variation): ", deparse(formula))
    return(NULL)
  }
  predictors <- model_data[-1]
  if (ncol(predictors) > 0) {
    constant_terms <- names(predictors)[sapply(predictors, function(x) length(unique(x[!is.na(x)])) < 2)]
    if (length(constant_terms) > 0) {
      formula <- update(formula, paste(". ~ . -", paste(constant_terms, collapse = " - ")))
    }
  }
  tryCatch(
    svyglm(formula, design = design, ...),
    error = function(e) {
      message("svyglm failed: ", e$message)
      NULL
    }
  )
}

safe_svycoxph <- function(formula, design, ...) {
  model_data <- model.frame(formula, data = design$variables, na.action = na.omit)
  if (nrow(model_data) < 30) {
    message("Skipping model (n < 30): ", deparse(formula))
    return(NULL)
  }
  outcome <- model_data[[1]]
  status <- tryCatch(
    {
      if (is.matrix(outcome)) outcome[, ncol(outcome)] else outcome[, "status"]
    },
    error = function(e) NULL
  )
  if (is.null(status) || length(unique(status)) < 2) {
    message("Skipping model (no outcome variation): ", deparse(formula))
    return(NULL)
  }
  predictors <- model_data[-1]
  if (ncol(predictors) > 0) {
    constant_terms <- names(predictors)[sapply(predictors, function(x) length(unique(x[!is.na(x)])) < 2)]
    if (length(constant_terms) > 0) {
      formula <- update(formula, paste(". ~ . -", paste(constant_terms, collapse = " - ")))
    }
  }
  tryCatch(
    svycoxph(formula, design = design, ...),
    error = function(e) {
      message("svycoxph failed: ", e$message)
      NULL
    }
  )
}

analysis_design <- svydesign(
  id = ~psu_cycle,
  strata = ~strata_cycle,
  weights = ~WTMEC10YR,
  nest = TRUE,
  data = analysis_df
)

# 1) Cox model: main effects (mortality)
cox_main_effects <- safe_svycoxph(
  Surv(permth_int, death) ~ TyG_ABSI_z + PA_active + cardio_tolerance_moderate,
  design = analysis_design
)

# 2) Cox model: adjusted for key confounders
cox_adjusted <- safe_svycoxph(
  Surv(permth_int, death) ~ TyG_ABSI_z + PA_active + cardio_tolerance_moderate +
    RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
    diabetes_exposure + hypertension_exposure + BMXBMI,
  design = analysis_design
)

cox_adjusted_no_bmi <- safe_svycoxph(
  Surv(permth_int, death) ~ TyG_ABSI_z + PA_active + cardio_tolerance_moderate +
    RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
    diabetes_exposure + hypertension_exposure,
  design = analysis_design
)

cox_spline <- safe_svycoxph(
  Surv(permth_int, death) ~ splines::ns(TyG_ABSI_winsor, df = 3) + PA_active + cardio_tolerance_moderate +
    RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
    diabetes_exposure + hypertension_exposure,
  design = analysis_design
)

cox_quartile <- safe_svycoxph(
  Surv(permth_int, death) ~ TyG_ABSI_q + PA_active + cardio_tolerance_moderate +
    RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
    diabetes_exposure + hypertension_exposure,
  design = analysis_design
)

cat("\n--- Cox model main effects (HR) ---\n")
if (!is.null(cox_main_effects)) print(broom::tidy(cox_main_effects, conf.int = TRUE, exponentiate = TRUE))
cat("\n--- Cox model adjusted (HR) ---\n")
if (!is.null(cox_adjusted)) print(broom::tidy(cox_adjusted, conf.int = TRUE, exponentiate = TRUE))
cat("\n--- Cox model adjusted (no BMI) ---\n")
if (!is.null(cox_adjusted_no_bmi)) print(broom::tidy(cox_adjusted_no_bmi, conf.int = TRUE, exponentiate = TRUE))
cat("\n--- Cox model spline (TyG_ABSI_winsor) ---\n")
if (!is.null(cox_spline)) print(broom::tidy(cox_spline, conf.int = TRUE, exponentiate = TRUE))
cat("\n--- Cox model quartiles (TyG_ABSI_q) ---\n")
if (!is.null(cox_quartile)) print(broom::tidy(cox_quartile, conf.int = TRUE, exponentiate = TRUE))

# 3) Association between predictors (survey-weighted linear probability models)
assoc_pa <- safe_svyglm(
  PA_active ~ TyG_ABSI_z + cardio_tolerance_moderate + RIDAGEYR + RIAGENDR,
  design = analysis_design,
  family = gaussian()
)
assoc_tolerance <- safe_svyglm(
  cardio_tolerance_moderate ~ TyG_ABSI_z + PA_active + RIDAGEYR + RIAGENDR,
  design = analysis_design,
  family = gaussian()
)

cat("\n--- Association (linear): PA_active ~ TyG_ABSI + cardio_tolerance_moderate ---\n")
if (!is.null(assoc_pa)) print(summary(assoc_pa))
cat("\n--- Association (linear): cardio_tolerance_moderate ~ TyG_ABSI + PA_active ---\n")
if (!is.null(assoc_tolerance)) print(summary(assoc_tolerance))

# 4) Joint effect check (interaction tests) - Cox model
cox_interaction_vars <- safe_svycoxph(
  Surv(permth_int, death) ~ TyG_ABSI_z * PA_active + TyG_ABSI_z * cardio_tolerance_moderate +
    PA_active * cardio_tolerance_moderate +
    PA_active * CKD_stage + cardio_tolerance_moderate * CKD_stage +
    PA_active * cardio_tolerance_moderate * CKD_stage +
    RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
    diabetes_exposure + hypertension_exposure,
  design = analysis_design
)

cat("\n--- Interaction model (Wald tests, Cox) ---\n")
if (!is.null(cox_interaction_vars)) {
  print(summary(cox_interaction_vars))
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ PA_active, method = "Wald"),
    error = function(e) message("regTermTest failed (PA_active): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ cardio_tolerance_moderate, method = "Wald"),
    error = function(e) message("regTermTest failed (cardio_tolerance_moderate): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ CKD_stage, method = "Wald"),
    error = function(e) message("regTermTest failed (CKD_stage): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ TyG_ABSI_z:PA_active, method = "Wald"),
    error = function(e) message("regTermTest failed (TyG_ABSI_z:PA_active): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ TyG_ABSI_z:cardio_tolerance_moderate, method = "Wald"),
    error = function(e) message("regTermTest failed (TyG_ABSI_z:cardio_tolerance_moderate): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ PA_active:cardio_tolerance_moderate, method = "Wald"),
    error = function(e) message("regTermTest failed (PA_active:cardio_tolerance_moderate): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ PA_active:CKD_stage, method = "Wald"),
    error = function(e) message("regTermTest failed (PA_active:CKD_stage): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ cardio_tolerance_moderate:CKD_stage, method = "Wald"),
    error = function(e) message("regTermTest failed (cardio_tolerance_moderate:CKD_stage): ", e$message)
  )
  tryCatch(
    survey::regTermTest(cox_interaction_vars, ~ PA_active:cardio_tolerance_moderate:CKD_stage, method = "Wald"),
    error = function(e) message("regTermTest failed (PA_active:cardio_tolerance_moderate:CKD_stage): ", e$message)
  )
}

# ======================================================
# Summary table + visualization for key variables
# ======================================================
output_dir <- file.path(base_dir, "analysis_outputs")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

cox_adjusted_tidy <- if (is.null(cox_adjusted)) {
  tibble(variable = character(), estimate = numeric(), conf.low = numeric(), conf.high = numeric(), p_value = numeric(), neg_log10_p = numeric())
} else {
  broom::tidy(cox_adjusted, conf.int = TRUE, exponentiate = TRUE) %>%
  filter(term %in% c("TyG_ABSI_z", "PA_active", "cardio_tolerance_moderate")) %>%
  mutate(
    variable = recode(
      term,
      TyG_ABSI_z = "TyG_ABSI (per SD)",
      PA_active = "PA_active (Active vs Sedentary)",
      cardio_tolerance_moderate = "Cardio tolerance (Poor vs Good)"
    ),
    p_value = p.value,
    neg_log10_p = -log10(p_value)
  ) %>%
  select(variable, estimate, conf.low, conf.high, p_value, neg_log10_p)
}

write.csv(
  cox_adjusted_tidy,
  file = file.path(output_dir, "cox_adjusted_key_variables.csv"),
  row.names = FALSE
)

cat("\n--- Key variables: adjusted HR with 95% CI ---\n")
print(cox_adjusted_tidy)

if (nrow(cox_adjusted_tidy) > 0) {
  # Forest plot of adjusted hazard ratios
  forest_plot <- ggplot(cox_adjusted_tidy, aes(x = estimate, y = reorder(variable, estimate))) +
    geom_vline(xintercept = 1, linetype = "dashed", color = "gray40") +
    geom_errorbarh(aes(xmin = conf.low, xmax = conf.high), height = 0.2, color = "#4C78A8") +
    geom_point(size = 2.8, color = "#4C78A8") +
    labs(
      title = "Adjusted Cox Effects for Key Variables",
      x = "Hazard Ratio",
      y = NULL
    ) +
    theme_minimal(base_size = 12)

  ggsave(
    filename = file.path(output_dir, "cox_adjusted_key_variables_forest.png"),
    plot = forest_plot,
    width = 7,
    height = 3.8,
    dpi = 300
  )

  # Significance bar plot (-log10 p-values)
  sig_plot <- ggplot(cox_adjusted_tidy, aes(x = reorder(variable, neg_log10_p), y = neg_log10_p)) +
    geom_col(fill = "#F58518") +
    geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "gray40") +
    coord_flip() +
    labs(
      title = "Significance of Key Variables (Adjusted Cox Model)",
      x = NULL,
      y = expression(-log[10](italic(p)))
    ) +
    theme_minimal(base_size = 12)

  ggsave(
    filename = file.path(output_dir, "cox_adjusted_key_variables_significance.png"),
    plot = sig_plot,
    width = 7,
    height = 3.8,
    dpi = 300
  )

  cat("\n✅ Plots saved to: ", output_dir, "\n")
} else {
  message("No valid adjusted Cox model results available for plotting.")
}

# ======================================================
# Pairwise interaction analysis (two variables at a time)
# Outcome: death (Cox model)
# ======================================================
pairwise_models <- list(
  "TyG_ABSI x PA_active" = safe_svycoxph(
    Surv(permth_int, death) ~ TyG_ABSI_z * PA_active +
      RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
      diabetes_exposure + hypertension_exposure + BMXBMI,
    design = analysis_design
  ),
  "TyG_ABSI x cardio_tolerance_moderate" = safe_svycoxph(
    Surv(permth_int, death) ~ TyG_ABSI_z * cardio_tolerance_moderate +
      RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
      diabetes_exposure + hypertension_exposure + BMXBMI,
    design = analysis_design
  ),
  "PA_active x cardio_tolerance_moderate" = safe_svycoxph(
    Surv(permth_int, death) ~ PA_active * cardio_tolerance_moderate +
      RIDAGEYR + RIAGENDR + CKD_stage + smoking_status + alcohol_status +
      diabetes_exposure + hypertension_exposure + BMXBMI,
    design = analysis_design
  )
)

pairwise_results <- lapply(names(pairwise_models), function(model_name) {
  model_fit <- pairwise_models[[model_name]]
  if (is.null(model_fit)) {
    return(tibble(pair = model_name, estimate = NA_real_, conf.low = NA_real_, conf.high = NA_real_, p_value = NA_real_, neg_log10_p = NA_real_))
  }
  interaction_term <- gsub(" x ", ":", model_name)
  interaction_term <- gsub("TyG_ABSI", "TyG_ABSI_z", interaction_term)
  tidy_fit <- broom::tidy(model_fit, conf.int = TRUE, exponentiate = TRUE)
  tidy_fit %>%
    filter(term == interaction_term) %>%
    mutate(
      pair = model_name,
      p_value = p.value,
      neg_log10_p = -log10(p_value)
    ) %>%
    select(pair, estimate, conf.low, conf.high, p_value, neg_log10_p)
}) %>%
  bind_rows()

write.csv(
  pairwise_results,
  file = file.path(output_dir, "cox_pairwise_interactions.csv"),
  row.names = FALSE
)

cat("\n--- Pairwise interaction results (adjusted Cox) ---\n")
print(pairwise_results)

# Visualization: pairwise interaction significance
if (any(!is.na(pairwise_results$p_value))) {
  pairwise_sig_plot <- ggplot(pairwise_results, aes(x = reorder(pair, neg_log10_p), y = neg_log10_p)) +
    geom_col(fill = "#54A24B") +
    geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "gray40") +
    coord_flip() +
    labs(
      title = "Pairwise Interaction Significance (Adjusted Cox Model)",
      x = NULL,
      y = expression(-log[10](italic(p)))
    ) +
    theme_minimal(base_size = 12)

  ggsave(
    filename = file.path(output_dir, "cox_pairwise_interactions_significance.png"),
    plot = pairwise_sig_plot,
    width = 7,
    height = 3.8,
    dpi = 300
  )

  cat("\n✅ Pairwise interaction outputs saved to: ", output_dir, "\n")
} else {
  message("No valid pairwise interaction results available for plotting.")
}

# ======================================================
# Final report: significance of PA_active, cardio tolerance, CKD stage
# ======================================================
cat("\n=== Final significance report (svycoxph) ===\n")
final_interaction_model <- if (exists("cox_interaction_ckd") && !is.null(cox_interaction_ckd)) {
  cox_interaction_ckd
} else if (exists("cox_interaction_vars") && !is.null(cox_interaction_vars)) {
  cox_interaction_vars
} else {
  NULL
}

if (!is.null(final_interaction_model)) {
  tryCatch(
    print(survey::regTermTest(final_interaction_model, ~ PA_active, method = "Wald")),
    error = function(e) message("regTermTest failed (PA_active): ", e$message)
  )
  tryCatch(
    print(survey::regTermTest(final_interaction_model, ~ cardio_tolerance_moderate, method = "Wald")),
    error = function(e) message("regTermTest failed (cardio_tolerance_moderate): ", e$message)
  )
  tryCatch(
    print(survey::regTermTest(final_interaction_model, ~ CKD_stage, method = "Wald")),
    error = function(e) message("regTermTest failed (CKD_stage): ", e$message)
  )
  tryCatch(
    print(survey::regTermTest(final_interaction_model, ~ PA_active:cardio_tolerance_moderate:CKD_stage, method = "Wald")),
    error = function(e) message("regTermTest failed (PA_active:cardio_tolerance_moderate:CKD_stage): ", e$message)
  )
} else {
  message("No available svycoxph interaction model for final significance report.")
}

# ======================================================
# Synergy analysis: PA_active × cardio_tolerance_moderate × CKD_stage on death
# ======================================================
cat("\n=== Synergy analysis (svycoxph, death) ===\n")

cox_synergy <- safe_svycoxph(
  Surv(permth_int, death) ~ PA_active * cardio_tolerance_moderate * CKD_stage +
    RIDAGEYR + RIAGENDR + smoking_status + alcohol_status +
    diabetes_exposure + hypertension_exposure + BMXBMI,
  design = analysis_design
)

if (!is.null(cox_synergy)) {
  print(summary(cox_synergy))

  # Main effects
  tryCatch(
    print(survey::regTermTest(cox_synergy, ~ PA_active, method = "Wald")),
    error = function(e) message("regTermTest failed (PA_active): ", e$message)
  )
  tryCatch(
    print(survey::regTermTest(cox_synergy, ~ cardio_tolerance_moderate, method = "Wald")),
    error = function(e) message("regTermTest failed (cardio_tolerance_moderate): ", e$message)
  )
  tryCatch(
    print(survey::regTermTest(cox_synergy, ~ CKD_stage, method = "Wald")),
    error = function(e) message("regTermTest failed (CKD_stage): ", e$message)
  )

  # Two-way interactions
  tryCatch(
    print(survey::regTermTest(cox_synergy, ~ PA_active:cardio_tolerance_moderate, method = "Wald")),
    error = function(e) message("regTermTest failed (PA_active:cardio_tolerance_moderate): ", e$message)
  )
  tryCatch(
    print(survey::regTermTest(cox_synergy, ~ PA_active:CKD_stage, method = "Wald")),
    error = function(e) message("regTermTest failed (PA_active:CKD_stage): ", e$message)
  )
  tryCatch(
    print(survey::regTermTest(cox_synergy, ~ cardio_tolerance_moderate:CKD_stage, method = "Wald")),
    error = function(e) message("regTermTest failed (cardio_tolerance_moderate:CKD_stage): ", e$message)
  )

  # Three-way interaction (synergy across CKD stages)
  tryCatch(
    print(survey::regTermTest(cox_synergy, ~ PA_active:cardio_tolerance_moderate:CKD_stage, method = "Wald")),
    error = function(e) message("regTermTest failed (PA_active:cardio_tolerance_moderate:CKD_stage): ", e$message)
  )
} else {
  message("Synergy model skipped or failed; no results available.")
}
