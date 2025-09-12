\name{pattern}
\alias{pattern}
\docType{package}
\title{
    Compute a single ordinal pattern from a given sliding window
}
\description{
    Given a numeric vector w, consisting of a sliding window to be permutted,
    this functions compute the permutation order of the elements of w and
    create a string to represent the corresponding ordinal pattern. 
}
\usage{
pattern(w)	
}
\arguments{
    \item{w}{The sliding window to be permuted}
}
\value{
    Returns the permutation pattern as a string
}
\author{Joao Borges <joao.borges@ufrn.br> [aut, cre]}
\examples{
# these values, to be ordered, must be permuted, keeping the 1st value in its
# current position, but following by the 3rd value and, finally, the 2nd value,
# thus, the necessary permutation corresponds to 1, 3, 2. Consequently, the
# permutation pattern obtained is the pattern "132"
x = c(-0.37694, 1.22490, 0.34387)
pattern(x)
}
