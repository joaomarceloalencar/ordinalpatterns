\name{op}
\alias{op}
\docType{package}
\title{
    Compute the Bandt and Pompe's Ordinal Patterns Transformation
}
\description{
    This function performs the transformation of a given time series 'x' of size
    'n' onto its sequence of ordinal patterns Pi, of size n - (D-1) * tau, according
    to the parameters of embedding dimension 'D' and embedding delay 'tau'.

    The returned ordinal patterns consists of a vector of string symbols
    representing the patterns.
}
\usage{
op(x, D=3, tau=1, threads=1)
}
\arguments{
    \item{x}{The time series (univariate vector)}
    \item{D}{The embedding dimension (size of sliding window)}
    \item{tau}{The embedding delay ('step' value)}
    \item{threads}{The number of threads used to parallelize with OpenMP}
}
\value{
    Returns the list of symbols from the transformed dataset.
}
\author{Joao Borges <joao.borges@ufrn.br> [aut, cre]}
\examples{
x = rnorm(1000)
op(x, 3, 1)
}
