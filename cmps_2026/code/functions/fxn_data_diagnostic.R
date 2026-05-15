
fxn_data_diagnostic <- function(){
  
  df_pmc_diagnostic <- df_pmc %>% 
    dplyr::select(where(is.numeric))
  
  for(i in 1:length(df_pmc_diagnostic)){
    
    print(paste0("Variable: ", variable.names(df_pmc_diagnostic)[i]))
    print(paste0("Min: ", min(df_pmc_diagnostic[[i]], na.rm = TRUE)))
    print(paste0("Max: ", max(df_pmc_diagnostic[[i]], na.rm = TRUE)))
    
  }
  
}
