local_recent_dir <- function(env = parent.frame()) {
  dir <- withr::local_tempdir(.local_envir = env)
  writeLines("a", file.path(dir, "sanctions.csv"))
  writeLines("a", file.path(dir, "other.rds"))
  dir
}

test_that("get_recent_file() passes the matching file to clip_top_file()", {
  dir <- local_recent_dir()
  local_mocked_bindings(clip_top_file = function(ext, pth, ctime) list(ext = ext, pth = pth))
  out <- get_recent_file(dir, regex = "sanctions")
  expect_equal(out$ext, "csv")
  expect_equal(basename(out$pth), "sanctions.csv")
})

test_that("get_recent_file() filters on the extension", {
  dir <- local_recent_dir()
  local_mocked_bindings(clip_top_file = function(ext, pth, ctime) list(ext = ext, pth = pth))
  out <- get_recent_file(dir, ext = ".rds")
  expect_equal(basename(out$pth), "other.rds")
})

test_that("get_recent_file() errors on a missing path", {
  expect_error(get_recent_file(file.path(tempdir(), "no-such-dir")), "Invalid file path")
})

test_that("get_recent_file() errors when the regex matches nothing", {
  dir <- local_recent_dir()
  expect_error(get_recent_file(dir, regex = "nomatch"), "Found 0 matching")
})

test_that("get_recent_file() errors when no file has the extension", {
  dir <- local_recent_dir()
  expect_error(get_recent_file(dir, ext = ".tsv"), "Found 0 files")
})
