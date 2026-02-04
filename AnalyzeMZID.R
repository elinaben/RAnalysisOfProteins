library(mzID)

# 3. Read the .mzid file (R can often handle the .gz version directly)
# Use the file name from your repository: Wilma_Axon_iTRAQ_Final.mzid.gz
id_data <- mzID("~/Rutgers/R/Proteins/Wilma_Axon_iTRAQ_Final.mzid.gz")

# 4. View a summary of the identifications
summary(id_data)

# 5. Extract a flat data frame of the protein identifications
flat_results <- flatten(id_data)
mapt_rows_axons <- flat_results[grep("mapt", flat_results$description, ignore.case = TRUE), ]