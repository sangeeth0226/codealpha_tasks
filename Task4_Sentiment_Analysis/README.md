# Spotify App Reviews — Sentiment Analysis (CodeAlpha Task 4)

## Project Overview
This project performs **Sentiment Analysis** on 5,000 real-world Spotify user reviews as part of the **CodeAlpha Data Analytics Internship**. The goal is to classify customer feedback into **Positive**, **Neutral**, and **Negative** sentiments, compare predicted sentiment polarity against star ratings, and surface recurring themes using word clouds.

## Tools & Technologies
- **Language:** Python 3 (Google Colab)
- **Data Manipulation:** Pandas
- **NLP & Sentiment Scoring:** TextBlob, NLTK (Stopwords)
- **Visualization:** Matplotlib, Seaborn, WordCloud

## Dataset Details
- **File:** `spotify_reviews.csv`
- **Total Records:** 5,000 Spotify app reviews
- **Columns:** `reviewId`, `content`, `score` (1–5 stars), `app`
- **Missing Values:** 0

## Workflow
1. **Data Loading & Cleaning:** Removed URLs, punctuation, and English stopwords from the `content` column using regular expressions and NLTK.
2. **Sentiment Polarity Scoring:** Calculated polarity scores (`-1` to `+1`) using `TextBlob` and classified reviews as:
   - **Positive:** Polarity > 0.05
   - **Neutral:** -0.05 ≤ Polarity ≤ 0.05
   - **Negative:** Polarity < -0.05
3. **Visualization:** Generated three charts saved in this folder:
   - `spotify_sentiment_distribution.png` — Overall Positive, Neutral, and Negative review counts
   - `spotify_rating_vs_sentiment.png` — Star rating (1–5) vs. predicted sentiment breakdown
   - `spotify_wordclouds.png` — Most frequent words in Positive vs. Negative reviews
4. **Export:** Saved the cleaned and scored dataset to `spotify_sentiment_output.csv`.

## Visualizations
### 1. Sentiment Distribution
![Sentiment Distribution](spotify_sentiment_distribution.png)

### 2. Star Rating vs. Predicted Sentiment
![Star Rating vs Sentiment](spotify_rating_vs_sentiment.png)

### 3. Positive & Negative Word Clouds
![Word Clouds](spotify_wordclouds.png)

## Files in This Folder
- `Task4_Sentiment_Analysis.ipynb` — Complete Google Colab notebook
- `spotify_sentiment_output.csv` — Final dataset with cleaned text, polarity score, and sentiment label
- `spotify_sentiment_distribution.png` — Sentiment distribution bar chart
- `spotify_rating_vs_sentiment.png` — Rating vs. sentiment comparison chart
- `spotify_wordclouds.png` — Word clouds for positive and negative reviews
