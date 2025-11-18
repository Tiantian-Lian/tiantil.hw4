#' Fit a linear model (hw4 version)
#'
#' @description
#' Fit an ordinary least squares linear regression model using QR
#' decomposition, similar to \code{stats::lm()}. The function takes a
#' model formula and a data frame, constructs the design matrix, and
#' computes the regression coefficients and related summary statistics.
#' It returns an object of class \code{"lm625"}.
#'
#' @details
#' For the linear model \eqn{y = X\beta + \varepsilon} with
#' \eqn{E[\varepsilon] = 0} and \eqn{\mathrm{Var}(\varepsilon) = \sigma^2 I},
#' the ordinary least squares estimator is
#' \eqn{\hat\beta = (X^\top X)^{-1} X^\top y}. In this implementation,
#' we instead compute a QR factorization \eqn{X = Q R} and solve the
#' triangular system for numerical stability. The estimated covariance
#' matrix of the coefficient estimator is
#' \eqn{\widehat{\mathrm{Var}}(\hat\beta) = \hat\sigma^2 (X^\top X)^{-1}
#'   = \hat\sigma^2 R^{-1} R^{-\top}}, where
#' \eqn{\hat\sigma^2 = \|y - \hat y\|^2 / (n - \mathrm{rank}(X))}.
#'
#' @param formula A model formula, such as \code{y ~ x1 + x2}.
#' @param data A data frame containing the variables used in \code{formula}.
#'
#' @return
#' An object of class \code{"lm625"} with components:
#' \describe{
#'   \item{terms}{The model terms object, as produced by \code{terms()}.}
#'   \item{coefficients}{A named numeric vector of estimated regression
#'     coefficients.}
#'   \item{residuals}{The vector of residuals \eqn{y - \hat y}.}
#'   \item{fitted.values}{The vector of fitted values \eqn{\hat y}.}
#'   \item{sigma2}{The residual variance estimate \eqn{\hat\sigma^2}.}
#'   \item{var.coefficients}{The estimated covariance matrix
#'     \eqn{\widehat{\mathrm{Var}}(\hat\beta)}.}
#'   \item{df}{A length-2 named numeric vector containing the residual
#'     and total degrees of freedom.}
#'   \item{n}{The sample size.}
#'   \item{rank}{The rank of the design matrix \eqn{X}.}
#'   \item{r.squared}{The coefficient of determination \eqn{R^2}.}
#'   \item{adj.r.squared}{The adjusted \eqn{R^2}.}
#'   \item{model}{The model frame used to fit the model.}
#'   \item{X}{The design matrix.}
#'   \item{Y}{The response vector.}
#' }
#'
#' @examples
#' set.seed(1)
#' d_1 <- data.frame(y = rnorm(20), x = rnorm(20))
#' model_1 <- lm625(y ~ x, data = d_1)
#' summary(model_1)
#' residuals(model_1)
#' fitted(model_1)
#' coef(model_1)
#'
#' set.seed(2)
#' d_2 <- data.frame(x = rnorm(40))
#' d_2$y <- 1 + 2 * d_2$x + rnorm(40, 0, 0.5)
#' model_2 <- lm625(y ~ x, data = d_2)
#' summary(model_2)
#'
#' @importFrom stats model.frame model.response model.matrix terms formula pt
#' @export
lm625 <- function(formula, data){
  m_data <- model.frame(formula, data)
  Y <- model.response(m_data)
  X <- model.matrix(formula, m_data)
  n <- nrow(X)

  qr_X <- qr(X)
  betas <- qr.coef(qr_X, Y)

  fitted_Y = X %*% betas
  residuals = Y - fitted_Y

  df_res <- n - qr_X$rank
  sigma2 <- as.numeric(crossprod(residuals)) / df_res

  R <- qr.R(qr_X)
  inv_XtX <- solve(R) %*% t(solve(R))
  var_coefficients <- sigma2 * inv_XtX

  SSY <- sum((Y - mean(Y))^2)
  r2 <- 1 - sum(residuals^2)/SSY
  adj_r2 <- 1 - (1 - r2) * (n - 1) / df_res


  out <- list(
    terms = terms(formula, data = data),
    coefficients = as.numeric(betas),
    residuals = residuals,
    fitted.values = fitted_Y,
    sigma2 = sigma2,
    var.coefficients = var_coefficients,
    df = c(residual = df_res, total = n - 1),
    n = n,
    r.squared = r2,
    adj.r.squared = adj_r2,
    model = m_data,
    X = X,
    Y = Y,
    rank = qr_X$rank
  )
  names(out$coefficients) <- colnames(X)
  class(out) <- "lm625"
  out
}

