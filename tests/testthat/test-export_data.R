test_that("export_data() writes each file type", {
  dir <- withr::local_tempdir()
  df <- data.frame(a = 1:2, b = c("x", "y"))
  tday <- as.character(Sys.Date())
  for (type in c("csv", "rds", "tsv")) {
    expect_message(export_data(df, path = dir, type = type), "successfully exported")
    pth <- file.path(dir, tday, paste0(tday, "-df.", type))
    expect_true(file.exists(pth))
  }
  expect_equal(readRDS(file.path(dir, tday, paste0(tday, "-df.rds"))), df)
})

test_that("export_data() falls back to csv for unknown types", {
  dir <- withr::local_tempdir()
  df <- data.frame(a = 1)
  tday <- as.character(Sys.Date())
  suppressMessages(export_data(df, path = dir, type = "xlsx"))
  expect_true(file.exists(file.path(dir, tday, paste0(tday, "-df.csv"))))
})
