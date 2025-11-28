#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#


library(dplyr)
library(ggplot2)
library(shiny)

# Define UI for application that draws a histogram
ui <- fluidPage(

    # Application title
    titlePanel("StarWars"),
  
    h1("Star Wars Characters"),
    
    # Sidebar with a slider input for number of bins 
    sidebarLayout(
        sidebarPanel(
            sliderInput("Taille",
                        "Height of characters",
                        min = 0,
                        max = 250,
                        value = 180)
        ),

        # Show a plot of the generated distribution
        mainPanel(
           plotOutput("StarWarsPlot")
        )
    )
)

# Define server logic required to draw a histogram
server <- function(input, output) {

    output$StarWarsPlot <- renderPlot({
      x    <- faithful[, 2]
      bins <- seq(min(x), max(x), length.out = input$Taille + 1)
      
      starwars |> 
        filter(height > input$Taille) |>
        ggplot(aes(x = height)) +
        geom_histogram(
          binwidth = 10, 
          fill = "darkgray", 
          color = "white"
        )
    })
}

# Run the application 
shinyApp(ui = ui, server = server)
