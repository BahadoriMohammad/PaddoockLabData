#Merging multiple lab data




# Install and load necessary packages
if (!requireNamespace("readxl", quietly = TRUE)) {
  install.packages("readxl")
}
if (!requireNamespace("dplyr", quietly = TRUE)) {
  install.packages("dplyr")
}
if (!requireNamespace("writexl", quietly = TRUE)) {
  install.packages("writexl")
}

library(readxl)
library(dplyr)
library(writexl)

# Define the file paths
file1 <- "./Data/24-0683-F-V1.xlsx"
file2 <- "./Data/25-0376-F-V1.xltx"

# Read the "Results CA" tab from each file, including all rows as data
data1 <- read_excel(file1, sheet = "Results CA", col_names = FALSE)
data2 <- read_excel(file2, sheet = "Results CA", col_names = FALSE)

# Remove the first 13 rows and the last 11 rows
data1 <- data1 %>% slice(14:(n() - 11))  # Adjusted to start from row 14
data2 <- data2 %>% slice(14:(n() - 11))

# Remove columns where all values are "NS"
data1 <- data1 %>% select_if(~ !all(. == "NS"))
data2 <- data2 %>% select_if(~ !all(. == "NS"))

# Ensure column names are consistent
# Assign temporary column names if they are missing or mismatched
colnames(data1) <- paste0("V", seq_len(ncol(data1)))
colnames(data2) <- paste0("V", seq_len(ncol(data2)))

# Add a source column to track the origin of each dataset
data1 <- data1 %>% mutate(Source = "File1")
data2 <- data2 %>% mutate(Source = "File2")

# Perform a full join, keeping all columns
merged_data <- full_join(data1, data2, by = intersect(colnames(data1), colnames(data2)))

# Save the merged dataset to a new Excel file
write_xlsx(merged_data, "./Output/Merged_Data.xlsx")

# Print a message to confirm the merge
print("Datasets have been successfully merged and saved as 'Merged_Data.xlsx'.")

