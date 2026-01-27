# TutorialGitHub

Teaching how to use Github for Data Science and Biostatistics

## Basic R Package for Descriptive Statistics

This repository contains a simple R package that provides functions for calculating descriptive statistics.

### Installation

You can install this package directly from GitHub using `devtools`:

```r
# Install devtools if you haven't already
install.packages("devtools")

# Install TutorialGitHub package
devtools::install_github("migariane/TutorialGitHub")
```

### Usage

#### Calculate descriptive statistics for a numeric vector:

```r
library(TutorialGitHub)

# Create sample data
data <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)

# Calculate descriptive statistics
stats <- desc_stats(data)
print(stats)
```

Output:
```
Descriptive Statistics
======================

Sample size:           10 
Mean:                  5.5 
Median:                5.5 
Mode:                  1 
Standard deviation:    3.0277 
Variance:              9.1667 
Minimum:               1 
Maximum:               10 
Range:                 9 
1st quartile (Q1):     3.25 
3rd quartile (Q3):     7.75 
Interquartile range:   4.5 
```

#### Calculate summary statistics for a data frame:

```r
# Create sample data frame
df <- data.frame(
  height = c(165, 170, 175, 180, 185),
  weight = c(60, 65, 70, 75, 80),
  age = c(25, 30, 35, 40, 45)
)

# Calculate summary statistics for all numeric columns
summary_stats(df)
```

Output:
```
  variable  n mean median       sd min max    q1    q3
1   height  5  175    175 7.905694 165 185 170.0 180.0
2   weight  5   70     70 7.905694  60  80  65.0  75.0
3      age  5   35     35 7.905694  25  45  30.0  40.0
```

### Features

- **desc_stats()**: Calculate comprehensive descriptive statistics for a numeric vector
  - Sample size, mean, median, mode
  - Standard deviation and variance
  - Minimum, maximum, and range
  - Quartiles (Q1, Q3) and interquartile range (IQR)

- **summary_stats()**: Calculate summary statistics for all numeric columns in a data frame

- **Handles missing values**: Both functions support `na.rm` parameter to handle missing data

### Author 

- Miguel Ángel Luque 
- Maria Eugenia Velasco

### Affiliation

- Departament of Statistic and Operations Reseach, University of Granada.


### License

MIT License - see LICENSE file for details
