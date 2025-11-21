install.packages("pak")
pak::pkg_install(c(
  "CDMConnector", "CodelistGenerator", "duckdb", "DrugUtilisation", 
  "DrugExposureDiagnostics", "CohortConstructor", "omock", "ggplot2", 
  "visOmopResults", "gt", "usethis", "shiny", "here", "bslib", "DT",
  "shinycssloaders", "shinyWidgets", "plotly", "shinyjs", "CohortSurvival",
  "extrafont"
))

# Setup your environment
library(usethis)
edit_r_environ()

# Define path to data
OMOP_DATA_FOLDER = "./"

# Check data folder
library(omopgenerics)
omopDataFolder()

# Download Eunomia Dataset
library(omock)
downloadMockDataset(datasetName = "GiBleed")

# Create a reference to the Eunomia dataset:
cdm <- mockCdmFromDataset(datasetName = "GiBleed")

cdm
