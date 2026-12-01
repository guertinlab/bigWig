# Tests for query.bigWig against bundled test data

test_that("query.bigWig returns expected intervals for test3_chrU.bigWig", {
  bw <- load.bigWig(system.file("extdata", "test3_chrU.bigWig",
                                package = "bigWig"))
  on.exit(unload.bigWig(bw))

  # The file covers chrU with known intervals
  expect_equal(bw$chroms, "chrU")
  expect_equal(bw$chromSizes, 100L)

  res <- query.bigWig(bw, "chrU", 0, 50)
  expect_true(is.matrix(res))
  expect_equal(ncol(res), 3L)
  expect_equal(colnames(res), c("start", "end", "value"))
  expect_true(nrow(res) >= 1L)

  # Non-existent chromosome triggers a warning
  expect_warning(query.bigWig(bw, "chrZ", 0, 100))
})

test_that("load.bigWig gives informative error on missing file", {
  expect_error(load.bigWig("/nonexistent/path/file.bw"),
               "bigWig file not found")
})
