# Netflix Movies and TV Shows Data Cleaning (MySQL)

## Project Overview
This project cleans and standardizes the raw Netflix Movies and TV Shows dataset (8,807 records) using MySQL to prepare it for exploratory analysis and visualization.

## Key Cleaning Steps
1. **Staging Table Setup:** Created a duplicate working table (`netflix2`) to keep the raw dataset intact.
2. **Duplicate Detection & Removal:** Checked and removed exact duplicate rows using `ROW_NUMBER()` with `PARTITION BY`.
3. **Standardizing Missing Values:** Converted empty strings (`''`) in `director`, `cast`, and `country` into proper `NULL` values.
4. **Date Formatting:** Trimmed whitespace and converted `date_added` from text strings (`Month DD, YYYY`) into standard MySQL `DATE` format using `STR_TO_DATE`.
5. **Fixing Misaligned Columns:** Corrected records where duration values (e.g., `74 min`) were mistakenly stored inside the `rating` column while `duration` was null.
6. **Imputing Missing Countries:** Populated missing `country` values using a self-join based on matching `director` records.
7. **Handling Missing Ratings:** Replaced null or blank `rating` entries with `'not rating'`.
8. **Feature Engineering (`duration`):** Split the `duration` text column into two structured columns: `duration_number` (`INT`) and `duration_unit` (`VARCHAR`) for easier numerical analysis.

## Files in This Repository
- `netflix_data_cleaning.sql` — Complete MySQL cleaning script.
- `NetFlix_before.csv` — Raw dataset.
- `netflix_cleaned.csv` — Cleaned and standardized dataset.

## Tools Used
- MySQL / MySQL Workbench
