#' Ordinal Patterns Transition Graph
#'
#' This function computes the transition graph correspondent to consecutive
#' patterns from the set of ordinal patterns Pi obtained from a given time 
#' series x of length n. The first step consists of computing a transition
#' matrix and, then, creating a graph as the 'igraph' format.
#' This function tests the type of the given time series. If it is given a
#' time series x of numeric valus, the function calls the ordinalPatterns
#' transformation before creating the graph of transition patterns.
#' If it is given a pre-computed list of symbols/patterns, this function only
#' creates the transition graph of the consecutive patterns.
#'
#' @param x The time series (univariate vector) or the pre-computed symbols
#' @param D The embedding dimension (size of sliding window)
#' @param tau The embedding delay ('step' value)
#' @param empty FALSE to remove the vertices with 0 degree
#' @param normalized Returns as percentage
#' @param markov Normalization as a markov chain (rows sum up to 1)
#' @param lag The lag to consider for the consecutive patterns in transition
#' @param threads The number of threads used to parallelize with OpenMP
#'
#' @return An 'igraph' graph corresponding to a transition graph of ordinal
#'  patterns
#'
#' @export
#'
#' @examples
#' x <- rnorm(1000)
#' xtg <- op_tg(x, 3, 1)
op_tg <- function(x, D = 3, tau = 1, empty = FALSE,
                              normalized = TRUE, markov = FALSE, lag = 1, threads = 1)
{
    # adjacency matrix from bandt pompe transition
    A <- op_tm(x, D = D, tau = tau, normalized = normalized,
        markov = markov, lag = lag, threads = threads)

    # constructing the graph
    gA <- graph_from_adjacency_matrix(A, mode = "directed", weighted = TRUE)

    # removing vertices without transition
    if (empty == FALSE)
    {
        gA <- delete_vertices(gA, which(igraph::degree(gA) == 0))
    }

    return(gA)
}
