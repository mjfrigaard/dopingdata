test_that("%nin% is the negation of %in%", {
  expect_equal(c("a", "b", "c") %nin% c("b"), c(TRUE, FALSE, TRUE))
  expect_true("z" %nin% character(0))
})
