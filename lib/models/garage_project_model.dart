import 'package:uuid/uuid.dart';

class GarageProject {
  final String id;
  final String title;
  final String style;
  final String floorMaterial;
  final String wallSystem;
  final String toolStorage;
  final String lightingSetup;
  final double efficiencyScore;
  final double layoutOptimization;
  final double visualCleanliness;
  final double functionalScore;
  final DateTime createdAt;
  final String? imagePath;

  GarageProject({
    String? id,
    required this.title,
    required this.style,
    required this.floorMaterial,
    required this.wallSystem,
    required this.toolStorage,
    required this.lightingSetup,
    required this.efficiencyScore,
    required this.layoutOptimization,
    required this.visualCleanliness,
    required this.functionalScore,
    DateTime? createdAt,
    this.imagePath,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'style': style,
      'floorMaterial': floorMaterial,
      'wallSystem': wallSystem,
      'toolStorage': toolStorage,
      'lightingSetup': lightingSetup,
      'efficiencyScore': efficiencyScore,
      'layoutOptimization': layoutOptimization,
      'visualCleanliness': visualCleanliness,
      'functionalScore': functionalScore,
      'createdAt': createdAt.toIso8601String(),
      'imagePath': imagePath,
    };
  }

  factory GarageProject.fromJson(Map<String, dynamic> json) {
    return GarageProject(
      id: json['id'],
      title: json['title'],
      style: json['style'],
      floorMaterial: json['floorMaterial'],
      wallSystem: json['wallSystem'],
      toolStorage: json['toolStorage'],
      lightingSetup: json['lightingSetup'],
      efficiencyScore: json['efficiencyScore'],
      layoutOptimization: json['layoutOptimization'],
      visualCleanliness: json['visualCleanliness'],
      functionalScore: json['functionalScore'],
      createdAt: DateTime.parse(json['createdAt']),
      imagePath: json['imagePath'],
    );
  }
}
