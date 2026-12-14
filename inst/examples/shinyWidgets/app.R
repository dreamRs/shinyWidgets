
#  ------------------------------------------------------------------------
#
# Title : shinyWidgets Gallery
#    By : Victor
#
#  Launch with shinyWidgets::shinyWidgetsGallery()
#
#  Structure:
#   - helpers.R : gallery_page() / gallery_example() and the app's UI & server
#   - pages/*.R : one file per category, each page declares its examples
#   - www/      : CSS & JavaScript of the gallery
#
#  To add an example, add a gallery_example() in the right page: its UI
#  (and server) code is displayed as written in the file. Input ids must be
#  unique in the whole gallery.
#
#  ------------------------------------------------------------------------


library(shiny)
library(bslib)
library(shinyWidgets)

source("helpers.R", local = TRUE)

# keep.source = TRUE is needed to display the code of the examples as written
for (file in sort(list.files("pages", pattern = "\\.R$", full.names = TRUE))) {
  source(file, local = TRUE, keep.source = TRUE, encoding = "UTF-8")
}
rm(file)

check_gallery_ids()

shinyApp(
  ui = gallery_ui(),
  server = gallery_server
)
