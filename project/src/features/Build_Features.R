kaggle_train <- fread("./project/volume/data/raw/kaggle_train.csv")
kaggle_test <- fread("./project/volume/data/raw/kaggle_test.csv")
train_emb <- fread("./project/volume/data/raw/train_emb.csv")
test_emb <- fread("./project/volume/data/raw/test_emb.csv")

# Turning categorical into integers/creating column for test
kaggle_train$reddit <- as.factor(kaggle_train$reddit)
kaggle_train$reddit <- as.integer(kaggle_train$reddit) - 1
kaggle_test$reddit <- -1


main_train <- cbind(kaggle_train, train_emb)
main_test <- cbind(kaggle_test, test_emb)

master_df <- rbind(main_train, main_test)

y_train <- main_train$reddit

#############
# Apply PCA #
#############

text <- master_df$text
reddit <- master_df$reddit
id <- master_df$id
master_df$text <- NULL
master_df$reddit <- NULL
master_df$id <- NULL

pca <- prcomp(master_df)

#screeplot(pca)
#pca
#summary(pca)
#biplot(pca)

pca_dt <- data.table(unclass(pca)$x)
pca_dt$reddit <- reddit

#ggplot(pca_dt,aes(x=PC1,y=PC2,col=reddit))+geom_point()

