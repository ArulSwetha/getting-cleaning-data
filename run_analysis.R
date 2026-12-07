library(dplyr)

# ---- 0. Download and unzip the data ---------------------------------------
url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
base <- "UCI HAR Dataset"
if (!file.exists(base)) {
  download.file(url, "UCI_HAR_Dataset.zip", mode = "wb")
  unzip("UCI_HAR_Dataset.zip")
}

# ---- 1. Read the shared lookup files ---------------------------------------
features   <- read.table(file.path(base, "features.txt"),
                         col.names = c("id", "feature"), stringsAsFactors = FALSE)
activities <- read.table(file.path(base, "activity_labels.txt"),
                         col.names = c("code", "activity"), stringsAsFactors = FALSE)

# Step 2 (done early): keep only mean() and std() measurements
keep <- grep("mean\\(\\)|std\\(\\)", features$feature)

# Step 4: descriptive variable names
clean_names <- function(x) {
  x <- sub("^t", "Time", x)
  x <- sub("^f", "Frequency", x)
  x <- gsub("Acc", "Accelerometer", x)
  x <- gsub("Gyro", "Gyroscope", x)
  x <- gsub("Mag", "Magnitude", x)
  x <- gsub("BodyBody", "Body", x)
  x <- gsub("-mean\\(\\)", "Mean", x)
  x <- gsub("-std\\(\\)", "Std", x)
  x <- gsub("-", "", x)
  x
}
var_names <- clean_names(features$feature[keep])

# ---- 2. Helper to read one set (train or test) -----------------------------
read_set <- function(set) {
  x <- read.table(file.path(base, set, paste0("X_", set, ".txt")))[, keep]
  names(x) <- var_names
  y <- read.table(file.path(base, set, paste0("y_", set, ".txt")), col.names = "code")
  s <- read.table(file.path(base, set, paste0("subject_", set, ".txt")), col.names = "subject")
  cbind(subject = s$subject, code = y$code, x)
}

# ---- Step 1: merge training and test sets ----------------------------------
merged <- rbind(read_set("train"), read_set("test"))

# ---- Step 3: descriptive activity names ------------------------------------
merged <- merged %>%
  left_join(activities, by = "code") %>%
  select(subject, activity, everything(), -code)

# ---- Step 5: tidy data set of averages per subject and activity ------------
tidy <- merged %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop") %>%
  arrange(subject, activity)

write.table(tidy, "tidy_data.txt", row.names = FALSE)
