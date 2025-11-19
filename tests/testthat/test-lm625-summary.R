test_that("lm625 matches stats::lm on simulated data", {
  set.seed(4)
  n <- 300
  d <- data.frame(x1 = rnorm(n), x2 = rnorm(n))
  d$y <- 1 - 0.5*d$x1 + 2*d$x2 + rnorm(n, 0, 0.5)

  fit_pkg  <- lm625(y ~ x1 + x2, data = d)
  fit_base <- stats::lm(y ~ x1 + x2, data = d)

  suppressWarnings(capture.output(sp <- summary(fit_pkg)))
  sb <- summary(fit_base)


  expect_equal(coef(fit_pkg), coef(fit_base), tolerance = 1e-8)
  expect_equal(as.vector(fit_pkg$fitted.values),
               as.vector(fitted(fit_base)), tolerance = 1e-8)
  expect_equal(as.vector(fit_pkg$residuals),
               as.vector(residuals(fit_base)), tolerance = 1e-8)

  expect_identical(as.integer(fit_pkg$rank), as.integer(fit_base$rank))
  expect_identical(as.integer(fit_pkg$df.residual), as.integer(fit_base$df.residual))

  # Var(beta) & SE
  expect_equal(unclass(fit_pkg$var.coefficients),
               unclass(vcov(fit_base)), tolerance = 1e-8)
  expect_equal(sqrt(diag(fit_pkg$var.coefficients)),
               sqrt(diag(vcov(fit_base))), tolerance = 1e-8)

  # R2 / adjR2 / sigma
  sb <- summary(fit_base)
  expect_equal(fit_pkg$r.squared, sb$r.squared, tolerance = 1e-10)
  expect_equal(fit_pkg$adj.r.squared, sb$adj.r.squared, tolerance = 1e-10)
  expect_equal(sqrt(fit_pkg$sigma2), sb$sigma, tolerance = 1e-8)
})



test_that("summary(model) returns components and matches base numerics", {
  set.seed(9)
  n <- 250
  d <- data.frame(x1 = rnorm(n), x2 = rnorm(n))
  d$y <- 1 + 0.8*d$x1 - 0.3*d$x2 + rnorm(n, 0, 0.5)

  fit_pkg  <- lm625(y ~ x1 + x2, data = d)
  fit_base <- stats::lm(y ~ x1 + x2, data = d)

  sp <- summary(fit_pkg )
  sb <- summary(fit_base)

  expect_type(sp, "list")
  expect_true(all(c("coefficients","sigma","df.residual","r.squared","adj.r.squared") %in% names(sp)))

  expect_equal(as.vector(sp$coefficients[, "Estimate"]),
               as.vector(coef(sb)[, "Estimate"]), tolerance = 1e-8)
  expect_equal(as.vector(sp$coefficients[, "Std. Error"]),
               as.vector(coef(sb)[, "Std. Error"]), tolerance = 1e-8)
  expect_equal(as.vector(sp$coefficients[, "t value"]),
               as.vector(coef(sb)[, "t value"]), tolerance = 1e-8)
  expect_equal(as.vector(sp$coefficients[, "Pr(>|t|)"]),
               as.vector(coef(sb)[, "Pr(>|t|)"]), tolerance = 1e-7)

  # RSE / df / R^2
  expect_equal(as.numeric(sp$sigma), as.numeric(sb$sigma), tolerance = 1e-8)
  expect_identical(as.integer(sp$df.residual), as.integer(sb$df[2]))
  expect_equal(as.numeric(sp$r.squared), as.numeric(sb$r.squared), tolerance = 1e-10)
  expect_equal(as.numeric(sp$adj.r.squared), as.numeric(sb$adj.r.squared), tolerance = 1e-10)

  # F-statistic
  expect_equal(as.vector(sp$fstatistic), as.vector(sb$fstatistic), tolerance = 1e-8)

})
