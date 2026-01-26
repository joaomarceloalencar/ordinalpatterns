#include <Rcpp.h>

#include "op.h"
#include "op_empty.h"

using namespace Rcpp;
using namespace std;

//' Ordinal Patterns Frequency
//'
//' This function computes the frequency of the ordinal patterns, according to
//' the given parameters D and tau, and returns a map <pattern, m>, counting
//' the quantity of each one of the D! patterns.
//' This function tests the type of the given time series. If it is given a
//' time series x of numeric valus, the function calls the ordinalPatters
//' transformation before counting the frequency of patterns. If it is given
//' a pre-computed list of symbols/patterns, this function only counts the
//' frequency of the patterns.
//'
//' @name op_freq
//' @param x The time series (univariate vector)
//' @param D The embedding dimension (size of sliding window)
//' @param tau The embedding delay ('step' value)
//' @param threads The number of threads used to parallelize with OpenMP
//' @param debug To print debug messages
//'
//' @usage
//' op_freq(x, D=3, tau=1, threads=1, debug=FALSE)
//'
//' @examples
//' # the first case, the function receives a time series to compute
//' x = rnorm(1000)
//' op_freq(x, 3, 1)
//' # in the second case, the function receives the already computed list of
//' # symbols/patterns
//' Pi = op(x, 3, 1)
//' op_freq(Pi, 3, 1)
//'
//' @return A map <pattern, quantity> representing the frequency of each pattern
//
// [[Rcpp::export]]
std::map<std::string, int> op_freq(SEXP &x, int D = 3, int tau = 1, int threads=1, bool debug = false) 
{
    std::map<std::string, int> perms = op_empty(D);
    StringVector symbols;

    // Details: 
    // - https://mpadge.github.io/blog/blog002.html
    // - https://cran.r-project.org/doc/manuals/R-exts.html#Registering-native-routines

    // check the type of the given input time series
    switch (TYPEOF(x)) 
    {
        // if it is given a numeric vector
        case REALSXP:
        {
            symbols = op(Rcpp::as<Rcpp::NumericVector>(x), D, tau, threads, debug);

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

    // counting the patterns
    for (int i = 0; i < symbols.size(); i++)
    {
      ++perms[(String)symbols[i]];
    }

    return perms;
}
