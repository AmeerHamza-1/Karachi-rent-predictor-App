class RentPrediction {
  final String area;
  final String type;
  final int bedrooms;
  final int bathrooms;
  final int sizeSqft;
  final int rentPkr;
  final String rentDisplay;

  RentPrediction({
    required this.area,
    required this.type,
    required this.bedrooms,
    required this.bathrooms,
    required this.sizeSqft,
    required this.rentPkr,
    required this.rentDisplay,
  });

  factory RentPrediction.fromJson(Map<String, dynamic> json) {
    return RentPrediction(
      area:        json['area'],
      type:        json['type'],
      bedrooms:    json['bedrooms'],
      bathrooms:   json['bathrooms'],
      sizeSqft:    json['size_sqft'],
      rentPkr:     json['rent_pkr'],
      rentDisplay: json['rent_display'],
    );
  }
}

class ModelStats {
  final double accuracyPercent;
  final int avgErrorPkr;
  final int totalRecords;

  ModelStats({
    required this.accuracyPercent,
    required this.avgErrorPkr,
    required this.totalRecords,
  });

  factory ModelStats.fromJson(Map<String, dynamic> json) {
    return ModelStats(
      accuracyPercent: json['accuracy_percent'].toDouble(),
      avgErrorPkr:     json['avg_error_pkr'],
      totalRecords:    json['total_records'],
    );
  }
}