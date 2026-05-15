fxn_cox_imp <- function(iv, model_name) {
    m_count <- nrow(all_imputations)

    all_imputations |>
        dplyr::mutate(
            model = data |>
                purrr::map(
                    ~ fxn_cox(iv = iv, data = .)
                ),
            tidied = model |> purrr::map(~ broom::tidy(., conf.int = TRUE)),
            glance = model |> purrr::map(~ generics::glance(.))
        ) |>
        tidyr::unnest(tidied) |>
        dplyr::select(m, term, estimate, std.error) |>
        dplyr::group_by(term) |>
        dplyr::summarize(
            Q_bar = mean(estimate),
            U_bar = mean(std.error^2),   # within-imputation variance
            B     = var(estimate),        # between-imputation variance
            .groups = "drop"
        ) |>
        dplyr::mutate(
            estimate  = Q_bar,
            std.error = sqrt(U_bar + (1 + 1 / m_count) * B),
            model     = model_name
        ) |>
        dplyr::select(term, estimate, std.error, model)
}
