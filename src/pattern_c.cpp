#include <Rcpp.h>
#include <vector>

#include "orderp_c.h"

using namespace Rcpp;
using namespace std;

//' Compute a single ordinal pattern from a given sliding window (Thread-safe version)
//'
//' NOTE: This version is built with C++ native data types, removing the Rcpp
//' data types.
//'
//' @name pattern_c
//' @param w The sliding window to be permuted
//'
//' @return Returns the permutation pattern as a string
//
String pattern_c(const vector<double> w)
{
    // get the order of w
    vector<double> ord = orderp_c(w);
    // NOTE: using the thread-safe version of 'orderp' function

    // converting to a string
    String res = "";
    for(int i = 0; i < w.size(); i++)
    {
        res += std::to_string((int)ord[i]);
    }
    
    return res;
}
