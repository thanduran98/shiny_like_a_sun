#
# This is the user-interface definition of a Shiny web application. You can
# run the application by clicking 'Run App' above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(ggplot2)

# Define UI for application that draws a histogram
fluidPage(

    # Application title
    titlePanel("Old Faithful Geyser Data"),

    # Sidebar with a slider input for number of bins
    sidebarLayout(
        sidebarPanel(
            h3("Select the mammal's biological order:"),
            selectizeInput("vore","Vore",selected = "omni",
                           choices = levels(as.factor(msleep$vore))),
            br(),
            sliderInput("size", "Size of Points on Graph",
                        min = 1, max = 10, value = 5, step = 1),
            checkboxInput("conservation", h3("Color Code Conservation Status", style = "color:red;"), FALSE),
            textInput("name","Write your name")
        ),

        # Show a plot of the generated distribution
        mainPanel(
            plotOutput("sleepPlot"),
            textOutput("info"),
            tableOutput("table"),
            textOutput("my_name")
        )
    ),
)
