# Load libraries
library(dplyr) ## for data manipulation
library(kableExtra) ## for pretty LaTex tables

# Source table-making function from GitHub
devtools::source_url("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/tables/table_of_estimates.R")

# Read in simulation results
sim_res = read.csv("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/simulations/sett7_mar_givY_tdist.csv")

# Make table 
print("Table 4 (bottom):")
## Smaller per-arm sample size
sim_res |> 
  dplyr::filter(n == 250) |> 
  table_of_estimates() |> 
  print()
## Larger per-arm sample size
sim_res |> 
  dplyr::filter(n == 1000) |> 
  table_of_estimates() |> 
  print()
