# Load necessary libraries
library(readr)
library(caret)
library(ggplot2)
library(pROC)

# Load the dataset (Change the file path accordingly)
data1 <- read.csv("/Users/stephen/MEGA/1. SCHOOL/3. Junior/1st Sem/STA3010-A/Student health survey data.csv")

# Display structure of the dataset
str(data1)

# Inspect unique values in the dependent variable (medication)
print(unique(data1$medication))

# Convert 'medication' into binary (0 or 1) if it's not already
if (!all(data1$medication %in% c(0, 1))) {
  data1$medication <- ifelse(data1$medication %in% c("Yes", "Taken", "1"), 1, 0)
}

# Ensure 'medication' is numeric
data1$medication <- as.numeric(data1$medication)

# Verify that 'medication' is correctly converted
table(data1$medication)

# Remove rows with missing values
data1 <- na.omit(data1)

# Convert categorical variables to factors if needed
data1$sex <- as.factor(data1$sex)  # Ensure 'sex' is a factor
data1$medication <- as.factor(data1$medication)  # Ensure target variable is a factor

# Check structure again after conversions
str(data1)

# Split the dataset into training (70%) and testing (30%) sets
set.seed(123)  # Ensures reproducibility
trainIndex <- createDataPartition(data1$medication, p = 0.7, list = FALSE)
trainData <- data1[trainIndex, ]
testData <- data1[-trainIndex, ]

# Fit logistic regression model
model2 <- glm(medication ~ age + sex + incmnth + homecost + mobilecost + transport + food + entertain + veg + fruit + height + weight, 
              family = binomial, 
              data = trainData)

# Summary of the model
summary(model2)

# Predict on the test set
predictions <- predict(model2, newdata = testData, type = "response")

# Convert probabilities to binary outcome (assuming threshold of 0.5)
predicted_classes <- ifelse(predictions > 0.5, 1, 0)

# Confusion Matrix
conf_matrix <- table(Predicted = predicted_classes, Actual = testData$medication)
print(conf_matrix)

# Calculate accuracy
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
print(paste("Accuracy:", round(accuracy, 4)))

# ROC Curve
roc_obj <- roc(as.numeric(as.character(testData$medication)), predictions)
auc_value <- auc(roc_obj)
print(paste("AUC:", round(auc_value, 4)))

# Plot ROC Curve
ggplot(data = data.frame(tpr = roc_obj$sensitivities, fpr = 1 - roc_obj$specificities), aes(x = fpr, y = tpr)) +
  geom_line(color = "blue") +
  geom_abline(linetype = "dashed") +
  labs(title = "ROC Curve", x = "False Positive Rate", y = "True Positive Rate") +
  theme_minimal()
