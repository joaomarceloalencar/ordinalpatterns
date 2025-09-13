#' Probability of Self-Transitions
#'
#' The probability of self-transitions is defined as the probability of the
#' occurrence of a sequence of equal patterns within the set of ordinal
#' patterns. Assuming the normalization of edges weights, such that the sum of
#' all weights is 1.
#' This function implements the fast computation of PST using the trace of the
#' transition matrix of ordinal patterns.
#' If a transition matrix is given, then calculates the PST as the trace of the
#' transition matrix. If an igraph object is given, the PST if computed as the
#' sum of the weights of edges loops.
#' If the function receives a time series x of numeric valus, the
#' function calls the ordinalPatterns transformation before creating the
#' transition matrix of patterns.
#' If it is given a pre-computed list of symbols/patterns, this function only
#' creates the transition matrix of the consecutive patterns.
#'
#' @param x The time series (univariate vector) or the pre-computed symbols
#' @param D The embedding dimension (size of sliding window)
#' @param tau The embedding delay ('step' value)
#'
#' @return The probability of self-transitions (pst)
#'
#' @export
#'
#' @importFrom igraph is_igraph which_loop
#'
#' @examples
#' # the first case, the function receives a time series to compute
#' x <- rnorm(1000)
#' pst(x)
#' # passing the list of ordinal patterns 
#' Pi <- ordinalPatterns(x, 3, 1)
#' pst(Pi)
#' # a transition matrix
#' tm <- ordinalPatternsTM(x)
#' pst(tm)
#' # a transition graph
#' tg <- ordinalPatternsTG(x)
#' pst(tg)
pst <- function(x, D = 3, tau = 1) {
    # if a transition matrix is already given
    if (is.matrix(x)) {
        res <- sum(diag(x))
    } else if (is_igraph(x)) {
        # if an igraph object is given
        res <- sum(E(x)$weight[which_loop(x)])
    } else {
        # computing the transition matrix and summing its diagonal
        res <- sum(diag(ordinalPatternsTM(x, D = D, tau = tau)))
    }
    return(res)
}
