\name{op_freq}
\alias{op_freq}
\docType{package}
\title{
    Computes the frequency of the ordinal patterns from a given times series
}
\description{
    This function computes the frequency of the ordinal patterns, according to
    the given parameters D and tau, and returns a map <pattern, m>, counting
    the quantity of each one of the D! patterns.
    This function tests the type of the given time series. If it is given a
    time series x of numeric valus, the function calls the ordinalPatters
    transformation before counting the frequency of patterns. If it is given
    a pre-computed list of symbols/patterns, this function only counts the
    frequency of the patterns.
}
\usage{
op_freq(x, D=3, tau=1, threads=1)
}
\arguments{
    \item{x}{The time series (univariate vector) as numeric values, or the
        pre-computed list of patterns}
    \item{D}{The embedding dimension (size of sliding window)}
    \item{tau}{The embedding delay ('step' value)}
    \item{threads}{The number of threads used to parallelize with OpenMP}
}
\value{
    A map <pattern, quantity> representing the frequency of each pattern
}
\author{Joao Borges <joao.borges@ufrn.br> [aut, cre]}
\examples{
# the first case, the function receives a time series to compute
x = rnorm(1000)
op_freq(x, 3, 1)
# in the second case, the function receives the already computed list of
# symbols/patterns
Pi = op(x, 3, 1)
op_freq(Pi, 3, 1)
}
