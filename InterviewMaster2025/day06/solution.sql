with amount_snow AS (
  SELECT resort_id, resort_name, SUM(snowfall_inches) as snow_sum FROM resort_monthly_snowfall
  GROUP BY resort_name
)

SELECT resort_name,
  NTILE(4) over(ORDER BY snow_sum DESC) as quartile
FROM amount_snow;