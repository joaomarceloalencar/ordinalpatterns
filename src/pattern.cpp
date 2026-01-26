#include <Rcpp.h>

#include "orderp.h"

using namespace Rcpp;

//' Compute a single ordinal pattern from a given sliding window
//'
//' Given a numeric vector w, consisting of a sliding window to be permutted,
//' this functions compute the permutation order of the elements of w and
//' create a string to represent the corresponding ordinal pattern. 
//'
//' @name pattern
//' @param w The sliding window to be permuted
//'
//' @return Returns the permutation pattern as a string
//'
//' @usage
//' pattern(w)	
//'
//' @examples
//' # these values, to be ordered, must be permuted, keeping the 1st value in its
//' # current position, but following by the 3rd value and, finally, the 2nd value,
//' # thus, the necessary permutation corresponds to 1, 3, 2. Consequently, the
//' # permutation pattern obtained is the pattern "132"
//' x = c(-0.37694, 1.22490, 0.34387)
//' pattern(x)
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
