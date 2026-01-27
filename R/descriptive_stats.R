#' Calculate Descriptive Statistics
#'
#' @description
#' This function calculates common descriptive statistics for a numeric vector.
#'
#' @param x A numeric vector
#' @param na.rm Logical. Should missing values be removed? Default is TRUE.
#'
#' @return A list containing descriptive statistics:
#' \itemize{
#'   \item n: Sample size
#'   \item mean: Arithmetic mean
#'   \item median: Median value
#'   \item mode: Mode (most frequent value)
#'   \item sd: Standard deviation
#'   \item variance: Variance
#'   \item min: Minimum value
#'   \item max: Maximum value
#'   \item range: Range (max - min)
#'   \item q1: First quartile (25th percentile)
#'   \item q3: Third quartile (75th percentile)
#'   \item iqr: Interquartile range
#' }
#'
#' @examples
#' # Basic usage
#' data <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
#' desc_stats(data)
#'
#' # With missing values
#' data_na <- c(1, 2, NA, 4, 5)
#' desc_stats(data_na, na.rm = TRUE)
#'
#' @export
desc_stats <- function(x, na.rm = TRUE) {
  # Input validation
  if (!is.numeric(x)) {
    stop("Input must be a numeric vector")
  }
  
  if (na.rm) {
    x <- x[!is.na(x)]
  }
  
  if (length(x) == 0) {
    stop("Input vector is empty after removing NA values")
  }
  
  # Calculate mode (most frequent value)
  calc_mode <- function(v) {
    uniq_v <- unique(v)
    tab <- tabulate(match(v, uniq_v))
    uniq_v[which.max(tab)]
  }
  
  # Calculate all statistics
  stats <- list(
    n = length(x),
    mean = mean(x, na.rm = FALSE),
    median = median(x, na.rm = FALSE),
    mode = calc_mode(x),
    sd = sd(x, na.rm = FALSE),
    variance = var(x, na.rm = FALSE),
    min = min(x, na.rm = FALSE),
    max = max(x, na.rm = FALSE),
    range = max(x, na.rm = FALSE) - min(x, na.rm = FALSE),
    q1 = quantile(x, probs = 0.25, na.rm = FALSE, names = FALSE),
    q3 = quantile(x, probs = 0.75, na.rm = FALSE, names = FALSE),
    iqr = IQR(x, na.rm = FALSE)
  )
  
  class(stats) <- c("desc_stats", "list")
  return(stats)
}

#' Print Method for Descriptive Statistics
#'
#' @description
#' Print method for objects of class 'desc_stats'
#'
#' @param x An object of class 'desc_stats'
#' @param ... Additional arguments (currently unused)
#'
#' @return Invisibly returns the input object
#'
#' @export
print.desc_stats <- function(x, ...) {
  cat("Descriptive Statistics\n")
  cat("======================\n\n")
  cat("Sample size:          ", x$n, "\n")
  cat("Mean:                 ", round(x$mean, 4), "\n")
  cat("Median:               ", round(x$median, 4), "\n")
  cat("Mode:                 ", round(x$mode, 4), "\n")
  cat("Standard deviation:   ", round(x$sd, 4), "\n")
  cat("Variance:             ", round(x$variance, 4), "\n")
  cat("Minimum:              ", round(x$min, 4), "\n")
  cat("Maximum:              ", round(x$max, 4), "\n")
  cat("Range:                ", round(x$range, 4), "\n")
  cat("1st quartile (Q1):    ", round(x$q1, 4), "\n")
  cat("3rd quartile (Q3):    ", round(x$q3, 4), "\n")
  cat("Interquartile range:  ", round(x$iqr, 4), "\n")
  
  invisible(x)
}

#' Summary Statistics for Data Frames
#'
#' @description
#' Calculate descriptive statistics for all numeric columns in a data frame
#'
#' @param data A data frame
#' @param na.rm Logical. Should missing values be removed? Default is TRUE.
#'
#' @return A data frame with descriptive statistics for each numeric column
#'
#' @examples
#' # Create a sample data frame
#' df <- data.frame(
#'   x = c(1, 2, 3, 4, 5),
#'   y = c(10, 20, 30, 40, 50),
#'   z = c("a", "b", "c", "d", "e")
#' )
#' summary_stats(df)
#'
#' @export
summary_stats <- function(data, na.rm = TRUE) {
  if (!is.data.frame(data)) {
    stop("Input must be a data frame")
  }
  
  # Get numeric columns
  numeric_cols <- sapply(data, is.numeric)
  
  if (sum(numeric_cols) == 0) {
    stop("Data frame contains no numeric columns")
  }
  
  # Calculate statistics for each numeric column
  results <- lapply(names(data)[numeric_cols], function(col) {
    stats <- desc_stats(data[[col]], na.rm = na.rm)
    data.frame(
      variable = col,
      n = stats$n,
      mean = stats$mean,
      median = stats$median,
      sd = stats$sd,
      min = stats$min,
      max = stats$max,
      q1 = stats$q1,
      q3 = stats$q3
    )
  })
  
  do.call(rbind, results)
}
