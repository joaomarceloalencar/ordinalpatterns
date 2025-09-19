#' Check the maximum possible value for tau
#'
#' This function calculates the maximum value for tau that is acceptable to
#' perform the Ordinal Patterns transformation for the requirement for a given
#' time series of size n, the embedding dimension D and the minimum number of
#' patterns required to be computed.
#'
#' @param n The length of the time series
#' @param D The embedding dimension
#' @param num The minimum number of patterns allowed
#'
#' @return The maximum possible value for tau for the given parameters
#'
#' @details
#' The maximum possible value for tau, for having at least one pattern,
#' must satisfy the condition:
#'       tau < m / (D-1)
#'
#' @export
#'
#' @examples
#' # a case where only tau = 1 is possible
#' checkOPMaxTau(n = 10, D = 3, num = 8)
checkOPMaxTau <- function(n, D, num = 1) {
    return(ceiling((n - (num - 1)) / (D - 1) - 1))
}
