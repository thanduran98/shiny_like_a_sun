#
# This is the user-interface definition of a Shiny web application. You can
# run the application by clicking 'Run App' above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(bslib)

# Define UI for application that draws a histogram
# fluidPage(
# 
#     # Application title
#     titlePanel("Cureallaria Dataset"),
#     sidebarLayout(
#       sidebarPanel(
#         h3("Filter"),
#         checkboxGroupInput("inputResearchTeam", "Research Team", levels(as.factor(cancer_data$Team))),
#         checkboxGroupInput("inputTreatment", "Treatment", levels(as.factor(cancer_data$Treatment))),
#       selectizeInput("inputCured", "Number Cured", levels(as.factor(cancer_data$N_cured_from_100)))
#     ),
#       mainPanel(
#         dataTableOutput("cancer_data_table")
#       )
#     )
# 
#     # Sidebar with a slider input for number of bins
#     
# )
page_sidebar(
  title = "Cureallaria Dataset",
  sidebar = checkboxGroupInput("inputResearchTeam", "Research Team", levels(as.factor(cancer_data$Team))),
  navset_card_underline(
    nav_panel(title = "One", p("First tab content.")),
    nav_panel(title = "Two", p("Second tab content.")),
    nav_panel(title = "Three", p("Third tab content")),
    nav_spacer(),
    nav_menu(
      title = "Links",
      nav_item("lala"),
      nav_item("lili")
    )
  )
)
