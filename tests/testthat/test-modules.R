
context("Tests modules")


test_that("pickerGroup", {

  tag <- pickerGroupUI(
    id = "my-filters",
    params = list(
      manufacturer = list(inputId = "manufacturer", title = "Manufacturer:"),
      model = list(inputId = "model", title = "Model:"),
      trans = list(inputId = "trans", title = "Trans:"),
      class = list(inputId = "class", title = "Class:")
    )
  )

  expect_true(inherits(tag, "shiny.tag.list"))
  expect_length(tag, 4)
  expect_length(tag[[3]]$children[[1]], 4)
})


test_that("pickerGroup (inline)", {

  tag <- pickerGroupUI(
    id = "my-filters",
    params = list(
      manufacturer = list(inputId = "manufacturer", title = "Manufacturer:"),
      model = list(inputId = "model", title = "Model:"),
      trans = list(inputId = "trans", title = "Trans:"),
      class = list(inputId = "class", title = "Class:")
    ),
    inline = FALSE
  )

  expect_true(inherits(tag, "shiny.tag.list"))
  expect_length(tag, 4)
  expect_length(tag[[3]], 4)
})


test_that("filter_indicator() works", {
  df <- data.frame(a = c("x", "y", "z"), b = c(1, 2, 2), stringsAsFactors = FALSE)
  expect_identical(filter_indicator(df, c("a", "b"), list(a = NULL, b = NULL)), c(TRUE, TRUE, TRUE))
  expect_identical(filter_indicator(df, c("a", "b"), list(a = c("x", "y"), b = 2)), c(FALSE, TRUE, FALSE))
  # no variable: every row is kept
  expect_identical(filter_indicator(df, character(0), list()), c(TRUE, TRUE, TRUE))
  # one column data.frame stays a data.frame
  df1 <- df[, "a", drop = FALSE]
  res <- df1[filter_indicator(df1, "a", list(a = "x")), , drop = FALSE]
  expect_is(res, "data.frame")
})
