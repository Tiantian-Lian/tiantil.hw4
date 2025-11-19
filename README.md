
<!-- README.md is generated from README.Rmd. Please edit that file -->

# hw4

<!-- badges: start -->

<!-- badges: end -->

*hw4 is a package that mimics the linear regression function stats::lm()
by function lm625() and then pints the statistics of the generated model
by method summary.lm625().* lm625() fits OLS via a numerically stable QR
decomposition, returning an object in lm625 type with linear regression
statistics like coefficients, residuals, fitted values, sigma², variance
of coefficients, degree freedom of residuals, R², adjusted R². And then
summary.lm625() prints the summary of these linear regression statistics
and generate t-tests for coefficients and F-test for the full model.

## Installation

You can install the development version of lm625 from
[GitHub](https://github.com/) with:

``` r
# install.packages("devtools")
devtools::install_github("Tiantian-Lian/tiantil.hw4", build_vignettes = TRUE)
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

# example 2
set.seed(2)
d_2 <- data.frame(x = rnorm(40))
d_2$y <- 1 + 2*d_2$x + rnorm(40, 0, 0.5)
model_2 <- lm625(y ~ x, data = d_2)
summary.lm625(model_2)

# example 3
d_3 <- data.frame(iris)
model_3 <- lm625(iris$Sepal.Length ~ iris$Sepal.Width, data = d_3)
summary.lm625(model_3)
```

## Consistency with stats::lm() based on example 2

``` r
fit_base <- stats::lm(y ~ x, data = d_2)

all.equal(coef(model_2), coef(fit_base), tol = 1e-8)
all.equal(as.vector(model_2$fitted.values), as.vector(fitted(fit_base)), tol = 1e-8)
```

## Learn more

A longer walk-through (including a small bench::mark() performance
comparison) is available in the vignette:

``` r
browseVignettes("hw4")
```
