\name{desc_stats}
\alias{desc_stats}
\title{Calculate Descriptive Statistics}
\usage{
desc_stats(x, na.rm = TRUE)
}
\arguments{
\item{x}{A numeric vector}

\item{na.rm}{Logical. Should missing values be removed? Default is TRUE.}
}
\value{
A list containing descriptive statistics:
\itemize{
  \item n: Sample size
  \item mean: Arithmetic mean
  \item median: Median value
  \item mode: Mode (most frequent value)
  \item sd: Standard deviation
  \item variance: Variance
  \item min: Minimum value
  \item max: Maximum value
  \item range: Range (max - min)
  \item q1: First quartile (25th percentile)
  \item q3: Third quartile (75th percentile)
  \item iqr: Interquartile range
}
}
\description{
This function calculates common descriptive statistics for a numeric vector.
}
\examples{
# Basic usage
data <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
desc_stats(data)

# With missing values
data_na <- c(1, 2, NA, 4, 5)
desc_stats(data_na, na.rm = TRUE)
}
