
library(shiny)


fluidPage(
  
  # Application title
  titlePanel("Gene Expression"),
  
  selectInput("gene", "Select gene of interest:",
              choices = unique(data$GeneID)),
  
  plotOutput("expression")
  
  
  
)
