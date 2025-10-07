#' Ordinal Patterns Symbols as Indexes
#'
#' This function computes an index sequence, ranging in 1:D!, for each Ordinal
#' Pattern symbol computed from a given time series. These indexes is ordered
#' according to the alphabetical order of the patterns.
#' E.g., 123, 132, 213, ... -> 1, 2, 3, ...
#'
#' @param s The sequence of symbols computed from the time series (univariate vector)
#' @param D The embedding dimension (size of sliding window)
#'
#' @return A sequence of indexes (in the range 1:D!) for each ordinal patterns
#'  computed with an embedding dimension D
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' s <- op(x, D = 3, tau = 1)
#' si <- op_ind(s, D = 3)
op_ind <- function(s, D = 3)
{
    return(as.numeric(factor(s, levels = names(op_empty(D)), labels = 1:factorial(D))))
}
