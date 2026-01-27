\name{summary_stats}
\alias{summary_stats}
\title{Summary Statistics for Data Frames}
\usage{
summary_stats(data, na.rm = TRUE)
}
\arguments{
\item{data}{A data frame}

\item{na.rm}{Logical. Should missing values be removed? Default is TRUE.}
}
\value{
A data frame with descriptive statistics for each numeric column
}
\description{
Calculate descriptive statistics for all numeric columns in a data frame
}
\examples{
# Create a sample data frame
df <- data.frame(
  x = c(1, 2, 3, 4, 5),
  y = c(10, 20, 30, 40, 50),
  z = c("a", "b", "c", "d", "e")
)
summary_stats(df)
}
