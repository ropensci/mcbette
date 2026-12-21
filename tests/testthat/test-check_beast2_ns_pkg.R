test_that("use", {
  if (!beastier::is_beast2_installed()) return()
  if (!mauricer::is_beast2_ns_pkg_installed()) return()
  expect_silent(check_beast2_ns_pkg())
})

test_that("NS not installed", {
  if (!beastier::is_beast2_installed()) return()
  skip_on_os(c("windows", "mac"))
  beast2_bin_path <- beastier::get_default_beast2_bin_path()
  # Let BEAST2 use a home folder without BEAST2 packages
  java_options <- paste0("-Duser.home=", tempfile())
  withr::with_envvar(c(`_JAVA_OPTIONS` = java_options), {
    expect_error(
      check_beast2_ns_pkg(beast2_bin_path = beast2_bin_path),
      "BEAST2 'NS' package not installed"
    )
  })
})
