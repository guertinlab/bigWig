\name{profiles}
\alias{quantiles.metaprofile}
\alias{subsampled.quantiles.metaprofile}
\alias{confinterval.metaprofile}
\alias{bootstrapped.confinterval.metaprofile}
\alias{metaprofile.bigWig}
\title{Data Profile Utility Functions}
\description{Functions to create summary profiles out of data matrices.}

\usage{

quantiles.metaprofile(mat, quantiles = c(0.875, 0.5, 0.125))

subsampled.quantiles.metaprofile(mat, quantiles = c(0.875, 0.5, 0.125), fraction = 0.10, 
                                 n.samples = 1000)

confinterval.metaprofile(mat, alpha = 0.05)

bootstrapped.confinterval.metaprofile(mat, alpha = 0.05, n.samples = 300)

metaprofile.bigWig(bed, bw.plus, bw.minus = NULL, step = 1, name = "Signal",
                   matrix.op = NULL, matrix.args = list(),
                   profile.op = subsampled.quantiles.metaprofile,
                   profile.args = list(), ...)

}
\arguments{
  \item{mat}{the input data matrix; each row corresponds to a query region, columns to steps.}
  \item{quantiles}{vector of size three with top, middle and bottom quantile breaks to use in creating the summary profile.}
  \item{fraction}{fraction of the data (query regions) to include in each subsample.}
  \item{n.samples}{number of data samples to generate.}
  \item{alpha}{alpha value for confidence intervals (confidence level = 1 - alpha ).}
  \item{bed}{the input BED data.frame defining the set of query regions.}
  \item{bw.plus}{either an R object of class 'bigWig' or a character vector containing the prefix and suffix to the path of each bigWig fragment (path = <prefix><chrom><suffix>).}
  \item{bw.minus}{same as 'bw.plus', but for use with minus strand queries.}
  \item{step}{step size in base pairs.}
  \item{name}{character vector describing the data.}
  \item{matrix.op}{matrix scalling function to apply to the data.}
  \item{matrix.args}{list of additional arguments passed to \code{matrix.op} (beyond \code{mat} and \code{step}, which are always passed).}
  \item{profile.op}{summary profile funcion.}
  \item{profile.args}{list of additional arguments passed to \code{profile.op} (beyond \code{mat}).}
  \item{...}{extra arguments to be passed to matrix.op and/or profile.op.}
}

\value{Profile functions return a list with components \code{top}, \code{middle}, and \code{bottom} (numeric vectors of equal length) and \code{step} (integer, in base pairs) if the input matrix carried a \code{step} attribute. \code{metaprofile.bigWig} additionally returns \code{name} and \code{X0} (anchor position, in steps from the left edge, currently always 0).
}

\author{André Luís Martins}

\examples{
bw <- load.bigWig(system.file("extdata", "test_probe_bp.bigWig", package = "bigWig"))
bed <- data.frame(chrom = "chrP", start = 0L, end = 50L)
mat <- bed.step.bpQuery.bigWig(bw, bed, step = 5, as.matrix = TRUE)
quantiles.metaprofile(mat)
confinterval.metaprofile(mat)
unload.bigWig(bw)
}
