#include <Rcpp.h>

#include "pattern.h"

using namespace Rcpp;

StringVector ordinalPatterns(NumericVector x, int D=3, int tau=1);
