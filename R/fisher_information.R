#' Fisher Information
#'
#' This function computes the Fisher Information of a given probability
#' distribution. The Fisher information is a measure able to capture the
#' concentration of a given distribution, that have a locality property
#' by considering the differences among consecutive probabilities within the
#' distribution.
#'
#' @param probs Vector of probabilities from the Ordinal Patterns Probability
#' Distribution
#'
#' @return The Fisher Information
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' xpd <- op_pd(x)
#' fisher_information(xpd$probabilities)
fisher_information <- function(probs) {
    # the number of probabilities
    N <- length(probs)

    # the normalization constant
    if (probs[1] == 1 | probs[N] == 1) {
        F0 <- 1
    } else {
        F0 <- 1 / 2
    }

    # print((sqrt(probs[2:N]) - sqrt(probs[1:(N-1)]))^2)

    # the fisher information
    f <- F0 * sum((sqrt(probs[2:N]) - sqrt(probs[1:(N - 1)]))^2)

    return(f)
}
