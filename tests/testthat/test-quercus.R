
test_that("quercusInput() works", {
  tree <- list(
    list(id = "1", text = "A", children = list(list(id = "1.1", text = "A1"))),
    list(id = "2", text = "B")
  )
  tag <- quercusInput("tree", "Tree:", choices = tree, selected = "1.1")
  expect_is(tag, "shiny.tag")
  html <- as.character(tag)
  expect_true(grepl('data-return="text"', html, fixed = TRUE))
  expect_true(grepl('data-name-key="text"', html, fixed = TRUE))
})

test_that("quercusInput(): nodeNameKey is passed to the binding", {
  tree <- list(list(id = "1", name = "A"))
  tag <- quercusInput("tree", "Tree:", choices = tree, nodeNameKey = "name")
  expect_true(grepl('data-name-key="name"', as.character(tag), fixed = TRUE))
})
