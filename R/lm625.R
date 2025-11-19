#' Fit a linear model (hw4 version)
#' @rdname lm625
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
#'   \item{call}{The original function call.}
#'   \item{terms}{The model terms object, as produced by \code{terms()}.}
#'   \item{coefficients}{A named numeric vector of estimated regression
#'     coefficients.}
#'   \item{residuals}{The vector of residuals \eqn{y - \hat y}.}
#'   \item{fitted.values}{The vector of fitted values \eqn{\hat y}.}
#'   \item{sigma2}{The residual variance estimate \eqn{\hat\sigma^2}.}
#'   \item{var.coefficients}{The estimated covariance matrix
#'     \eqn{\widehat{\mathrm{Var}}(\hat\beta)}.}
#'   \item{df.residual}{Residual degrees of freedom \eqn{n - \mathrm{rank}(X)}.}
#'   \item{r.squared}{The coefficient of determination \eqn{R^2}.}
#'   \item{adj.r.squared}{The adjusted \eqn{R^2}.}
#'   \item{rank}{The column rank of the design matrix \eqn{X}.}
#' }
#'
#' @examples
#' set.seed(1)
#' d_1 <- data.frame(y = rnorm(10), x = rnorm(10))
#' model_1 <- lm625(y ~ x, data = d_1)
#'
#' set.seed(2)
#' d_2 <- data.frame(x = rnorm(40))
#' d_2$y <- 1 + 2 * d_2$x + rnorm(40, 0, 0.5)
#' model_2 <- lm625(y ~ x, data = d_2)
#'
#' d_3 <- data.frame(iris)
#' model_3 <- lm625(iris$Sepal.Length ~ iris$Sepal.Width, data = d_3)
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
    call = match.call(),
    terms = terms(formula, data = data),
    coefficients = as.numeric(betas),
    residuals = residuals,
    fitted.values = fitted_Y,
    sigma2 = sigma2,
    var.coefficients = var_coefficients,
    df.residual = df_res,
    r.squared = r2,
    adj.r.squared = adj_r2,
    rank = qr_X$rank
  )
  names(out$coefficients) <- colnames(X)
  class(out) <- "lm625"
  out
}

#' Summary method for \code{lm625}
#' @rdname summary.lm625
#' @param object An object of class \code{"lm625"}.
#' @param ... Ignored.
#'
#' @description
#' Print a concise summary of an \code{"lm625"} fit
#' (call, residuals five-number summary, coefficient table, RSE, R-squared,
#' and F-statistic).
#'
#' @examples
#' # continues of examples under lm625()
#' set.seed(1)
#' d_1 <- data.frame(y = rnorm(10), x = rnorm(10))
#' model_1 <- lm625(y ~ x, data = d_1)
#' summary.lm625(model_1)
#'
#' set.seed(2)
#' d_2 <- data.frame(x = rnorm(40))
#' d_2$y <- 1 + 2 * d_2$x + rnorm(40, 0, 0.5)
#' model_2 <- lm625(y ~ x, data = d_2)
#' summary.lm625(model_2)
#'
#' d_3 <- data.frame(iris)
#' model_3 <- lm625(iris$Sepal.Length ~ iris$Sepal.Width, data = d_3)
#' summary.lm625(model_3)
#' @export
#' @export summary.lm625
summary.lm625 <- function(object, ...) {
  df_res <- object$df.residual
  se <- sqrt(diag(object$var.coefficients))
  t_value <- object$coefficients / se
  p_value <- 2 * stats::pt(-abs(t_value), df = object$df.residual)

  tab <- cbind(
    Estimate = object$coefficients,
    `Std. Error` = se,
    `t value` = t_value,
    `Pr(>|t|)` = p_value
    )

  if (!is.null(object$call)) {
    cat("Call:\n"); print(object$call); cat("\n")
  }

  rz <- object$residuals
  qs <- stats::quantile(rz, probs = c(0, .25, .5, .75, 1), names = FALSE, type = 2)
  names(qs) <- c("Min","1Q","Median","3Q","Max")
  cat("Residuals:\n")
  print(qs, names = names(qs), quote = FALSE)
  cat("\n")

  cat("Coefficients:\n"); print(tab); cat("\n")

  cat("\nResidual standard error:",
      sqrt(object$sigma2),
      "on", df_res, "degrees of freedom\n", sep = " ")

  cat("Multiple R-squared:",
      object$r.squared, 4,
      ",\tAdjusted R-squared:",
      object$adj.r.squared, "\n", sep = "")

  intercept <- attr(object$terms, "intercept")
  df1 <- object$rank - intercept
  R2 <- object$r.squared
  F  <- (R2 / df1) / ((1 - R2) / df_res)
  pF <- stats::pf(F, df1, df_res, lower.tail = FALSE)
  cat("F-statistic: ",
        F, " on ", df1, " and ", df_res, " DF,  p-value: ",
        pF, "\n", sep = "")

  invisible(list(
    coefficients = tab,
    sigma = sqrt(object$sigma2),
    df.residual = df_res,
    r.squared = object$r.squared,
    adj.r.squared = object$adj.r.squared,
    fstatistic = if (df1 > 0) c(value = F, numdf = df1, dendf = df_res) else NULL
  ))


}
