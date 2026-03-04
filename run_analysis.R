# Getting and Cleaning Data Project
# run_analysis.R

run_analysis <- function() {
  data_dir <- "UCI HAR Dataset"
  zip_file <- "UCI_HAR_Dataset.zip"
  data_url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"

  # Download and unzip data if needed
  if (!dir.exists(data_dir)) {
    if (!file.exists(zip_file)) {
      download.file(data_url, destfile = zip_file, mode = "wb")
    }
    unzip(zip_file)
  }

  # Read metadata
  features <- read.table(file.path(data_dir, "features.txt"), stringsAsFactors = FALSE)
  activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"), stringsAsFactors = FALSE)

  feature_names <- features[, 2]

  # Read train data
  x_train <- read.table(file.path(data_dir, "train", "X_train.txt"))
  y_train <- read.table(file.path(data_dir, "train", "y_train.txt"))
  subject_train <- read.table(file.path(data_dir, "train", "subject_train.txt"))

  # Read test data
  x_test <- read.table(file.path(data_dir, "test", "X_test.txt"))
  y_test <- read.table(file.path(data_dir, "test", "y_test.txt"))
  subject_test <- read.table(file.path(data_dir, "test", "subject_test.txt"))

  # Merge train and test data
  x_data <- rbind(x_train, x_test)
  y_data <- rbind(y_train, y_test)
  subject_data <- rbind(subject_train, subject_test)

  # Assign feature names
  colnames(x_data) <- feature_names

  # Extract mean() and std() measurements only
  mean_std_idx <- grepl("mean\\(\\)|std\\(\\)", feature_names)
  x_data <- x_data[, mean_std_idx]

  # Name columns for subject and activity
  colnames(subject_data) <- "subject"
  colnames(y_data) <- "activity"

  # Merge all data into one data frame
  merged_data <- cbind(subject_data, y_data, x_data)

  # Use descriptive activity names
  activity_labels[, 2] <- gsub("_", "", activity_labels[, 2])
  merged_data$activity <- factor(
    merged_data$activity,
    levels = activity_labels[, 1],
    labels = activity_labels[, 2]
  )

  # Clean and make descriptive variable names
  clean_names <- colnames(merged_data)
  clean_names <- gsub("^t", "Time", clean_names)
  clean_names <- gsub("^f", "Frequency", clean_names)
  clean_names <- gsub("Acc", "Accelerometer", clean_names)
  clean_names <- gsub("Gyro", "Gyroscope", clean_names)
  clean_names <- gsub("Mag", "Magnitude", clean_names)
  clean_names <- gsub("BodyBody", "Body", clean_names)
  clean_names <- gsub("\\(\\)", "", clean_names)
  clean_names <- gsub("-", "", clean_names)
  colnames(merged_data) <- clean_names

  # Create second tidy data set with averages by subject and activity
  tidy_data <- aggregate(. ~ subject + activity, data = merged_data, FUN = mean)

  # Order by subject and activity for readability
  tidy_data <- tidy_data[order(tidy_data$subject, tidy_data$activity), ]

  # Write tidy data to file
  write.table(tidy_data, "tidy_data.txt", row.names = FALSE)

  invisible(tidy_data)
}

# Run analysis when script is executed directly
if (sys.nframe() == 0) {
  run_analysis()
}


