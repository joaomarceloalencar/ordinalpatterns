#' Permutation Jensen-Shannon distance
#'
#' Computes the Permutation Jensen-Shannon Distance () between two probability
#' distributions P and Q. The PJSD consists of the quare root of the
#' Jensen-Shannon divergence.
#' If the second distribution Q is not given, it is assumed the Uniform
#' distribution. This version permits to inform different values of weights for
#' both distributions P and Q, to be passed to the Jensen-Shannon Divergence, 
#' such that wP + wQ = 1.
#'
#' @param P A vector representing the first probability distribution
#' @param Q A vector representing the second probability distribution, or NULL
#' to assume the Uniform distribution
#' @param wP A weight to be applied of the probability distribution P
#' @param wQ A weight to be applied of the probability distribution Q
#'
#' @return The Permutation Jensen-Shannon distance
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' y <- rnorm(1000)
#' P <- ordinalPatternsPD(x)
#' Q <- ordinalPatternsPD(y)
#' pjsd(P$probabilities, Q$probabilities)
#'
pjsd <- function(P, Q = NULL, wP = 0.5, wQ = 0.5) {
    # the Jensen-shannon divergence for different length time series
    JS <- jsDiv(P, Q, wP, wQ)

    return(sqrt(JS))
}
