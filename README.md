# Getting and Cleaning Data - Course Project

## Files
- `run_analysis.R` - the only script; downloads, cleans and summarizes the data
- `CodeBook.md` - describes the variables, data and transformations
- `tidy_data.txt` - output: average of each variable per subject and activity (180 rows x 68 columns)

## How to run
1. Install the `dplyr` package: `install.packages("dplyr")`
2. Set your working directory to this repo's folder.
3. Run `source("run_analysis.R")`. The script downloads and unzips the UCI HAR Dataset automatically if it isn't already in the folder, then writes `tidy_data.txt`.

To read the result back in R:
```r
read.table("tidy_data.txt", header = TRUE)
```

## How the script works
1. **Download/unzip** the UCI HAR Dataset.
2. **Read** `features.txt` and `activity_labels.txt`.
3. **Extract** only columns whose names contain `mean()` or `std()` (66 of 561 features).
4. **Read** train and test sets (`X_`, `y_`, `subject_` files) and bind columns for each set.
5. **Merge** train and test with `rbind` (10299 rows).
6. **Label** activities using descriptive names instead of codes 1-6.
7. **Rename** variables to descriptive names (e.g. `tBodyAcc-mean()-X` becomes `TimeBodyAccelerometerMeanX`).
8. **Summarize**: group by subject and activity and take the mean of every measurement.
9. **Write** the result to `tidy_data.txt`.

The Inertial Signals folders are not used, since they contain no mean/std measurements.
