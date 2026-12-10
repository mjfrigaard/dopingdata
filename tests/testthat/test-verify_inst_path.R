test_that("verify_inst_path() returns a valid path", {
  expect_equal(verify_inst_path("inst/extdata"), "inst/extdata")
  expect_equal(verify_inst_path("./inst/extdata"), "./inst/extdata")
})
