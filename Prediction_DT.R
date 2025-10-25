library(caret)
library(randomForest)

# Load the dataset (to retain factor levels)
data <- read.csv("expenses.csv")
data$sex <- as.factor(data$sex)
data$smoker <- as.factor(data$smoker)
data$region <- as.factor(data$region)

# Define factor levels as in training data
sex_levels <- levels(data$sex)
smoker_levels <- levels(data$smoker)
region_levels <- levels(data$region)


age_ <- as.integer(readline(prompt = "Enter Your Age: "))
sex_ <- readline(prompt = "Enter Gender(male/female): ")
bmi_ <- as.double(readline(prompt = "Enter BMI (e.g., 23.5): "))
children_ <- as.integer(readline(prompt = "Enter Number of Children: "))
smoker_ <- readline(prompt = "Are you a smoker? (yes/no): ")
region_ <- readline(prompt = "Enter Region (e.g., northwest, southeast): ")


# Create new input for prediction
new_input <- data.frame(
  age = age_,
  sex = factor(sex_, levels = sex_levels),
  bmi = bmi_,
  children = children_,
  smoker = factor(smoker_, levels = smoker_levels),
  region = factor(region_, levels = region_levels)
)

dt_model <- readRDS("model_dt.rds")

#Predict Using Decision Tree Model
predicted_charges_dt <- predict(dt_model, new_input)

cat("Predicted Medical Charges:", round(predicted_charges_dt, 2), "\n")
