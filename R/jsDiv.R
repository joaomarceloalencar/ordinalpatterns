#' Jensen-Shannon divergence
#'
#' Computes the Jensen-Shannon divergence between two probability
#' distributions P and Q. If the second distribution Q is not given,
#' it is assumed the Uniform distribution. This version permits to inform
#' different values of weights for both distributions P and Q, such that
#' wP + wQ = 1.
#'
#' @param P A vector representing the first probability distribution
#' @param Q A vector representing the second probability distribution, or NULL
#' to assume the Uniform distribution
#' @param wP A weight to be applied of the probability distribution P
#' @param wQ A weight to be applied of the probability distribution Q
#'
#' @return The Jensen-Shannon divergence
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' y <- rnorm(1000)
#' P <- ordinalPatternsPD(x)
#' Q <- ordinalPatternsPD(y)
#' jsDiv(P$probabilities, Q$probabilities)
#'
jsDiv <- function(P, Q = NULL, wP = 0.5, wQ = 0.5) {
    # uniform distribution is assumed for Q
    if (is.null(Q)) {
        # the length is the number of probability values of the distribution
        N <- length(P)
        # the reference distribution (uniform)
        Q <- rep(1 / N, N)
    }

    # the Jensen-shannon divergence for different length time series
    JS <- permutationEntropy(wP * P + wQ * Q) -
        wP * permutationEntropy(P) - wQ * permutationEntropy(Q)

    return(JS)
}
