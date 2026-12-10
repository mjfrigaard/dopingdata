test_that("pivot_term_long() splits one term into rows", {
  out <- pivot_term_long("a-b c")
  expect_equal(out$unique_items, c("a", "b", "c"))
  expect_equal(out$term, c("a-b c", NA, NA))
})

test_that("pivot_term_long() stacks several terms", {
  out <- pivot_term_long(c("a b", "c"))
  expect_equal(out$unique_items, c("a", "b", "c"))
  expect_equal(out$term, c("a b", NA, "c"))
})

test_that("pivot_term_long() uses a custom separator", {
  out <- pivot_term_long("a;b c", sep = ";")
  expect_equal(out$unique_items, c("a", "b c"))
})
