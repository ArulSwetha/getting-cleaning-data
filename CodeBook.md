# Code Book

## Source data
UCI HAR Dataset (Human Activity Recognition Using Smartphones): accelerometer and gyroscope signals from a Samsung Galaxy S smartphone worn on the waist by 30 volunteers performing 6 activities.
Original description: http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

Original feature values are normalized and bounded within [-1, 1], so they have no units.

## Transformations (all done in `run_analysis.R`)
1. Training (7352 rows) and test (2947 rows) sets were each combined with their subject and activity files, then merged (10299 rows).
2. Only variables whose original name contains `mean()` or `std()` were kept (66 measurements).
3. Activity codes 1-6 were replaced with names from `activity_labels.txt`.
4. Variable names were made descriptive (see naming rules below).
5. The data were grouped by subject and activity, and the mean of every measurement was calculated, giving 180 rows (30 subjects x 6 activities). Saved as `tidy_data.txt`.

## Variables in tidy_data.txt (68 columns)

| Variable | Description |
|---|---|
| `subject` | Volunteer ID, integer 1-30 |
| `activity` | WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING |
| 66 measurement columns | Average of the measurement for that subject and activity (numeric, normalized, unitless) |

### Naming rules for measurement columns
- Prefix `Time` = time-domain signal (original `t`); `Frequency` = frequency-domain signal via FFT (original `f`)
- `Body` / `Gravity` = body vs. gravity acceleration component
- `Accelerometer` (Acc) = accelerometer signal; `Gyroscope` (Gyro) = gyroscope signal
- `Jerk` = jerk signal derived from body motion
- `Magnitude` (Mag) = magnitude of the 3D signal (Euclidean norm)
- `Mean` = mean value; `Std` = standard deviation
- `X`, `Y`, `Z` = axis of the signal

### Measurement columns
Time domain:
- `TimeBodyAccelerometerMeanX/Y/Z`, `TimeBodyAccelerometerStdX/Y/Z`
- `TimeGravityAccelerometerMeanX/Y/Z`, `TimeGravityAccelerometerStdX/Y/Z`
- `TimeBodyAccelerometerJerkMeanX/Y/Z`, `TimeBodyAccelerometerJerkStdX/Y/Z`
- `TimeBodyGyroscopeMeanX/Y/Z`, `TimeBodyGyroscopeStdX/Y/Z`
- `TimeBodyGyroscopeJerkMeanX/Y/Z`, `TimeBodyGyroscopeJerkStdX/Y/Z`
- `TimeBodyAccelerometerMagnitudeMean/Std`, `TimeGravityAccelerometerMagnitudeMean/Std`
- `TimeBodyAccelerometerJerkMagnitudeMean/Std`
- `TimeBodyGyroscopeMagnitudeMean/Std`, `TimeBodyGyroscopeJerkMagnitudeMean/Std`

Frequency domain:
- `FrequencyBodyAccelerometerMeanX/Y/Z`, `FrequencyBodyAccelerometerStdX/Y/Z`
- `FrequencyBodyAccelerometerJerkMeanX/Y/Z`, `FrequencyBodyAccelerometerJerkStdX/Y/Z`
- `FrequencyBodyGyroscopeMeanX/Y/Z`, `FrequencyBodyGyroscopeStdX/Y/Z`
- `FrequencyBodyAccelerometerMagnitudeMean/Std`
- `FrequencyBodyAccelerometerJerkMagnitudeMean/Std`
- `FrequencyBodyGyroscopeMagnitudeMean/Std`, `FrequencyBodyGyroscopeJerkMagnitudeMean/Std`
