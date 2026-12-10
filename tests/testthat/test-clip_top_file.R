test_that("clip_top_file() writes import code for each file type", {
  clipped <- NULL
  local_mocked_bindings(
    write_clip = function(content, ...) clipped <<- content,
    .package = "clipr"
  )
  expected <- c(
    csv = "read.delim(file = 'd/x.csv', sep = ',')",
    rds = "readRDS('d/x.rds')",
    txt = "read.delim(file = 'd/x.txt', sep = ',')",
    tsv = "read.delim(file = 'd/x.tsv', sep = '\t')",
    dat = "read.delim(file = 'd/x.dat', sep = '|')"
  )
  for (ext in names(expected)) {
    suppressMessages(clip_top_file(ext, paste0("d/x.", ext), Sys.time()))
    expect_equal(as.character(clipped), expected[[ext]])
  }
})

test_that("clip_top_file() rejects other file types", {
  local_mocked_bindings(
    write_clip = function(...) stop("should not be called"),
    .package = "clipr"
  )
  expect_message(clip_top_file("xlsx", "d/x.xlsx", Sys.time()), "Invalid file type")
})
