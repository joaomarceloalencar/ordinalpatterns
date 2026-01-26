#' Ordinal Patterns Probability Distribution
#'
#' This function computes the Ordinal Patterns Probability Distribution of a
#' given time series.
#'
#' @param x The time series (univariate vector) or the pre-computed symbols
#' @param D The embedding dimension (size of sliding window)
#' @param tau The embedding delay ('step' value)
#' @param threads The number of threads used to parallelize with OpenMP
#' @param debug To print debug messages
#'
#' @return A data frame containing: the D! patterns, their frequency, and their
#'  probabilities (normalized by the sum).
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' xpd <- op_pd(x, 3, 1)
op_pd <- function(x, D = 3, tau = 1, threads = 1, debug = FALSE)
{
    # NOTE: the verification of the type of 'x' is made in the C++ version
    # of op_freq function

    # counting the patterns in Rcpp
    perms <- op_freq(x, D, tau, threads, debug)

    # the names for the permutations
    perms_n <- names(perms)

    # the returning format
    output <- data.frame(
        patterns = perms_n,
        frequencies = perms,
        probabilities = perms / sum(perms)
    )
    return(output)
}
