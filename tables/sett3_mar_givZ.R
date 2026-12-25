# Load libraries
library(kableExtra) ## for pretty LaTex tables

# Source table-making function from GitHub
devtools::source_url("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/tables/table_of_estimates.R")

# Read in simulation results from GitHub
sim_res = read.csv("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/simulations/sett3_mar_givZ.csv")

# Make table 
print("Table 2 (top):")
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