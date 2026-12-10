test_that("split_cols() adds padded columns with the prefix", {
  df <- data.frame(x = c("a b", "c"))
  out <- split_cols(df, col = "x", col_prefix = "x")
  expect_equal(names(out), c("x", "x_1", "x_2"))
  expect_equal(out$x_1, c("a", "c"))
  expect_equal(out$x_2, c("b", NA))
})

test_that("split_cols() uses a custom pattern", {
  df <- data.frame(x = "a-b c")
  out <- split_cols(df, col = "x", pattern = " ", col_prefix = "p")
  expect_equal(out$p_1, "a-b")
  expect_equal(out$p_2, "c")
})
