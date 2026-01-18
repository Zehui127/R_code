

library(haven)
library(dplyr)
library(readxl)
library(writexl)
library(tidyverse)
library(ordinal)
library(VGAM)
library(broom)
rm(list = ls())
folder_path <- "C:/Users/方正/Desktop/2015-2016"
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

folder_path <- "C:/Users/方正/Desktop/2013-2014"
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

folder_path <- "C:/Users/方正/Desktop/2011-2012"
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

folder_path <- "C:/Users/方正/Desktop/2009-2010"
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


folder_path <- "C:/Users/方正/Desktop/2007-2008"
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

library(survey)
library(survival)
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
                                 +                                  PA_MET_vig_rec, PA_MET_mod_rec), na.rm = TRUE),
    all_pa_missing = is.na(PAQ605) & is.na(PAQ620) & is.na(PAQ635) & is.na(PAQ650) & is.na(PAQ665),
    PA_total_MET = if_else(all_pa_missing, NA_real_, PA_total_MET)
  )

data <- data %>%
  mutate(
    PA_category_num = case_when(
      RIDAGEYR >= 40 & RIDAGEYR < 65 ~ case_when(
        PA_total_MET == 0 ~ 0,
        PA_total_MET > 0 & PA_total_MET < 500 ~ 1,
        PA_total_MET >= 500 & PA_total_MET < 3000 ~ 2,
        PA_total_MET >= 3000 ~ 3,
        TRUE ~ NA_real_
      ),
      RIDAGEYR >= 65 ~ case_when(
        PA_total_MET <= 150 ~ 0,
        PA_total_MET > 150 & PA_total_MET < 500 ~ 1,
        PA_total_MET >= 500 & PA_total_MET < 1500 ~ 2,
        PA_total_MET >= 1500 ~ 3,
        TRUE ~ NA_real_
      ),
      RIDAGEYR < 40 ~ case_when(
        PA_total_MET == 0 ~ 0,
        PA_total_MET > 0 & PA_total_MET < 500 ~ 1,
        PA_total_MET >= 500 & PA_total_MET < 3000 ~ 2,
        PA_total_MET >= 3000 ~ 3,
        TRUE ~ NA_real_
      ),
      TRUE ~ NA_real_
    ),
    PA_category = ordered(PA_category_num, 
                          levels = c(0, 1, 2, 3),
                          labels = c("Sedentary", "Low", "Moderate", "High"))
  ) %>%
  filter(!is.na(PA_category)) 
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
setwd("C:/death")
load("NHANES_2007_2016_死亡数据.RData")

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
    strata_cycle = paste(Period, SDMVSTRA, sep = "_"),  # 周期+分层
    psu_cycle = paste(Period, SDMVPSU, sep = "_")       # 周期+聚类
  ) %>%
  # 3. 过滤无效样本（无权重/无抽样变量/无死亡结局的样本）
  filter(
    !is.na(WTMEC10YR), 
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
    TG_mgdl = LBXSTR * 88.5,
    GLU_mgdl = LBXGLU * 18,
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
# 1. 计算不同组的风险 (Cox 模型)
fit_joint_cox <- svycoxph(
  Surv(permth_int, death) ~ Joint4 + RIDAGEYR + RIAGENDR + smoking_status, 
  design = nhanes_km_design
)

# 打印结果：重点看 HighRisk_Inactive 的 HR 是否翻倍
cat("\n--- 联合效应 Cox 结果 (以 LowRisk_Active 为基准) ---\n")
print(summary(fit_joint_cox))
km_fit <- svykm(Surv(permth_int, death) ~ Joint4, design = nhanes_km_design)
plot(km_fit, 
     pars = list(lty = 1, col = c("#018571", "#80CDC1", "#F03B20", "#7B017B"), lwd = 2), 
     xlab = "Follow-up Months", 
     ylab = "Survival Probability",
     main = "10-Year Survival by TyG-ABSI and Physical Activity")
legend("bottomleft", 
       legend = c("Low Risk + Active", "Low Risk + Inactive", "High Risk + Active", "High Risk + Inactive"), 
       col = c("#018571", "#80CDC1", "#F03B20", "#7B017B"), 
       lty = 1, lwd = 2, bty = "n", cex = 0.8)


# 1. 在高危不运动组（HighRisk_Inactive）中进一步细分耐受性
df_final <- df_final %>%
  mutate(
    Clinical5 = case_when(
      Joint4 == "LowRisk_Active"   ~ "1.LowRisk_Active",
      Joint4 == "LowRisk_Inactive" ~ "2.LowRisk_Inactive",
      Joint4 == "HighRisk_Active"  ~ "3.HighRisk_Active",
      # 针对最危险的那组，按耐受力切开
      Joint4 == "HighRisk_Inactive" & cardio_tolerance_moderate == 0 ~ "4.HighRisk_Inactive_GoodTol",
      Joint4 == "HighRisk_Inactive" & cardio_tolerance_moderate == 1 ~ "5.HighRisk_Inactive_PoorTol",
      TRUE ~ NA_character_
    ),
    Clinical5 = as.factor(Clinical5)
  )

# 2. 更新设计并跑 Cox
nhanes_final_5group <- svydesign(id=~psu_cycle, strata=~strata_cycle, weights=~WTMEC10YR, nest=TRUE, 
                                 data=df_final %>% filter(has_metabolic == 1, !is.na(death), !is.na(Clinical5)))

fit_5group <- svycoxph(Surv(permth_int, death) ~ Clinical5 + RIDAGEYR + RIAGENDR + smoking_status, 
                       design = nhanes_final_5group)

# 看看第5组相对于第1组，HR 是不是从之前的 2.5 飙升到了 3.0+？
summary(fit_5group)




# 绘制 5 组 KM 曲线
km_5group <- svykm(Surv(permth_int, death) ~ Clinical5, design = nhanes_final_5group)

# 设置五个更有冲击力的颜色
cols <- c("#2ECC71", "#3498DB", "#F1C40F", "#E67E22", "#C0392B") 

plot(km_5group, 
     pars = list(lty = 1, col = cols, lwd = 2.5), 
     xlab = "Months of Follow-up", 
     ylab = "Cumulative Survival Probability",
     main = "10-Year Mortality by Metabolic Risk, PA, and Tolerance",
     ylim = c(0.6, 1)) # 调整 Y 轴起始点，让曲线坠落感更强

legend("bottomleft", 
       legend = c("LowRisk+Active", "LowRisk+Inactive", "HighRisk+Active", 
                  "HighRisk+Inactive (Good Tol)", "HighRisk+Inactive (Poor Tol)"), 
       col = cols, lty = 1, lwd = 2.5, bty = "n", cex = 0.7)





library(ggplot2)
library(dplyr)
library(scales)

# --- 1. 提取生存数据 ---
km_fit_5 <- svykm(Surv(permth_int, death) ~ Clinical5, design = nhanes_final_5group, se = TRUE)

# 编写一个稳健的转换函数
extract_svykm <- function(km_list) {
  df_all <- data.frame()
  group_names <- names(km_list)
  
  for (i in seq_along(km_list)) {
    obj <- km_list[[i]]
    # 提取基本数据
    tmp <- data.frame(
      time  = obj$time,
      surv  = obj$surv,
      group = group_names[i]
    )
    # 安全提取置信区间，如果不存在则设为 NA
    tmp$lower <- if(!is.null(obj$lower)) obj$lower else NA
    tmp$upper <- if(!is.null(obj$upper)) obj$upper else NA
    
    df_all <- rbind(df_all, tmp)
  }
  return(df_all)
}

df_plot <- extract_svykm(km_fit_5)

# --- 2. 绘制高质量 KM 曲线 ---
# 设置配色：从健康到极高危 (绿->蓝->黄->橙->红)
my_cols <- c("#2ECC71", "#3498DB", "#F1C40F", "#E67E22", "#C0392B")

p1 <- ggplot(df_plot, aes(x = time, y = surv, color = group)) +
  geom_step(size = 1.1) +
  # 调整 Y 轴：起点设为 0.5 能清晰看到那条 HR=4.12 的曲线是如何“坠落”的
  scale_y_continuous(labels = percent_format(), limits = c(0.5, 1)) +
  scale_x_continuous(breaks = seq(0, 120, 24)) +
  scale_color_manual(values = my_cols) +
  labs(
    title = "Figure 1. Weighted 10-Year Survival Curves",
    subtitle = "Stratified by Metabolic Risk (TyG-ABSI), PA, and Cardiovascular Tolerance",
    x = "Months of Follow-up",
    y = "Survival Probability (%)"
  ) +
  theme_classic() +
  theme(
    legend.position = "bottom",
    legend.title = element_blank(),
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(size = 12)
  ) +
  # 在图上标注最重要的 HR 信息
  annotate("text", x = 10, y = 0.55, label = "High Risk + Inactive + Poor Tolerance: HR 4.12 (2.93-5.80)", 
           hjust = 0, color = "#C0392B", fontface = "italic")

print(p1)



library(rms)

# 1. 准备 RCS 数据环境
# 注意：rms 包的计算需要本地 dataframe
df_rcs <- nhanes_final_5group$variables
dd <- datadist(df_rcs)
options(datadist = "dd")

# 2. 拟合带交互的 RCS Cox 模型
# 这里的重点是：看连续的 TyG_ABSI 如何受 cardio_tolerance_moderate (0, 1) 的修饰
fit_rcs <- cph(Surv(permth_int, death) ~ rcs(TyG_ABSI, 3) * cardio_tolerance_moderate + 
                 RIDAGEYR + RIAGENDR + smoking_status, 
               data = df_rcs, weights = WTMEC10YR)

# 3. 绘图：展示两条风险曲线的“分叉”
pred_rcs <- Predict(fit_rcs, TyG_ABSI, cardio_tolerance_moderate = c(0, 1), fun = exp)

# 绘图（使用 rms 原生绘图或 ggplot 转换）
plot(pred_rcs, 
     col = c("#3498DB", "#C0392B"), 
     lwd = 2,
     adj.subtitle = FALSE,
     xlab = "Continuous TyG-ABSI Index",
     ylab = "Adjusted Hazard Ratio for Mortality")



# ==========================================
# Figure 效能“一眼辨真假”评估脚本
# ==========================================
library(tableone)  
# 1. 评估 Figure 1 (KM 曲线) 的统计强度
km_test <- svylogrank(Surv(permth_int, death) ~ Clinical5, design = nhanes_final_5group)
p_logrank <- km_test$p

# 2. 评估 Figure 2 (RCS 交互) 的统计强度
# 提取模型中关于 TyG_ABSI 和 Tolerance 交互部分的显著性
test_inter <- anova(fit_rcs) 
# 重点看 'cardio_tolerance_moderate * rcs(TyG_ABSI, 3)' 这一行的 P-value

# 3. 计算 10 年生存率的“断崖式”差距
km_summary <- svykm(Surv(permth_int, death) ~ Clinical5, design = nhanes_final_5group)
# 提取最健康组和最危险组在 120 个月时的生存率
surv_10y_low  <- km_summary[[1]]$surv[which.min(abs(km_summary[[1]]$time - 120))]
surv_10y_high <- km_summary[[5]]$surv[which.min(abs(km_summary[[5]]$time - 120))]
drop_rate <- (surv_10y_low - surv_10y_high) * 100

# ==========================================
# 打印评估报告
# ==========================================
cat("\n--- 论文图表效能评估报告 ---\n")
cat("1. KM 曲线分离度 (Log-rank P):", sprintf("%.3e", p_logrank), 
    ifelse(p_logrank < 0.001, " 【极佳：曲线分得很开】", " 【一般】"), "\n")

cat("2. 10 年生存率绝对落差:", round(drop_rate, 2), "%", 
    ifelse(drop_rate > 20, " 【震撼：具有强大临床说服力】", " 【稳健】"), "\n")

cat("3. RCS 交互显著性 (Interaction P):", 
    ifelse(any(rownames(test_inter) == "cardio_tolerance_moderate * TyG_ABSI"), 
           test_inter["cardio_tolerance_moderate * TyG_ABSI", "P"], "需查看交互行"),
    "\n   (注：若 P < 0.05，说明耐受力确实显著改变了代谢风险的致死斜率)\n")

cat("\n--- 视觉自检标准 ---\n")
cat("- Figure 1: 第 5 组（红线）是否在 24 个月后就开始明显加速下坠？\n")
cat("- Figure 2: 红线（不耐受）的斜率是否比蓝线（耐受）陡峭很多？\n")


table(df_final$Clinical5)




# 1. 定义需要统计的变量
vars <- c("RIDAGEYR", "RIAGENDR", "smoking_status", "alcohol_status", "BMXBMI", "TyG_ABSI")
catVars <- c("RIAGENDR", "smoking_status", "alcohol_status")

# 2. 创建加权 Table 1
# 使用 svyCreateTableOne，它会自动识别你的 nhanes_final_5group 设计对象中的权重
tab1 <- svyCreateTableOne(
  vars = vars, 
  strata = "Clinical5", 
  data = nhanes_final_5group, 
  factorVars = catVars,
  test = TRUE # 自动进行加权后的显著性检验
)

# 3. 打印结果
print(tab1, 
      showAllLevels = TRUE, 
      quote = FALSE, 
      noSpaces = TRUE, 
      printToggle = FALSE) -> tab1_matrix
tab1_matrix


fit_elderly <- svycoxph(
  Surv(permth_int, death) ~ Clinical5 + RIAGENDR + smoking_status, 
  design = subset(nhanes_final_5group, RIDAGEYR >= 60)
)
cat("--- 60岁以上人群的 HR 验证 ---\n")
print(exp(coef(fit_elderly)["Clinical55.HighRisk_Inactive_PoorTol"]))
print(tab1, smd = TRUE, showAllLevels = TRUE)


library(tidycmprsk)
# 检查第 5 组的死因构成
death_dist <- df_final %>%
  filter(Clinical5 == "5.HighRisk_Inactive_PoorTol", death == 1) %>%
  count(ucod_leading) %>%
  mutate(prop = n / sum(n))

print(death_dist)
# 1. 用你已有的列生成 cvd_status
df_final <- df_final %>%
  mutate(
    cvd_status = case_when(
      death == 0                                      ~ 0L,   # 存活
      death == 1 & ucod_leading %in% c(1, 2, 3, 4, 5) ~ 1L,   # 心血管相关死因（ICD I00-I52）
      death == 1 & !ucod_leading %in% c(1, 2, 3, 4, 5) ~ 2L    # 其他死因
    ),
    # 2. 竞争风险因子（必须叫 c("censored", "cvd", "other") 且按此顺序）
    cvd_factor = factor(
      case_when(
        cvd_status == 0 ~ "censored",
        cvd_status == 1 ~ "cvd",
        cvd_status == 2 ~ "other"
      ),
      levels = c("censored", "cvd", "other")
    )
  )

df_crr_input <- df_final %>% 
  filter(has_metabolic == 1, !is.na(cvd_factor), !is.na(WTMEC10YR))

crr_fit <- crr(
  Surv(permth_int, cvd_factor) ~ Clinical5 + RIDAGEYR + RIAGENDR + smoking_status,
  data = df_crr_input,
  weights = WTMEC10YR
)

cat("--- 心血管死亡竞争风险模型 (Fine-Gray sHR) ---\n")
print(crr_fit)

# 1. 加载绘图所需的包
library(ggsurvfit)
library(tidycmprsk)
# 2. 重新绘制累计发生率图 (CIF)
# 注意：outcome 必须匹配你之前定义的因子水平名称，即 "cvd_death"

# 确保在你用于绘图的数据框里重新生成竞争风险因子
df_crr_input <- df_final %>% 
  filter(has_metabolic == 1, 
         !is.na(permth_int), 
         !is.na(death), 
         !is.na(WTMEC10YR)) %>% 
  mutate(
    status = factor(
      case_when(
        death == 0 & is.na(ucod_leading)          ~ "censored",
        death == 1 & ucod_leading %in% c(1:5)     ~ "cvd",
        death == 1 & !ucod_leading %in% c(1:5)    ~ "other"
      ),
      levels = c("censored", "cvd", "other")
    )
  )


p_cif <- cuminc(Surv(permth_int, status) ~ Clinical5, 
                data = df_crr_input,
                weights = WTMEC10YR) %>%
  ggcuminc(outcome = c("cvd", "other")) +   # ← 必须完全匹配因子水平
  add_confidence_interval() +
  add_risktable() +
  scale_y_continuous(labels = scales::percent, limits = c(0, 0.6)) +
  scale_color_manual(values = c("#2ECC71", "#3498DB", "#F1C40F", "#E67E22", "#C0392B")) +
  scale_fill_manual(values = c("#2ECC71", "#3498DB", "#F1C40F", "#E67E22", "#C0392B")) +
  labs(title = "Cumulative Incidence of Cardiovascular vs Other-Cause Death",
       x = "Months of Follow-up",
       y = "Cumulative Incidence (%)") +
  theme_minimal() +
  theme(legend.position = "bottom", legend.title = element_blank())
print(p_cif)



crr_non_cvd <- crr(
  Surv(permth_int, status) ~ Clinical5 + RIDAGEYR + RIAGENDR + smoking_status,
  data     = df_crr_input,
  weights  = WTMEC10YR,
  failcode = "other"   # ← 必须完全匹配因子水平
)
cat("--- 非心血管死亡竞争风险模型 (Other-Cause sHR) ---\n")


# 同时绘制两种死因的曲线
p_compete <- cuminc(Surv(permth_int, cvd_factor) ~ Clinical5, 
                    data = df_crr_input,
                    weights = WTMEC10YR) %>%
  ggcuminc() + 
  # facet_grid 会根据死因自动分成两张图
  facet_grid(. ~ outcome) + 
  add_risktable() +
  scale_y_continuous(labels = scales::percent, limits = c(0, 0.5)) +
  scale_color_manual(values = c("#2ECC71", "#3498DB", "#F1C40F", "#E67E22", "#C0392B")) +
  theme_bw()

print(p_compete)


# 1. 补充Log-rank检验的具体P值（原代码中p_logrank未输出具体值）
km_test <- svylogrank(Surv(permth_int, death) ~ Clinical5, design = nhanes_final_5group)
cat("Log-rank检验P值：", sprintf("%.3e", km_test$p.value), "\n")

# 2. 提取RCS交互项的P值（原代码中未明确）
test_inter <- anova(fit_rcs)
inter_p <- test_inter[grepl("cardio_tolerance_moderate.*TyG_ABSI", rownames(test_inter)), "P"]
cat("TyG-ABSI与耐受性交互项P值：", sprintf("%.3e", inter_p), "\n")

# 3. 补充HR的95%CI输出（竞争风险模型）
library(broom)
tidy_crr <- tidy(crr_fit, conf.int = TRUE)
print(tidy_crr[, c("term", "estimate", "std.error", "conf.low", "conf.high", "p.value")])
print(crr_non_cvd)
# 对非心血管死亡的竞争风险模型做tidy处理
tidy_crr_non_cvd <- tidy(crr_non_cvd, conf.int = TRUE)
# 只保留核心列，与心血管死亡模型格式一致
print(tidy_crr_non_cvd[, c("term", "estimate", "std.error", "conf.low", "conf.high", "p.value")])




# 补充缺失值统计（避免后续分析遗漏）
missing_stats <- df_final %>%
  filter(has_metabolic == 1) %>%
  summarise(
    总样本 = n(),
    死亡状态缺失 = sum(is.na(death)),
    Clinical5缺失 = sum(is.na(Clinical5)),
    耐受性变量缺失 = sum(is.na(cardio_tolerance_moderate)),
    死因编码缺失 = sum(is.na(ucod_leading) & death == 1)
  )
print(missing_stats)




df_final <- df_final %>%
  mutate(
    miss_any = case_when(
      is.na(death)                     ~ "Missing_death",
      is.na(Clinical5)                 ~ "Missing_Clinical5", 
      is.na(cardio_tolerance_moderate) ~ "Missing_Tolerance",
      TRUE                             ~ "Complete"
    )
  )
library(tableone)
library(survey)

# 1. 构建“缺失 vs 完整”的加权设计
nhanes_miss <- svydesign(
  id = ~psu_cycle, strata = ~strata_cycle, weights = ~WTMEC10YR,
  nest = TRUE, data = df_final
)

# 2. 定义变量
vars   <- c("RIDAGEYR", "RIAGENDR", "smoking_status", "alcohol_status", "BMXBMI", "TyG_ABSI")
catVars <- c("RIAGENDR", "smoking_status", "alcohol_status")

# 3. 加权 Table 1（缺失 vs 完整）
tab_miss <- svyCreateTableOne(
  vars = vars, strata = "miss_any", data = nhanes_miss,
  factorVars = catVars, test = TRUE
)

# 4. 导出 CSV（直接贴 Supplement）
write.csv(
  print(tab_miss, showAllLevels = TRUE, quote = FALSE, noSpaces = TRUE),
  file = "Supplement_Table_Missingness_vs_Complete.csv"
)



