
<!-- README.md is generated from README.Rmd. Please edit that file -->

# hw4

<!-- badges: start -->

[![R-CMD-check](https://github.com/Tiantian-Lian/tiantil.hw4/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Tiantian-Lian/tiantil.hw4/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/Tiantian-Lian/tiantil.hw4/graph/badge.svg)](https://app.codecov.io/gh/Tiantian-Lian/tiantil.hw4)
<!-- badges: end -->

*hw4 is a package that mimics the linear regression function stats::lm()
by function lm625() and then prints the summary for statistics of the
generated model by function summary.lm625().*

lm625() fits OLS via a numerically stable QR decomposition, returning an
object with lm625 type including linear regression statistics like
coefficients, residuals, fitted values, sigma², variance of
coefficients, degree freedom of residuals, R², adjusted R². And then
summary.lm625() prints the summary of these linear regression statistics
and generate t-tests for coefficients and F-test for the full model.

## Installation

You can install the development version of lm625 from
[GitHub](https://github.com/) with:

``` r
# install.packages("devtools")
devtools::install_github("Tiantian-Lian/tiantil.hw4", build_vignettes = TRUE)
#> Using GitHub PAT from the git credential store.
#> Downloading GitHub repo Tiantian-Lian/tiantil.hw4@HEAD
#> ── R CMD build ─────────────────────────────────────────────────────────────────
#> * checking for file ‘/private/var/folders/5q/g4xj9gnj2r5276c_sdp2sy340000gn/T/RtmpxwUftu/remotesae1c669956b6/Tiantian-Lian-tiantil.hw4-1c3d37d/DESCRIPTION’ ... OK
#> * preparing ‘hw4’:
#> * checking DESCRIPTION meta-information ... OK
#> * installing the package to build vignettes
#> * creating vignettes ... OK
#> * checking for LF line-endings in source and make files and shell scripts
#> * checking for empty or unneeded directories
#> Omitted ‘LazyData’ from DESCRIPTION
#> * building ‘hw4_0.1.0.tar.gz’
#> Installing package into '/private/var/folders/5q/g4xj9gnj2r5276c_sdp2sy340000gn/T/RtmpoOojhK/temp_libpatha31859a911af'
#> (as 'lib' is unspecified)
```

## Example

These are basic examples which shows how to use the function lm625() and
summary.lm625() in hw4 package.

``` r
library(hw4)

# example 1
set.seed(1)
d_1 <- data.frame(y = rnorm(10), x = rnorm(10))
model_1 <- lm625(y ~ x, data = d_1)
summary.lm625(model_1)
#> Call:
#> lm625(formula = y ~ x, data = d_1)
#> 
#> Residuals:
#>        Min         1Q     Median         3Q        Max 
#> -1.2070502 -0.4114285  0.1862822  0.6009461  0.7972008 
#> 
#> Coefficients:
#>               Estimate Std. Error    t value  Pr(>|t|)
#> (Intercept)  0.2006195  0.2497172  0.8033869 0.4449633
#> x           -0.2749372  0.2390323 -1.1502094 0.2832770
#> 
#> 
#> Residual standard error: 0.7669456 on 8 degrees of freedom
#> Multiple R-squared:0.14190544,   Adjusted R-squared:0.03464361
#> F-statistic: 1.322982 on 1 and 8 DF,  p-value: 0.283277

# example 2
set.seed(2)
d_2 <- data.frame(x = rnorm(40))
d_2$y <- 1 + 2*d_2$x + rnorm(40, 0, 0.5)
model_2 <- lm625(y ~ x, data = d_2)
summary.lm625(model_2)
#> Call:
#> lm625(formula = y ~ x, data = d_2)
#> 
#> Residuals:
#>         Min          1Q      Median          3Q         Max 
#> -1.16251665 -0.38094815 -0.06587891  0.40234006  1.12539913 
#> 
#> Coefficients:
#>              Estimate Std. Error  t value     Pr(>|t|)
#> (Intercept) 0.9887963 0.09195660 10.75286 4.370831e-13
#> x           1.9174489 0.08348405 22.96785 6.964094e-24
#> 
#> 
#> Residual standard error: 0.5792975 on 38 degrees of freedom
#> Multiple R-squared:0.93280544,   Adjusted R-squared:0.9310372
#> F-statistic: 527.522 on 1 and 38 DF,  p-value: 6.964094e-24

# example 3
d_3 <- data.frame(iris)
model_3 <- lm625(iris$Sepal.Length ~ iris$Sepal.Width, data = d_3)
summary.lm625(model_3)
#> Call:
#> lm625(formula = iris$Sepal.Length ~ iris$Sepal.Width, data = d_3)
#> 
#> Residuals:
#>        Min         1Q     Median         3Q        Max 
#> -1.5561394 -0.6444588 -0.1119796  0.5661967  2.2225495 
#> 
#> Coefficients:
#>                    Estimate Std. Error   t value     Pr(>|t|)
#> (Intercept)       6.5262226  0.4788963 13.627631 6.469702e-28
#> iris$Sepal.Width -0.2233611  0.1550809 -1.440287 1.518983e-01
#> 
#> 
#> Residual standard error: 0.8250966 on 148 degrees of freedom
#> Multiple R-squared:0.013822654,  Adjusted R-squared:0.007159294
#> F-statistic: 2.074427 on 1 and 148 DF,  p-value: 0.1518983
```

## Consistency with stats::lm() based on example 2

``` r
fit_base <- stats::lm(y ~ x, data = d_2)

all.equal(coef(model_2), coef(fit_base), tol = 1e-8)
#> [1] TRUE
all.equal(as.vector(model_2$fitted.values), as.vector(fitted(fit_base)), tol = 1e-8)
#> [1] TRUE
```

## Learn more

A longer walk-through (including a small bench::mark() performance
comparison) is available in the vignette:

``` r
browseVignettes("hw4")
#> starting httpd help server ... done
```
