test_that("get_recent() returns the last modified date", {
  dir <- withr::local_tempdir()
  writeLines("a", file.path(dir, "a.csv"))
  out <- suppressMessages(get_recent(dir))
  expect_named(out, "dstmp")
  expect_equal(unname(as.character(out)), as.character(Sys.Date()))
})

test_that("get_recent(full = TRUE) returns the datetime", {
  dir <- withr::local_tempdir()
  writeLines("a", file.path(dir, "a.csv"))
  out <- suppressMessages(get_recent(dir, full = TRUE))
  expect_named(out, "dtstmp")
  expect_match(unname(out), paste0("^", Sys.Date(), " "))
})

test_that("get_recent() errors on a missing path", {
  expect_error(get_recent(file.path(tempdir(), "no-such-dir")), "not a valid file path")
})
