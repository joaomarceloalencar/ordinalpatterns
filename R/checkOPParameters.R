#' Checking if the parameters D and tau are valid
#'
#' This function verifies if the parameters D and tau used to compute the
#' Ordinal Patterns for a given time series of size n are valid, according to
#' the minimum number of patterns required to be computed.
#'
#' @param n The length of the time series
#' @param D The embedding dimension
#' @param tau The embedding delay
#' @param num The minimum number of patterns allowed
#'
#' @return TRUE if the parameters are valid according to the requirements, or
#' FALSE otherwise.
#'
#' @details
#' The maximum possible value for tau is
#'   tau < n / (D-1)
#'
#' @export
#'
#' @examples
#' # a valid requirement
#' checkOPParameters(n = 10, D = 3, tau = 1, num = 8)
#' # an invalid requirement
#' checkOPParameters(n = 10, D = 3, tau = 1, num = 10)
checkOPParameters <- function(n, D, tau, num = 1) {
    if ((n - (D - 1) * tau) >= num) {
        return(TRUE)
    }

    return(FALSE)
}
