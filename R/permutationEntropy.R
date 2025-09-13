#' The Shannon Entropy 'H' for the Permutation Patterns
#'
#' This function computes the permutation entropy, based on the classical
#' entropy of Shannon. The entropy is computed from the Ordinal Patterns
#' Probability Distribution.
#'
#' @param probs Vector of probabilities from the Ordinal Patterns Probability
#' Distribution
#' @param normalized If TRUE, the Shannon entropy is normalized by the 
#' maximum value for the entropy, that occurs when all D! possible permutations
#' have the same probability of occurring, which is the case for the uniform 
#' distribution.
#'
#' @return The Shannon permutation entropy
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' oppd <- ordinalPatternsPD(x)
#' permutationEntropy(oppd$probabilities)
permutationEntropy <- function(probs, normalized = FALSE) {
    # consider only the non-zero values
    p <- which(probs > 1e-30)

    # considering log base n
    entropy <- -sum(probs[p] * log(probs[p]))

    # if normalized, the log base is irrelevant
    if (normalized) {
        entropy <- entropy / log(length(probs))
    }

    return(entropy)
}
