####################################################################################################
##### Calculate the mode of a distribution

fxn_get_mode <- function(v) {
  uniqv <- unique(v)
  uniqv[which.max(tabulate(match(v, uniqv)))]
}