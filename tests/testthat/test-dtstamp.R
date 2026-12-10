test_that("dtstamp() returns today's date by default", {
  expect_equal(dtstamp(), as.character(Sys.Date()))
})

test_that("dtstamp() appends the time", {
  expect_match(dtstamp(include_time = TRUE), "^\\d{4}-\\d{2}-\\d{2}-\\d+$")
})

test_that("dtstamp() adds an underscore on the requested side", {
  expect_match(dtstamp(side = "l"), "^_\\d{4}-\\d{2}-\\d{2}$")
  expect_match(dtstamp(side = "r"), "^\\d{4}-\\d{2}-\\d{2}_$")
})
