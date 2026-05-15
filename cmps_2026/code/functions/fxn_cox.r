fxn_cox <- function(iv, data = df_cma2) {
    mod <-
        survival::coxph(
            formula = formula(paste0(
                "survival::Surv(Duration, Termination) ~
            lnGDPCapita +
            EthnicWar +
            IntensityLevel +
            lnElev +
            Polity +
            lnPropF +
            lnPop +
            LnEthnic +
            SupGov +
            SupReb +",
                paste(iv, collapse = "+"),
                " +
            n_pmsc +
            tt(lnGDPCapita) +
            tt(EthnicWar) +
            tt(IntensityLevel) +
            tt(Polity) +
            tt(LnEthnic) +
            tt(SupReb)"
            )),
            tt = function(x, t, ...) {
                x * t
            },
            data = data,
            robust = TRUE
        )
    return(mod)
}

fxn_cox_no_tt <- function(iv, data = df_cma2) {
    mod <-
        survival::coxph(
            formula = formula(paste0(
                "survival::Surv(Duration, Termination) ~
            lnGDPCapita +
            EthnicWar +
            IntensityLevel +
            lnElev +
            Polity +
            lnPropF +
            lnPop +
            LnEthnic +
            SupGov +
            SupReb +",
                paste(iv, collapse = "+"),
                " +
            n_pmsc"
            )),
            data = data,
            robust = TRUE
        )
    return(mod)
}
