test_that("use", {
  expect_silent(get_mcbette_state())
})

test_that("BEAST2 not installed", {
  state <- get_mcbette_state(beast2_folder = tempfile())
  expect_false(state$beast2_installed)
  expect_false(state$ns_installed)
})
