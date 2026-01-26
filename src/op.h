#include <Rcpp.h>

#include "pattern.h"

using namespace Rcpp;

StringVector op(NumericVector x, int D=3, int tau=1, int threads=1, bool debug=false);
