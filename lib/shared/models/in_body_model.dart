class InBodyModel {
  final double weight;
  final double bodyFatPercentage;
  final double skeletalMuscleMass;
  final double bmr; // Basal Metabolic Rate
  final DateTime date;

  InBodyModel({
    required this.weight,
    required this.bodyFatPercentage,
    required this.skeletalMuscleMass,
    required this.bmr,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'weight': weight,
      'bodyFatPercentage': bodyFatPercentage,
      'skeletalMuscleMass': skeletalMuscleMass,
      'bmr': bmr,
      'date': date.toIso8601String(),
    };
  }

  factory InBodyModel.fromMap(Map<String, dynamic> map) {
    return InBodyModel(
      weight: (map['weight'] as num).toDouble(),
      bodyFatPercentage: (map['bodyFatPercentage'] as num).toDouble(),
      skeletalMuscleMass: (map['skeletalMuscleMass'] as num).toDouble(),
      bmr: (map['bmr'] as num).toDouble(),
      date: DateTime.parse(map['date']),
    );
  }
}
