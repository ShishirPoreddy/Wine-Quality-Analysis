install.packages("Matrix", dependencies = TRUE, type = "source")
library(Matrix)
setwd("/Users/shishirporeddy/ECON432")  
getwd()  
options(repos = c(CRAN = "https://cran.r-project.org"))

install.packages(c("ggplot2", "corrplot", "glmnet", "caret"), type = "source")

library(ggplot2)
library(corrplot)
library(glmnet)
library(caret)

wine_data <- read.csv("winequality-white.csv", sep = ";")  
str(wine_data)  
summary(wine_data)  

sum(is.na(wine_data))

# Descriptive Statistics and Visualizations
# Correlation heatmap
corr_matrix <- cor(wine_data)
corrplot(corr_matrix, method = "color", type = "upper", tl.col = "black", 
         tl.srt = 45)
# Enhanced Correlation Heatmap
corrplot(corr_matrix, 
         method = "color",          
         type = "upper",            
         tl.col = "black",          
         tl.srt = 45,               
         tl.cex = 0.8,              
         addCoef.col = "black",     
         number.cex = 0.7,         
         diag = FALSE,              
         col = colorRampPalette(c("blue", "white", "red"))(200))  

# Histogram of the quality variable
ggplot(wine_data, aes(x = quality)) +
  geom_histogram(binwidth = 0.5, fill = "blue", color = "black") +
  labs(title = "Distribution of Wine Quality", x = "Quality", y = "Frequency")

# Boxplot of Alcohol Content vs Quality
ggplot(wine_data, aes(x = factor(quality), y = alcohol)) +
  geom_boxplot(fill = "orange") +
  labs(title = "Alcohol Content vs Quality", x = "Quality", y = "Alcohol")

# Scatterplot of Alcohol and Quality
ggplot(wine_data, aes(x = alcohol, y = quality)) +
  geom_point(alpha = 0.5) +
  labs(title = "Scatterplot of Alcohol and Quality", x = "Alcohol", y = "Quality")

# Scatterplot of Volatile Acidity vs Quality
ggplot(wine_data, aes(x = volatile.acidity, y = quality)) +
  geom_point(alpha = 0.5, color = "red") +
  labs(
    title = "Scatterplot of Volatile Acidity vs Wine Quality",
    x = "Volatile Acidity",
    y = "Quality"
  ) +
  theme_minimal()


# Linear Regression
linear_model <- lm(quality ~ ., data = wine_data)
summary(linear_model)  # Linear regression summary

# RMSE and R² - baseline model
predictions <- predict(linear_model, newdata = wine_data)
baseline_rmse <- sqrt(mean((wine_data$quality - predictions)^2))
baseline_r2 <- summary(linear_model)$r.squared
cat("Baseline RMSE:", baseline_rmse, "\n")
cat("Baseline R²:", baseline_r2, "\n")

#LASSO Regression
x <- as.matrix(wine_data[, -12]) 
y <- wine_data$quality           

lasso_model <- cv.glmnet(x, y, alpha = 1) 
best_lambda <- lasso_model$lambda.min
cat("Best Lambda for LASSO:", best_lambda, "\n")

final_lasso <- glmnet(x, y, alpha = 1, lambda = best_lambda) 
lasso_predictions <- predict(final_lasso, s = best_lambda, newx = x)

# RMSE and R² - LASSO
lasso_rmse <- sqrt(mean((y - lasso_predictions)^2))
lasso_r2 <- 1 - sum((y - lasso_predictions)^2) / sum((y - mean(y))^2)
cat("LASSO RMSE:", lasso_rmse, "\n")
cat("LASSO R²:", lasso_r2, "\n")

# Linear Model vs LASSO Performance
cat("Linear Model RMSE:", baseline_rmse, "\n")
cat("Linear Model R²:", baseline_r2, "\n")
cat("LASSO Model RMSE:", lasso_rmse, "\n")
cat("LASSO Model R²:", lasso_r2, "\n")

# Feature Influence - LASSO
lasso_features <- as.data.frame(as.matrix(coef(final_lasso)))
colnames(lasso_features) <- c("Coefficient")
lasso_features <- lasso_features[lasso_features$Coefficient != 0, ]
lasso_features

