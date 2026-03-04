# Getting and Cleaning Data Project

This repository contains the deliverables for the Coursera Getting and Cleaning Data course project.

## Files in this repository

- `run_analysis.R`: Main script that downloads (if needed), reads, cleans, and summarizes the UCI HAR data.
- `CodeBook.md`: Description of source data, variables kept, transformations, and output.
- `README.md`: This file.

## How the analysis works

The script performs the required five steps:

1. Merges the training and test sets to create one data set.
2. Extracts only measurements on the mean and standard deviation.
3. Uses descriptive activity names for activities.
4. Labels data with descriptive variable names.
5. Creates a second independent tidy data set with the average of each variable for each activity and each subject.

## How to run

From this repository folder, run in R:

```r
source("run_analysis.R")
```

or from terminal:

```bash
Rscript run_analysis.R
```

## Output

- `tidy_data.txt`: Tidy data set containing the average of each selected variable grouped by `subject` and `activity`.

The script can download the dataset automatically from:
https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip
if the `UCI HAR Dataset` folder is not already present.


