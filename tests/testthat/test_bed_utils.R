# Tests for BED helper utilities

test_that("center.bed produces correct intervals", {
  bed <- data.frame(chrom = "chr1", start = 0L, end = 100L,
                    stringsAsFactors = FALSE)
  out <- center.bed(bed, 10, 10)
  expect_equal(nrow(out), 1L)
  # centre of [0,100) is 50; region is [50-10, 50+10) = [40, 60)
  expect_equal(out$start, 40L)
  expect_equal(out$end,   60L)
})

test_that("shift.bed shifts coordinates correctly", {
  bed <- data.frame(chrom = "chr1", start = c(10L, 20L), end = c(20L, 30L),
                    stringsAsFactors = FALSE)
  out <- shift.bed(bed, 5L)
  expect_equal(out$start, c(15L, 25L))
  expect_equal(out$end,   c(25L, 35L))
})

test_that("trim.bed clips to [0, chrom_size)", {
  bed <- data.frame(chrom = "chr1", start = c(-5L, 10L), end = c(10L, 200L),
                    stringsAsFactors = FALSE)
  sizes <- data.frame(chrom = "chr1", size = 100L, stringsAsFactors = FALSE)
  out <- trim.bed(bed, sizes)
  expect_equal(out$start[1], 0L)
  expect_equal(out$end[2], 100L)
})
