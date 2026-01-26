#include <Rcpp.h>

#include "op.h"

using namespace Rcpp;

//' Ordinal Patterns Transition Matrix (adjacency list)
//'
//' This function computes the transition matrix (adjacency list) correspondent
//' to the frequency of consecutive patterns from the set of ordinal patterns
//' Pi obtained from a given time series x of length n.
//' This function tests the type of the given time series. If it is given a
//' time series x of numeric valus, the function calls the ordinalPatters
//' transformation before counting the frequency of transition patterns. 
//' If it is given a pre-computed list of symbols/patterns, this function only
//' counts the frequency of the consecutive patterns.
//' 
//' Returns a map consisting of an adjacency list of the number of counted 
//' transitions from one pattern to other patterns present in the ordinal patterns.
//' 
//' @name op_al
//' @param x The time series (univariate vector) or the pre-computed symbols
//' @param D The embedding dimension (size of sliding window)
//' @param tau The embedding delay ('step' value)
//' @param lag The lag/hop to consider for the consecutive patterns in transition
//' @param threads The number of threads used to parallelize with OpenMP
//'
//' @usage
//' op_al(x, D=3, tau=1, lag=1, threads=1)
//'
//' @examples
//' # the first case, the function receives a time series to compute
//' x = rnorm(1000)
//' op_al(x, 3, 1, 1)
//' # in the second case, the function receives the already computed list of
//' # symbols/patterns
//' Pi = op(x, 3, 1)
//' op_al(Pi, 3, 1, 1)
//
// [[Rcpp::export]]
std::map<std::string, std::map<std::string, int>> 
op_al(SEXP &x, int D=3, int tau=1, int lag=1, int threads=1)
{
    // the transition matrix
    // NOTE: the matrix initialization was removed, and this adjustment is made in R
    std::map<std::string, std::map<std::string, int>> M;

    // computing the symbols
    StringVector symbols;
    
    // check the type of the given input time series
    switch (TYPEOF(x)) 
    {
        // if it is given a numeric vector
        case REALSXP:
        {
            symbols = op(Rcpp::as<Rcpp::NumericVector>(x), D, tau, threads);

            break;
        }
        // if it is given a pre-computed list os symbols/patterns
        case STRSXP:
        {
            symbols = Rcpp::as<Rcpp::StringVector>(x);

            break;
        }
        default:
        {
            Rcpp::stop ("incompatible type");
        }
    }

    // counting the transitions
    for(int i = lag; i < symbols.size(); i++)
    {
        ++M[(String)symbols[i-lag]][(String)symbols[i]];
    }

    return M;
}
