This is a supervised multiclass classification project based in R. It takes in different reddit posts and classifies them into one of eleven categories: "redditcars", "redditCFB", "redditCooking", "redditMachineLearning", "redditmagicTCG", "redditpolitics", "redditRealEstate", "redditscience", "redditStockMarket", "reddittravel", or  "redditvideogames". 

The pipeline for this project: Reddit Post Data --> Embedding --> PCA --> t-SNE --> XGBoost --> Predicted Probabilities.

The word embeddings step converts the text into numerical vectors for the machine learning to understand. The PCA step reduces the dimensionality of the embedding data (useful because text embeddings can contain hundreds or thousands of numerical features). The t-SNE step applies t-SNE to the first 512 PCA components and reduces the data to two dimensions (focuses on perserving local relationships). The XGBoost step trains a multiclass classification model (machine learning part that uses five-fold cross-validation).

There are 5 main R-files for this project. Run.R, requirements.R, Build_Features.R, Apply_TSNE.R, and Build_Model.R. The Run.R file will run the other files in order and is located in the Project base folder. The requirements.R file runs the imports for the model and is located in the required folder. The Build_Features.R file builds the test and training data and applies PCA is located in the src/features folder. The Apply_TSNE.R file applies t-SNE to the PCA components and is located in the src/features folder. The Build_Model.R file builds the XGBoost model and generates the final classification numbers. This is located in the src/models folder.

# Data Science Project Template

Template adapted from [Cookiecutter Data Science](https://drivendata.github.io/cookiecutter-data-science/)



## Convention

Following this directory structure
```
|--project_name                           <- Project root level that is checked into github
  |--project                              <- Project folder
    |--README.md                          <- Top-level README for developers
    |--volume
    |   |--data
    |   |   |--external                   <- Data from third party sources
    |   |   |--interim                    <- Intermediate data that has been transformed
    |   |   |--processed                  <- The final model-ready data
    |   |   |--raw                        <- The original data dump
    |   |
    |   |--models                         <- Trained model files that can be read into R or Python
    |
    |--required
    |   |--requirements.txt               <- The required libraries for reproducing the Python environment
    |   |--requirements.r                 <- The required libraries for reproducing the R environment
    |
    |
    |--src
    |   |
    |   |--features                       <- Scripts for turning raw and external data into model-ready data
    |   |   |--build_features.r
    |   |   |--Apply_TSNE.r
    |   |
    |   |--models                         <- Scripts for training and saving models
    |   |   |--train_model.r
    |   |
    |
    |
    |
    |--.getignore                         <- List of files not to sync with github
```
