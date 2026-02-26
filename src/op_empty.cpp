#include <Rcpp.h>

using namespace Rcpp;
using namespace std;

//' Creates an empty map of patterns
//' 
//' This function computes a map <pattern, 0> with empty values for each
//' one of the D! patterns, that will be used for counting the frequency of
//' patterns.
//'  
//' @name op_empty 
//' @param D The embedding dimension
//'
//' @return A map with 0 values for each pattern
//' 
// [[Rcpp::export]]
std::map<std::string, int> op_empty(int D=3)
{
    std::map<std::string, int> perms;

    int i;
    std::vector<int> items(D);

    // initializing the list of items
    for(i = 0; i < D; i++)
    {
        items[i] = i+1;
    }

    String s;
    
    //auto start = high_resolution_clock::now(); 
    
    // create each permutation and initialize it with 0
    do {
        s = "";
        for(i = 0; i < D; i++)
        {
            s += std::to_string(items[i]);
        }
        perms[s] = 0;
    } while ( std::next_permutation(items.begin(),items.end()) );

    //auto stop = high_resolution_clock::now();  
    //auto duration = duration_cast<microseconds>(stop - start); 
    //Rcout << "\t\tTIME EMPTY: " << duration.count() << " seconds" << endl;

    return perms;
}
