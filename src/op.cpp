#include <Rcpp.h>
#include <vector>
#include <omp.h>

#include "pattern_c.h"
#include "par_op_limits.h"

using namespace Rcpp;
using namespace std;

// // NumericVector orderp_c(const NumericVector x)
// vector<double> orderp_c(vector<double> x)
// {
//     // the initial vector size
//     int n = x.size();
//
//     // auxiliar counters
//     int i,j;
//     
//     // the minimun index
//     int mi;
//     
//     // an array to control the already checked values
//     bool checked[n] = {false};
//
//     // the return order
//     // NumericVector out(n);
//     vector<double> out(n);
//
//     // NOTE: this is a naive try
//
//     for(i = 0; i < n; ++i) 
//     {
//         // set mi as the first checked false
//         for(j = 0; j < n; j++)
//         {
//             if (checked[j] == false)
//             {
//                 mi = j;
//                 break;
//             }
//         }
//
//         for(j = 0; j < n; j++)
//         {
//             if (x[j] < x[mi] && checked[j] == false)
//             {
//                 mi = j;
//             }
//         }
//
//         //Rprintf("mi:%d and val:%f\n", mi+1, x[mi]);
//         
//         // setting the value as checked and its position
//         checked[mi] = true;
//         out[i] = mi+1;
//     }
//
//     return out;
// }
//
// String pattern_c(const NumericVector w)
// String pattern_c(vector<double> w)
// {
//     // get the order of w
//     // NumericVector ord = orderp_c(w);
//     vector<double> ord = orderp_c(w);
//
//     // converting to a string
//     String res = "";
//     for(int i = 0; i < w.size(); i++)
//     {
//         res += std::to_string((int)ord[i]);
//     }
//     
//     return res;
// }

//' Compute the Bandt and Pompe's Ordinal Patterns Transformation
//'
//' This function performs the transformation of a given time series 'x' of size
//' 'n' onto its sequence of ordinal patterns, according to the parameters of 
//' embedding dimension 'D' and embedding delay 'tau'.
//'
//' @param x The time series (univariate vector)
//' @param D The embedding dimension (size of sliding window)
//' @param tau The embedding delay ('step' value)
//' @param threads The number of threads used to parallelize with OpenMP
//'
//' @return The list of symbols from the transformed dataset.
//
// [[Rcpp::export]]
StringVector op(NumericVector x, int D=3, int tau=1, int threads=1)
{
    // the lenght of the vector
    int n = x.size();

    // the number of symbols
    int sym_num = n-(D-1)*tau;

    //Rprintf("D,tau: %d %d\n",D,tau);
    //Rprintf("symnum: %d\n",sym_num);
    
    // the list of symbols to be returned
    StringVector symbols(sym_num);

    // the limits of the looping in the time series
    int start, end;

    // the auxiliar variable used when computing the sequences 'w'
    int s;
            
    // start = 0;
    // end = n - (D - 1) * tau;
    // Rprintf("[>] start: %d - end: %d\n", start, end);

    // NOTE: this is a version using OpenMP for parallelize the OP computation
    //
    // NOTE: in this version, it was necessary to use the thread-safe versions
    // of functions 'pattern' and 'orderp', which are 'pattern_c' and
    // 'orderp_c', respectively. These versions only uses C++ nativa data
    // types, removing the Rcpp data types. This was necessary to solve the
    // problem of 'stack imbalance', when R's garbage collector free the
    // memory used by its native data types in threads, generating
    // inconsistences with threads. 
    //
        
    // defining the number of threads
    omp_set_num_threads(threads);

    #pragma omp parallel shared(symbols) private(start, end, s)
    {
        // TODO: ver se cria uma funcao para obter informacoes sobre a
        // quantidade de processos disponiveis em uma maquina, antes de rodar a
        // execucao em si, e com outras informacoes uteis tb

        // #pragma omp master
        // {
        //     Rprintf("MAX Threads: %d - NUM Procs: %d\n", 
        //         omp_get_max_threads(), omp_get_num_procs());
        // }

        // local variables per thread
        int i, j;
    
        // the sliding window
        vector<double> w(D); // TODO: deve iniciar fora e colocar private?

        // the current thread rank
        int tid = omp_get_thread_num();
        
        // computing the limits (start, end) for each thread of rank 'tid',
        // these limits are used for each thread to acess different positions
        // of the shared time series 'x'
        par_op_limits(tid, threads, n, D, tau, &start, &end);

        // DEBUG
        // int num = omp_get_num_threads();
        // Rprintf("tid: %d - num: %d - N: %d - D: %d - tau: %d - start: %d - end: %d\n", 
        //         tid, num, n, D, tau, start, end);


        // TODO: ajustar as documentacoes contendo a informacao de threads
        
        // discovering the sequences of order n
        for (s = start; s < (end-(D-1)*tau); s++)
        {
            // getting the subsequence for the respective window
            j = 0;
            for(i = s; i <= (s+(D-1)*tau); i+=tau)
            {
                //Rprintf("%d ",i);
                w[j] = x[i];
                j++;
            }

            // FIX: the following problem still exists, maybe it is necessary
            // to pass the parameters for pattern and orderp by reference, to
            // no create stacks, or freeing the space used by the stack after
            // calling the functions
            // FIX: Also, this solves the problem of 'stack
            // usage close to limit', due to the constant calls of stacking functions,
            // such as "op -> pattern -> orderp", using Rcpp native data types.


            //Rprintf("[%d] %d %f,%f,%f\n",tid,s,w[0],w[1],w[2]);

            // copying the pattern to the symbol list
            symbols[s] = pattern_c(w);
            // NOTE: using the thread-safe version of 'pattern' function
        }

        // NOTE: maybe this is not necessary, bu include to be safe with
        // threads syncronization
        #pragma omp barrier
    }

    return symbols;
}
