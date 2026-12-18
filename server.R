library(readr)
library(shiny)
library(ggplot2)
library(tidyr)

data <- read_csv("TPMs_table_100genes.csv")
server <- function(input, output, session) {
  
  output$expression <- renderPlot({
    
    selected_data <- data[data$GeneID == input$gene,]
    
    selected_gene_long <- pivot_longer(
      selected_data,
      cols = -GeneID,
      names_to = "Sample",
      values_to = "TPM"
    )
    
    ggplot(selected_gene_long, aes(x = Sample, y = TPM)) +
      geom_bar(stat = "identity", fill = "darkred", border = "grey") +
      labs(
        title = paste("Expression of", input$gene),
        x = "Samples",
        y = "Expression (TPM)"
      ) 
    
  })
}

