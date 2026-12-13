test_that("verbosity option is validated", {
  opt <- with_options(lifecycle_verbosity = NULL, lifecycle_verbosity())
  expect_identical(opt, "default")

  expect_warning(
    with_options(lifecycle_verbosity = NA, lifecycle_verbosity()),
    "must be set to one of"
  )
})

test_that("verbosity option has precedence over user env (#113)", {
  mytool <- function() {
    deprecate_soft("1.0.0", "mytool()")
    10 * 10
  }

  rlang::local_options(lifecycle_verbosity = "error")

  expect_error(
    exec(mytool, .env = global_env()),
    class = "defunctError"
  )
})

test_that("verbosity can be set with an environment variable", {
  withr::local_envvar(R_LIFECYCLE_VERBOSITY = "warning")
  withr::local_options(lifecycle_verbosity = NULL)
  expect_identical(lifecycle_verbosity(), "warning")

  mytool <- function() {
    deprecate_soft("1.0.0", "mytool()")
    10 * 10
  }
  expect_warning(
    exec(mytool, .env = global_env()),
    class = "lifecycle_warning_deprecated"
  )

  withr::local_envvar(R_LIFECYCLE_VERBOSITY = "")
  expect_identical(lifecycle_verbosity(), "default")
})

test_that("verbosity option has precedence over environment variable", {
  withr::local_envvar(R_LIFECYCLE_VERBOSITY = "error")
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_identical(lifecycle_verbosity(), "quiet")
})

test_that("invalid verbosity environment variable is ignored with a warning", {
  withr::local_envvar(R_LIFECYCLE_VERBOSITY = "foo")
  withr::local_options(lifecycle_verbosity = NULL)

  expect_snapshot({
    lifecycle_verbosity()
  })
})
