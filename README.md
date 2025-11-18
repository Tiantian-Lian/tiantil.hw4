
<!-- README.md is generated from README.Rmd. Please edit that file -->

# lm625

<!-- badges: start -->

<!-- badges: end -->

*lm625 is a package that mimics the linear regression package
stats::lm() with a formula interface and relevant methods (print.lm625,
summary.lm625, coef.lm625, residuals.lm625, fitted.lm625).* It fits OLS
via a numerically stable QR decomposition, returning coefficients,
standard errors, t-tests, R² / adjusted R², fitted values, residuals.

## Installation

You can install the development version of lm625 from
[GitHub](https://github.com/) with:

``` r
# install.packages("devtools")
devtools::install_github("Tiantian-Lian/tiantil.hw4", build_vignettes = TRUE)
#> Using GitHub PAT from the git credential store.
#> Downloading GitHub repo Tiantian-Lian/tiantil.hw4@HEAD
#> ── R CMD build ─────────────────────────────────────────────────────────────────
#> * checking for file ‘/private/var/folders/5q/g4xj9gnj2r5276c_sdp2sy340000gn/T/RtmpTt4i81/remotes36a676b9c3f/Tiantian-Lian-tiantil.hw4-486e0e6/DESCRIPTION’ ... OK
#> * preparing ‘hw4’:
#> * checking DESCRIPTION meta-information ... OK
#> * installing the package to build vignettes
#> * creating vignettes ... OK
#> * checking for LF line-endings in source and make files and shell scripts
#> * checking for empty or unneeded directories
#> Omitted ‘LazyData’ from DESCRIPTION
#> * building ‘hw4_0.1.0.tar.gz’
#> Installing package into '/private/var/folders/5q/g4xj9gnj2r5276c_sdp2sy340000gn/T/RtmpXgZVJz/temp_libpathd464073418b'
#> (as 'lib' is unspecified)
```

## Example

This is a basic example which shows you how to solve a common problem:

``` r
library(hw4)

# example 1
set.seed(1)
d_1 <- data.frame(y = rnorm(20), x = rnorm(20))
model_1 <- lm625(y ~ x, data = d_1)

summary(model_1)
#> $coefficients
#>               Estimate Std. Error    t value  Pr(>|t|)
#> (Intercept)  0.1890485  0.2047877  0.9231439 0.3681420
#> x           -0.2279818  0.2411177 -0.9455206 0.3569138
#> 
#> $sigma
#> [1] 0.9158117
#> 
#> $df
#> residual    total 
#>       18       19 
#> 
#> $r.squared
#> [1] 0.04731707
#> 
#> $adj.r.squared
#> [1] -0.005609758
#> 
#> attr(,"class")
#> [1] "summary.lm625"
residuals(model_1)
#>          [,1]
#> 1  -0.6059922
#> 2   0.1729077
#> 3  -1.0076776
#> 4   0.9526964
#> 5   0.2817683
#> 6  -1.0223132
#> 7   0.2628620
#> 8   0.2139715
#> 9   0.2777234
#> 10 -0.3991538
#> 11  1.6324869
#> 12  0.1773610
#> 13 -0.7219070
#> 14 -2.4160149
#> 15  0.6219379
#> 16 -0.3285933
#> 17 -0.2951297
#> 18  0.7412653
#> 19  0.8829585
#> 20  0.5788430
fitted(model_1)
#>           [,1]
#> 1  -0.02046161
#> 2   0.01073566
#> 3   0.17204903
#> 4   0.64258444
#> 5   0.04773951
#> 6   0.20184482
#> 7   0.22456703
#> 8   0.52435324
#> 9   0.29805799
#> 10  0.09376542
#> 11 -0.12070570
#> 12  0.21248222
#> 13  0.10066642
#> 14  0.20131506
#> 15  0.50299299
#> 16  0.28365969
#> 17  0.27893942
#> 18  0.20257086
#> 19 -0.06173726
#> 20  0.01505832
coef(model_1)
#> (Intercept)           x 
#>   0.1890485  -0.2279818
print(model_1)
#> Call: lm625(y ~ x)
#> Coefficients:
#> (Intercept)           x 
#>    0.189048   -0.227982

# example 2
set.seed(2)
d_2 <- data.frame(x = rnorm(40))
d_2$y <- 1 + 2*d_2$x + rnorm(40, 0, 0.5)
model_2 <- lm625(y ~ x, data = d_2)

summary(model_1)
#> $coefficients
#>               Estimate Std. Error    t value  Pr(>|t|)
#> (Intercept)  0.1890485  0.2047877  0.9231439 0.3681420
#> x           -0.2279818  0.2411177 -0.9455206 0.3569138
#> 
#> $sigma
#> [1] 0.9158117
#> 
#> $df
#> residual    total 
#>       18       19 
#> 
#> $r.squared
#> [1] 0.04731707
#> 
#> $adj.r.squared
#> [1] -0.005609758
#> 
#> attr(,"class")
#> [1] "summary.lm625"
residuals(model_1)
#>          [,1]
#> 1  -0.6059922
#> 2   0.1729077
#> 3  -1.0076776
#> 4   0.9526964
#> 5   0.2817683
#> 6  -1.0223132
#> 7   0.2628620
#> 8   0.2139715
#> 9   0.2777234
#> 10 -0.3991538
#> 11  1.6324869
#> 12  0.1773610
#> 13 -0.7219070
#> 14 -2.4160149
#> 15  0.6219379
#> 16 -0.3285933
#> 17 -0.2951297
#> 18  0.7412653
#> 19  0.8829585
#> 20  0.5788430
fitted(model_1)
#>           [,1]
#> 1  -0.02046161
#> 2   0.01073566
#> 3   0.17204903
#> 4   0.64258444
#> 5   0.04773951
#> 6   0.20184482
#> 7   0.22456703
#> 8   0.52435324
#> 9   0.29805799
#> 10  0.09376542
#> 11 -0.12070570
#> 12  0.21248222
#> 13  0.10066642
#> 14  0.20131506
#> 15  0.50299299
#> 16  0.28365969
#> 17  0.27893942
#> 18  0.20257086
#> 19 -0.06173726
#> 20  0.01505832
coef(model_1)
#> (Intercept)           x 
#>   0.1890485  -0.2279818
print(model_1)
#> Call: lm625(y ~ x)
#> Coefficients:
#> (Intercept)           x 
#>    0.189048   -0.227982
```

## Consistency with stats::lm()

``` r
fit_base <- stats::lm(y ~ x, data = d_2)

all.equal(unname(coef(model_2)), unname(coef(fit_base)), tol = 1e-8)
#> [1] TRUE
all.equal(unname(fitted(model_2)), unname(fitted(fit_base)), tol = 1e-8)
#> [1] "Attributes: < Modes: list, NULL >"                   
#> [2] "Attributes: < Lengths: 1, 0 >"                       
#> [3] "Attributes: < names for target but not for current >"
#> [4] "Attributes: < current is not list-like >"            
#> [5] "target is matrix, current is numeric"
```

## Learn more

A longer walk-through (including a small bench::mark() performance
comparison) is available in the vignette:

``` r
browseVignettes("hw4")
#> starting httpd help server ... done
```
