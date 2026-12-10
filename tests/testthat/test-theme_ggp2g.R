test_that("theme_ggp2g() returns a complete ggplot2 theme", {
  thm <- theme_ggp2g()
  expect_s3_class(thm, "theme")
  expect_true(attr(thm, "complete"))
})

test_that("theme_ggp2g() uses base_family for axis text", {
  thm <- theme_ggp2g(base_family = "sans")
  expect_equal(thm$axis.text$family, "sans")
})
