# 🏠 Karachi Rent Predictor

> A Flutter mobile application powered by a Machine Learning model that predicts monthly house and apartment rent across major neighborhoods of Karachi, Pakistan.

---

## 📱 Screenshots

|                     Splash Screen                      |                        Predictor Screen                        |                         Result                         |
| :----------------------------------------------------: | :------------------------------------------------------------: | :----------------------------------------------------: |
| ![Splash](Mobile%20App/assets/Screenshots/splash.jpeg) | ![Predictor](Mobile%20App/assets/Screenshots/home-screen.jpeg) | ![Result](Mobile%20App/assets/Screenshots/result.jpeg) |

---

## 🧠 What This Project Does

Finding a fair rent in Karachi is hard. Landlords quote prices with no transparency and tenants have no reference point. This app solves that problem.

**Enter 5 simple details:**

- 📍 Area (DHA, Clifton, Gulshan-e-Iqbal, and 7 more)
- 🏢 Property Type (Apartment or House)
- 🛏️ Number of Bedrooms
- 🚿 Number of Bathrooms
- 📐 Size in Square Feet

**Get an instant ML-powered rent prediction in PKR.** ✅

---

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────┐
│                                                         │
│   FLUTTER APP           FLASK API          ML MODEL     │
│   (Frontend)            (Backend)           (Brain)     │
│                                                         │
│  ┌──────────┐  HTTP    ┌──────────┐      ┌──────────┐  │
│  │  User    │───POST──▶│  Flask   │─────▶│  Random  │  │
│  │  Input   │          │  REST    │      │  Forest  │  │
│  │          │◀──JSON───│  API     │◀─────│  Model   │  │
│  └──────────┘          └──────────┘      └──────────┘  │
│                                                         │
│   Mobile App           Python Server      .pkl File     │
└─────────────────────────────────────────────────────────┘
```

---

## 📊 Model Performance

| Metric                    | Value                   |
| ------------------------- | ----------------------- |
| **Algorithm**             | Random Forest Regressor |
| **Library**               | Scikit-Learn            |
| **Accuracy (R² Score)**   | ~94.5%                  |
| **Avg Prediction Error**  | PKR 8,692               |
| **Training Records**      | 400 (80%)               |
| **Testing Records**       | 100 (20%)               |
| **Total Dataset Size**    | 500 records             |
| **Karachi Areas Covered** | 10 neighborhoods        |

---

## 🗂️ Project Structure

```
karachi-rent-predictor/
│
├── 📁 py/                          # Python Backend
│   ├── create_dataset.py           # Generates synthetic Karachi dataset
│   ├── train_karachi.py            # Trains the ML model
│   ├── karachi_app.py              # Flask REST API server
│   ├── karachi_rent.csv            # Generated dataset (500 records)
│   ├── karachi_model.pkl           # Trained Random Forest model
│   ├── le_area.pkl                 # Label encoder for area names
│   ├── le_type.pkl                 # Label encoder for property type
│   └── model_stats.json           # Model accuracy metrics
│
└── 📁 karachi_rent_app/            # Flutter Frontend
    ├── lib/
    │   ├── main.dart               # App entry point + Provider setup
    │   ├── models/
    │   │   └── rent_prediction.dart # Data models
    │   ├── services/
    │   │   └── api_service.dart    # All API calls
    │   ├── providers/
    │   │   └── rent_provider.dart  # State management (ChangeNotifier)
    │   └── screens/
    │       ├── splash_screen.dart  # Launch screen
    │       └── predictor_screen.dart # Main UI
    └── pubspec.yaml
```

---

## 🛠️ Tech Stack

### Backend (Python)

| Technology                  | Purpose                           |
| --------------------------- | --------------------------------- |
| **Python 3**                | Backend language                  |
| **Scikit-Learn**            | ML model training and evaluation  |
| **Random Forest Regressor** | Core prediction algorithm         |
| **Flask**                   | REST API server                   |
| **Pandas**                  | Dataset creation and manipulation |
| **NumPy**                   | Numerical operations and arrays   |
| **Pickle**                  | Model and encoder serialization   |

### Frontend (Flutter)

| Technology       | Purpose                           |
| ---------------- | --------------------------------- |
| **Flutter**      | Cross-platform mobile framework   |
| **Dart**         | Programming language              |
| **Provider**     | State management (ChangeNotifier) |
| **http package** | REST API communication            |

---

## 🚀 Getting Started

### Prerequisites

- Python 3.8 or higher
- Flutter 3.0 or higher
- VS Code (recommended)
- Android/iOS device or emulator
- Both PC and phone on the **same WiFi network**

---

### ⚙️ Backend Setup

**1. Clone the repository**

```bash
git clone https://github.com/YOUR_USERNAME/karachi-rent-predictor.git
cd karachi-rent-predictor
```

**2. Install Python dependencies**

```bash
pip install scikit-learn flask flask-cors numpy pandas
```

**3. Generate the dataset**

```bash
cd py
python create_dataset.py
```

Expected output:

```
✅ Dataset created!
Total records: 500
Rent range: Min PKR 16,500 | Max PKR 310,000 | Avg PKR 95,035
```

**4. Train the ML model**

```bash
python train_karachi.py
```

Expected output:

```
✅ Model trained!
Average prediction error: PKR 8,692
Model Accuracy: 94.5%
✅ Model saved as karachi_model.pkl
```

**5. Start the Flask API**

```bash
python karachi_app.py
```

Expected output:

```
✅ Karachi Rent Model loaded!
* Running on http://0.0.0.0:5000
* Running on http://192.168.X.X:5000   ← Note this IP
```

> ⚠️ **Keep this terminal open.** The API must stay running while using the app.

---

### 📱 Flutter App Setup

**1. Navigate to the Flutter project**

```bash
cd ../karachi_rent_app
```

**2. Install Flutter dependencies**

```bash
flutter pub get
```

**3. Update the API IP address**

Open `lib/services/api_service.dart` and update the IP to match what appeared in your Flask terminal:

```dart
static const String baseUrl = "http://192.168.X.X:5000"; // ← Your PC's IP
```

**4. Run the app**

```bash
flutter run
```

---

## 🌐 API Reference

Base URL: `http://<YOUR_PC_IP>:5000`

### GET `/areas`

Returns all available Karachi neighborhoods.

**Response:**

```json
{
  "areas": [
    "Clifton",
    "DHA",
    "Federal B Area",
    "Gulshan-e-Iqbal",
    "Korangi",
    "Landhi",
    "Nazimabad",
    "North Nazimabad",
    "Orangi Town",
    "Saddar"
  ]
}
```

---

### GET `/stats`

Returns ML model performance metrics.

**Response:**

```json
{
  "accuracy_percent": 94.5,
  "avg_error_pkr": 8692,
  "total_records": 500,
  "training_records": 400,
  "testing_records": 100
}
```

---

### POST `/predict`

Predicts monthly rent for a property.

**Request Body:**

```json
{
  "area": "DHA",
  "type": "Apartment",
  "bedrooms": 2,
  "bathrooms": 2,
  "size_sqft": 1000
}
```

**Response:**

```json
{
  "status": "success",
  "area": "DHA",
  "type": "Apartment",
  "bedrooms": 2,
  "bathrooms": 2,
  "size_sqft": 1000,
  "rent_pkr": 67500,
  "rent_display": "PKR 67,500"
}
```

---

## 🗺️ Karachi Areas & Price Levels

| Area            | Price Level               | Multiplier |
| --------------- | ------------------------- | ---------- |
| DHA             | ⭐⭐⭐⭐⭐ Most Expensive | 1.8x       |
| Clifton         | ⭐⭐⭐⭐⭐ Very High      | 1.7x       |
| Gulshan-e-Iqbal | ⭐⭐⭐ Average            | 1.0x       |
| North Nazimabad | ⭐⭐⭐ Below Average      | 0.95x      |
| Federal B Area  | ⭐⭐⭐ Below Average      | 0.9x       |
| Nazimabad       | ⭐⭐ Affordable           | 0.85x      |
| Saddar          | ⭐⭐ Affordable           | 0.8x       |
| Korangi         | ⭐ Budget                 | 0.7x       |
| Landhi          | ⭐ Budget                 | 0.65x      |
| Orangi Town     | ⭐ Most Affordable        | 0.6x       |

---

## 🧪 How the ML Model Works

### 1. Dataset Generation

500 synthetic Karachi housing records were generated based on real market pricing knowledge. Each record includes area, type, bedrooms, bathrooms, size, and rent.

### 2. Label Encoding

Text values (area names, property type) were converted to integers using Scikit-Learn's `LabelEncoder` — because ML models only understand numbers.

### 3. Train/Test Split

Data was split 80/20:

- **400 records** → Model training
- **100 records** → Unbiased accuracy testing

### 4. Random Forest Training

100 decision trees were trained. Each tree independently predicts rent; the final answer is the average of all 100 predictions.

### 5. Accuracy Evaluation

- **MAE**: Average PKR error across 100 test predictions
- **R² Score**: Percentage of rent variation explained by the model

### 6. Model Saving

The trained model and encoders were saved as `.pkl` files using Pickle for use by the Flask API.

---

## 🤔 Why Random Forest?

| Model                | Accuracy   | Reason for Choice                                                             |
| -------------------- | ---------- | ----------------------------------------------------------------------------- |
| Linear Regression    | ~70%       | Too simple. Can't understand that DHA costs 3x Orangi for the same size flat. |
| Decision Tree        | ~80%       | Overfits training data. Fails on new inputs.                                  |
| **Random Forest ✅** | **~94.5%** | Handles complex patterns. Ensemble of 100 trees. Best accuracy.               |

---

## 🔮 Future Improvements

- [ ] Scrape real listings from Zameen.com for authentic training data
- [ ] Add more features: floor number, furnished status, parking, generator
- [ ] Deploy Flask API to cloud (AWS / Heroku / Railway) for public access
- [ ] Expand to more Karachi neighborhoods
- [ ] Add rent trend history and price comparison charts
- [ ] iOS App Store and Google Play Store deployment

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## 👤 Author

**Hamza**

- GitHub: [@AmeerHamza-1](https://github.com/AmeerHamza-1)

---

> Built as a Machine Learning course assignment. Demonstrates end-to-end ML integration from dataset generation and model training to REST API and Flutter mobile app.
