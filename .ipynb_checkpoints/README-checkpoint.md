# 🎵 Spotify Music Analysis using MySQL & Python

## 📌 Project Overview

This project analyzes **32,833 Spotify tracks** using **MySQL, Python, Pandas, and Matplotlib** to uncover trends in music popularity, artist performance, genre distribution, playlist influence, and audio characteristics of successful songs.

The project combines SQL-based analysis with data visualization to generate actionable insights from real-world Spotify music data.

---

## 🎯 Objectives

* Analyze Spotify track popularity.
* Identify top-performing artists and genres.
* Understand characteristics of hit songs.
* Explore relationships between audio features.
* Generate business insights using SQL and data visualization.

---

## 🛠️ Tools & Technologies

* MySQL
* Python
* Pandas
* NumPy
* Matplotlib
* Jupyter Notebook

---

## 📂 Dataset Information

* Source: Kaggle Spotify Dataset
* Records: **32,833**
* Columns: **23**
* Genres Included:

  * EDM
  * Pop
  * Rap
  * Rock
  * Latin
  * R&B

---

## 📁 Project Structure

```text
spotify-music-analysis/
│
├── dataset/
│   └── spotify_songs.csv
│
├── sql_files/
│   ├── 01_data_inspection.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_exploratory_analysis.sql
│   ├── 04_advanced_sql.sql
│   └── 05_business_insights.sql
│
├── notebooks/
│   └── spotify_analysis.ipynb
│
├── charts/
│   ├── top_songs.png
│   ├── top_artists.png
│   ├── genre_distribution.png
│   ├── popularity_by_genre.png
│   ├── top_subgenres.png
│   ├── hit_vs_nonhit.png
│   └── correlation_heatmap.png
│
├── insights.md
└── README.md
```

---

# 📊 Exploratory Data Analysis

## Top 10 Most Popular Songs

![Top Songs](charts/top_10_songs.png)

**Insight:**
These tracks achieved the highest popularity scores and represent the most successful songs in the dataset.

---

## Top Artists by Average Popularity

![Top Artists](charts/top_artists.png)

**Insight:**
Certain artists consistently outperform others by maintaining high popularity across multiple tracks.

---

## Genre Distribution

![Genre Distribution](charts/genre_distribution.png)

**Insight:**
The dataset contains a diverse mix of genres, with Pop, EDM, and Rap contributing a significant share of tracks.

---

## Average Popularity by Genre

![Popularity by Genre](charts/popularity_by_genre.png)

**Insight:**
Some genres achieve higher average popularity despite having fewer tracks.

---

## Top Subgenres

![Top Subgenres](charts/top_subgenre_analysis.png)

**Insight:**
Several subgenres dominate playlist representation and listener engagement.

---

## Hit vs Non-Hit Songs

![Hit vs Non Hit](charts/hit_vs_nonhit_donut.png)

**Insight:**
The majority of tracks fall into the non-hit category, highlighting the competitive nature of the music industry.

---

## Correlation Analysis

![Correlation Heatmap](charts/correlation_heatmap.png)

**Insight:**
Strong relationships exist between several audio features. Energy and loudness are positively correlated, while acousticness often shows negative relationships with energy-related features.

---

# 🧠 SQL Concepts Used

### Data Cleaning

* NULL Value Detection
* Duplicate Record Analysis
* Data Validation

### SQL Analysis

* Aggregate Functions
* GROUP BY
* ORDER BY
* HAVING Clause
* CASE Statements

### Advanced SQL

* Common Table Expressions (CTEs)
* Window Functions
* RANK()
* DENSE_RANK()
* Views

---

# 🔍 Key Findings

* Highly danceable songs tend to perform better.
* High-energy tracks generally achieve greater popularity.
* Playlist placement significantly influences track visibility.
* Popularity is concentrated among a relatively small number of tracks.
* Certain genres consistently outperform others in listener engagement.
* Audio features can help explain differences in song success.

For detailed findings, see:

➡️ **insights.md**

---

# 🚀 Future Improvements

* Build an interactive Power BI dashboard.
* Create Spotify recommendation models.
* Perform sentiment analysis on song lyrics.
* Predict song popularity using machine learning.

---

# 📈 Conclusion

This project demonstrates how SQL and Python can be combined to analyze large-scale music datasets and generate meaningful insights. The findings reveal how artist performance, genre trends, playlist exposure, and audio characteristics influence song popularity on Spotify.

---

⭐ If you found this project interesting, consider giving the repository a star.
