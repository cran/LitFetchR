test_that("build_sheet_name works", {
  fixed_time <- as.POSIXct("2024-01-01 12:34:56")
  expect_equal(build_sheet_name(fixed_time), "search2024-01-01-123456")
})
