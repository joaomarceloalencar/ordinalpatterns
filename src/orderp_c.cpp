#include <Rcpp.h>
#include <vector>

using namespace Rcpp;
using namespace std;

//' Ordering Permutation (Thread-safe version)
//'
//' This function is a replacement to the R's order() function, but only
//' works for the ascending order. NOTE: the built-in function order() beats 
//' orderp() in execution time above n=100, wich is very impractal for an 
//' embedding dimension D.
//'
//' NOTE: This version is built with C++ native data types, removing the Rcpp
//' data types.
//'
//' @name orderp_c
//' @param x a numeric vector to order
//'
//' @return A numeric vector with the order of the vector fields
//
vector<double> orderp_c(const vector<double> x)
{
    // the initial vector size
    int n = x.size();

    // auxiliar counters
    int i,j;
    
    // the minimun index
    int mi;
    
    // an array to control the already checked values
    std::vector<bool> checked(n, false);

    // the return order
    vector<double> out(n);

    // NOTE: this is a naive try

    for(i = 0; i < n; ++i) 
    {
        // set mi as the first checked false
        for(j = 0; j < n; j++)
        {
            if (checked[j] == false)
            {
                mi = j;
                break;
            }
        }

        for(j = 0; j < n; j++)
        {
            if (x[j] < x[mi] && checked[j] == false)
            {
                mi = j;
            }
        }

        //Rprintf("mi:%d and val:%f\n", mi+1, x[mi]);
        
        // setting the value as checked and its position
        checked[mi] = true;
        out[i] = mi+1;
    }

    return out;
}
