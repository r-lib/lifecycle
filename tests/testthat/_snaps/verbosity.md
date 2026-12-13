# invalid verbosity environment variable is ignored with a warning

    Code
      lifecycle_verbosity()
    Condition
      Warning:
      The `R_LIFECYCLE_VERBOSITY` environment variable must be set to one of: "quiet", "default", "warning", or "error". Ignoring.
      This warning is displayed once per session.
    Output
      [1] "default"

