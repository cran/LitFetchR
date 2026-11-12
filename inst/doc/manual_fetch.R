## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
# # Load LitFetchR
# library(LitFetchR)

## ----eval=FALSE---------------------------------------------------------------
# # Load LitFetchR
# library(LitFetchR)
# 
# # Retrieve the list of references corresponding to your saved search string(s)
# #We recommend choosing the R project directory as the directory in the function. It has to be the directory where "search_list.txt" and "history_search.xlsx" have been saved.
# 
# # Example of what you should see (a later run, the history files already exist):
# # > manual_fetch(wos = TRUE,
# #                scp = TRUE,
# #                pmd = TRUE,
# #                directory = "C:/path-to-project-directory",
# #                dedup = TRUE,
# #                open_file = FALSE)
# # 154 total results found on Web of Science for: fish AND "vibrio harveyi" AND diagnostic
# # Finished batch 1 of 2
# # Finished batch 2 of 2
# # Updating existing history_id.xlsx.
# # 149 new records found among 154 total results.
# # 24 total results found on Scopus for: fish AND "vibrio harveyi" AND diagnostic
# # Finished batch 1 of 1
# # Updating existing history_id.xlsx.
# # 22 new records found among 24 total results.
# # 110 total results found on PubMed for: fish AND "vibrio harveyi" AND diagnostic
# # Finished batch 1 of 1
# # Updating existing history_id.xlsx.
# # 104 new records found among 110 total results.
# # Finished batch 1 of 1 (104 / 104 records retrieved)
# # Warning: The following columns are missing: record_id
# # formatting data...
# # identifying potential duplicates...
# # identified duplicates!
# # 275 citations loaded...
# # 27 duplicate citations removed...
# # 248 unique citations remaining!
# # Deduplication script has been executed, concatenated deduplicated references had been exported.
# # Warning message:
# # In add_missing_cols(raw_citations) :
# #   Search contains missing values for the record_id column. A record_id will be created using row numbers
# #
# # Run log saved in C:/path-to-project-directory/run_log.csv

## ----eval=FALSE---------------------------------------------------------------
# manual_fetch(wos = TRUE,
#              scp = TRUE,
#              pmd = TRUE,
#              directory = "C:/path-to-project-directory",
#              dedup = TRUE,
#              output_format = "ris")

