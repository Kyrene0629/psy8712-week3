# Script Settings and Resources
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
getwd()
# Data Import and Cleaning
raw_df <- read.csv("~/Desktop/psy8712-week3/data/week3.csv")
as.POSIXct(raw_df$timeStart)
as.POSIXct(raw_df$timeEnd)
clean_df <- raw_df[format(as.Date(raw_df$timeStart), "%Y-%m") != "2017-06", ]
clean_df <- clean_df[clean_df$q6 == 1,]

# Analysis
clean_df$timeSpent <- difftime(as.POSIXct(clean_df$timeEnd, format = "%Y-%m-%d %H:%M:%S"), as.POSIXct(clean_df$timeStart, format = "%Y-%m-%d %H:%M:%S"), units = "secs")
hist(as.numeric(timeSpent))
frequency_tables_list <- lapply(clean_df[, 5:14], table)
lapply(frequency_tables_list, barplot)
sum(clean_df$q1 >= clean_df$q2 & clean_df$q2 != clean_df$q3, na.rm = TRUE)
for (i in 1:length(frequency_tables_list)) { 
  barplot(frequency_tables_list[[i]])}