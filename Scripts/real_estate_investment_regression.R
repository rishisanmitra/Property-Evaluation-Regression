# Load the Necessary Libraries
library(dplyr)
library(ggplot2)
library(psych)
library(car)
library(caret)
library(Metrics)

# Load the data
housing <- read.csv("WestRoxburyCat.csv")

# Removing TAX and CAT.VALUE
housing <- housing %>% select(-TAX, -CAT.VALUE)

# Checking Structure of dataset
str(housing)

# Converting the categorical variable into factor
housing$REMODEL <- as.factor(housing$REMODEL)

# Histogram of the target variable
ggplot(housing, aes(x=TOTAL.VALUE)) + 
  geom_histogram(bins = 30, fill = "steelblue", color = "white") + 
  labs(title = "Distribution of Total Property Value", 
       x = "Total Value", y = "Amount")

# Correlation Matrix and Pair Panels to Explore Relationships
num_vars <- housing %>% select(where(is.numeric))
cor_matrix <- cor(num_vars)
round(cor_matrix, 2)

pairs.panels(num_vars, cex.cor = 2.0)

# VIF check for multicollinearity
vif(lm(TOTAL.VALUE~., data = housing))

vif(lm(TOTAL.VALUE ~ . -GROSS.AREA, data = housing))

# Train and Test Data Split
set.seed(1998)
train_index <- createDataPartition(housing$TOTAL.VALUE, p = 0.7, list = FALSE)
train <- housing[train_index, ]
test <- housing[-train_index, ]

# Training a model using the lm() function.

model <- lm(TOTAL.VALUE ~ . -GROSS.AREA, data = train)
summary(model)

test$pred_TV <- predict(model, newdata = test)

summary(test$TOTAL.VALUE)
summary(test$pred_TV)

cor(test$TOTAL.VALUE, test$pred_TV)

rmse(test$TOTAL.VALUE, test$pred_TV)
mae(test$TOTAL.VALUE, test$pred_TV)

# Improving Model Performance

library(rpart)
library(rattle)
tree_model <- rpart(TOTAL.VALUE ~ . -GROSS.AREA, data = train)

# Plot Tree
fancyRpartPlot(tree_model, tweak = 1.3)

test$pred_tree <- predict(tree_model, newdata = test)

rmse(test$TOTAL.VALUE, test$pred_tree)
mae(test$TOTAL.VALUE, test$pred_tree)

