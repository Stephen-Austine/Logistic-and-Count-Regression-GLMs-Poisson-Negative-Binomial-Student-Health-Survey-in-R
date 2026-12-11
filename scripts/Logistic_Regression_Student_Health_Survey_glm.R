install.packages("readxl")
install.packages("caTools")
install.packages("ROCR") 

library(caTools)
library(ROCR)
library("readxl")

data <- read_excel("/Users/stephen/MEGA/1. SCHOOL/3. Junior/1st Sem/STA3010-A/Student health survey data.xlsx")
data


data$medication <- ifelse(data$medication==2,1,0)
model <- glm(medication ~ age +  sex+ incmnth+ homecost+ mobilecost +transport+  food+ entertain+   veg +fruit+ height +weight, family = "binomial", data = data)
model
summary(model)
