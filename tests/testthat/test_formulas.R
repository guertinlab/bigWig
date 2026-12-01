# Tests for formula correctness (exact expected values)
# These guard against the pnorm/qnorm and step/1000 bugs fixed in v0.99.11.

test_that("confinterval.metaprofile uses qnorm not pnorm", {
  set.seed(1)
  # 1000 i.i.d. N(0,1) rows, 3 columns — known SE = 1/sqrt(1000)
  mat <- matrix(rnorm(3000), nrow = 1000, ncol = 3)
  ci  <- confinterval.metaprofile(mat, alpha = 0.05)

  # Half-width should be qnorm(0.975) * SE ~= 1.96 / sqrt(1000)
  expected_hw <- qnorm(0.975) / sqrt(1000)

  # Tolerance: Monte Carlo noise, so use relative tolerance
  hw <- ci$top[1] - ci$middle[1]
  expect_equal(hw, expected_hw, tolerance = 0.05)

  # pnorm(0.975) ~= 0.835; if pnorm were used hw would be ~0.026 not ~0.062
  expect_gt(hw, 0.05)   # 0.062 >> 0.026 — catches the pnorm bug

  # step attribute is propagated
  attr(mat, "step") <- 10L
  ci2 <- confinterval.metaprofile(mat, alpha = 0.05)
  expect_equal(ci2$step, 10L)
})

test_that("rpkm.scale multiplies by 1000/step not step/1000", {
  # For a matrix of 1s, step=10, libSize=1e6:
  # RPKM = 1 * (1000/10) / (1e6/1e6) = 100
  m <- matrix(1, nrow = 5, ncol = 4)
  r <- rpkm.scale(m, step = 10, libSize = 1e6)
  expect_equal(r[1, 1], 100)

  # With step=50: RPKM = 1 * (1000/50) / 1 = 20
  r2 <- rpkm.scale(m, step = 50, libSize = 1e6)
  expect_equal(r2[1, 1], 20)

  # With libSize=2e6: RPKM = 100 / 2 = 50
  r3 <- rpkm.scale(m, step = 10, libSize = 2e6)
  expect_equal(r3[1, 1], 50)
})
