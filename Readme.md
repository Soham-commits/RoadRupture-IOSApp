# 🚗 RoadRupture – AI-Powered Pothole Prediction & Safe Route Navigation (iOS App)

Navigation built for Indian roads: safety over speed

⸻

# 📸 App Preview

(Will be Here Soon..)

# 🧠 Overview

RoadRupture is an iOS app built with SwiftUI + MapKit that predicts pothole formation, road degradation, and unsafe routes 24–72 hours in advance using machine learning.

The app helps users: • avoid risky, pothole-prone roads • choose safer alternate routes • receive real-time road risk alerts • view rainfall-based risk heatmaps • report potholes with photos

This solves a major real-world Indian problem:

Road damage after rain causes accidents, delays, financial losses, and unsafe commuting conditions.

RoadRupture uses ML, GIS data, weather forecasting, and crowdsourcing to make Indian roads safer.

⸻

# 🌟 Features

🗺 Interactive Map (MapKit) • Live map with custom overlays • Color-coded risk segments (Low / Medium / High) • Real-time GPS tracking

🛣 AI Pothole Risk Prediction • ML model predicts road segment risk for the next 24–72 hours • Inputs include rainfall, elevation, traffic load, and road type • Output: risk score (0–100) + classification

🧭 Safe Route Navigation • Shows safest alternative routes • Bike-safe mode • Rain-safe mode • Avoids low-lying & high-risk roads

🌧 Rainfall + Elevation Insights • Rain-safe routing • Waterlogging risk detection using elevation (SRTM) • Real-time rain alerts

📸 Community Reporting • 1-tap pothole reporting • Add photo + severity • GPS auto-captured • Improves model accuracy over time

🔔 Smart Alerts • “High pothole risk on your route today” • “Heavy rain — avoid XYZ road” • “New potholes reported near your location”

# 🔧 Tech Stack

Frontend (iOS) • Swift • SwiftUI • MapKit • CoreLocation • Combine / URLSession

Backend • FastAPI (Python) • MongoDB Atlas • Cloud Storage (S3 / Firebase)

Machine Learning • XGBoost / LightGBM • LSTM / Prophet forecasting • GeoPandas + Shapely • DEM elevation processing (SRTM)

Data Sources • OpenWeatherMap (rain) • OpenStreetMap (road network) • NASA SRTM (elevation) • User reports

⸻

# 🚀 Installation & Setup

Prerequisites • macOS • Xcode 15+ • Swift 5.9+ • MapKit enabled • Backend API running

# 🧪 ML Model Overview

Inputs • Rainfall intensity • Road material (asphalt, concrete, mud) • Elevation & slope • Historical pothole data • Traffic load patterns • User reports

Outputs • Risk Score (0–100) • Risk Classification (Low / Medium / High) • Predicted time window of pothole formation

Model Used • LightGBM (classification) • Prophet/LSTM (forecasting) • Geospatial smoothing model

⸻

# 🌍 Why This Project Matters

Potholes and road damage: • cause thousands of bike accidents every year • delay ambulances and emergency vehicles • increase commute times • cost drivers money in repairs • worsen during monsoon season

RoadRupture helps cities shift from reactive repairs → proactive maintenance, improving road safety for millions.

Predict road damage before it happens. Safer rides, smarter routes.

⸻

# 🙌 Contributing

Feel free to open issues or submit PRs. Ideas, bug reports, and suggestions are welcome!
