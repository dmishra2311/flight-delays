## 2026-12-28
Did: Session 0. Created dbt flights profile and pushed to new git repo



## 2026-12-29
Did: Session 1. Downloaded Jan-Oct 2026, all months, full column set.
  1.7M+ flights per quarter, ~6M rows total.
Found: cancellation and delay are largely independent, not inversely
  related. Jan has the highest cancellation rate (4.71%) and the 6th
  lowest average delay (6.4 min). Jul is the reverse: worst delay
  (15.6 min), middling cancellations (2.62%). Feb repeats the Jan
  pattern, so it isn't a one-month fluke.
  Weather share of cancellations: Jan 88%, Feb 85%, Jul 54%, Sep 34%.
  Winter cancellation is almost entirely weather; summer is half volume.
  Jan vs Oct: 20.6x on weather cancellations, 3.3x on weather delay
  minutes. Same weather looks 6x milder measured as delay.
Next: session 2, dwh_flights model with disruption flags + dbt tests.
Questions: why is Sep the lowest weather-cancellation month of the year
  despite being hurricane season?



  ## 2026-12-31
Did: Session 2. dwh_flights model with typed columns and disruption
  flags (is_cancelled, is_weather_cancel, is_delayed_15, did_fly,
  is_disrupted). Found the true grain.
Found: key is carrier + flight_num + flight_date + origin_id + dest_id.
  Tail + date + origin is NOT unique — an aircraft touches its hub
  several times a day (that rotation is the cascade signal for later).
  One duplicate in 6M on the 4-column key: F9 3237, 2026-01-04 from JFK,
  same 06:59 departure, two destinations, both cancelled code A. A
  schedule revision captured twice. So a cancelled row isn't always a
  service that would have operated.
Next: session 3, agg_route_month.