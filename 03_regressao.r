library(tidyverse)
library(tidymodels)
library(car)
library(GGally)
library(reglin)

data <- read_csv('banco_limpo.csv')
head(df)
glimpse(df)
summary(df)
names(df)

data <- data %>%
  mutate (
    across(c(Periodo, Tipo_ingresso, Bolsa, Situacao), as.factor)
  )
