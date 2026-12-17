
X_train_matrix <- as.matrix(X_train)
X_test_matrix <- as.matrix(X_test)

# Create the DMatrix

dtrain <- xgb.DMatrix(data = X_train_matrix, label = y_train)
dtest <- xgb.DMatrix(data = X_test_matrix)


hyper_perm_tune<-NULL
########################
# Use cross validation #
########################
set.seed(50)
param <- list(  objective           = "multi:softprob",
                num_class           = 11,
                gamma               = 0.5,
                booster             = "gbtree",
                eval_metric         = "mlogloss",
                eta                 = 0.05,
                max_depth           = 20,
                min_child_weight    = 1,
                subsample           = 0.7,
                colsample_bytree    = 0.95,
                tree_method = 'hist'
)

cv_model <- xgb.cv(params=param, nfold = 5, nrounds = 10000, missing = NA, data = dtrain, print_every_n = 100, early_stopping_rounds = 10)

best_ntrees <- cv_model$best_iteration
new_row <- data.table(t(param))
new_row$best_ntrees <- best_ntrees
test_error<-unclass(cv_model)$evaluation_log[best_ntrees,]$test_mlogloss_mean
new_row$test_error<-test_error

hyper_perm_tune<-rbind(new_row,hyper_perm_tune)

####################################
# fit the model to all of the data #
####################################

# Makes model with params from hyper tuning and predicts test values using model
final_model <- xgb.train(params = param, nrounds = best_ntrees, data = dtrain, watchlist = list(train = dtrain), print_every_n = 1)
predictions <- predict(final_model, newdata = dtest)
predictions_matrix <- matrix(predictions, ncol = 11, byrow = TRUE)

# Creates the submission file to be submitted
submission <- data.frame(id = kaggle_test$id)
submission <- cbind(submission, predictions_matrix)
colnames(submission)[-1] <- c("redditcars", "redditCFB", "redditCooking", "redditMachineLearning", "redditmagicTCG", "redditpolitics", "redditRealEstate", "redditscience", "redditStockMarket", "reddittravel", "redditvideogames")

write.csv(submission, "./project/volume/data/processed/Final.csv", row.names = FALSE)






