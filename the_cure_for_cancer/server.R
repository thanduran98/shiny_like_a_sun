#
# This is the server logic of a Shiny web application. You can run the
# application by clicking 'Run App' above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(DT)

cancer_data <- read.csv("data/Cureallaria.csv", stringsAsFactors = TRUE)

function(input, output, session) {
  output$cancer_data_table <- renderDataTable({
    datatable(cancer_data)
  })
}
