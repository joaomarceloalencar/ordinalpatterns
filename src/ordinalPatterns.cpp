#include <Rcpp.h>

#include "pattern.h"

using namespace Rcpp;

//' Compute the Bandt and Pompe's Ordinal Patterns Transformation
//'
//' This function performs the transformation of a given time series 'x' of size
//' 'n' onto its sequence of ordinal patterns, according to the parameters of 
//' embedding dimension 'D' and embedding delay 'tau'.
//'
//' @param x The time series (univariate vector)
//' @param D The embedding dimension (size of sliding window)
//' @param tau The embedding delay ('step' value)
//'
//' return: The list of symbols from the transformed dataset.
//
// [[Rcpp::export]]
StringVector ordinalPatterns(NumericVector x, int D=3, int tau=1)
{
    // aux
    int i, j, s;

    // the lenght of the vector
    int n = x.size();

    // the number of symbols
    int sym_num = n-(D-1)*tau;

    //Rprintf("D,tau: %d %d\n",D,tau);
    //Rprintf("symnum: %d\n",sym_num);
    
    // the list of symbols to be returned
    StringVector symbols(sym_num);

    // the sliding window
    NumericVector w(D);

    // discovering the sequences of order n
    for (s = 0; s < (n-(D-1)*tau); s++)
    {
        // getting the subsequence for the respective window
        j = 0;
        for(i = s; i <= (s+(D-1)*tau); i+=tau)
        {
            //Rprintf("%d ",i);
            w[j] = x[i];
            j++;
        }    

        //Rprintf("%d %f,%f,%f\n",s,w[0],w[1],w[2]);

        // copying the pattern to the symbol list
        symbols[s] = pattern(w);
    }

    return symbols;
}
