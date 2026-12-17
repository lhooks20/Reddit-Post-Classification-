#set.seed(50)
# perplexity between 30 and 100
tsne <- Rtsne(pca_dt[, 1:512], pca = F, perplexity=85, check_duplicates = F)

tsne_dt <- data.table(tsne$Y)

# Puts the id and reddit columns with the tsne values to be split into training and testing
tsne_dt <- cbind(id = id, tsne_dt)
tsne_dt$reddit <- reddit

#####################
# Creates Tsne plot #
#####################

# Create a factor variable for plotting and specifically handle -1 values
#tsne_dt$reddit_factor <- factor(tsne_dt$reddit, levels = c(-1, unique(tsne_dt$reddit[tsne_dt$reddit != -1])))

# Create the plot using custom color scale for -1
#tsne_plot <- ggplot(tsne_dt, aes(x = V1, y = V2)) +  
  #geom_point(aes(color = reddit_factor), alpha = 0.6) +  
  #scale_color_manual(values = c("-1" = "black", setNames(rainbow(length(unique(tsne_dt$reddit)) - 1), unique(tsne_dt$reddit[tsne_dt$reddit != -1])))) +
  #labs(title = "t-SNE visualization of Reddit Data",
       #x = "t-SNE Dimension 1",
       #y = "t-SNE Dimension 2",
       #color = "Reddit Category") +
  #theme_minimal()

# Print the plot
#print(tsne_plot)


#tsne_dt$reddit_factor <- NULL

########################################
# Creates X train and test for XGBoost #
########################################

# Creates the train and testing data with the tsne data
X_train <- tsne_dt[1:250, ]
X_test <- tsne_dt[251:nrow(tsne_dt), ]

y_train <- X_train$reddit
X_train$reddit <- NULL
X_test$reddit <- NULL



