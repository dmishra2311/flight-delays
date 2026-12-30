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