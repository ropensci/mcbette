test_that("use", {
  if (!can_run_mcbette()) return()
  expect_silent(mcbette_self_test())
})
