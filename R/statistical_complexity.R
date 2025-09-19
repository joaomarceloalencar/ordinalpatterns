#' Statistical Complexity
#'
#' A statistical measure that can be computed from the Ordinal Patterns
#' Probability Distribution used to represent the uncertainty between the
#' extremes of perfect predictable to completely randomness.
#'
#' @param probs Vector of probabilities from the Ordinal Patterns Probability
#' Distribution
#' @param entropy If the Shannon entropy for the probabilities was already
#' computed, just use this value
#' @param normalized If TRUE, the Shannon entropy to be computed is normalized by the
#' maximum value for the entropy.
#'
#' @return The Statistical Complexity
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' xpd <- op_pd(x)
#' statistical_complexity(xpd$probabilities)
#'
statistical_complexity <- function(probs, entropy = NULL, normalized = TRUE) {
    # if there is already a computed Shannon permutation entropy
    if (is.null(entropy)) {
        entropy <- permutation_entropy(probs, normalized = normalized)
    }

    # the length of the probabilities,
    N <- length(probs)

    # the reference distribution (uniform)
    P_u <- rep(1 / N, N)

    # the Jensen-shannon divergence
    JS <- jsd(probs)

    # the statistical complexity
    aux <- (((N + 1) / N) * log(N + 1) - 2 * log(2 * N) + log(N))

    # checking the case for a single probability being computed
    if (aux != 0) {
        Q_0 <- -2 * (1 / aux)
    } else {
        Q_0 <- -2
    }
    Q <- Q_0 * JS
    C <- Q * entropy

    return(C)
}
