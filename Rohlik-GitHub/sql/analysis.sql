-- SQLite: validation_results(actual, prediction, abs_error, weight, date, warehouse)
SELECT warehouse, COUNT(*) AS record_count,
       SUM(actual) AS actual_sales, SUM(prediction) AS predicted_sales,
       AVG(abs_error) AS mae,
       SUM(abs_error * weight) / NULLIF(SUM(weight), 0) AS wmae
FROM validation_results GROUP BY warehouse ORDER BY wmae DESC;

SELECT date, SUM(actual) AS actual_sales, SUM(prediction) AS predicted_sales,
       AVG(abs_error) AS mae,
       SUM(abs_error * weight) / NULLIF(SUM(weight), 0) AS wmae
FROM validation_results GROUP BY date ORDER BY date;
