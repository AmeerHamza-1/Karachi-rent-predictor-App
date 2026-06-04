import 'package:flutter/material.dart';
import 'package:karachi_rent_predictor/services/api_services.dart';
import 'package:karachi_rent_predictor/model/rent_prediction.dart';

// All possible states of the screen
enum RentState { idle, loadingAreas, loadingPrediction, success, error }

class RentProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  ModelStats? _stats;
  ModelStats? get stats => _stats;

  // ─── State ───────────────────────────────────────────
  RentState _state = RentState.idle;
  RentState get state => _state;

  // ─── Areas ───────────────────────────────────────────
  List<String> _areas = [];
  List<String> get areas => _areas;

  // ─── Form selections ─────────────────────────────────
  String? _selectedArea;
  String get selectedArea => _selectedArea ?? '';

  String _selectedType = 'Apartment';
  String get selectedType => _selectedType;

  int _bedrooms = 2;
  int get bedrooms => _bedrooms;

  int _bathrooms = 1;
  int get bathrooms => _bathrooms;

  // ─── Result ──────────────────────────────────────────
  RentPrediction? _prediction;
  RentPrediction? get prediction => _prediction;

  // ─── Error ───────────────────────────────────────────
  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  // ─── Load areas on startup ───────────────────────────
  Future<void> loadAreas() async {
    _state = RentState.loadingAreas;
    notifyListeners();

    try {
      _areas = await _apiService.fetchAreas();
      _stats = await _apiService.fetchStats();
      _selectedArea = _areas.first;
      _state = RentState.idle;
    } catch (e) {
      _state = RentState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  // ─── Form update methods ─────────────────────────────
  void setArea(String area) {
    _selectedArea = area;
    notifyListeners();
  }

  void setType(String type) {
    _selectedType = type;
    notifyListeners();
  }

  void incrementBedrooms() {
    if (_bedrooms < 6) {
      _bedrooms++;
      notifyListeners();
    }
  }

  void decrementBedrooms() {
    if (_bedrooms > 1) {
      _bedrooms--;
      // Make sure bathrooms never exceed bedrooms
      if (_bathrooms > _bedrooms) {
        _bathrooms = _bedrooms;
      }
      notifyListeners();
    }
  }

  void incrementBathrooms() {
    if (_bathrooms < _bedrooms) {
      _bathrooms++;
      notifyListeners();
    }
  }

  void decrementBathrooms() {
    if (_bathrooms > 1) {
      _bathrooms--;
      notifyListeners();
    }
  }

  // ─── Predict rent ────────────────────────────────────
  Future<void> predictRent(int sizeSqft) async {
    _state = RentState.loadingPrediction;
    _prediction = null;
    notifyListeners();

    try {
      _prediction = await _apiService.predictRent(
        area: _selectedArea!,
        type: _selectedType,
        bedrooms: _bedrooms,
        bathrooms: _bathrooms,
        sizeSqft: sizeSqft,
      );
      _state = RentState.success;
    } catch (e) {
      _state = RentState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  // ─── Reset result ────────────────────────────────────
  void resetPrediction() {
    _prediction = null;
    _state = RentState.idle;
    notifyListeners();
  }
}
