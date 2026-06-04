import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:karachi_rent_predictor/model/rent_prediction.dart';

class ApiService {
  // ⚠️ Your PC IP — change if needed
  static const String baseUrl = "http://10.78.172.69:5000";

  // Fetch all Karachi areas
  Future<List<String>> fetchAreas() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/areas"));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return List<String>.from(data['areas']);
      } else {
        throw Exception("Failed to load areas");
      }
    } catch (e) {
      throw Exception("Cannot connect to API: $e");
    }
  }

  // Predict rent
  Future<RentPrediction> predictRent({
    required String area,
    required String type,
    required int bedrooms,
    required int bathrooms,
    required int sizeSqft,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/predict"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "area": area,
          "type": type,
          "bedrooms": bedrooms,
          "bathrooms": bathrooms,
          "size_sqft": sizeSqft,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['status'] == 'success') {
          return RentPrediction.fromJson(data);
        } else {
          throw Exception(data['message']);
        }
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Prediction failed: $e");
    }
  }

  // Fetch model stats
  Future<ModelStats> fetchStats() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/stats"));
      if (response.statusCode == 200) {
        return ModelStats.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Failed to load stats");
      }
    } catch (e) {
      throw Exception("Cannot fetch stats: $e");
    }
  }
}
