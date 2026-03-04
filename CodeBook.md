# Code Book

## Source Data

- Data source: Human Activity Recognition Using Smartphones Dataset (UCI HAR Dataset)
- Original description: http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones
- Download URL used by script:
  https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

## Data Included in Final Tidy Set

The final tidy data (`tidy_data.txt`) includes:

- `subject`: Identifier of participant (integer, 1 to 30)
- `activity`: Descriptive activity name (factor)
- Averaged sensor features that correspond to mean and standard deviation measurements from the original feature set.

## Transformation Steps

1. Read activity labels and feature names.
2. Read training data (`X_train`, `y_train`, `subject_train`) and test data (`X_test`, `y_test`, `subject_test`).
3. Merge train and test sets row-wise.
4. Keep only columns containing `mean()` or `std()` in their original feature names.
5. Add subject and activity columns.
6. Replace activity IDs with descriptive activity names.
7. Clean variable names to be more descriptive:
   - `t` prefix -> `Time`
   - `f` prefix -> `Frequency`
   - `Acc` -> `Accelerometer`
   - `Gyro` -> `Gyroscope`
   - `Mag` -> `Magnitude`
   - `BodyBody` -> `Body`
   - remove punctuation and parentheses
8. Create an independent tidy data set with the average of each variable grouped by subject and activity.
9. Write result to `tidy_data.txt`.

## Units

Units are inherited from the original UCI HAR dataset documentation. This project does not alter units; it computes arithmetic means within each subject/activity group.

## Notes

- Output uses space-separated text with header row (`write.table`, `row.names = FALSE`).
- Variable names are descriptive and syntactically simple.

