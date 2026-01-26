#' The Ordinal Patterns Transition Matrix (adjacency matrix)
#'
#' This function computes the transition/adjacency matrix correspondent
#' to consecutive patterns from the set of ordinal patterns Pi obtained
#' from a given time series x of length n.
#' This function tests the type of the given time series. If it is given a
#' time series x of numeric valus, the function calls the ordinalPatterns
#' transformation before counting the frequency of transition patterns.
#' If it is given a pre-computed list of symbols/patterns, this function only
#' counts the frequency of the consecutive patterns.
#'
#' @param x The time series (univariate vector) or the pre-computed symbols
#' @param D The embedding dimension (size of sliding window)
#' @param tau The embedding delay ('step' value)
#' @param normalized Returns as percentage
#' @param markov Normalization as a markov chain (rows sum up to 1)
#' @param lag The lag to consider for the consecutive patterns in transition
#' @param threads The number of threads used to parallelize with OpenMP
#'
#' @return A D! x D! matrix corresponding to the transition matrix of the patterns
#'
#' @export
op_tm <- function(x, D = 3, tau = 1,
                              normalized = TRUE, markov = FALSE, lag = 1, threads = 1) {
    # the number of permutations
    dfact <- factorial(D)

    # to get the index of the permutation pi
    perms_n <- names(op_empty(D))

    # the adjacency matrix
    M <- matrix(0, ncol = dfact, nrow = dfact)

    # labeling the patterns
    rownames(M) <- perms_n
    colnames(M) <- perms_n

    # NOTE: the Rcpp functions return a list of edges (lists)

    # NOTE: the verification of the type of 'x' is made in the C++ version
    # of ordinalPatternsFreq function

    # counting transitions in Rcpp, via an adjacency list
    L <- op_al(x, D, tau, lag, threads)

    # filling the matrix with the counting of patterns
    for (pattern in names(L)) {
        M[names(L[[pattern]]), pattern] <- L[[pattern]]
    }

    # buildTime = Sys.time()
    if (normalized == TRUE) {
        # similar to a markov chain probabilities
        if (markov == TRUE) {
            # doing the normalization
            M <- t(apply(M, 1, function(x) x / sum(x)))
        } else {
            # doing a general normalization
            M <- M / sum(M)
        }
    }

    return(M)
}
