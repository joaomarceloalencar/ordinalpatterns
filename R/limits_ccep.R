#' Computes the limits of the CCEP plane
#'
#' This function computes the minimum and maximum limits for the CCEP plane,
#' according to the D! barycenters of a given D. For a given value of
#' permutation entropy H in the range 0 to 1, computes the minimum (1) and
#' maximum (2) values of the statistical complexity C.
#'
#' @param D The embedding dimension (size of sliding window)
#'
#' @return A matrix n x 3, with the H, C points for the minimum (1) and maximum
#' (2) limits Z
#'
#' @details `limitsCCEP` is a function to be called when you are creating the
#' limits and saving them to be used for the functions to plot the CCEP, 
#' according to the necessary values of D. 
#' This function is not meant to be used constantly, so it was not
#' implemented in C++.
#'
#' The returned matrix has 3 columns:
#' "H" "C" "Z"
#' corresponding to the Normalized Permutation Shannon Entropy (H), 
#' the Statistical Complexity (C), for the x-axis and y-axis of the plot, 
#' and a third Z column, indicating whether the point correspond to the min
#' limit (1) or max limit (2).
#'
#' @export
#'
#' @examples
#' lim3 <- limits_ccep(D=3)
#' plot(lim3[,1], lim3[,2], type="l", xlab="H", ylab="C")
limits_ccep <- function(D) {
    # defining the limits for computing the minimun and maximum limits
    lenmin <- 5000
    lenmax <- 1000

    # size of probability space
    N <- factorial(D)

    # matrix of barycenters (sub-simplex)
    b <- matrix(0, ncol = N, nrow = N)

    # computing the barycenters
    for (i in 1:N) {
        j <- N - (i - 1)
        b[i, i:N] <- rep(1 / j, j)
    }

    # NOTE: evaluated in the intervals between barycenters

    # C_min

    # the computed metrics (HxC) for C_min curve
    d1 <- matrix(0, ncol = 2, nrow = 0)

    P <- seq(b[1, N], b[N, N], length.out = lenmin)
    b2 <- b[1, ]
    for (i in 2:length(P)) {
        # p
        p <- P[i]
        b2[N] <- p
        # 1-p
        b2[1:(N - 1)] <- rep((1 - p) / (N - 1), N - 1)
        d1 <- rbind(
            d1,
            c(
                permutation_entropy(b2, normalized = TRUE),
                statistical_complexity(b2, normalized = TRUE)
            )
        )
    }
    # adjusting the order of C_min limits
    d1 <- d1[nrow(d1):1, ]

    # C_max

    # the computed metrics (HxC) for C_max curve
    d2 <- matrix(0, ncol = 2, nrow = 0)

    for (i in 1:(N - 1)) {
        P <- seq(b[i, i], b[i + 1, i], length.out = lenmax)
        b2 <- b[i, ]
        # print(P)
        for (j in 2:length(P)) {
            # p
            p <- P[j]
            b2[i] <- p
            # 1-p
            b2[(i + 1):N] <- rep((1 - p) / (N - i), N - i)
            d2 <- rbind(
                d2,
                c(
                    permutation_entropy(b2, normalized = TRUE),
                    statistical_complexity(b2, normalized = TRUE)
                )
            )
        }
    }

    # concatenating the min and max curves to save
    # NOTE: adding a third column Z indicating whether the point
    #   is for the C_min or C_max curves
    d <- rbind(cbind(d1, 1), cbind(d2, 2))

    # renaming columns
    colnames(d) <- c("H", "C", "Z")

    # saving the limits to a file
    return(d)
}
