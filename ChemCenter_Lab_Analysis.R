#Lab analysis
#Mohammad bahadori

# Install and load the required package
install.packages("readxl")
library(readxl)

# Define file paths
data_folder <- "Data/"  # Folder containing the Excel files
header_file <- paste0(data_folder, "Header.xlsx")  # Header file path
output_folder <- "Output/"  # Folder to save the cleaned files

# Step 1: Ensure the "Output" folder exists
if (!dir.exists(output_folder)) {
  dir.create(output_folder)
}

# Step 2: Get a list of all Excel files in the "Data" folder (excluding "Header.xlsx" and temporary files)
files <- list.files(data_folder, pattern = "\\.xlsx$", full.names = TRUE)
files <- files[!grepl("^~\\$", basename(files))]  # Exclude temporary files starting with "~$"
files <- files[basename(files) != "Header.xlsx"]  # Exclude the header file

# Step 3: Read the header file
header <- read_excel(header_file, col_names = FALSE)

# Step 4: Process each file
for (results_file in files) {
  # Extract the base name of the file (e.g., "24-0683-F-V1")
  original_file_name <- tools::file_path_sans_ext(basename(results_file))
  
  # Read the "Results CA" sheet without headers
  results_ca <- read_excel(results_file, sheet = "Results CA", col_names = FALSE)
  
  # Remove the first 16 rows
  results_ca <- results_ca[-c(1:16), ]
  # Remove the last 11 rows
  results_ca <- results_ca[-((nrow(results_ca) - 10):nrow(results_ca)), ]
  
  # Remove unnecessary columns
  results_ca <- results_ca[, -c(2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18)]
  
  # Assign the header as column names
  colnames(results_ca) <- unlist(header)
  
  # Dynamically generate the output file name
  output_file <- paste0(output_folder, original_file_name, ".csv")
  
  # Save the cleaned data as a .csv file
  write.csv(results_ca, output_file, row.names = FALSE)
  
  # Print a message to confirm the file was processed
  cat("Processed and saved:", output_file, "\n")
}

# Optional: Print a message when all files are processed
cat("All files have been processed and saved in the 'Output' folder.\n")
