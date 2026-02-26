#include <Rcpp.h>
#include <vector>
#include <omp.h>
#include <chrono> 

#include "pattern_c.h"
#include "par_op_limits.h"

using namespace Rcpp;
using namespace std;

using namespace std::chrono; 

typedef std::chrono::high_resolution_clock::time_point TimeVar;

//' Compute the Bandt and Pompe's Ordinal Patterns Transformation
//'
//' This function performs the transformation of a given time series 'x' of size
//' 'n' onto its sequence of ordinal patterns, according to the parameters of 
//' embedding dimension 'D' and embedding delay 'tau'.
//'
//' The returned ordinal patterns consists of a vector of string symbols
//' representing the patterns.
//' 
//' This is a version using OpenMP to parallelize the OP computation.
//' In this version, it was necessary to use the thread-safe versions
//' of functions 'pattern' and 'orderp', which are 'pattern_c' and
//' 'orderp_c', respectively. These versions only uses C++ native data
//' types, removing the Rcpp data types. This was necessary to solve the
//' problem of 'stack imbalance', when R's garbage collector free the
//' memory used by its native data types in threads, generating
//' inconsistences with threads. Also, this solves the problem of 'stack
//' usage close to limit', due to the constant calls of stacking functions,
//' such as "op -> pattern -> orderp", using Rcpp native data types.
//'
//' @name op
//' @param x The time series (univariate vector)
//' @param D The embedding dimension (size of sliding window)
//' @param tau The embedding delay ('step' value)
//' @param threads The number of threads used to parallelize with OpenMP
//' @param debug To print debug messages
//'
//' @return The list of symbols from the transformed dataset.
//'
//' @usage
//' op(x, D=3, tau=1, threads=1, debug=FALSE)
//'
//' @examples
//' x = rnorm(1000)
//' op(x, 3, 1)
//
// [[Rcpp::plugins(openmp)]]
// [[Rcpp::export]]
StringVector op(NumericVector x, int D=3, int tau=1, int threads=1, bool debug = false)
{
    // using a thread-safe version with the native C++ data type
    std::vector<double> x_vec = Rcpp::as<std::vector<double>>(x); 
    // TODO: check if there is a way to improve this "duplication of memory"

    // the lenght of the vector
    int n = x_vec.size();

    // the number of symbols
    int sym_num = n-(D-1)*tau;

    //Rprintf("D,tau: %d %d\n",D,tau);
    //Rprintf("symnum: %d\n",sym_num);
    
    // the list of symbols to be returned
    // NOTE: using the thread-safe standard C++ data type
    std::vector<std::string> symbols(sym_num);

    // the limits of the looping in the time series
    int start, end;

    // the auxiliar variable used when computing the sequences 'w'
    int s;
            
    // NOTE: this is a version using OpenMP to parallelize the OP computation
    //
    // NOTE: in this version, it was necessary to use the thread-safe versions
    // of functions 'pattern' and 'orderp', which are 'pattern_c' and
    // 'orderp_c', respectively. These versions only uses C++ native data
    // types, removing the Rcpp data types. This was necessary to solve the
    // problem of 'stack imbalance', when R's garbage collector free the
    // memory used by its native data types in threads, generating
    // inconsistences with threads. 
        
    // defining the number of threads
    // omp_set_num_threads(threads);
    // NOTE: defining the number of threads as clause bellow

    // OpenMP parallel section
    #pragma omp parallel shared(symbols) private(start, end, s) num_threads(threads)
    {
        #pragma omp master
        {
            if (debug)
            {
                Rprintf("MAX Threads: %d - NUM Procs: %d\n", 
                omp_get_max_threads(), omp_get_num_procs());
            }
        }

        // local variables per thread
        int i, j;

        TimeVar t1, t2;
    
        // the sliding window
        vector<double> w(D);

        // the current thread rank
        int tid = omp_get_thread_num();
        
        // computing the limits (start, end) for each thread of rank 'tid',
        // these limits are used for each thread to acess different positions
        // of the shared time series 'x'
        par_op_limits(tid, threads, n, D, tau, &start, &end);

        // DEBUG
        if (debug)
        {
            t1 = high_resolution_clock::now(); 

            int num = omp_get_num_threads();
            Rprintf("tid: %d - num: %d - N: %d - D: %d - tau: %d - start: %d - end: %d\n", 
                tid, num, n, D, tau, start, end);
            // Rcout << "[" << tid  << "] started at: " << t1 << " s" << endl;
        }

        // discovering the sequences of order n
        for (s = start; s < (end-(D-1)*tau); s++)
        {
            // getting the subsequence for the respective window
            j = 0;
            for(i = s; i <= (s+(D-1)*tau); i+=tau)
            {
                // Rprintf("%d ",i);
                // w[j] = x[i];
                w[j] = x_vec[i]; // using the C++ native data type
                j++;
            }

            //Rprintf("[%d] %d %f,%f,%f\n",tid,s,w[0],w[1],w[2]);

            // copying the pattern to the symbol list
            symbols[s] = pattern_c(w);
            // NOTE: using the thread-safe version of 'pattern' function
        }

        // DEBUG
        if (debug)
        {
            t2 = high_resolution_clock::now(); 
            auto dur = duration_cast<microseconds>(t2 - t1); 
            Rcout << "[" << tid  << "] finished at: " << dur.count() << " mics" << endl;
            // Rprintf("[%d] finished at %f\n", tid, dur.count());
        }

        // NOTE: maybe this is not necessary, but it's included to be safe with
        // threads syncronization
        #pragma omp barrier
    }

    // converting back to Rcpp type
    return Rcpp::wrap(symbols);
}
