# US flight Delays and Cancellations Analysis

<p align="center">
  <a href="https://visitorbadge.io//status?path=https%3A%2F%2Fgithub.com%2Freshmaharidhas%2FUS-flight-Delays-and-Cancellations-Analysis"><img src="https://api.visitorbadge.io/api/visitors?path=https%3A%2F%2Fgithub.com%2Freshmaharidhas%2FUS-flight-Delays-and-Cancellations-Analysis&label=Visitors&labelColor=%23000000&countColor=%2300ff00&style=plastic&labelStyle=none" /></a>
  <img alt="GitHub top language" src="https://img.shields.io/github/languages/top/reshmaharidhas/US-flight-Delays-and-Cancellations-Analysis?labelColor=%23000000">
  <img alt="GitHub language count" src="https://img.shields.io/github/languages/count/reshmaharidhas/US-flight-Delays-and-Cancellations-Analysis?labelColor=%23000000">
  <img alt="GitHub repo size" src="https://img.shields.io/github/repo-size/reshmaharidhas/US-flight-Delays-and-Cancellations-Analysis?labelColor=%23000000">
  <img alt="GitHub Created At" src="https://img.shields.io/github/created-at/reshmaharidhas/US-flight-Delays-and-Cancellations-Analysis?labelColor=%23000000">
  <img alt="GitHub License" src="https://img.shields.io/github/license/reshmaharidhas/US-flight-Delays-and-Cancellations-Analysis">
</p>

## 💻Project Overview
An end-to-end aviation operations analytics project analysing 11.73 million US domestic flight records across 14 reporting airlines and 361 airports between January 2025 and August 2026. The project explores flight delays, cancellations, airline performance, route-level disruptions and seasonal patterns to generate data-driven insights that support operational efficiency and flight reliability.

## 🗂️Dataset
- Source: US Bureau of Transportation Statistics
- Dataset url: https://www.kaggle.com/datasets/samuelpombourcq/us-flight-delays-and-cancellations-2025-2026
- Size: 11.73 million rows, 40 columns

## 💻Business Objectives
- Identify the reasons for flight delays and cancellations among the domestic flights scheduled between January 2025 and August 2026 in USA.
- Identify the departure cities, airports, and airlines with highest number of cancellations.
- Analyze the delay duration for flights departing with taxi time and flight time slot.
- Explore the top air routes between airports, cities, and states with maximum number of cancellations.
- Identify the airlines cancelled by weather and carrier reasons.
- Identify the top busiest departure airports by total flights per day.

## 💻Interactive dashboard
View the interactive dashboard on [Tableau Public](https://public.tableau.com/app/profile/reshma.haridhas/viz/USFlightDelaysandCancellationsAnalysis/Dashboard1)
<p>The Tableau dashboard is based on a 10% sample of 11.73 million US domestic flight records. </p>

## 🖼️Tableau Dashboard
<img width="1365" height="733" alt="image" src="https://github.com/user-attachments/assets/39892d74-6996-44b3-8768-2a408402d3d1" />

### 📌KPI
- Total flights
- Total cancelled flights
- Cancellation rate
- Average delay

### 🖱️Interactive filters
- Airlines
- Year
- Departure delay severity

## 📓Kaggle Notebook
https://www.kaggle.com/code/reshmaharidhas/us-flight-delays-cancellations-analysis

## 💻Analysis Workflow
- Initial Data Exploration
- Data Cleaning
- Memory optimization
- Feature Engineering
- Data validation
- Exporting cleaned datasets
- Data visualization
- Key insights
- Tableau Dashboard development

## 💻Tech Stack
- SQL
- Python
- Pandas
- Numpy
- Matplotlib
- Seaborn
- Plotly
- Tableau

## 💻Visualizations
![](plots/total_flights_by_departure_delay_severity_levels.png)
![](plots/percent_of_cancelled_flights_in_usa_by_cancellation_reason.png)
![](plots/top_10_airports_with_cancelled_flights_by_weather.png)
![](plots/top_10_most_cancelled_flight_routes_by_cities.png)
![](plots/distribution_of_departure_delay_duration.png)
![](plots/top_5_cities_of_departure_with_maximum_number_of_flight_delays.png)
![](plots/median_delayed_departure_of_delayed_flights_by_airlines.png)

## 💻License
MIT
