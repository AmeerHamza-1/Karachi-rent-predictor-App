from flask import Flask, request, jsonify
from flask_cors import CORS
import pickle
import numpy as np
import json

app = Flask(__name__)
CORS(app)

# Load model and encoders
with open("karachi_model.pkl", "rb") as f:
    model = pickle.load(f)

with open("le_area.pkl", "rb") as f:
    le_area = pickle.load(f)

with open("le_type.pkl", "rb") as f:
    le_type = pickle.load(f)

print("✅ Karachi Rent Model loaded!")

# Show available areas
@app.route("/areas", methods=["GET"])
def get_areas():
    areas = list(le_area.classes_)
    return jsonify({"areas": areas})

# Shows model stats 
@app.route("/stats", methods=["GET"])
def get_stats():
    with open("model_stats.json", "r") as f:
        stats = json.load(f)
    return jsonify(stats)

# Predict rent
@app.route("/predict", methods=["POST"])
def predict():
    try:
        data = request.get_json()

        area      = data["area"]
        prop_type = data["type"]
        bedrooms  = int(data["bedrooms"])
        bathrooms = int(data["bathrooms"])
        size_sqft = int(data["size_sqft"])

        # Convert text to numbers using encoders
        area_code = le_area.transform([area])[0]
        type_code = le_type.transform([prop_type])[0]

        # Make prediction
        features   = np.array([[area_code, type_code,
                                 bedrooms, bathrooms, size_sqft]])
        prediction = model.predict(features)
        rent       = int(round(prediction[0] / 500) * 500)

        return jsonify({
            "status":       "success",
            "area":         area,
            "type":         prop_type,
            "bedrooms":     bedrooms,
            "bathrooms":    bathrooms,
            "size_sqft":    size_sqft,
            "rent_pkr":     rent,
            "rent_display": f"PKR {rent:,}"
        })

    except Exception as e:
        return jsonify({
            "status":  "error",
            "message": str(e)
        })

if __name__ == "__main__":
    app.run(debug=True, host="0.0.0.0", port=5000)