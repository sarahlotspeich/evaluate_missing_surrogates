# Larger per-arm sample size: n = 1000
## Gold standard + complete case + IPW 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/simulations/sett4_misspec_ipw_mar_givYZ/n2000/sett4_misspec_ipw_mar_givYZ_seed", 0:19, ".csv")
sim_res2000 = do.call(dplyr::bind_rows, 
                      lapply(X = paste0(p, list.files(p)), 
                             FUN = read.csv))
## SMLE
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett4_misspec_ipw_mar_givYZ_smle/n2000/sett4_misspec_ipw_seed", 20:39, ".csv")
sim_res2000 = sim_res2000 |>
  dplyr::bind_cols(
    do.call(dplyr::bind_rows,
            lapply(X = paste0(p, list.files(p)),
                   FUN = read.csv)) |>
      dplyr::select(dplyr::starts_with("smle"))
  ) |> 
  dplyr::mutate(n = 1000) ### sample size per treatment arm 

## Gold standard + complete case + IPW 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/simulations/sett4_misspec_ipw_mar_givYZ/n500/sett4_misspec_ipw_mar_givYZ_seed", 0:19, ".csv")
sim_res500 = do.call(dplyr::bind_rows, 
                     lapply(X = paste0(p, list.files(p)), 
                            FUN = read.csv))
## SMLE
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett4_misspec_ipw_mar_givYZ_smle/n500/sett4_misspec_ipw_seed", 20:39, ".csv")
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
  write.csv("simulations/sett4_misspec_ipw_mar_givYZ.csv", 
            row.names = FALSE)

# Larger per-arm sample size: n = 1000
## Gold standard + complete case + IPW 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/simulations/sett4_misspec_ipw_mar_givY/n2000/sett4_misspec_ipw_mar_givY_seed", 0:19, ".csv")
sim_res2000 = do.call(dplyr::bind_rows, 
                      lapply(X = paste0(p, list.files(p)), 
                             FUN = read.csv))
## SMLE
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett2_mar_givY_smle/n2000/sett2_mar_givY_seed", 20:39, ".csv")
sim_res2000 = sim_res2000 |> 
  dplyr::bind_cols(
    do.call(dplyr::bind_rows, 
            lapply(X = paste0(p, list.files(p)), 
                   FUN = read.csv)) |> 
      dplyr::select(dplyr::starts_with("smle"))
  ) |> 
  dplyr::mutate(n = 1000) ### sample size per treatment arm 

## Gold standard + complete case + IPW 
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/missing_surrogates/refs/heads/main/simulations/sett4_misspec_ipw_mar_givY/n500/sett4_misspec_ipw_mar_givY_seed", 0:19, ".csv")
sim_res500 = do.call(dplyr::bind_rows, 
                     lapply(X = paste0(p, list.files(p)), 
                            FUN = read.csv))
## SMLE (from Setting 2)
p = paste0("https://raw.githubusercontent.com/sarahlotspeich/evaluate_missing_surrogates/refs/heads/main/simulations/sett2_mar_givY_smle/n500/sett2_mar_givY_seed", 20:39, ".csv")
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
  write.csv("simulations/sett4_misspec_ipw_mar_givY.csv", 
            row.names = FALSE)
