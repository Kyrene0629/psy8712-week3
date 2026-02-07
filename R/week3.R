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