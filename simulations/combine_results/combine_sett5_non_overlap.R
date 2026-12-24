# Larger per-arm sample size: n = 1000
## Gold standard + complete case + IPW 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett5_non_overlap/n2000/sett5_non_overlap_seed", 0:19, ".csv")
sim_res2000 = do.call(dplyr::bind_rows, 
                      lapply(X = paste0(p, list.files(p)), 
                             FUN = read.csv))
## SMLE 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett5_non_overlap_smle/n2000/alphas_sett5_non_overlap_seed", 20:39, ".csv")
sim_res2000 = sim_res2000 |> 
  dplyr::bind_cols(
    do.call(dplyr::bind_rows, 
            lapply(X = paste0(p, list.files(p)), 
                   FUN = read.csv)) |> 
      dplyr::select(dplyr::starts_with("smle"))
  ) |> 
  dplyr::mutate(n = 1000) ### sample size per treatment arm 

# Smaller per-arm sample size: n = 250
## Gold standard + complete case + IPW 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett5_non_overlap/n500/sett5_non_overlap_seed", 0:19, ".csv")
sim_res500 = do.call(dplyr::bind_rows, 
                     lapply(X = paste0(p, list.files(p)), 
                            FUN = read.csv))
## SMLE 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett5_non_overlap_smle/n2000/alphas_sett5_non_overlap_seed", 20:39, ".csv")
sim_res500 = sim_res500 |> 
  dplyr::bind_cols(
    do.call(dplyr::bind_rows, 
            lapply(X = paste0(p, list.files(p)), 
                   FUN = read.csv)) |> 
      dplyr::select(dplyr::starts_with("smle"))
  ) |> 
  dplyr::mutate(n = 250) ### sample size per treatment arm 

## Save combined data 
sim_res2000 |> 
  dplyr::bind_rows(sim_res500) |> 
  write.csv("simulations/sett5_non_overlap.csv", 
            row.names = FALSE)