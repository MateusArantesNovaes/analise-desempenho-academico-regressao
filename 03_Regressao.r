library(tidyverse)
library(tidymodels)
library(car)
library(GGally)
library(reglin)

data <- read_csv('banco_limpo.csv')
head(data)
glimpse(data)
summary(data)
names(data)

data <- data %>%
  mutate (
    across(c(Periodo, Tipo_ingresso, Bolsa, Situacao), as.factor)
  )

levels(data$Periodo)
levels(data$Tipo_ingresso)
levels(data$Bolsa)
levels(data$Situacao)

set.seed(12345)
split = initial_split(data, prop = 0.80, strata = Nota_final)
train = training(split)
test = testing(split)

mod <- lm(
  Nota_final ~ . - Id_aluno - Situacao,
  data = train
)

summary(mod)

residuos <- residuals(mod)
residuos_ei <- rstandard(mod)
residuos_ee <- rstudent(mod)
summary(residuos)
summary(residuos_ei)
summary(residuos_ee)

ggresiduals(mod)
testResiduals(mod) #Possível autocorrelação entre erros, porém teste não é confiavel 
                # o suficiente, pois os estudantes estão em uma ordem arbitrária por ID

car::vif(mod)
car::influencePlot(mod)

car::Anova(mod, type=2)

mod_completo <- mod
mod_nulo <- lm(
  Nota_final ~ 1,
  data = model.frame(mod)
)

step_backward <- stats::step(
  mod_completo,
  direction = 'backward'
)

anova(step_backward, mod)

mod_final <- step_backward

ggresiduals(mod_final)
testResiduals(mod_final) #mesmo caso do modelo inicial
car::vif(mod_final)
car::influencePlot(mod_final)

summary(mod_final)
coef(mod_final)
confint(mod_final, level = 0.95)

aluno <- data.frame(
  Horas_estudo_semana = 15,
  Faltas = 5,
  Media_semestre_anterior = 7
)

predict(
  mod_final,
  newdata = aluno,
  interval = "confidence",
  level = 0.95
)

predict(
  mod_final,
  newdata = aluno,
  interval = "prediction",
  level = 0.95
)

test$predicted <- predict(mod_final, newdata = test)
test %>%
  select(Nota_final, predicted) %>%
  head(10)

rmse(test, truth=Nota_final, estimate=predicted)
mae(test, truth=Nota_final, estimate=predicted)
rsq_trad(test, truth=Nota_final, estimate=predicted)

ggplot(test, aes(x = Nota_final, y = predicted)) +
  geom_point(alpha = 0.5) +
  geom_abline(intercept = 0, slope = 1, color = "red") +
  labs(x = "Observed grades", y = "Predicted grades") +
  coord_equal() +
  theme_minimal()

intervalos <- predict(
  mod_final,
  newdata = test,
  interval = 'prediction', 
  level = 0.95
)

mean(
  test$Nota_final >= intervalos[, 'lwr'] &
  test$Nota_final <= intervalos[, 'upr'],
  na.rm = TRUE
)

mod_padronizado <- lm(
  scale(Nota_final) ~ 
    scale(Horas_estudo_semana) +
    scale(Faltas) +
    scale(Media_semestre_anterior),
  data = model.frame(mod_final)
)

summary(mod_padronizado)
