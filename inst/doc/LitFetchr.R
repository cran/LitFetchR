## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
# #This step can be skipped if `LitFetchR` is already installed
# install.packages("LitFetchR")

## ----eval = FALSE-------------------------------------------------------------
# #Install using devtools package
# install.packages("devtools")
# devtools::install_github("thomasdumond/LitFetchR")
# 
# #or
# 
# #Install using remotes package
# install.packages("remotes")
# remotes::install_github("thomasdumond/LitFetchR")

## ----eval = FALSE-------------------------------------------------------------
# install.packages("remotes")
# remotes::install_github("camaradesuk/ASySD")

## ----eval = FALSE-------------------------------------------------------------
# #Load `LitFetchR`
# library(LitFetchR)

## ----eval = FALSE-------------------------------------------------------------
# #This step can be skipped if your API keys have already been saved. Repeat this step if your API keys changed.
# 
# #Load `LitFetchR`
# library(LitFetchR)
# 
# #Save API keys in your R environment
# 
# #Example of what you should see:
# #> save_api_keys(wos_api_key = "abcd01234", scp_api_key = "efgh5678")
# #Saved key(s) wos_api_key, scp_api_key to -path-to-your-renvironment/.Renviron.
# #Restart R for the new environment variable(s) to be available.

## ----eval = FALSE-------------------------------------------------------------
# save_api_keys(scp_api_key = "efgh5678",
#               scp_insttoken = "your-insttoken",
#               ncbi_api_key = "your-ncbi-key")

## ----eval=FALSE---------------------------------------------------------------
# #Load LitFetchR
# library(LitFetchR)
# 
# #The following function can help to create your search string(s)
# #It has to be used to save your search string(s), we recommend choosing the R project directory as the directory in the function.
# 
# # Example of what you should see building the search: fish AND "vibrio harveyi" AND diagnostic
# #
# # > create_save_search(wos = TRUE,
# #                      scp = TRUE,
# #                      pmd = TRUE,
# #                      directory = "C:/path-to-project-directory")
# #
# # History had been created.
# # Enter your search string (or "summary" or "exit"): fish
# # [1] "fish"
# # [1] "Web of Science: 1793296 results"
# # [1] "Scopus: 718644 results"
# # [1] "PubMed: 384742 results"
# # Enter your search string (or "summary" or "exit"): fish AND "vibrio harveyi"
# # [1] "fish AND \"vibrio harveyi\""
# # [1] "Web of Science: 2084 results"
# # [1] "Scopus: 1080 results"
# # [1] "PubMed: 727 results"
# # Enter your search string (or "summary" or "exit"): fish AND "vibrio harveyi" AND diagnostic
# # [1] "fish AND \"vibrio harveyi\" AND diagnostic"
# # [1] "Web of Science: 126 results"
# # [1] "Scopus: 22 results"
# # [1] "PubMed: 106 results"
# # Enter your search string (or "summary" or "exit"): summary
# #                                Search_Term Results_WOS Results_SCP Results_PMD
# # 1                                     fish     1793296      718644      384742
# # 2                fish AND "vibrio harveyi"        2084        1080         727
# # 3 fish AND "vibrio harveyi" AND diagnostic         126          22         106
# # Do you want to save a search string for automated retrieval? (yes/no, Enter to cancel): yes
# # Select the index number of the search string to save (1 to 3, Enter to cancel): 3
# #
# # Selected search string: fish AND "vibrio harveyi" AND diagnostic
# #
# # Enter a name for the search identification (Enter to cancel): fish_vibrio
# # Search string saved successfully.
# # Enter your search string (or "summary" or "exit"): exit
# # Exiting search tool.

## ----eval=FALSE---------------------------------------------------------------
# #Load LitFetchR
# library(LitFetchR)
# #We recommend choosing the R project directory as the directory in the function. It has to be the directory where "search_list.txt" and "history_search.xlsx" have been saved.
# #We recommend using a single word for the *task_id* or to use underscores "_" to separate words.
# #The retrieval frequency is currently available "DAILY", "WEEKLY" or "MONTHLY".
# #You need to use a 24H format for the time of reference retrieval.
# #For "WEEKLY", `day` is the weekday (MON, TUE, WED, THU, FRI, SAT or SUN).
# #For "MONTHLY", `day` is the day of the month (1 to 28).
# #If you do not give `day`, the weekday (or day of the month) of today is used.
# #If you do not have an API key for WOS and/or SCP or want to exclude any database,
# #change "TRUE" to "FALSE" in front of the corresponding database (e.g.`wos = FALSE`).
# 
# #Example of what you should see
# #> auto_LitFetchR_setup(task_id = "fish_vibrio",
#                      # when = "WEEKLY",
#                      # time = "14:00",
#                      # day = "MON",
#                      # wos = TRUE,
#                      # scp = TRUE,
#                      # pmd = TRUE,
#                      # directory = "C:/path-to-project-directory",
#                      # dedup = FALSE,
#                      # open_file = TRUE)
# #To get a RIS file instead of a CSV file (for example for Covidence), add `output_format = "ris"`.
# #Task scheduled!
# #  Task name:  fish_vibrio
# #  Recurrence: weekly on Monday at 14:00
# #  Next run:   (date and time of the next run)
# #  Status:     Ready
# #  Missed run: not made up (computer off or asleep). The next run retrieves the references, or use manual_fetch().

