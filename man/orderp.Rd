\name{orderp}
\alias{orderp}
\docType{package}
\title{
Ordering Permutation
}
\description{
This function computes the necessary permutation in the elements of a given
vector x, so they are sorted in ascending order with respect to their values.

This function is a replacement to the R's order() function, but only
works for the ascending order. 

NOTE: the built-in function order() beats orderp() in execution time above
n=100, which is very impractal for an embedding dimension D.
}
\usage{
orderp(x)
}
\arguments{
    \item{x}{a numeric vector to order}
}
\value{
    A numeric vector with the order of the vector fields
}
\author{Joao Borges <joao.borges@ufrn.br> [aut, cre]}
\examples{
# these values, to be ordered, must be permuted, keeping the 1st value in its
# current position, but following by the 3rd value and, finally, the 2nd value,
# thus, the necessary permutation corresponds to 1, 3, 2.
x = c(-0.37694, 1.22490, 0.34387)
orderp(x)
}
