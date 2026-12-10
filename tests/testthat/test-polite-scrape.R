test_that("%otherwise% returns rhs for NULL or empty lhs", {
  expect_equal(NULL %otherwise% 1, 1)
  expect_equal(numeric(0) %otherwise% 1, 1)
  expect_equal(2 %otherwise% 1, 2)
})

test_that("guess_basename() uses the url file name when it has an extension", {
  expect_equal(guess_basename("https://example.org/data/file.csv"), "file.csv")
})

test_that("polite_fetch_rtxt() uses the largest crawl delay", {
  local_mocked_bindings(
    robotstxt = function(...) list(
      domain = "example.org",
      crawl_delay = data.frame(useragent = "*", value = "3")
    ),
    .package = "robotstxt"
  )
  rt <- polite_fetch_rtxt("https://fetch-test.org", user_agent = "ua", delay = 2, verbose = FALSE)
  expect_equal(rt$delay_rate, 3)
})

test_that("check_rtxt() warns when the path is not scrapable", {
  local_mocked_bindings(
    polite_fetch_rtxt = function(...) list(check = function(...) FALSE, delay_rate = 0)
  )
  expect_warning(
    out <- check_rtxt("https://example.org/x", 0, "ua", FALSE, FALSE),
    "NOT scrapable"
  )
  expect_false(out)
})

test_that("check_rtxt() returns TRUE when the path is scrapable", {
  local_mocked_bindings(
    polite_fetch_rtxt = function(...) list(check = function(...) TRUE, delay_rate = 0)
  )
  expect_true(check_rtxt("https://example.org/y", 0, "ua", FALSE, FALSE))
})

test_that("polite_download_file() returns NULL when robots.txt disallows", {
  local_mocked_bindings(check_rtxt = function(...) FALSE)
  expect_null(polite_download_file("https://example.org/blocked.csv", path = tempdir()))
})

test_that("polite_download_file() downloads into path", {
  dir <- paste0(withr::local_tempdir(), "/")
  local_mocked_bindings(check_rtxt = function(...) TRUE)
  local_mocked_bindings(
    download.file = function(url, destfile, ...) writeLines("a", destfile),
    .package = "utils"
  )
  out <- polite_download_file("https://example.org/new.csv", path = dir)
  expect_equal(out, paste0(dir, "new.csv"))
  expect_true(file.exists(out))
})

test_that("polite_download_file() keeps an existing file", {
  dir <- paste0(withr::local_tempdir(), "/")
  writeLines("old", paste0(dir, "keep.csv"))
  local_mocked_bindings(check_rtxt = function(...) TRUE)
  expect_message(
    polite_download_file("https://example.org/keep.csv", path = dir),
    "already exists"
  )
})
