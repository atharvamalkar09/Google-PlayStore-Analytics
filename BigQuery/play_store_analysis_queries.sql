SELECT
  COUNT(*) AS total_apps
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`;

  SELECT
  COUNT(*) AS total_reviews
FROM
  `nomadic-rig-504113-m3.google_play_analysis.reviews`;

  SELECT *
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`
LIMIT 10;

SELECT *
FROM
  `nomadic-rig-504113-m3.google_play_analysis.reviews`
LIMIT 10;

#Which categories have the most apps?

SELECT
  Category,
  COUNT(*) AS app_count
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`
GROUP BY
  Category
ORDER BY
  app_count DESC
LIMIT 10;

#Which categories dominate downloads?

SELECT
  Category,
  SUM(Installs) AS total_installs
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`
GROUP BY
  Category
ORDER BY
  total_installs DESC
LIMIT 10;

#Which categories have the highest-rated apps?

SELECT
  Category,
  ROUND(AVG(Rating),2) AS avg_rating
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`
GROUP BY
  Category
ORDER BY
  avg_rating DESC;

#Is Google Play dominated by free apps?

SELECT
  Type,
  COUNT(*) AS app_count
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`
GROUP BY
  Type;

#Which apps have the highest installs?

SELECT
  App,
  Installs,
  Rating
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`
ORDER BY
  Installs DESC
LIMIT 20;

#Find apps where users engage most:

SELECT
  App,
  Review_Rate,
  Installs,
  Reviews
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps`
ORDER BY
  Review_Rate DESC
LIMIT 20;

#Reviews analysis:

SELECT
  Sentiment,
  COUNT(*) AS review_count
FROM
  `nomadic-rig-504113-m3.google_play_analysis.reviews`
GROUP BY
  Sentiment
ORDER BY
  review_count DESC;

#Average Sentiment Score

SELECT
  AVG(Sentiment_Score) AS avg_sentiment
FROM
  `nomadic-rig-504113-m3.google_play_analysis.reviews`

#Which apps need improvement?

SELECT
  App,
  AVG(Sentiment_Score) AS avg_sentiment,
  COUNT(*) AS review_count
FROM
  `nomadic-rig-504113-m3.google_play_analysis.reviews`
GROUP BY
  App
HAVING
  review_count > 50
ORDER BY
  avg_sentiment ASC
LIMIT 10;

#Which categories have the happiest users?

SELECT
  a.Category,
  ROUND(AVG(r.Sentiment_Score),2) AS avg_sentiment,
  COUNT(r.App) AS total_reviews
FROM
  `nomadic-rig-504113-m3.google_play_analysis.apps` a
JOIN
  `nomadic-rig-504113-m3.google_play_analysis.reviews` r
ON
  a.App = r.App
GROUP BY
  a.Category
ORDER BY
  avg_sentiment DESC;
