\name{ordinalPatternsTMAdjList}
\alias{ordinalPatternsTMAdjList}
\docType{package}
\title{
    Ordinal Patterns Transition Matrix (adjacency list)
}
\description{
    This function computes the transition matrix (adjacency list) correspondent
    to the frequency of consecutive patterns from the set of ordinal patterns
    Pi obtained from a given time series x of length n.
    This function tests the type of the given time series. If it is given a
    time series x of numeric valus, the function calls the ordinalPatters
    transformation before counting the frequency of transition patterns. 
    If it is given a pre-computed list of symbols/patterns, this function only
    counts the frequency of the consecutive patterns.
}
\usage{
ordinalPatternsTMAdjList(x, D=3, tau=1, lag=1)
}
\arguments{
    \item{x}{The time series (univariate vector) as numeric values or the
        pre-computed list of patterns}
    \item{D}{The embedding dimension (size of sliding window)}
    \item{tau}{The embedding delay ('step' value)}
    \item{lag}{The lag/hop to consider for the consecutive patterns in transition}
}
\value{
    Returns a map consisting of an adjacency list of the number of counted 
    transitions from one pattern to other patterns present in the ordinal patterns.
}
\author{Joao Borges <joao.borges@ufrn.br> [aut, cre]}
\examples{
# the first case, the function receives a time series to compute
x = rnorm(1000)
ordinalPatternsTMAdjList(x, 3, 1, 1)
# in the second case, the function receives the already computed list of
# symbols/patterns
Pi = ordinalPatterns(x, 3, 1)
ordinalPatternsTMAdjList(Pi, 3, 1, 1)
}
