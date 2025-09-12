#include <Rcpp.h>

#include "orderp.h"

using namespace Rcpp;

//' Compute a single ordinal pattern from a given sliding window
//'
//' @param w The sliding window to be permuted
//'
//' @return Returns the permutation pattern as a string
//
// [[Rcpp::export]]
String pattern(NumericVector w)
{
    // get the order of w
    NumericVector ord = orderp(w);

    // converting to a string
    String res = "";
    for(int i = 0; i < w.size(); i++)
    {
        res += std::to_string((int)ord[i]);
    }
    
    return res;
}
