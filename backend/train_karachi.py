import pandas as pd
from sklearn.ensemble import RandomForestRegressor
from sklearn.model_selection import train_test_split
from sklearn.metrics import mean_absolute_error
from sklearn.preprocessing import LabelEncoder
from sklearn.metrics import mean_absolute_error, r2_score
import pickle

# Load dataset
df = pd.read_csv("karachi_rent.csv")
print("✅ Dataset loaded!")
print(df.head())

# Convert text columns to numbers
# (ML models only understand numbers)
le_area = LabelEncoder()
le_type = LabelEncoder()

df["Area_Code"] = le_area.fit_transform(df["Area"])
df["Type_Code"] = le_type.fit_transform(df["Type"])

# Save the encoders (we need them in the API too)
with open("le_area.pkl", "wb") as f:
    pickle.dump(le_area, f)
with open("le_type.pkl", "wb") as f:
    pickle.dump(le_type, f)

# Define input features and output
X = df[["Area_Code", "Type_Code", "Bedrooms", "Bathrooms", "Size_Sqft"]]
y = df["Rent_PKR"]

# Split data
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

print(f"\nTraining data: {len(X_train)} records")
print(f"Testing data:  {len(X_test)} records")

# Train model (Random Forest is better than Linear Regression)
model = RandomForestRegressor(n_estimators=100, random_state=42)
model.fit(X_train, y_train)

print("\n✅ Model trained!")



# Check accuracy
predictions = model.predict(X_test)

# MAE — average error in PKR
mae = mean_absolute_error(y_test, predictions)

# R2 Score — how accurate in percentage
r2 = r2_score(y_test, predictions)
accuracy_percent = round(r2 * 100, 2)

print(f"Average prediction error: PKR {int(mae):,}")
print(f"Model Accuracy: {accuracy_percent}%")

# Save accuracy so API can serve it
import json
with open("model_stats.json", "w") as f:
    json.dump({
        "accuracy_percent": accuracy_percent,
        "avg_error_pkr": int(mae),
        "total_records": len(df),
        "training_records": len(X_train),
        "testing_records": len(X_test)
    }, f)

print("✅ Model stats saved to model_stats.json")
# predictions = model.predict(X_test)
# mae = mean_absolute_error(y_test, predictions)
# print(f"Average prediction error: PKR {int(mae):,}")
# print("(Lower is better)")

# # Save model
# with open("karachi_model.pkl", "wb") as f:
#     pickle.dump(model, f)

# print("\n✅ Model saved as karachi_model.pkl")