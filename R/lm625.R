#' Fit a linear model (hw4 version)
#'
#' Minimal OLS via QR; returns an object of class \code{"lm625"}.
#'
#' @param formula A formula like \code{y ~ x1 + x2}.
#' @param data A data frame.
#' @return An object of class \code{"lm625"} with components similar to \code{stats::lm}.
#' @examples
#' set.seed(1)
#' d <- data.frame(y = rnorm(20), x = rnorm(20))
#' fit <- lm625(y ~ x, data = d)
#' str(fit)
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




#' @export
print.lm625 <- function(x, ...){
  cat("Call: lm625(", deparse(formula(x$terms)), ")\n", sep = "")
  cat("Coefficients:\n")
  print(round(x$coefficients,6))

}

#' @export
coef.lm625 <- function(object, ...){
  return(object$coefficients)
}

#' @export
fitted.lm625 <- function(object, ...){
  return(object$fitted.values)
}

#' @export
residuals.lm625 <- function(object, ...){
  return(object$residuals)
}


#' @export
summary.lm625 <- function(object, ...){
  se <- sqrt(diag(object$var.coefficients))
  t_value <- object$coefficients / se
  p_value <- 2 * pt(-abs(t_value), df = object$df[["residual"]])
  tab <- cbind(Estimate = object$coefficients, `Std. Error` = se,
               `t value` = t_value, `Pr(>|t|)` = p_value)
  structure(list(coefficients = tab, sigma = sqrt(object$sigma2),
                 df = object$df, r.squared = object$r.squared,
                 adj.r.squared = object$adj.r.squared),
            class = "summary.lm625")

}
