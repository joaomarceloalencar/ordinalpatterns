#include <Rcpp.h>
#include <omp.h>

//' Provides basic informations for OpenMP parallel execution
//'
// [[Rcpp::export]]
void par_info()
{
    #pragma omp parallel
    {
        Rprintf("MAX Threads: %d - NUM Procs: %d\n", 
            omp_get_max_threads(), omp_get_num_procs());
    }
}
