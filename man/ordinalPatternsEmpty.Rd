\name{ordinalPatternsEmpty}
\alias{ordinalPatternsEmpty}
\docType{package}
\title{
    Creates an empty map of patterns
}
\description{
    This function computes a map <pattern, 0> with empty values for each
    one of the D! patterns, that will be used for counting the frequency of
    patterns.
}
\usage{
ordinalPatternsEmpty(D=3)
}
\arguments{
    \item{D}{The embedding dimension}
}
\value{
    A map with 0 values for each pattern
}
\author{Joao Borges <joao.borges@ufrn.br> [aut, cre]}
\examples{
ordinalPatternsEmpty(3)
}
