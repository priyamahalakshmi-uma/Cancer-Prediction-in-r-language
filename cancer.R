data<-read.csv("E:/New folder/cancer.csv")
head(data)
str(cancer)
head(cancer)

        # Install Packages 
install.packages("rpart")
install.packages("rpart.plot")
install.packages("randomForest")
install.packages("caret")
  
        # Load Packages
library(rpart)
library(rpart.plot)
library(randomForest)
library(caret)

        # Convert diagnosis to factor
cancer$diagnosis <- as.factor(cancer$diagnosis)
cancer$id <- NULL

        # Train/Test Split
set.seed(123)
index <- createDataPartition(cancer$diagnosis, p=0.7, list=FALSE)
train <- cancer[index, ]
test <- cancer[-index, ]

        # Build Decision Tree
library(rpart)
dt_model <- rpart(diagnosis ~ ., data=train, method="class")
library(rpart.plot)
rpart.plot(dt_model)
pred <- predict(dt_model, test, type="class")
library(caret)
confusionMatrix(pred, test$diagnosis)

        # Build Random Forest

library(randomForest)
set.seed(123)
rf_model <- randomForest(diagnosis ~ ., data=train, ntree=500, mtry=5, importance=TRUE)
rf_pred <- predict(rf_model, test)
confusionMatrix(rf_pred, test$diagnosis)


