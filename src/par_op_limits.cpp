#include <algorithm>

using namespace std;

//' Parallel OP - Split Length Calculation
//'
//' This function calculates the start and end values for the split of the time
//' series, and returns the final length of the division portion for each process.
//'
//' @param rank The rank of the process
//' @param threads The number of threads in the parallel processing
//' @param N The length of the time series
//' @param D The embedding dimension
//' @param tau The embedding delay of window
//' @param start A pointer to obtain the value of the start of the split
//' @param end A pointer to obtain the value of the end of the split
//'
void par_op_limits(int rank, int threads, int N, int D, int tau, int *start, int *end)
{
    // the start of the split 
    *start = rank * (N/threads);

    // the end of the split (cannot be larger than the time series length)
    //*end = min( (rank+1) * (N/threads) - 1 + (D-1) * tau, N - 1 );
    
    *end = min( (rank+1) * (N/threads) + (D-1) * tau, N );

    // *end = min( (rank+1) * (N/threads) - (D - 1) + (D-1) * tau, N - (D - 1) * tau );

    // Rprintf("[tid: %d] 1: %d - 2: %d \n",
    //         rank, (rank+1) * (N/threads) - (D - 1) + (D-1) * tau, N - (D - 1) * tau);

    // testing if this is the last split
    // NOTE: this is necessary for the cases where splits does not fit the
    // whole time series length
    if ((rank + 1) == threads)
    {
        *end = max( *end, N );
        // *end = max( *end, N - 1 );
        // *end = max( *end, N - (D-1) * tau );
    }

    // printf("[ IN ] Rank %d : start %d | end %d | len %d\n",rank, start, end, end - start + 1);
    
    // return *end - (*start + 1);
}
