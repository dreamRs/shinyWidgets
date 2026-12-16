test_that("virtualSelectInput sends disabled options as an array", {
  read_config <- function(...) {
    widget <- virtualSelectInput(
      "select",
      "Select",
      choices = c("a", "b", "c"),
      selected = "a",
      ...
    )
    script <- htmltools::tagQuery(widget)$find("script")$selectedTags()[[1]]
    jsonlite::fromJSON(script$children[[1]], simplifyVector = FALSE)$config
  }

  config <- read_config(disabledOptions = "b")
  expect_identical(config$disabledOptions, list("b"))
  expect_identical(config$selectedValue, "a")
  expect_identical(config$multiple, FALSE)
  expect_identical(read_config(disabledOptions = c("b", "c"))$disabledOptions, list("b", "c"))
  expect_identical(read_config(disabledOptions = I("b"))$disabledOptions, list("b"))
  expect_identical(read_config(disabledOptions = list("b"))$disabledOptions, list("b"))
  expect_identical(read_config(disabledOptions = 2)$disabledOptions, list(2L))
  expect_identical(read_config(disabledOptions = factor("b"))$disabledOptions, list("b"))
  expect_identical(read_config(disabledOptions = list(FALSE))$disabledOptions, list(FALSE))
  expect_identical(read_config(disabledOptions = FALSE)$disabledOptions, FALSE)
  expect_identical(read_config(disabledOptions = TRUE)$disabledOptions, TRUE)
  expect_null(read_config(disabledOptions = NA_character_)$disabledOptions)
  expect_null(read_config()$disabledOptions)
})
