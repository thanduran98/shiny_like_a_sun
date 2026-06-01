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

# Define server logic required to draw a histogram
function(input, output, session) {

    output$sleepPlot <- renderPlot({
      hist(rnorm(100))
    })
    
    output$info <- renderText({
      paste("Temp Text")
    })
    
    output$table <- renderTable({
      rnorm(10)
    })
    
    output$my_name <- renderText({
      input$name
    })

}
