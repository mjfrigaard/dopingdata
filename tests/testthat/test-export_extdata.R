test_that("export_extdata() writes into inst/extdata", {
  withr::local_dir(withr::local_tempdir())
  df <- data.frame(a = 1:2)
  tday <- as.character(Sys.Date())
  for (type in c("csv", "rds", "tsv")) {
    expect_message(export_extdata(df, path = "raw", type = type), "successfully exported")
    expect_true(file.exists(file.path("inst", "extdata", "raw", tday, paste0(tday, "-df.", type))))
  }
})

test_that("export_extdata() falls back to csv for unknown types", {
  withr::local_dir(withr::local_tempdir())
  df <- data.frame(a = 1)
  tday <- as.character(Sys.Date())
  suppressMessages(export_extdata(df, path = "raw", type = "xlsx"))
  expect_true(file.exists(file.path("inst", "extdata", "raw", tday, paste0(tday, "-df.csv"))))
})
