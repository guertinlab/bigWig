# Tests for BED helper utilities
# All functions use transform.bed internally which produces intervals of size
# upstreamWindow + downstreamWindow + 1 in 0-based half-open coordinates.

test_that("center.bed produces correct intervals", {
  bed <- data.frame(chrom = "chr1", start = 0L, end = 100L,
                    stringsAsFactors = FALSE)
  out <- center.bed(bed, 10, 10)
  expect_equal(nrow(out), 1L)
  # anchor = 0 + (100-0)%/%2 = 50
  # start = 50 - 10 = 40; end = 50 + 10 + 1 = 61 (half-open)
  expect_equal(out$start, 40L)
  expect_equal(out$end,   61L)
  expect_equal(out$end - out$start, 21L)  # upstreamWindow + downstreamWindow + 1
})

test_that("fiveprime.bed anchors at 5-prime end", {
  bed_plus <- data.frame(chrom = "chr1", start = 50L, end = 100L,
                         name = ".", score = 0L, strand = "+",
                         stringsAsFactors = FALSE)
  out <- fiveprime.bed(bed_plus, 10, 10)
  # 5-prime on + strand = start = 50; region [50-10, 50+10+1) = [40, 61)
  expect_equal(out$start, 40L)
  expect_equal(out$end,   61L)

  bed_minus <- bed_plus
  bed_minus$strand <- "-"
  out_m <- fiveprime.bed(bed_minus, 10, 10)
  # 5-prime on - strand = end = 100; region [100-10, 100+10+1) = [90, 111)
  expect_equal(out_m$start, 90L)
  expect_equal(out_m$end,   111L)
})

test_that("upstream.bed returns upstream window", {
  bed <- data.frame(chrom = "chr1", start = 50L, end = 100L,
                    stringsAsFactors = FALSE)
  out <- upstream.bed(bed, 20L)
  # On unstranded bed: start = 50 - 20 = 30; end = 50
  expect_equal(out$start, 30L)
  expect_equal(out$end,   50L)
})

test_that("downstream.bed returns downstream window", {
  bed <- data.frame(chrom = "chr1", start = 50L, end = 100L,
                    stringsAsFactors = FALSE)
  out <- downstream.bed(bed, 20L)
  # On unstranded bed: start = 50; end = 50 + 20 = 70
  expect_equal(out$start, 50L)
  expect_equal(out$end,   70L)
})
